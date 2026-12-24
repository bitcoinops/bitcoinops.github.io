---
title: 'Bitcoin Optech Newsletter #433 Recap Podcast'
permalink: /en/podcast/2026/12/01/
reference: /en/newsletters/2026/11/27/
name: 2026-12-01-recap
slug: 2026-12-01-recap
type: podcast
layout: podcast-episode
lang: en
---
Mark "Murch" Erhardt, Gustavo Flores Echaiz, and Mike Schmidt are joined by
Nishant Bansal to discuss [Newsletter #433]({{page.reference}}).

{% include functions/podcast-links.md %}

{% include functions/podcast-player.md url="https://d3ctxlq1ktw2nl.cloudfront.net/staging/2026-11-2/438219139-44100-2-6bf2f3e431dc5.m4a" %}

{% include newsletter-references.md %}

## Transcription

**Mike Schmidt**: Welcome everyone to Bitcoin Optech Newsletter #433 Recap.
Today, we're going to talk about a medium-severity Bitcoin Core vulnerability;
there is a Core Lightning (CLN) DoS disclosure; we have our very own Murch
News item, call to action to refresh the BIP editor team; and then, we have
our monthly Stack Exchange segment followed by our weekly Notable code and
Release segments.  This week Murch, Gustavo and I are joined by one guest.
Nishant, you want to introduce yourself?

**Nishant Bansal**: Yeah sure.  Hey, I am Nishant and I work on fuzzing
Lightning implementations.  Thanks for having me.

_Disclosure of a DoS vulnerability in CLN_

**Mike Schmidt**: Awesome, thanks for joining us again.  And we're going to
jump right into your news item, "Disclosure of a DoS vulnerability in CLN".
So, we're a little bit out of order for listeners, but Nishant, you posted
this one to Delving Bitcoin.  This is a DoS bug in CLN, and it lets an
attacker crash a victim's node over and over.  And it actually affects, if I'm
understanding correctly, years of versions from 0.12.0 all the way through
this August, which is 26.06.7.  And you get into a couple of ways to trigger
this, and I know Eugene was involved as well, but maybe I'll let you walk
through how you found it, what are these two ways to trigger it, and what is
the end effect.

**Nishant Bansal**: Yes, so in Lightning, when we open a channel, specifically
the legacy v1 channel open, both the channel peers do the channel negotiation,
and then the opener creates the commitment and the funding transaction.  And
then, it sends the commitment transaction signature to the acceptor via
funding_created, and also the funding outpoint with it.  And the acceptor
signs the commitment transaction for the opener side and sends the commitment
signature to the opener via funding_signed message.  So, after this, the
channel is identified by a channel_id, which is actually the XOR of the
funding txid and the output index which the opener has sent.  So, until this
point, it's up to the opener whether it broadcasts the transaction, or whether
the funding transaction it actually sent through the funding_created is
actually real or it's just fake.  So, in CLN, what happens is CLN assumes this
channel_id is going to be unique for all these channel negotiations.  So, CLN
has a multi-daemon architecture and one of that daemons is connectd, which it
uses to actually connect to all those peers.  And then, this connectd routes
all those peer messages to the other subdaemons.  And the channeld subdaemon
is the one which handles all this channel-related stuff.  So, whatever message
peers send, the connectd will route that message to channeld via channel_id.

So now, the first variant of attack is an attacker just has to fund the
channel, maybe not actually fund it, can just send a fake funding outpoint for
the two-channel negotiation.  And what happens is CLN will accept both
negotiations, it will send the funding_created, funding_signed, and stuff.
And after that, what happens is since CLN accepted this, CLN has created two
channeld subdaemons which are keyed by the same channel_id.  So now, connectd
is not able to distinguish between them.  So, when the second channeld
started, CLN is not able to distinguish.  So, it just starts the first
channeld itself and it just discards the second one.  Yeah, Murch?

**Mark Erhardt**: Let me try to recap.  So, when you create a new channel as
the opener, you use the same UTXO twice, and that is sufficient for CLN to
create conflicting channel_ids, because they're derived directly from the
outpoint.  And then, in the subsequent processing of the new channel requests,
it comes to a conflict, is that right?

**Nishant Bansal**: Yeah, exactly.  So, both the channels are opened on the
same funding UTXO.  And in fact, as I said, this doesn't have to be an actual
funding outpoint itself, it could be fake as well, because until the funding
transaction is broadcast, it's just the best effort basis for the acceptor;
since the acceptor is getting the inbound liquidity, it will just accept.  And
the acceptor is not losing anything, so it will accept that.  And after that,
if the commitment funding transaction is broadcasted, then at that point, only
the channel becomes active.  So, the issue is since both these channeld are
routed by the same channel_id, when the attacker tries to reconnect with the
CLN, what the connectd logic is when it tries to start the first daemon, it
will check that I started that.  But before I connect to this channeld and
connectd, I need to ensure that these are not already connected, so they had
an assert statement for that.  So, for the first channel it's fine, because it
created that and then it connects.  But for the second channel, when it tries
to do that again, since this connectd is looking up the channeld based on the
channel_id, instead of getting the second channel, it gets the first channel
again, and because of which it trips this assertion where this first channel
is already connected with the connectd.

So, this is the reconnect variant of this issue, and this was actually fixed
in version 26.06.6, and this vulnerability is normally actually free for the
attacker, because it doesn't have to fund a real outpoint.  And the fix was to
actually reject any channel which is reusing a funding outpoint of any known
channel.

**Mark Erhardt**: Yes, sorry, you said what is connected?  Are just the nodes
talking to each other or is the channel open at this point?  Because if it
were a fake outpoint, you couldn't open a channel, of course.

**Nishant Bansal**: So, yeah, you definitely can't open a channel so it will
be stuck until the CLN has sent the funding_signed.  And after two weeks,
since the CLN has not seen that funding transaction being broadcasted or
confirmed, it will effectively forget that channel.  But before that also, if
you reconnect, since that logic is in the channeld, CLN doesn't have to forget
the channel because it has already sent the commitment signature for it.  So,
it will try to remember that channel again.  So, it will start the channeld
again and that same assertion will fire.

So, this vulnerability is effectively free.  But the thing is, the fix which
CLN added was for only the live channel.  So, CLN stores both the live channel
and closed channel also.  So, this issue was only the case when the attacker
is restarting with the live channel, so reusing the outpoint of a live
channel.  But in case the attacker reused the outpoint of some closed channel,
then the fix which CLN added could be bypassed.  So, the second variant was
that the attacker do the same channel negotiation again, but this time, in
second negotiation, instead of using some fake funding outpoint, it will reuse
the outpoint of some already closed channel, which CLN knows about.  And what
CLN does is tries to store all the channels which are closed in a
closed-channel map, which is a no-duplicate hash table.  And when the attacker
tries to close the second channel too, CLN will put that same channel_id in
that closed channel map and it will again crash the CLN node.  So, this was
the second variant.

So, the second variant has also two cases by which it could be exploited.  The
first case is for the second channel.  Once the attacker gets the
funding_signed from the CLN, it can simply send the error message to CLN, and
CLN will think that there is something bad with this channel.  So, it will
just mark this channel as closed and it will put that channel in the map and
it will crash.  But this is the normal variant where if CLN restarts, the
attacker again has to reconnect and again has to trigger the same attack.  But
the more severe variant is where instead of sending the error for the second
negotiation attack, what the attacker could do is it can just simply broadcast
the commitment transaction of the first channel actually.  So, when CLN sees
that this funding transaction is already spent because that commitment
transaction is broadcasted, it will mark that channel as onchaind in their
database.  And again, this onchaind of CLN will resolve that channel and put
that into the closed map, and again it fires the assertion.  But now, in this
case, since the state of the channel in the database is stored as onchain, so
now the attacker doesn't have to reconnect.  So, when CLN will restart again,
the onchaind will see that the database state of this channel is onchain, so
it will try to resolve that.  And when it tries to move that into closed, it
will fire the assertion again.  So, it will crash loop it without having the
attacker to restart.

So, this was fixed in 26.06.8 and this does require an attacker to have a real
funding outpoint, because the first channel has to be a real UTXO which has to
be spent later on.  So, the only attack cost for the attacker in this case
would be the onchain fees.

**Mark Erhardt**: Okay, so basically, CLN had a couple of issues that were due
to the channel_id being only derived from a UTXO and it basically being free
for an attacker to claim to use an existing or already-spent UTXO twice, or
even make one up.  And this could even lead to a crash loop, where CLN would
automatically crash each time when it restarted, due to this conflict.  Do you
know how this was fixed?

**Nishant Bansal**: Yeah, so the first variant, I already told.  The first
variant was fixed by rejecting any funding outpoint which CLN is aware is
already being reused.  But this first fix was only done for live channels.
And at that time, I wasn't aware that CLN has a separate thing where they are
storing the closed channel in the separate map.  So, I wasn't aware about the
complete fix.  But later on, when I was writing the actual report of this, I
knew there was one case which was missed.  So, I asked LLM agents to give me
the commit where the actual fix was included so that I can put a complete
report for the user to be aware of.  But in that commit there, CLN has put a
message that this could crash loop.  So, I asked the LLM agent to tell me how
this could crash loop, and it told me.  So, that time, I got aware, okay, so
there is a closed-channel map and if the attacker can reuse that, it will
crash loop.  So, the fix was a carry-forward of the fix which was done for the
reconnect variant, that instead of only checking the live channel, check the
closed channel as well.  So, that is just a normal fix of rejecting any output
which CLN is already aware of.

**Mike Schmidt**: And am I right to understand in the order of operations here
that when you discovered the first one and the fix went in, I think it was
Eugene said that something looked funny about the fix, or something like that,
and so he dug into it on the closed channel; do I have that right?

**Nishant Bansal**: Yeah, the thing is, when I tried the reconnect issue, the
thing is since the channel_id is made of the XOR of the funding txid and
output index, but the fix which CLN added in their reconnect variant was to
only reject a reuse of the funding outpoint.  But the XOR can be done in such
a way that even if the outpoint is different, the XOR could be same.  So,
Eugene pointed out that this isn't the complete fix.  So, instead of checking
only the outpoint, we should check the complete channel_id.  So, he pointed
out that maybe he'd dig into that, and he found that there is a bug by which
even if we reuse the funding outpoint of the closed channel, we can crash the
CLN.

**Mike Schmidt**: I'm going over some of the timeline here as well.  Is it
right that there was actually a public disclosure related to this, around it
being just a spec violation, and that there was actually no security impact?

**Nishant Bansal**: Yeah, exactly.  So, when I found this issue, I searched
all these database states and stuff, because since this channel_id could also
be keyed by the database, I thought maybe a malicious peer could try to
corrupt the database.  I did all this stuff, I did some experiment, but that
time I wasn't able to find any case.  And since the second channel, even if
the outpoint is not real because the attacker is reusing that, the second
channel would effectively be forgot after two weeks because its funding
transaction hasn't been confirmed.  So, I opened a public issue.  But later
on, I was running the attack program and I messed something up, because
attacking program restarted.  But when it restarted, I saw that CLN crashed.
So, that time I was able to find that, okay, there is some issue in the
reconnect variant, so I reported that.  And that is how I reached to this
vulnerability.

**Mike Schmidt**: Okay.  When you mentioned attacking program, is that smite,
or is that something different?

**Nishant Bansal**: So, yeah, it was with smite.  So, with smite, I wrote the
normal basic flow with smite by which smite actually triggered that issue.
But during that time, smite didn't have any ways to actually reconnect.  But
since I just messed up the Noise connection that time, so my Noise connection
failed.  And when I restarted CLN, it just crashed, because the two channeld
daemons already existed that time, so restarting CLN just fails.  When I tried
that, I found that.

**Mike Schmidt**: What else do you think we or our audience should know about
this?

**Nishant Bansal**: Yeah, so both issues were fixed in .8 release, but CLN has
some more severe fixes done in .9 and .10.  So, I would say upgrade to the
latest CLN release or maybe any other Lightning implementation release you are
using.

**Mike Schmidt**: Murch, Gustavo, any follow-up questions?  All right.
Nishant, we appreciate your time.  This is your third disclosure with us.  We
did the LND gossip one in #411, and CLN's channel announcement bug in #429.
So, appreciate your time.  Keep hunting.  Hopefully, you don't find anything
else, but I have a feeling you might.  Thanks for your time and work on this,
Nishant.

**Nishant Bansal**: Thanks everyone.

_Disclosure of a medium-severity vulnerability in Bitcoin Core_

**Mike Schmidt**: Next news item, "Disclosure of a medium-severity
vulnerability in Bitcoin Core".  This is back up to the first news item for
those following along.  This is Greg Sanders posting a Bitcoin Core security
advisory to the mailing list.  Maybe in a nutshell, a peer could temporarily
stop your node from processing blocks and transactions.  The affected versions
here are each of the 29.x releases, 30.x releases before 30.5, and 31.x before
31.3.  32.1 already had the fix.  And maybe we can jump into what exactly
happened here.  Oh, maybe another note.  This is also one of these sort of
easy-to-find, fast-lane fixes we talked about with Antoine a few weeks ago,
and this is around orphan transactions.  So, your node will sometimes receive
a transaction before it's seen that transaction's parents; that's what we call
an orphan.  And then, the node holds on to that orphan transaction and then
asks peers, "Hey, do you have the parents?"  And since 29.0, each time a peer
announced an orphan that the node already had, the node would actually walk
through each one of that orphan's parents and check it against its mempool and
its filters of recently seen transactions.

But the issue here is that one inv message, and that's the announcement
message, you can actually have 50,000 entries in it, and Bitcoin Core didn't
skip any duplicates.  So, an attacker could have sent or could send one orphan
with thousands of missing parents, and then that inv message can keep
repeating that 50,000 over and over.  And the estimates from the disclosure
say that depending on the node setup or configuration and operating system and
capabilities and hardware, that could stall that node for over a dozen
seconds.  So, obviously when it's stalled, it can't do other things, like
process other blocks, etc.  And then, the fix is a small one.  Just handle
each announced transaction once per inv message and don't allow that climbing
of that 50,000 max again.  So, Murch, I'll pause there.

**Mark Erhardt**: Well, you've already said most of the things.  But yeah,
just maybe a small clarification.  When a node offers an inv message and,
well, when a node announces a transaction to us that is an orphan, we assume
that they must have the parents, because otherwise they wouldn't announce the
orphan transaction to us.  So, we'll just ask that node for, in this case, the
thousands of parents.  And if they just repeat the same wtxid in the inv
message 50,000 times, we would do that 50,000 times for each of the thousands
of parents.  So, yeah.  That's where this long delay comes from.  And
basically, it's just they send us a pretty big inv message with all these
duplicates, and we keep asking them back about the same parents so often.  So,
that slows us down, but also it's pointless.

I wanted to also point out, this problem is present in the 29.x major release.
And 29.x is end of life, so it will not receive a fix.  It's fixed in 30, 31
and 32 in the latest versions of those, but it will not be fixed in 29.

**Mike Schmidt**: So, we mentioned that the effect that an attacker can get
here is that the attacker can stall the node, and the advisory describes it as
a temporary stall.  So, this isn't a crash, this isn't a loss-of-funds
vulnerability, it's a stall of the node.

**Mark Erhardt**: Also, it will not propagate.  So, this will only affect a
single peer that you do it to, because peers will not propagate any orphan
transactions unless they then later learn about all the parents and put it in
their mempool.  We will only propagate transactions that we have in our own
mempool that we know are topologically consistent.

**Mike Schmidt**: This was found by Project Loupe.  That's the Spiral
initiative that does LLM scannings across a bunch of different Bitcoin-related
projects.  Greg Sanders was the one that validated it and brought it to the
Bitcoin Core security team and got that fix in.  Also notable, stutxo
independently reported the same bug a little while later, around the time that
the fix got put in.  So, some acknowledgments to responsible disclosure folks,
that chain of responsible disclosure there, and we want to thank them for
that.  And again, I think I mentioned this briefly, but this is one of these
easily discoverable ones.  So, you can have a fairly generic prompt against an
LLM and it can find it.  So, it follows that quicker disclosure policy that we
talked about with Antoine back in #429.

**Mark Erhardt**: Maybe one comment on the timeline here.  So, this was
reported first in July.  It was fixed in the master branch in August, so about
almost four months ago now.  But while it was fixed in 32.1 with the release,
it was not fixed in the previous major branches.  And so, I think the timing
here was such that once it was fixed in all of the current, not end of life,
the currently maintained major branches, it was disclosed as an easily
discoverable issue.  So, I'm not on the security list, I don't know exactly
what the conversation here was, but presumably it was because we disclose
easily discoverable issues once they're fixed in all maintained versions, not
once they are fixed in a single maintained version.  Otherwise, it should have
been disclosed after 32.1 came out in October.  But that makes sense to me.  I
don't know exactly why these smaller maintenance releases follow three weeks
later.  I guess this is when we got to it.  Either way, I just wanted to point
it out.

**Mike Schmidt**: It could also be maybe the classification from not easily
discoverable to easily discoverable somehow changed in that time with new
tooling, or whatnot.

**Mark Erhardt**: I mean, the easily discoverable policy only came out with
the recent release, just around the release, so that would have been what,
five weeks ago.  So, presumably this is a follow-up to the policy change.

**Mike Schmidt**: I haven't seen any chatter from the BNOC folks, 0xB10c, and
some of the monitoring folks who would probably see this sort of weird
behavior if some attacker was trying to do this, at least against their
particular monitoring nodes.  So, unclear if this has been attempted in the
wild.

**Mark Erhardt**: Yeah, again, it can only be done against peers that you're
connected to and you have to target it specifically.  You have to create that
orphan transaction and then inv it specifically to one peer.  Your node
wouldn't inv an orphan that you don't actually have the parents for.  So, this
is custom software, but it is pretty easy to pull off.  You can just make up
UTXOs, create orphans that spend UTXOs that never existed, and almost all of
them, you just change a single input, it'll have a new txid, and then you can
just do it again.  So, this is very easy to do to slow down your node if
you're still running a vulnerable version, but it has to be targeted
specifically to your node.

_Discussion on refreshing BIP editors_

**Mike Schmidt**: Our last news item this week, "Discussion on refreshing BIP
editors".  No outside guests on this one because we have the author here,
Murch.  Murch, you posted to the mailing list, sort of revisited your proposal
from April to refresh the BIP editor team.  I'm not sure that we covered that
April post, so maybe you can provide some quick background for folks, and
maybe even earlier than that, where are you coming from here?

**Mark Erhardt**: Yeah, okay, so in April 2024, we added a few new BIP
editors, because the BIPs process had basically stalled out.  And these new
BIP editors have now been working on the repository for two-and-a-half years
as, well, 'new' is maybe the wrong word after two-and-a-half years!  So, I
guess that's not been super-publicly known, but we sort of had an agreement
that some of us are going to do the day-to-day work and some are going to be
more in an advisory role.  But we basically had two BIP editors that were
doing most of the work, like the day-to-day, the reading of the BIPs, the
writing comments, the updating BIPs to new statuses when that is warranted,
and reviewing all of the LLM fixes that are coming in lately, and so forth.
So, what I've been observing is that when one of those two BIP editors has
other priorities or cannot allocate as much time for some period, it's all on
a single set of shoulders, and that can feel like a lot of work.  So, I've
been thinking quite a bit about what the right count of BIP editors would be.

My preference would be to have three or maybe even four active editors that
look at the repository regularly and contribute to the daily work on the
repository, because then even if one falls off for some period because they're
taking a break or have other priorities for some time or just are too busy,
whatever, there are two left that can share the work, and it's not just all
hanging on a single person.  I had seen that occasionally, there were periods
when either one or both of us were very busy, that things just were sitting
for quite some time and more editors would help.  On the other side, I have
the concern that if there are too many editors, you sort of get a bystander
effect.  If there are some people that just do a lot less than others, then
people can get the feeling, "Why should I do more if others aren't?" and you
sort of get, maybe again, a very different distribution of activity among the
active BIP editors.

So, I came to the conclusion that probably three would be a good count, and
that's why I propose that we add one more BIP editor.  Now, we actually got
several people that stepped up and were interested in taking on the role for
some time.  There's been quite a few people responding and supporting some of
the candidates.  I was on vacation last week for Thanksgiving.  Hope you had a
happy Thanksgiving if you celebrate.  And I'll be getting back in that
discussion, but I'm pretty excited that more people are interested in
contributing.  And to be honest, after two-and-a-half years, we had a pretty
good run, but I don't need to do this for eight years like some other people.
So, maybe if these new BIP editors ramp up and want to take a stronger role,
at some point I can focus on other things too, because as I've been writing,
it's been about 30% of my work time and that's a huge chunk of my focus.

**Mike Schmidt**: Maybe to address potential common misconceptions.  BIP
editors, they are the gatekeepers of the Bitcoin protocol.  They control what
goes into all the Bitcoin software and the future of protocol changes, right?
Or wait, what do BIP editors actually do?!

**Mark Erhardt**: I hope you add some sarcasm tags here!

**Mike Schmidt**: The transcript won't go well for me on that one!

**Mark Erhardt**: Yeah.  I think it's probably a good point to reiterate what
the BIPs repository is.  So, the BIPs repository is a central place where you
can publish some proposals, documents, things of interest to the broader
Bitcoin ecosystem.  And the point of having BIP editors is to, yes, gatekeep
in a sense, to filter a little bit so that only things that actually add value
and should generate some interest get published.  We don't want it to be
overrun by slop or irrelevant things, or things about topics that are not
pertinent to Bitcoin.  We have the idea that we want to make sure that the
things that get published there are relevant to the Bitcoin ecosystem.  On the
other hand, BIP editors are not trying to decide for the community what gets
published or adopted.  What gets adopted is an ecosystem-wide emergent
process.  As proposals mature and get comprehensive enough to be implemented,
once any Bitcoin implementations adopt it and start using it on mainnet, it
moves to deployed.  And if it gets broadly adopted by several projects, that
is what the ecosystem has adopted.

Now, of course, with soft fork or hard fork proposals, it is more clearly
distinguishable whether something has been adopted, because either it is part
of Bitcoin or it's not.  But for most of the other BIPs that are more
application based, it's just emergent and depends on what implementations,
like Bitcoin implementations, adopt.  Anyway, we're doing a best effort of
sort of walking that middle path between being somewhat selective and not
publishing everything that gets submitted as PRs, because we feel that once
things get published in the repository, they tend to get some attention and we
don't want to waste attention with things that are just not useful; but on the
other hand, we want to try to make everything available that we see has gotten
a bunch of effort and is a reasonable idea, technically sound and
comprehensively written up.

So, the BIPs repository is basically a service to the ecosystem, to have one
place to look for proposals that is trying to be as inclusive as possible, but
also selective enough that we're not wasting everyone's time.

**Mike Schmidt**: Some numbers that go into this from your April post, which I
think was two years in on the revamped editors: 4,100 comments, almost 600
PRs, with about 400 merged and 42 BIPs published.  I assume all of those are
six months-ish bigger numbers now.  And you also estimated, I think, at some
point in one of the threads, five to ten hours a week for a BIP editor.  Are
those numbers all roughly correct?  Any notable trends in the last six months?

**Mark Erhardt**: Well, I don't have the actual numbers right now how many
BIPs there were.  But in April, there were 180 BIPs in total and 40 of those
had been published in the last two years, right?  So, you can see that at
least the number of published BIPs was much higher in those two years compared
to the BIPs repository existing for, I think, fifteen years now, and there
being 180 published in total.  I think the pace has been pretty high in the
last half year too.  And then also, it's gotten easier for people to write
higher quality text.  LLMs have gotten much better.  So actually, stuff that
has been written up by LLMs is not completely obvious crap at first glance
anymore necessarily.  You actually have to read them and realize, "Oh, yeah, I
guess that actually can't work", or that can sometimes eat an hour or two to
find and just to pinpoint where exactly proposals and ideas don't make sense.

**Mike Schmidt**: But people can also have a good idea and use LLM to write a
BIP as well.

**Mark Erhardt**: Right.  We don't forbid use of LLMs, please don't interpret
me that way.  We take a similar approach as Bitcoin Core, where the people
that submit proposals are responsible for the entire content of the proposal.
What tools they use to produce them is up to them, but they should make sure
that it's high quality, makes sense, is an actual improvement, addresses an
issue that needs improvement, and so forth.

**Mike Schmidt**: Now, there are five BIP editors today.  Roasbeef said in the
thread, I think, he's stepping down, and you want three active editors.  So,
what happens with the seats that aren't active?

**Mark Erhardt**: Well, while we sometimes also have to put a little pressure
to vacate seats, I think generally the idea is if people don't misuse their
power, it's not that much of a problem.  But I would generally like to apply
the principle of least authority.  People get elevated authority or privileges
in order to perform a service.  So, when people don't actually exercise those
privileges at all, I think the general idea is that they should return those
privileges and return to normal user status.  So, my preference would be that
we only have the BIP editors that are actually contributing day-to-day.  We
can still have a chat with more people in it that advise the BIP editors, if
that were interesting to people, and though that group could even be bigger
than the current BIP editors.  But ultimately, I would prefer that we lowered
or refreshed the group to the people that actually do the work every week,
because then the expectations are clearer and we might have less of a
bystander effect.

**Mike Schmidt**: And maybe just to note the things that a BIP editor does,
99%, I'll just throw out that number, can be done by anybody.  So, if you're
listening and you think, "Oh, that'd be cool, but that's an Ivory Tower type
position", you can do it for one BIP, you can do it for many BIPs, you can
essentially have all of the sort of responsibilities without the title or the
obligation to have the pressure to do this.  So, folks can contribute.  I
think it's maybe something that people think, "Oh, those people do that and no
one else can do that".

**Mark Erhardt**: Right, yeah.  So, when someone writes a new email to the
mailing list proposing their idea for a BIP, you are free to respond to that.
Please make it constructive and useful.  But that is not only something BIP
editors can do.  Anyone can respond to new ideas for BIPs.  Similarly, for
PRs, if you have expertise for a BIP that is being proposed, we would love you
to review it and leave comments, improve it and even say that it's ready to
go, or whatever.  The only thing that only BIP editors can do is assign
numbers and merge PRs, obviously, but review especially is something that
anyone can contribute to, and we would appreciate more contributions to
review.

**Mike Schmidt**: Is there an idea of what the next steps are or is there a
deadline?  I see some people putting their hat in the ring and getting some
endorsements.  Is there a timeline, or is it just maybe a couple of people get
onboarded and then it maybe later others do?  Or how should people think about
what the next steps might be?  Obviously we'll cover them in Optech, but it
may be interesting for people to think looking forward.

**Mark Erhardt**: Yeah, so interestingly, nobody has ever specified a process,
how BIP editors get selected.  And so far, what we've been doing is just
having open conversations in public on the mailing list, where anyone that has
an email account can contribute to the conversation.  I assume that this will
go similarly as people put their hat in the ring.  Other people can say that
they support or maybe have doubts about candidates and just contribute to this
conversation.  I expect that at some point, someone will propose a next step
and people will either agree or disagree with that too.  But if there seems to
be some sort of strong consensus or doubts have been raised and addressed and
we seem to come to an agreement in this conversation, we'll probably add some
new BIP editors.  That would be at least my tentative, hopeful outcome.

**Mike Schmidt**: All right.  Anything else you want folks to know, Murch?

**Mark Erhardt**: Well, please let us know what you think about the candidates
so far, and if you agree with the idea or not.  Just participate in the
process if you're interested in participating.

_Why does a policy that is valid with rust-miniscript throw a compile error on the sipa site?_

**Mike Schmidt**: Murch, we appreciate your time.  But I know you have
important things to do, but you have to stay!  We're going to the monthly
Stack Exchange segment.  First question, "Why does a policy that is valid with
rust-miniscript throw a compile error on the sipa site?" the sipa site being
Pieter Wuille's interactive website where you can put in miniscript-y stuff.
And it was one of the early ways that people messed around with it.  And so,
where the person asking this question is coming from is that they wrote a
spending policy and it has three ways to spend.  There's a main key they can
spend, or a 2-of-3 set of backup keys they can spend, or a third way, anyone
who reveals the secret hash preimage can spend after 144 blocks, about a day.
And their Rust code was using rust-miniscript, which took that policy with no
issue.  And then, they put the same policy into Pieter's sipa miniscript site
and got a compile error.

Pieter himself actually responded with a couple of different issues.  One is
that that third branch could be satisfied by just revealing that preimage
after the 144 blocks, which was the intent, I believe, of the person
prototyping this.  And there would be no signature involved, and Pieter calls
that inherently malleable.  And he doesn't, I guess, accept that on the site.

**Mark Erhardt**: Not just inherently malleable, but also up for grabs.  As
soon as you publish that preimage, anyone can take those funds, which means
essentially if the miners are paying attention, you're turning this into a
donation.

**Mike Schmidt**: Yes, exactly.  So, technically valid, but probably not what
people want to be doing, probably not safe.

**Mark Erhardt**: Yeah, sorry for derailing a little bit.  But so, I would
heavily advise against a script like this, because 144 blocks is not that
long.  And if it is sufficient money, you could incentivize a cabal of miners
to just censor this transaction until it expires, and then they can take it
after 144 blocks if they're aware of this setup.

**Mike Schmidt**: So, that was one reason, but there was a separate issue, in
that sipa's site only accepts symbolic names for keys, not for hash preimages.
And so, that was the second, I guess, violation or thing that his site would
reject these things for.  Anything else we should note on this one, Murch?
No.

_How can I repair corrupted undo data (rev*.dat checksum mismatch) without a full reindex?_

Next question, "How can I repair corrupted undo data (rev*.dat checksum
mismatch) without a full reindex?"  And the person asking this question has
their node synced and validating new blocks.  Everything was going just fine,
but there are six old blocks in a row that can't be read, and getblockstats
fails with, "Can't read undo data from disk".  I think they have a block
explorer backend that just keeps trying forever.  And so, the usual advice is
full reindex, which might take days depending on your setup.  Murch says no.
Maybe a day, depending on your setup; I saved it!

**Mark Erhardt**: That was one of the parts of that question that confused me
a little bit.  Reindex should be pretty fast.  Often for computers, the
bottleneck is now downloading the blockchain.  But in this case, you have
already a full copy of the blockchain, you even have a -txindex already.  So,
a reindex is only blocked by your CPU speed and your disk read/write speed.
So, either this is an extremely slow CPU or this is maybe an external hard
drive.  I'd say maybe if you had a Raspberry Pi with an external hard drive, I
could see how it takes days.  But if it were a more powerful computer with an
internal hard drive, preferably an SSD, then this should take a few hours at
most.  So, the days here, that threw me a little bit.

**Mike Schmidt**: The solution, which is the person answering this was the
same person asking this, P22, actually wrote a script that rebuilt those
records.  Since with -txindex, each one of the spent outputs can be looked up
again, so if you're trying to rebuild groups of spent outputs, which is what
the undo files are, then you can actually reconstitute that.  But maybe
asterisk, this is obviously this person's script and this is not a recommended
way to do it, but you could.  Yeah, Murch?

**Mark Erhardt**: Yeah, maybe just to clarify what the issue here is.  So, you
need the undo data in order to restore UTXOs that were spent by a block when
you roll back the block.  And you don't readily have that available because in
an input, we only reference the previous transaction output's outpoint, so the
txid plus vout number, but we don't actually have the script and the amount.
They only live in the previous transaction, and that might be in the last
block or thousands of blocks ago, and you don't necessarily know the height
either.  So, you wouldn't just be able to get that block either.  You'd
literally have to scan the whole blockchain to find where that transaction
created the UTXO, unless you have a -txindex.  With a -txindex, you know
exactly where each transaction appears and that makes it so much faster.  So,
what the script does is it looks up all of the previous outpoints that were
spent in a block by looking at the block data, just the transaction inputs of
that block.  And then, it can look up all the transactions from the -txindex,
get the amounts and output scripts of the spent UTXOs and thereby reconstitute
the undo data for that block.

So, the user said that they found that some of their undo data had been nulled
out and that it happened due to their node crashing, or something, and thereby
something getting overwritten with zeros, and their script fixed it.  So,
that's a cool way of doing this more quickly if you have a similar situation.
But for the most part, I think, if you're not in a situation where you have an
HDD or external hard drive or rather small CPU, just doing a reindex should
work fine for you.

_Why does no Bitcoin opcode push data about the spending transaction onto the stack?_

**Mike Schmidt**: Last question from Stack Exchange, "Why does no Bitcoin
opcode push data about the spending transaction onto the stack?"  The person
asking this was reading the Bitcoin Core code, and noticed that each opcode
that looks at the spending transaction only ever gets back a yes or a no.  So,
this is things like signature check, CLTV (CHECKLOCKTIMEVERIFY), CSV
(CHECKSEQUENCEVERIFY).  The node checks it against the spending transaction
and answers, but nothing about the transaction itself actually gets on the
stack.  So, they asked, "Was this a design principle, or is that just how the
code grew up?"  And they noticed the covenant proposals sort of split along
that line.  I think CTV only checks; TXHASH and TEMPLATEHASH push a value.
And so, that was the question.  And then, the answer from LearnBitcoin has to
do with how script could be upgraded, the different upgrade paths, which I
think we've talked about a bit here.  But a soft fork that uses an OP_NOP
opcode can only make scripts fail.  And so, that's why the proposed OP_CTV,
for example, only verifies.  Yeah, Murch, I see you itching.

**Mark Erhardt**: Yeah, I see that this answer was just added last week, but I
actually feel that the crux is a little different.  So, an OP_NOP opcode means
no operation.  No operation means just remove the opcode from the stack and
don't do anything else.  So, when you give this OP_NOP a new consensus
meaning, the stack manipulation cannot change.  If you start adding things to
the stack, a node that is not upgraded and gets to the OP_NOP will just remove
that OP_NOP and then continue with the rest of the script.  And an upgraded
node that gets a value back at this point will have a different stack and use
the remaining script on a different stack.  So, they'll get a different
consensus outcome, or they can get a different result in the evaluation of
that transaction, and we can get a consensus split.  So, this is basically
what was fixed with the upgrade hooks in tapscript, where we get the, what are
they called?  The OP_SUCCESS opcodes.  And once an OP_SUCCESS gets hit by an
old node, it always succeeds.

So, now a restriction on that behavior can do anything, because any
restriction to everything succeeds whenever this opcode is present at all, is
allowed behavior.  On an OP_NOP, to have a restriction of the behavior, the
easiest way to get there is, okay, sometimes this will fail now instead of
just ignoring it.  That's a clean restriction on the evaluation of the script.
So, the easiest way of using OP_NOPs is to just have a semantic in it that can
sometimes now make the script fail, where it previously just ignored the
opcode.  I think that's the main crux.  OP_NOPs are just much more restricted
and less powerful than OP_SUCCESS, because they cannot change what is on the
stack after evaluating between an updated node and a non-updated node.

**Mike Schmidt**: Thank you, Murch.  That wraps up the Stack Exchange segment
for this week/month.  And we can move to Releases and release candidates.  And
Gustavo, I guess you got kind of an easy one with the releases this week.

_Bitcoin Core 31.3 and 30.5_

**Gustavo Flores Echaiz**: Yes, a very short one this week.  Thank you guys
for starting the newsletter.  So, this week, we got Bitcoin Core version 31.3
and 30.5.  As discussed earlier in the News section, both of these releases
fix DoS vulnerabilities, so users are recommended to upgrade to these new
maintenance releases.

_Bitcoin Core #36387_

We jump in into the Notable code and documentation changes section.  First, we
have one item from the Bitcoin Core repo, #36387.  So, this is about an RPC
called encryptwallet, which allows you to encrypt an existing unencrypted
wallet.  This one gets deprecated with this PR.  This can still be used if
someone starts Bitcoin Core with the flag -deprecatedrpc=encryptwallet.  And
the reasons or the rationale described in the PR discussion are that first,
encrypting an existing wallet never guarantees the removal of unencrypted
private key material from disk.  Specifically, it's described as, "No efforts
are made to ensure that remnants of unencrypted key material are not left on
the user's disk".  And the second reason is the fact that when you encrypt a
wallet, it generates a new seed.  So, earlier backups may not be able to
recover funds sent to new addresses.  Yes, Murch?

**Mark Erhardt**: Earlier backups will generally not be able to recreate the
updated wallet.  So, every time you encrypt a wallet, you generate a complete
new seed for the encrypted wallet, because anything that would be based on the
unencrypted wallet would probably be considered public information if you have
access to the disk, because someone might have made a backup of the wallet on
the same disk, or there could be multiple copies in other ways.  Either way,
the unencrypted wallet, if you're assuming that someone would ever get access
to this disk, must be considered compromised.  So, a completely new seed is
generated for the encrypted portion of the wallet.  So, you still have to keep
the old, unencrypted wallet.  You store that in the encrypted wallet as seed
material.  So, if someone sends to old addresses, you still receive those
funds.  You can still spend from UTXOs from the old wallet.  But really, the
encrypted new seed that you use for new received addresses is completely
fresh.  And if you did an encryptwallet call again, you would get a separate
new seed, a second one that is completely independent.

So, you actually have to make a new backup when you do encryptwallet, and I
don't think that was as clear as we wanted it to be.  So, we're deprecating it
and instead recommending that you create a complete new wallet.  You keep the
unencrypted wallet around, you should always keep backups of prior wallets,
but we recommend that you instead actually make a new wallet so that it's very
clear to you that you need to make a new backup of the new wallet.  But
functionally, you're doing exactly the same thing.  You're creating a new seed
that is the basis for all the new descriptors and where you will be receiving
your future funds to, but it's maybe a little clearer now.

**Mike Schmidt**: And also, to be clear, existing encrypted wallets are still
supported, right?  So, this is just that transition.

**Mark Erhardt**: Yeah.  So, unencrypted wallets were only created, I think,
by default from Bitcoin Core versions before 2013, I want to say.  So,
hopefully there are not too many unencrypted wallets that still need to be
encrypted.  And really, if you have an unencrypted wallet floating around from
2013, probably you want to make a new wallet, make some backups of that, and
update your process and send all your funds to a wallet that was born
encrypted, rather than a wallet that was born unencrypted on your disk,
especially with all the, well, every day is zero-day now, so having stuff
encrypted on your disk just seems very reasonable at this point.

_BIPs #2301_

**Gustavo Flores Echaiz**: Thank you, Murch, for that extra context.  The next
item comes from the BIPs repository, PR #2301.  This one merges the draft of
BIP333, which is a protocol that allows peers using the v2 P2P transport
protocol to choose their own one-byte message type IDs for outgoing messages.
So, instead of consuming 12 bytes for a full name of a message, you could
assign one-byte ID to that specific message so you don't have to always send
the 12 bytes.  So, you can always save space when communicating with this new
message.  Also important to specify that BIP324 currently assigns one-byte IDs
through a fixed table for specific messages.  But if you were to propose a new
message, then that one is not necessarily covered from that fixed table, which
is the use case of this new protocol.

**Mark Erhardt**: Basically, this allows nodes to communicate an alias on a
single P2P connection.  And if they continuously use a message over and over
again, they can now save 11 bytes every time they use that P2P message, only
ad hoc on that P2P connection.  And that way, it doesn't need a relay network
protocol update in order to have everybody agree on a new fixed table alias,
but peers can just create them ad hoc on their connections.  So, if there were
any features that are only used by a subset of nodes, those nodes could just
talk to each other and say, "Hey, by the way, let's use this one-byte alias
for this message that we keep using all the time".  And just for the lifetime
of that connection, they save 11 bytes for these messages every time.

_Core Lightning #9718_

**Gustavo Flores Echaiz**: Great.  Next item.  Now we're jumping into the
Lightning repo.  So, Core Lightning #9718, this is a specific bug where CLN
was calling Bitcoin Core, the RPC call gettxout, which basically what it does
is that it checks whether a specific transaction output is currently unspent.
So here, the issue was that if the call, let's say that Bitcoin Core was
unreachable or still starting up, if the call would fail, CLN could
misinterpret this as an output being spent or absent, right?  So, if there was
no response, CLN could interpret it as if the response had been an empty valid
response.  And this specifically happens when a user of CLN is opening a
channel using the externally funded channel opening flow and that user wants
to cancel that process.  So, the user initiates the fundchannel_cancel RPC
call, but that call will first check if the output exists, because if the
funding transaction has already been broadcast, you shouldn't be canceling the
fundchannel initiation.  However, in this specific case, if Bitcoin Core isn't
reachable, then CLN interprets the failed RPC call response as if the output
didn't exist, and it would stop tracking this channel.  However, the funding
channel could have been broadcasted and you could have been in a situation
where you're no longer tracking a channel that actually has opened.

So, now the plugin retries when there's a temporary connection or on startup
failures, and reports unsuccessful calls as errors, not exactly as if they
were valid empty responses.

_LDK #5663_

The next item comes from the LDK repo; we have two items from that.  The first
one is #5663.  So, this is a specific case where there's a race condition
between different multiple steps.  And what's the risk here?  The risk is for
you to pay an outgoing HTLC (Hash Time Locked Contract) and lose the incoming
payment.  This is a case we've covered so many times over the past few weeks,
and it's sort of the main case of how a Lightning node can lose funds in this
new wave of exploits.  So, this requires first for an incoming channel peer to
force close a channel, and also for an update that is supposed to record an
HTLC when you're trying to save or record an HTLC in memory, excuse me, you do
record it in memory, but when you're trying to save it in disk, that's when an
error happens, because you're trying to save the HTLC of a channel that is
being force closed.

So, there's two specific calls that happen.  The first one is for tracking the
channel that is getting closed and persisting to disk the preimage.  However,
because there's an error because the channel is already getting force closed,
you stop tracking the persistence to disk of the preimage.  So, if the channel
force closes first and your node crashes, the second write is not tracked, so
the preimage on restart doesn't get saved.  And the specific issue here is
that LDK had actually already broadcasted a claim transaction for the incoming
HTLC.  However, if let's say it underpaid in fees, that transaction wouldn't
get confirmed.  Usually, LDK would simply fee bump that transaction before the
expiry so that the other peer cannot claim the HTLC.  However, in this case,
because it was never able to save the preimage to disk, it cannot fee bump the
transaction, which means that the claim transaction could fail to confirm
before its expiry, which allows the peer to claim the HTLC.  Yes, Murch?

**Mark Erhardt**: Sorry, let me try to talk that one back to you.  It sounds
to me like there was a race condition between storing an HTLC preimage and
closing a channel.  And if the channel closure happened at exactly the right
time and an HTLC preimage write failed to write to disk, you could lose funds
because the channel closure would allow you to forget about your channel, but
you hadn't actually saved the preimage yet; and thereby, you would forget
about the HTLC and not claim the funds.

**Gustavo Flores Echaiz**: Well, actually in this, you almost got it exactly
right.  But in this case, LDK had already broadcasted a claim transaction for
the incoming HTLC.  But the transaction failed to confirm before expiry,
probably because it underpaid in fees.  But LDK could not intervene and fee
bump because it had not saved the preimage.

**Mark Erhardt**: Okay, so it tries to take the HTLC.  The HTLC transaction
must time out, and then at the wrong time it failed to write and the channel
would get closed.  It tries to claim the funds, but it didn't write the
preimage out, so it can't reclaim the funds a second time.  And then, I guess
the counterparty can take the funds because the HTLC claim timed out.

**Gustavo Flores Echaiz**: Exactly, that's exactly right.  Yeah, many steps
required for it to happen.

**Mark Erhardt**: Does anyone else notice that we are talking a lot about
Lightning bugs lately?

**Gustavo Flores Echaiz**: Yeah, of course.

**Mark Erhardt**: I can't wait to get back to when all the bugs are fixed and
we can write about features again!

_LDK #5678_

**Gustavo Flores Echaiz**: Yeah, tell me about it!  Next item also from the
LDK repo #5678.  So, this is an issue that was pre-existent in LDK, where LDK
would only select an urgent target feerate if the commitment transaction
contained pending HTLCs, which meant that for a penalty transaction, it would
not target an urgent feerate.  So, under sustained fee pressure, the penalty
transaction could remain unconfirmed, despite fee bumps, until the peer's
timelock expired, which would enable the peer to spend the revoked funds,
right?  So, LDK here is trying to reply to a revoked transaction that a peer
broadcasts, but it doesn't use an urgent feerate, so it allows the peer's
timelock to expire.

**Mark Erhardt**: So, concretely, this could happen, for example, if there
were two channel states that both did not have any HTLCs.  So, an HTLC had
been sent, so a payment was made and it went through completely and the
channel was updated.  So, the counterparty is trying to close with an old
state that was completely settled, and you're trying to actually broadcast the
newest state that was also completely settled.  And there were no HTLCs
attached and it would just use a low feerate.  That's kind of mean!

**Gustavo Flores Echaiz**: That's exactly right.  So, the fix is now for LDK
to use the urgent fee target whenever it broadcasts a penalty transaction.

**Mark Erhardt**: It's kind of funny how often we talk about penalty
transactions and how they are the mechanism that incentivizes proper behavior
on the LN.  This disincentivizes stealing and cheating and so forth, yet we
only see penalty transactions whenever people are testing something.  Has
anyone ever identified situations in which people actually were trying to
cheat at Lightning, ever?

**Gustavo Flores Echaiz**: That's a great question.

**Mike Schmidt**: And I think the next item is also another penalty.

_LND #11607_

**Gustavo Flores Echaiz**: Yeah, the next item comes from another repo, LND.
It's PR number #11607.  So here, the issue was about weight estimation of a
penalty transaction that spent HTLC outputs.  So, contrary to the previous
one, in this case there are HTLC outputs being spent in that penalty
transaction.  The issue was that it was underestimating the weight of the
transaction, because it was correctly building the penalty witness, but it was
estimating its size as if it was spending an HTLC from its own commitment
transaction.  However, it was actually spending an output from the peer's
commitment transaction, which made the HTLC script larger.  So, the weight
could be underestimated, right?  And if you were specifically targeting
minimum relay feerates, this could produce insufficient fees and mempool
rejection.  Now, the fix is simple.  LND simply matches the weight estimation
to the actual script being spent.

_LND #11247_

The next item LND #11247.  So, this is another bug in Lightning specifically
about historical chain scans that could miss confirmations or spends.  So, for
example, if a transaction that closes a channel gets confirmed in block
890,000, for example, the first scan, for example, starts at 900,000.  So, it
obviously misses the transaction in the blockchain, right?  But however, a
second scan starts at an earlier height that the transaction gets confirmed
at, so it's supposed to find the transaction.  However, the bug here is that
LND uses a cache system for its chain scans.  So, the second scan actually
doesn't include the blocks that were missing, simply because of the cache
system, right?  So, now in this case, it would simply skip and miss the
transaction that it's looking for, and it would sort of leave the channel in
an unmonitored state, because it never spotted that the channel closed.

The fix is for this cache to not apply to the starting height, so that you can
actually start from an earlier height in a second run.  And if a user upgrades
to a new version of LND that includes this fix, they would still need to start
LND once with a specific option flag called
\--height-hint-cache-query-disable, which disables the caches so that it can
find the transactions that a previous scan missed.

**Mark Erhardt**: So, if you are missing any transactions, you should
definitely restart your LND with the new flag here, but maybe you should do it
once just in case.  It doesn't seem to hurt, except for maybe some bandwidth
and CPU.

_LND #11268_

**Gustavo Flores Echaiz**: Totally.  The next item, so this is from the LND
repo again, #11268.  So, this is a situation where an unnecessary force close
happens if your node disconnects at the wrong time.  So, this has to be a
fresh channel.  And your node, which is the initiator node, sends a fee update
to the peer.  The peer acknowledges the fee update and sends the
revoke_and_ack message, which revokes the previous state.  But before the peer
can actually send his signature for the new commitment transaction with the
new feerate, your LND node disconnects and reconnects.  The problem there is
that your node never wrote that the fee got updated.  It simply sent the
message and acknowledged and received the acknowledgement, but it never
persisted the fact that the fee update happened, which meant that on restart,
your peer would send you his commitment signature that applies the fee update,
but your node would simply not remember that fee update and would force close
the channel.  So, now the fix is to remove an early return in the database
update that skipped saving the acknowledged local updates.

**Mark Erhardt**: I don't know if this is fair, but it just came to mind for a
couple of these items already.  But it seems that a few of these are
optimizations that introduce bugs.  So, the old adage holds, premature
optimization is the root of all evil.  Most of the time, doing the dumb,
simple thing only costs you a little more bandwidth or CPU and is much easier
to correctly do.  And then once you do that and add tests and so forth, well,
I haven't worked on Lightning, I can't really speak to these in detail, but
this is just general software development process.  Most of the time, simple,
first always make sure that something is working correctly before you try to
optimize it.  And make sure that you build a strong test corpus for the thing
that is working correctly before you try to optimize it.  And then, when you
optimize it, it should pass all those tests, right?  So, yeah, optimizing too
early can very easily introduce bugs.

_Rust Bitcoin #7160_

**Gustavo Flores Echaiz**: Well, you're totally right.  Particularly the cache
bug is a great example of that, right?  The next item is Rust Bitcoin #7160.
This adds testnet5 support to Rust Bitcoin.  It does include the right values
in the genesis block and parameters that were covered in Newsletter #432, that
replaced the placeholder parameters in BIP95.  So, Rust Bitcoin now does the
correct implementation of testnet5.  Yes, Murch?

**Mark Erhardt**: Yeah, it's kind of fun.  Testnet5 has been popping up in
news quite a bit in the last couple of weeks.  So, we've seen P2Poolv2 test a
lot on testnet5.  There was some mention that rbitcoin, Brandon Black's
project, has already support for testnet5 and a bunch of people were mining on
testnet5 using rbitcoin.  So, it sounds like the testnet5 launch, that seemed
to come out of nowhere, actually has put down a foot quite well already.

_BTCPay Server #7846_

**Gustavo Flores Echaiz**: Right, great.  So, the next two items come from the
BTCPay Server repo, the first one #7846.  So, this adds support for connecting
to CLN version 24.11 and later through a new connection system called clnrest,
that uses runes, which are specific credentials that restrict permitted
commands.  So, previously, when you're connecting a CLN node with a BTCPay
Server instance, it would give full permissions to the BTCPay Server.
However, this new credential system allows it to simply restrict the
permissions to, for example, create and monitor invoices without permission to
send payments.  However, existent direct connections to the RPC interface
remain supported.  There's also another breaking change in this PR, which is
that some options that were used for self-signed certificates are now ignored.
So, if you are using a Lightning node, usually it will have some self-signed
certificates.  And now, if you want to integrate it or connect it to BTCPay
Server, you have to configure the trust in those self-signed certificates
directly in the environment running BTCPay Server.  This is no longer
configurable via the BTCPay Server user interface.

**Mark Erhardt**: I have a meta comment here.  So, what are runes in the
context of credentials?  So, I know macaroons were sort of fancy cookies that
I first heard about in the context of LND.  So, cookies are just client-side
identifiers for server-client interactions, I guess.  And macaroons are fancy
cookies.  So, I know that's where macaroons come from.  Is runes now sort of
taking the latter part of macaroons and using that for a new type of
credential system that I've never heard of before?

**Gustavo Flores Echaiz**: Right, it's the equivalent of macaroons, but for
CLN basically.

**Mark Erhardt**: I see, okay.

_BTCPay Server #7850 and #7851_

**Gustavo Flores Echaiz**: Yeah.  And the next and final item combines two
PRs, #7850 and #7851.  This is about fixing incorrect Lightning payout states.
So, the first one applies specifically to a system called LNDhub adapter.  So,
I believe LNbits, for example, uses this.  And the issue here was that
previously, if you had a correct HTTP 200 response, but with some payment
errors, BTCPay Server would actually consider it as if the payment had
succeeded, and the payment errors were simply discarded.  This was obviously a
mistake because there was no guarantee that the payment had succeeded.  So,
now what the PR fixes is that if an error is known, it will simply map it to,
let's say, if the error was known, such as for example when the call sent
nothing, well it's simply reported as a failure.  But if there's an ambiguous
outcome, it remains unknown.  However, BTCPay Server will re-scan and try to
obtain the final state of the payment.  So, even if at first it's unknown, it
could later get updated to success or fail.  The main difference here is that
if there's a payment error, they don't just get discarded as they would
previously.

In the second case, it marks a payout complete when a payment lookup confirms
success after the send operation returned an error, and it preserves the
payment proof.  What does this mean?  It means that previously, if the first
operation returned an error, BTCPay Server might have not made further payment
lookups.  So, now it makes further payment lookups and it can update the
status to complete, even if previously it had been set as failed.  And that's
the final item and completes the newsletter.  Thank you.

**Mike Schmidt**: Thanks, Gustavo.  Thanks, Murch, for co-hosting as well.
And we want to thank Nishant for joining us and for you all for listening.
And we will hear you next week.  Cheers.

{% include references.md %}
