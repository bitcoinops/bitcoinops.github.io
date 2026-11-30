---
title: 'Bitcoin Optech Newsletter #432 Recap Podcast'
permalink: /en/podcast/2026/11/24/
reference: /en/newsletters/2026/11/20/
name: 2026-11-24-recap
slug: 2026-11-24-recap
type: podcast
layout: podcast-episode
lang: en
---
Gustavo Flores Echaiz and Mike Schmidt are joined by jungly to discuss
[Newsletter #432]({{page.reference}}).

{% include functions/podcast-links.md %}

{% include functions/podcast-player.md url="https://d3ctxlq1ktw2nl.cloudfront.net/staging/2026-10-24/437538345-44100-2-b1c0848a4b48c.m4a" %}

{% include newsletter-references.md %}

## Transcription

**Mike Schmidt**: Welcome everyone to Bitcoin Optech Newsletter #432.  Today,
we're going to be talking about a few News items and we have our monthly
segment on Changes to services and client software as well.  Our News items
are: ways to think about how decentralized mining pools can pay miners from
the coinbase transaction; that should be interesting.  We have another
disclosure this week, unfortunately.  This one is a memory exhaustion DoS in
Eclair.  And then, we revisit some discussion we've had previously about
relaying stale tip information over the Bitcoin P2P network.  This week, we're
missing Murch, but Gustavo and I are joined by one guest today.  Jungly, you
want to introduce yourself?

**Jungly**: Hi, everyone, I'm Jungly, largely working on P2Pool.  Happy to be
here.

_Framework for decentralized mining pool payouts_

**Mike Schmidt**: Awesome.  We appreciate it.  I think there's a lot of buzz
on P2Pool, P2Poolv2, and so we want to get into some of that.  But let's
introduce the News item, in which we can tangentially jump into P2Poolv2,
"Framework for decentralized mining pool payouts".  Jungly, welcome back.
You're here this time as developer of P2Poolv2.  This is the reboot of P2Pool.
Maybe a quick background in my own words, but I want to hear your take on it.
P2Poolv2 is a decentralized mining pool.  There is no operator holding the
money.  So, miners get paid straight out of the coinbase transaction.  And of
course, the catch here is that there's only room for a handful of payouts in
the coinbase transaction.  So, Developer 7d5x9, let's call him 7d, I guess,
posted sort of a framework or a way to think about this problem to Delving
Bitcoin, thinking about the problem.  The post calls it, "Decentralized
Coinbase Payouts (DCPPs)", and you were in the thread with some numbers from
P2Poolv2.  So maybe, Jungly, it makes sense to talk about P2Poolv2.  We
haven't touched on it too much on the show.  And like I said, I feel like it's
building some following and momentum online.  So, maybe talk about that.  And
then, work in however you see fit this challenge with the coinbase payouts.

**Jungly**: Yeah, thanks a lot, this is awesome.  So, P2Poolv2 is essentially
an effort to reboot P2Pool.  And the motivations were twofold, right?  One,
since P2Pool kind of stopped getting much hashrate, Bitcoin has moved along a
lot.  So, that was 2017 when some of the last blocks were found on P2Pool.
And so, we wanted to explore what is possible with the new state of
advancements in Bitcoin, like the L2s didn't exist, taproot didn't exist,
schnorr signature didn't exist; can we do something interesting here?  And the
second was Monero had a P2Pool and they were doing okay with that.  So, for
me, it was personally not a nice thing to see Monero had a P2Pool and Bitcoin
didn't, so we had to bring it back.  So, I ended up in chats with BlueMatt,
and basically the biggest problem was exactly what this framework is pointing
about.

There were two problems in the original P2Pool.  I think your audience would
probably know most of them.  But just to quickly recount one was that the
chain was slow, it was like 30-second block time, and there were loads of
orphan blocks, so what they call dead-on-arrival blocks, and they were not
paid for the work, and miners didn't like that.

**Mike Schmidt**: Jungly, maybe just quick you can clarify, what are you
talking about 30-second block times?

**Jungly**: Like, on the original P2Pool?

**Mike Schmidt**: Yeah, so maybe get into some of the mechanics just briefly
about what that even is, that there's a separate chain, you know?

**Jungly**: Yeah, okay.  Sorry, let me step back.  So, the original P2Pool was
essentially a blockchain where each of the blocks were the shares found by
miners, right?  So, today you send shares to a centralized pool which puts
them in their own proprietary closed database, which nobody else can audit,
etc.  What P2Pool did was put them on a blockchain so everybody had the
replica of the database, just like good old Bitcoin, and just that they were
weak blocks.  They were blocks exactly like Bitcoin blocks.  They were Bitcoin
blocks, but just with lower difficulty.  And the difficulty adjustment was
such that depending on the hashrate, more or less you got a block in, a share
in every 30 seconds.  So, the 30-second time limit meant that even though it
was fast enough at that time, it just meant that as more miners joined, there
was just not enough space to get their shares in.  There were only so many
slots in a one-day window where they could get their shares in so they could
earn a reward.  So, that was problematic.

There were some other fallouts from this design as well, that they were
hashrate estimation, but let's leave that aside.  The bigger problem, which
relates to this post, is that as the pool became popular, at peak it paid
around 550 miners from coinbase.  They couldn't accommodate more miners into
the coinbase, largely because you were eating into the block space.  But the
principal reason was there was some firmware shipped by some popular miner
ASICs manufacturers that would not allow such a large coinbase in.  So, at
some point, the number fell down to 16.  And in some other versions of the
firmware, it goes to 30.  So, there's not a clear answer there as well.  The
same miner, depending on the firmware, would have a different size of the
coinbase that they could accept.  And this kind of drove what we wanted to do
in P2Pool reboot, so P2Poolv2, as to how can we solve this problem.  So, this
is kind of very related to what we're talking about in DCPP, where we come up
with a number of solutions, and there are some still some of these issues that
we need to talk about, and this post is trying to give us some terminology,
some vocabulary to talk about the issues, right?  So, I can take a breather if
you want?

**Mike Schmidt**: Yeah, well, maybe let's get into it.  And so, specifically,
the post is exploring and assigning some terminology to some of the challenges
and potential solutions around decentralized payouts using the coinbase.  So,
maybe let's get into it.  I mean, if we can't fit these payouts in the
coinbase, is it still a restriction on the mining firmware side, or maybe we
can get into that a little bit?

**Jungly**: Yeah, definitely, still is a mining restriction.  In fact, if you
look at DATUM, they tried to do something, which is estimate what the coinbase
size might be for a miner, depending on the user agent they report.  So, if
they say, "Whatsminer this, or Bitaxe this", they go, "Okay, we've tested this
and we know this is the amount of coinbase they can take", and they send that
much coinbase, which is kind of cool, but it's still trying to go around the
limitation that exists.  So, one solution that we discussed for P2Pool that
kind of came through the grapevine, and largely BlueMatt basically told me
about this, which is that if the share chain has script and a UTXO-based
transaction system, which is what the original P2Pool did.  So, if we drop
that on top of P2Poolv2, could we build a system where these shares could be
traded for Bitcoin?  The idea would be that some large miners who fit into the
coinbase would buy the shares of the small, long-tail miners, and they would
pay them bitcoin at discount, whatever the market price is.  So, the long tail
gets paid out immediately, whereas these bigger miners/market-makers are
taking the risk of the blocks being found by the pool and therefore getting
paid out.  So, the market could price this kind of this risk versus the time
when they pay.  So, that was the idea.

The problem is even in this solution, specific to what we are focused on,
P2Pool, DCPP is kind of more generic.  But I'll start from here and then we
can go to the generic one.  The problem is that a large miner could come along
and essentially stockpile it into the 16 slots that exist in the coinbase,
which the post calls, "Rich list attack."  So, some rich miner would come
along, take all the slots on the coinbase, and not buy any shares in the long
tail.  So, the long tail is left without payout.  So, that is one problem, how
we solve that problem.  Then, the post goes on talking about what Braidpool
tries to do, then what we can do with coinpools, which is where I'm somewhat
weak, so I'll just raise my hands there.  But the attacks there are also
possible that suppose you have a tree that small miners want to get paid out
of, but someone could come along, not just rich list attack that they take all
the slots, but they could just start griefing the smaller miners.  So, they
could make sure that their signatures are required for rollout of a lot of
subtrees, and therefore stop the smaller miners from getting onchain payouts,
or just grief them.  So, that's what the post called PSG, it's called Payment
Settlement Griefing.

So, these are kind of the issues that this post is trying to talk about.  It's
got some interesting challenges.  In fact, as you say in your synopsis there,
that Steven Roose came along and also mentioned that maybe without covenants,
it's very hard to think of schemes that can truly solve these problems.  So,
it becomes a very strong motivator for getting some covenants out.  We have
some ideas we're brewing as to how we can get around the RLA, the Rich List
Attack, specifically P2Pool, but they're not matured enough to actually really
be talking about yet.  So, we just have to kind of make sure that they work,
satisfy ourselves before we talk about them.  Am I on track?

**Mike Schmidt**: Yeah, this is great.  I'm just following along in my notes
as well.  And yeah, you mentioned Steven Roose.  He basically says, "No scheme
worth exploring without covenants".  And then, with them, one coinbase output
could commit to an Ark tree paying every miner.  Yeah, so that's interesting,
maybe a feather in the cap of the covenants camp.  If there's energy in the
decentralized mining stuff space toward covenants, that would be obviously a
very strong use case, I think, for many bitcoiners.

**Jungly**: Just one more thing the post talks about.  So, we thought about
what can we do on the share chain side?  Could we add some opcodes?  Could we
add something that could help us solve the problem without changing Bitcoin?
We can change script on the share chain; what can we do then?  The problem
really is that, as the post talks about, the txid of the coinbase comes post
facto, after the block is found, right?  So, you can't do any presigned
transactions, which is a big problem.  So, if there were re-bindable
signatures, we could do something interesting there.  Just yet another thing
in terms of the feather in the cap of the covenant's cap, as you said it!

**Mike Schmidt**: You mentioned this earlier, but I think in the thread you
suggested letting each node size the coinbase to its own machines and support.
And then, I think 7d wanted a fixed constant number.  Did you guys land on
something there?

**Jungly**: We actually ran some simulations with the help of good old LLMs,
right?  It doesn't really help the small miners if we make it variable.  It
changes their variance only ever so slightly.  And what ends up happening is
one of the big miners could pretend to have different coinbase sizes, and then
it can start doing some games there too.  So, the simulations kind of become
very interesting.  But the advantage is not big enough for the small miners to
kind of warrant that complexity to go into the codebase, is my personal
conclusion.  It's still being discussed, to be honest, but this is what my
thinking is at the moment.  And I think the poster, 7d, also likes the idea of
a constant-size coinbase.  It's just, I think it's cleaner too.

**Mike Schmidt**: Yeah.  That's the gut reaction that I have, not diving deep
into the problem, of course.  You mentioned simulation.  There's also existing
data from back in the day that you mentioned, pre-2017 and before,
LearnBitcoin.com did that analysis on the P2Pool coinbases.  And I think that
informed some of what you articulated earlier, but anything more about what
was posted there on these 2,500 coinbases, like what we could intuit on real
data as well as the simulations?

**Jungly**: Yeah, I mean, I think the data that LearnBitcoin has there is
super-awesome, because nobody has that really; I don't have it.  What I
gleaned from scouting BitcoinTalk is at some point, and I think LearnBitcoin
talks about it in the forum too, that the largest payout was 550, right?  It
kind of gives us a ballpark, informed ballpark, that if you can get to 500,
1,000, 1,500 kind of scale limit, we might have a pool.  I think from our
perspective of P2Poolv2, we're always thinking what is the minimum hashrate
you need, which is easy to figure out, but what is the miner hashrate
distribution?  How many miners would there be to bring that much hashrate?
But those are different questions, it's not really related to this news item.

**Mike Schmidt**: Gustavo, do you have questions for Jungly?  I do want to
leave off with I think, like I mentioned, I think the audience is interested
about P2Poolv2.  Maybe you can give us this, like, what's the state?  Can a
miner point hashrate at it yet?  What do you need from people listening right
now?  And maybe also talk about, if you weren't already, maybe talk about
testnet5?

**Jungly**: Yeah, basically, so testnet5 has been the big news item that
brought some attention to P2Poolv2.  We've been kind of mining on testnet4
since April, but really in a network of like two, three nodes to kind of test
things out, and we had to reset chain a few times, etc.  But testnet5 was this
nice opportunity to show that you can just mine in a permissionless way,
right, run your node, join the network so you get coins more frequently, and
point a Bitaxe to it, and here you can do your development work, right?  You
don't have to go to a faucet, everybody has a Bitaxe now, just plug it in,
node running somewhere and you have coins.  So, that was the motivation for us
to kind of build it out for testnet5.  Plus, it was exciting.  I mean,
especially Steven was very excited and joined the effort to kind of make sure
that we went live as soon as testnet5 went live on Bitcoin.  So, that was a
lot of fun.

But right now, what we have is if you go to p2poolv2.org, it points you to,
you can join the testnet5 effort, either by just pointing your Bitaxe, or
whatever, miner to an existing public node.  Or ideally, we'd love it if you
can just run the node and we see where we can break.  Right now, we've reached
up to 12 nodes.  For me, it's bigger than one, I'm delighted!  So, there's two
metrics people watch, right?  Hashrate, but I'm interested in the other
metric, which is number of nodes.  So, a node with a Bitaxe is far more useful
to us than hashrate on a public node, because this is testnet5, we just want
to test how far things can go before they break.  And yeah, this is it.

**Mike Schmidt**: Maybe also as part of this call to action for listeners who
may want to experiment with this, can you articulate the benefits of a P2Pool
for the miner as compared to, let's say, an OCEAN, as compared to say a
Foundry?  Why might people be interested in P2Pool?  I think as bitcoiners who
aren't mining, I think everyone wants to decentralize the hashrate, right?
And there's obviously clear benefits to Bitcoin in doing that at the block
template level, but also at the payout level, etc.  But if I'm a miner, how do
I think about that trade-off?  Because then, a lot of people go to Foundry,
because essentially they're providing insurance, right?  And so, maybe
articulate the value proposition for a miner.

**Jungly**: Yeah.  So, there's a lot of talk about decentralizing the template
construction, which is very good, and I think it's important work that we've
done as a community to kind of go towards there.  The problem still remains
that the payouts are kind of custodial, right?  If you look at what OCEAN
does, they pay out the big miners from the coinbase, but because they have the
same coinbase limit, the other miners who want to be paid with Lightning or
onchain, their balance just sits in an OCEAN address, with OCEAN custody.  And
then, once their bookkeeping matches that, "Okay, you've reached a certain
limit", they release the payout.  And if they do that, then if somebody leans
on them to kind of stop certain miners who've built certain kinds of
transactions, they will have to follow the regulation of wherever they're
operating.  So, this is not what we ideally want in Bitcoin to happen.

We want, ideally in Bitcoin, that people run mining in a way that there is not
one centralized point that can be pressured to kind of guide the future of
Bitcoin.

**Mike Schmidt**: And maybe just to riff on that briefly, something like that
has somewhat happened in the last, whatever it's been, week or two, or I think
Luxor or somewhere in the Luxor stack, I thought it was, a hacker essentially
hijacked where the miners were putting their hashrate.  And it went to OCEAN,
and OCEAN did pay them out.  And then there was discussion about what could
they do after knowing this, etc.  So, of course, it's not just theoretical,
there's these examples as well.  Sorry, I interrupted you.

**Jungly**: No, it's absolutely right.  I mean, the point that the discussion
happened is interesting and that OCEAN had to come out and say, "Look, our
values are that we will pay it out".  But the reality is that they did have a
lever to make a little change there somewhere, right?  And that is not the
place where Bitcoin really wants to be.  So, that's why P2Pool is this idea
that you can't really stop us, as in, it's just a P2P network.  And if things
are working, if we can resist the attacks that we talk about in DCPP, come up
with the solution that works, then we can actually do something here, which
keeps Bitcoin permissionlessly mining.

**Mike Schmidt**: Awesome.  Good way to wrap it.  Jungly, thanks for your
time, thanks for joining us today.  You're welcome to hang on or if you have
other things to do, we understand.

**Jungly**: Thanks, Mike.

_Disclosure of a DoS vulnerability in Eclair_

**Mike Schmidt**: Disclosure of a DoS vulnerability in Eclair.  This is a
disclosure from a developer that goes by rorp, posting to Delving Bitcoin
about a bug that could let anyone connect to an Eclair, specifically 0.14.0
node, and crash it by running it out of memory.  There wasn't any need for a
channel.  And I think I did articulate it's only that 0.14.0, because it was
fixed in 14.1.  So, if you're on that 0.14.0, please upgrade.  Okay, so what
can the attacker do?  The attacker can crash a node.  There's no direct access
to the bitcoins on that node.  But of course, a Lightning node has to be
online to react to certain activity onchain.  And so, there's indirect loss of
funds implications here if your node is down, of course.  So, that's the
scope.  The actual background is that this is related to some of the splicing
functionality in Eclair.  So, during a splice, there can actually be multiple
candidate funding transactions, and neither party knows which is going to
confirm.  So, each commitment update gets signed once, and BOLT12 has this
extra start_batch message that tells the receiver that the next n commitment
messages are actually all part of one batch.  And in that BOLT12, it actually
does say that this batch size needs to be in a certain range, and the top of
the range is at most 20, and greater than 1.

Now, Eclair checked that upper bound, that 20, that the batch size wasn't more
than 20, but it didn't check that lower bound.  So, the attack here is that
someone could send a start_batch message to an Eclair node, that 0.14.0
version node, with a batch size of 0, which is below that greater-than-one
BOLT spec, and then just keep sending these messages.  And Eclair would only
stop when the account equalled the batch size.  And because it's 0 and you
start at 1, it would never match.  And so, it would continue to accept those
until the node runs out of memory.  So, kind of a crazy one, but it's fixed
and it appears it was only that version that was affected.  And it only
triggers with that 0.  So, a batch_size of 1 would complete that first message
and it would be fine.  And the fix was to check, obviously, that lower bound
too, not just that upper bound.  And so, that was in the BOLT spec.

We didn't get a full briefing on how the bug was found, if this was
LLM-assisted or if someone was doing fuzzing, or whatnot.  But the timeline
was that rorp posted it to the Eclair team, and then the... oh, so the bug was
shipped in May with 0.14.0, and by July 27, t-bast opened up the fix, which
was merged on July 28.  And then, the 29th, 0.14.1 shipped.  So, 0.14.0 was
the release that was open for about ten weeks before that 0.14.1 was fixed.
And then, we had the disclosure on November 8.  Gustavo, any comments on that
one?

**Gustavo Flores Echaiz**: Yes, well, I mean this is just one of the multiple
DoS and fund-theft attacks we've seen recently on multiple Lightning nodes,
which just reinforces the need to constantly be upgrading to the latest
security version.  And also, I wanted to point out that even though this is
only a DoS vulnerability, Lightning requires you to be online in order to
respond in time to penalty transactions, to expiry times of HTLCs (Hash Time
Locked Contracts).  So, even though it's just limited to a DoS attack from an
attacker point of view, it could also be exhausted to block you from claiming
HTLCs or react in time to a penalty transaction.  So, it can have devastating
consequences, once again reinforcing the need to upgrade with all these
security releases.

**Mike Schmidt**: And we didn't cover it in the same newsletter, just due to
the timing of these disclosures, but I think we had in Newsletter #427, that
0.14.1 release is that same release that fixed the two Eclair DoS bugs that we
covered then as well.  So, I guess there's at least three DoS bugs fixed in
that 0.14.1 version.  Okay.  I think we can wrap that item.

_Continued discussion of stale tip relay_

Last News item, "Continued discussion of stale tip relay".  We weren't able to
get a guest on for this one, so Gustavo and I will do our best to represent
the various sides of this discussion.  But the stale tip relay, this is
related to BIP332, and maybe a refresher on stale tips.  When you have two
miners that find a block at about the same time, one eventually will win and
garner the majority hashrate and have blocks built on it; and the other one
becomes a stale block.  And today, that loser, or that stale block, mostly
just disappears from the network.  Now, I'm sure our friends at BNOC, 0xB10C's
group that sort of monitors the Bitcoin Network, has at some point started
recording these when they happen to be the ones to see the stale block.  I'm
sure our not-friends at Chainalysis are doing something similar with all their
monitoring nodes.  But anyways, BIP322 lets nodes relay those stale tips so
that we, the broader Bitcoin Network, can actually see them.  So, it would be
a separate message.  It would say, "Hey, I have a stale tip", and then that
would propagate just like a transaction or a block would throughout the
network, so that people can be aware of that from a monitoring perspective.

We have talked about this before, which is why it's a continued discussion.
We talked about the draft for the BIP in Newsletter #417, and then the actual
BIP in #423.  But specifically, this coverage this week is around whether
nodes should relay the full stale block, so a full block, or just the block
header.  And so, there's a little bit of back and forth on this topic.
Antoine Poinsot, he replied on the mailing list and he suggested that nodes
start with headers only.  I think he advocated that that be like the default
mode, if you will, because I think that there's three modes: there's off,
headers only, or full blocks.  And I believe that the reference implementation
defaults to off now.  And so, there's a discussion, should full blocks be
relayed, which obviously is going to take up more bandwidth on the network, or
just are the headers enough?  So, Antoine says, "The headers are enough to
make the stale blocks observable", which is the point.  If you see the header,
and you can check the PoW, then you know.  So, you can get the stale rate,
which is sort of like a network-wide health number that the whole point of the
BIP is to sort of gauge that network health.

But what we don't get is which pool mined the block, because that's in the
coinbase transaction, and whether that block was valid, because you don't
necessarily know the contents, just have the header.  So, relaying the block
data lets nodes reorg faster -- and this, I think, is what maybe the crux of
his point is -- onto a chain that's built on a stale block.  So, that can and
probably would raise the expected revenue of a miner that briefly keeps mining
on its own block.  So, it mines on its own block after losing, so it wouldn't
be selfish mining, after losing the block race.  He thinks this effect is
small, and then we get into some responses from AJ Towns.

He replied that any miner can already do this.  So, if these large miners
potentially want to get this additional advantage, they can actually implement
the full stale block relay by itself; nothing is stopping them from doing
this.  AJ also put out some numbers.  He gave the example of a pool that had
20% of the network hashrate, and it sees a competing block first, and then
actually one of its own workers finds a block at the same height, so you have
this race.  And that large mining pool mining on its own block instead of the
one that it saw first, already today, without the stale tip message, yields
them, in his estimation, about 16.1 bitcoin per year more by making that
decision.  And cutting that relay time down that Antoine was worried about,
that if you're passing the blocks around then people can switch quicker, so
relaying that full block, it would cut down on the time to relay from five
seconds to one second, in his estimation and calculation here.  And then that
16.1 bitcoin additional to that large miner becomes 16.36 in his calculations.
So, it adds roughly a quarter of a bitcoin on top of an incentive that is
already there.

Then, his other point is that actually stale headers, so just doing the
headers, can actually raise concerns like, is this selfish mining?  But
really, only the block data can settle whether it was selfish mining or not, a
miner hold to get a head start on the next one.  The stale header shows that a
miner had a competing block, but it can't show whether that block was
published right away or if it was held back.  So, there's this back and forth,
and Antoine essentially acquiesced or agreed that AJ's estimate appeared to
cover the effect adequately.  He still thinks most of the value is in headers
only, but he doesn't want to block relaying full blocks.  So, there's quite a
bit of back and forth on this.  I wonder, Jungly, if given your position as a
mining-informed person, of which I am not, if you have feedback on the
discussion or the summary, or anything we missed here, or just thoughts in
general on the topic?

**Jungly**: No, in fact I haven't been following the thread closely.  I really
should, because this will benefit P2Pool if we actually do the stale tip
propagation.  The reason is there's a potential attack where P2Pool could be
used, if you don't address it, to kind of benefit, subsidize a hostile chain
attack, so for example when the 110 thing happened, if we don't do things
properly.  And this was Murch actually pointed it out.  And we have a solution
now.  So, the attack could be that they could be mining in 110, but at the
same time, mining on Bitcoin as well.  So, we are subsidizing any earnings
from P2Pool while they're mining on 110, especially when there's stale tips on
the hostile chain and on our chain.  So, the solution requires us to know as
to which share is mining on which Bitcoin block, etc.  The details are kind of
hairy, but we end up building a similar overlay on top of P2Pool, where we
basically send the Bitcoin headers that we're seeing, so that everybody can
verify that they're on the right chain.

So, this will help us though, and I also believe that this will increase the
transparency of what's happening, and that can also be good, as long as it
doesn't have any adverse effects on Bitcoin itself.  So, I'm all for this work
going through.  But I think I should read the thread more carefully and maybe
reply there as well, which I've not been doing.

**Mike Schmidt**: Cool.  I'm glad we could make a connection there.  I did
have a question, and it came up as you were explaining that, and it's
unrelated but it jogged my mind on something, and I haven't thought this
through but I want to get your thoughts.  For P2Poolv2 miners, transaction
selection is done by the individual miner, and is there a way to ensure you
don't have miners that are doing poor or non-optimal or less profitable
transaction selection?

**Jungly**: Yeah, I mean this has been brought up before too.  We haven't
built this part yet, but of course we should.  And there's a couple of
proposals there which basically track what you're building and what the
received share has, what is the delta on the fees there.  And on that, you can
have some validation rules, right?  And so, when you receive a share from
another peer, we validate it, but we don't actually compare the fees that we
are mining with and what the received share had.  If it's substantially
different, should we do something on it?  Is it different from the past
average kind of feerate, should we do something on that?  We haven't worked on
it yet, but we have to, I think, because otherwise people might want to do
some gaming there, which is not a good idea.

**Mike Schmidt**: Yeah.  And at some point, maybe there'll be more activity
onchain as the subsidy dwindles.  And so, that becomes then even more
important, especially if you're getting attacked now versus if you're getting
attacked in a high-fee, low-subsidy world.

**Jungly**: Yeah.  But just a shoutout, there's a lot of work to do in P2Pool.
Please come and help, because we can only build it together.  There's just so
much work!

**Mike Schmidt**: Get in there, listeners.

**Jungly**: Thanks.

**Mike Schmidt**: Changes to services and clients.  This is our monthly
segment.  We have a handful, so I'll go a little bit maybe faster than when we
have less of these.  But Gustavo or Jungly, jump in.  There is a
mining-related one.  Maybe you have some feedback.

_Liana v16.0 released_

Liana v16.0 is released.  A couple of notable things for the Optech audience
here is that Liana now writes its encrypted descriptor backups in that BIP138
format that we covered back in #424.  Obviously, to extrapolate the descriptor
is, I think, Murch refers to it as a recipe, or maybe I have the wrong
analogy.  I know he's got a recipe, he's got a table of contents, but a recipe
for your wallet's addresses.  And so, if you lose it when you have a multisig
or timelock kind of set up, the seed alone may not be enough to get your coins
back.  So, you need to back up this descriptor, which is what BIP138 advocates
in encrypted format.  And also, Liana 16.0 makes taproot the default for new
wallets, which is also notable for our audience.

_COLDCARD firmware adds codex32 backups_

Next item, "COLDCARD firmware adds codex32 backups".  We didn't get yelled at
for putting COLDCARD in the newsletter.  I wasn't sure if that was going to
happen or not.  Yeah, so codex32 is sort of a split between this like,
galaxy-brain solution while being like an Amish bitcoiner doing it all on
paper.  And so, you can generate and import these codex32 secrets into
COLDCARD now.  And you can also use the device's wallet to split into two to
nine Shamir shares for later recovery.  And then, I think tangentially or
unrelated, is actually support for per-input both height and time timelocks
for PSBTv2 transactions.

_Wavelength released on mainnet_

"Wavelength released on mainnet".  So, this is Lightning Labs' Ark-like
payment toolkit.  It's on mainnet as an alpha, but we had covered the alpha
pre-release in Newsletter #415.  This is a toolkit, like I mentioned, it's an
Ark-like payment toolkit.  I think they're targeting, it's pitched at AI
agents, so paying per API call, kind of idea.  And it lets developers add to
payment functionality send and receive over Lightning, no node to run, no
channels, no liquidity to manage, and it's self-custodial.  It differs from
normal Ark slightly.  Ark Lab calls it Ark-like, but it hasn't really
published a side-by-side comparison of the features.  The core pieces are the
same, you still have these Ark rounds, you still have VTXOs, you still have
expiry and refresh, you have the ability for unilateral exit.  Wavelength is
Lightning first, so every payment is a normal Lightning invoice.  And then,
Ark is sort of this hidden settlement layer.  I think we can expect, and I
think it says in one of the announcements from Lightning Labs, that stable
coins are coming soon.  And I think the repository already has things
referencing Taproot Assets in Ark's VTXO trees.  So, I think that's maybe the
main difference.

There are some limits as they're doing this in sort of a less reckless way,
300,000 sats per account.  And then, we didn't have this in the newsletter,
but it's 50,000 sats per VTXO.  That's obviously the version of a coin in
Ark-land.  0.25% on Lightning payments is the fee both on sending and
receiving.  Yeah, I mean that's all I pulled out.  You see anything, Gustavo?

**Gustavo Flores Echaiz**: Yeah, I would just add that it's targeted for agent
use, but also for regular developer use.  I think now, Wavelength is presented
as the easiest way to integrate Bitcoin payments from the LND team.  So, this
is the solution they're bringing to market for if you want to integrate
Bitcoin payments in an online store, this is what you should use if you want
to use LND infrastructure and you don't want to run your own node or manage
any channel liquidity, for example.

_Bull Bitcoin makes payjoin the default for exchange orders_

**Mike Schmidt**: "Bull Bitcoin makes payjoin the default for exchange
orders".  So, this is if you're buying on the Bull Bitcoin exchange, or I
think also if you're selling.  So, both sending, which would be withdrawing
out of Bull Bitcoin, as well as Bull Bitcoin receiving or deposits going in,
are now defaulting to payjoin, which is pretty cool, where the receiver adds
one of their own inputs, breaking the common input heuristic that our friends
like to use to try to de-anonymize us.  This applies to Bitcoin, obviously,
Lightning and Liquid, which I think Bull supports.  Those are not
payjoin-related on either end, withdraw or deposit.  And if the payjoin fails,
there is this fallback to a non-payjoin or normal Bitcoin transaction.  Bull
Wallet has had payjoin for a while.  It was back in Newsletter #338, that we
covered that.  And also, a big piece to version 6.14 of their wallet adds
experimental support for sending and receiving silent payments.  So, pretty
cool.  I think Bull, on both their wallet and exchange side of things, are
sort of leading adopters of some of this privacy tech, which is great to see
it out there and being used.

**Gustavo Flores Echaiz**: Yeah, I would just add that for the payjoin to be
part of the exchange orders, you need to use it via the Bull wallet, right?
So, it requires the user to use Bull wallet, and that's the only way the Bull
Bitcoin exchange can create a payjoin collaborative transaction with a user.
So, if you were using Bull Bitcoin exchange from outside of the Bull wallet,
then this feature is not possible.

**Mike Schmidt**: So, it doesn't support other mobile wallets, or other
wallets that do support payjoin; or is there some special communication
between Bull and Bull on both sides of this that you're saying?

**Gustavo Flores Echaiz**: Exactly.  Because payjoin requires sort of
coordination between both users that are involved in the collaborative
transaction, it seems that this release only supports it when a user uses Bull
wallet and buys Bitcoin from the exchange, but via the wallet.

**Mike Schmidt**: That's a good point of clarification.  I would assume that
they would be working on, I forget which BIP it is, the one where the
coordination is less cumbersome.  Yeah, so that you could use it with Cake
Wallet or whoever else is supporting payjoin lately.

**Gustavo Flores Echaiz**: Yeah, well just to add there that the Bull wallet
itself works with other wallets such as, let's say, Cake wallet for payjoin.
But the Bull Exchange only works with the Bull wallet for payjoin.

_Breez SDK adds silent payment sending_

**Mike Schmidt**: Okay, yeah, makes sense.  Next item, "Breez SDK adding
silent payment sending".  This one's pretty straightforward.  This is v0.28.0
of the Breez SDK.  This is the Spark-based SDK that we've spoken about
previously.  It adds support for sending to silent payment addresses, which is
great.  I didn't have anything more on that one.

_Silent payments scanner for Electrum plugin_

"Silent payments scanner for Electrum".  This is a plugin.  Ali Sherief, who I
believe we've had on the show before, announced spscand, which is a watch-only
silent payment scanner, and it works with the Electrum sending plugin that we
covered back in #419.  So, that plugin handled the sending, and this, what
we're highlighting today, covers what you've received.  And so, that scanning
is supported three different ways.  You can have a Bitcoin Core node, a
BlindBit server, or a BlindBit server combined with compact block filters.
And you can get that information from P2P peers then.  And then, from the
announcement, it says, "It never asks a server about an address, output, or
transaction".  So, that's pretty cool.

_Stratum v2 releases and pool adoption_

We have our mining-related item here, "Stratum v2 releases", and then we also
talk about pool adoption here.  The main item is that the Stratum v2 reference
implementation released sv2-apps v0.9.0.  I don't remember when we talked
about this before, but they sort of split up their repo at some point.  And
so, this is an update to that, adding support for Bitcoin Core 32.x, 32.1 at
the moment, including submitting blocks found over Core's IPC interface, which
we've talked about a few different times before.  In order to do the Stratum
work, the IPC was implemented fully, Mining IPC, so sort of a sidecar Stratum
v2 program running, and it can talk to Bitcoin Core; IPC being just a very
efficient way to do the communication, as opposed to RPC.  Another, I guess,
big chunk, not surprising, is hardening the Job Declarator Client.  And it
references somewhere else in the release, "Continues the loop audit
hardening".  So, I think that the loop audit probably rolled up into that
hardening piece for the Job Declarator.

Then, we worked in two related items that Marathon, via the MARA Foundation,
announced it's mining its first block using Stratum v2.  And Foundry announced
that it's begun testing Stratum v2 on its pool.  I even have a note on here,
"If Jungly is still on, good spot to ask for a reaction".  Jungly, you're
still on.  What's your reaction?

**Jungly**: Well, I think it's brilliant.  I think it's good what's happening.
The more things we experiment with and play with, and more people are
interested in mining and trying to figure things out, how we can improve it,
the better.  I think it's brilliant.

**Mike Schmidt**: Awesome.  Marathon, I think it was MARA Foundation, posted
something about, "Hey, why we're doing this", because I think a lot of people
hear Stratum v2, and it's wonderful, everyone thinks, "Okay, so all the
individual miners can do block templates selection and create their own block
templates".  But Marathon is sort of, maybe not entirely, but I think it's
basically all one big stack.  Like, they're the pool, they're the miners,
they're all of it.  And so, why would they need to do that then?  And they
came out with a post articulating a lot of good points there about cryptic
communication, speed, etc.  And so, if you can find it on X, look up the MARA
Foundation and you can see, I think, they had an article about it, which is
interesting because that's the first thing a lot of people think of is like,
"Well, wait, I thought the point of this was...?"  And so, there's obviously
other benefits to Stratum v2 as well.  So, that's a good gateway to understand
those other benefits.  Anything else on this one, Gustavo, from your side?
Cool.

_Coinswap renamed to OpenSwap_

"Coinswap renamed to OpenSwap".  There's also things other than just the
renaming, obviously.  So, OpenSwap v0.2.3, this is the first release under
that new name.  This is the implementation of the Coinswap protocol.  We
covered 0.2.2 actually, so the previous release, and that was in
Newsletter #415.  As a reminder, Coinswap lets two users swap coins using
transactions, and they look like ordinary payments.  And I forget, I think we
might have had on one of the authors for that, and he walked through sort of
the details of Coinswap, which was pretty cool.  So, that was Newsletter and
Podcast #415.  Also, OpenSwap adds an Electrum server backend option, which it
didn't have before.  It adds the ability to execute a swap that actually pays
a third-party address.  And if you build OpenSwap with Lightning support, it
actually adds the ability to swap between onchain funds and LN funds, and that
uses LDK Server.  So, that's pretty cool.  It seems like a pretty robust
release.  I'll have to remember to call it OpenSwap now.

**Jungly**: Can I add something here quickly?

**Mike Schmidt**: Yeah.

**Jungly**: We really like the OpenSwap project because we do want a swapping
system in P2Pool.  I mean, it does Bitcoin and Lightning, but it'll be lovely
to do share chain and Lightning swaps using OpenSwaps in some way.  So, we're
going to try to look into it.  And we're talking to OpenSwap people as well.
So, I think this is good stuff.

**Mike Schmidt**: And so, would that be a way then to swap, you were
mentioning, like, the long tail of miners who aren't getting paid out?  And
you mentioned that a larger miner could be a market-maker or something and
trade the shares.  And so, this could be the mechanism in which you execute
that?

**Jungly**: Yeah, exactly, especially if it's a well-developed product, which
has been tested, it's open source, and has done the security checks.  It's
really lovely to be able to lean on such projects in the ecosystem.

**Mike Schmidt**: Very cool.  Thanks for that color.  Releases and release
candidates.  We wrapped up our Changes to client software.  I think we got
them all.  All right.  So, Gustavo, author and Release and Notable code
extraordinaire, what's going on?

_Core Lightning 26.12rc1_

**Gustavo Flores Echaiz**: Yes, thank you, Mike.  So, this week we have one
RC, Core Lightning v26.12.  So, this is the first next major version of Core
Lightning (CLN) we've seen in a while.  Most of the coverage of CLN was around
the security releases.  So, this one adds quite a few new features and
changes.  There's one we're going to cover in the section below, which is a
new tool for recovering HTLC outputs after channel state loss, but we're going
to go into more detail about that one.  There's a lot of improvements to
payment pathfinding, as we've covered in Newsletter #418 and #430, mostly
around the implementation of xpay, which is now the preferred invoice payment
method or RPC command within CLN, which also surpasses pay.  Pay is getting
deprecated and will now be fully removed in v27.03.  Another interesting
feature is experimental support for the option_simple_close cooperative close
protocol, which is now in experimental support in CLN.  So, it requires
activating it on purpose, it's not enabled by default.  I think another one is
that when your node forwards payments and a forward fails, it used to not
return a specific local forward-failed message.  Now, this release includes
specific forward-failure messages, so you can know why a payment failed to
forward via your node.

But yeah, overall, there's multiple other changes, so people are invited to
test out the RC, find any issues with it, before we move on to our next RC and
to the official release.

**Mike Schmidt**: Maybe just a note on the version numbering here.  I believe
that CLN moved to doing major versions, and then the dot is the month in which
it's targeted to be released.  So, 26.12, December; 27.03, I believe, would be
March next year.  I think they're maybe on quarterly releases for the major.
And so, yeah, if you think, "Well, that sounds weird that it would be 27.03
that they're going to replace xpay for pay", that's maybe the timeframe you
could have in mind.

**Gustavo Flores Echaiz**: Right, precisely.  Really good clarification.
Thank you, Mike.  So, now we move on to the Notable code section.  This time
we have multiple Lightning issues once again, but we're going to start with
one from Bitcoin Core and another one from the BIPs repository, before getting
into the Lightning implementations.

_Bitcoin Core #36757_

So, the first one is a privacy leak in address discovery over Tor or I2P using
Bitcoin Core.  So, for example, if your node would connect outbound to a
malicious Tor or I2P peer, the peer would send a message back, and it actually
would send in its version message, it could claim to see your node at an
arbitrary routable IP address.  It could simply drop any IP address, it
doesn't have to be your IP address.  It would just claim that it's seeing your
node at this IP address on clearnet, but you are connected to him via Tor or
I2P, so he doesn't really have that visibility.  He's just claiming he has it.
The problem was that Bitcoin Core would then reply back with that same
address, so it wouldn't reveal its real address, but it would reveal its
actual listening port.  So, if you were a user that was using a distinctive
port, that could help correlate to your clearnet node address if your port was
distinctive enough.

So, the fix is for Bitcoin Core to simply ignore addresses that Tor or I2P
peers report seeing your node at, even if it's the real clearnet address you
have or not.  It will simply ignore that and not reply to it with its actual
clearnet listening port.

_BIPs #2356_

The next item, BIPs #2356 -- by the way, Jungly, feel free to jump in on any
of these items if you have any comments.  So, the next item on the BIPs
repository, this is finally the PR that marks the BIP around testnet5 as
Deployed, now that testnet5 started about ten days ago, and it also replaces
the placeholder genesis parameters with those of the actual mined testnet5
genesis block.  So, we did talk a little bit more about that in the past
newsletter, I believe, #431.  So, if listeners want to learn more about
testnet5 and the multiple decisions that we're taking for these genesis block
parameters, they can reference back to the previous episode.

_Core Lightning #9730_

The next item, Core Lightning #9730.  So, this is the tool that I was
mentioning earlier in the Release section.  It's a new command called
lightning-hsmtool recoverhtlc.  So, this allows you to manually recover HTLC
outputs after local channel state loss.  So, previously we've covered how a
user can use his static channel backup to recover its main output.  However,
what about the remaining HTLC outputs?  So, this new command allows you to
recover those HTLC outputs.  However, it does require you to have your local
hsm_secret, your channel HTLC details, and the peer's per-commitment point.
So, if your full state was cleared, except your static channel backup, you
wouldn't be able to benefit from this; it does require all this other
information.  However, there's also a tool, or a new command, that allows a
cooperative peer to export his public commitment per-commitment points.  So,
if you had an external communication outside of the LN with your channel peer,
he could use this other command to export the public point without revealing
secrets, and he would hand that to you via another channel, and you would be
able to use that if you had lost that state, for example.  So, the tool
constructs some transactions to reclaim the HTLCs, but it still requires a
user to manually review and broadcast these transactions.

The next items are now from the LDK repo.  So, all of the next four items that
I'm going to cover were actually included in the release that we covered last
week in Newsletter #431.  That's precisely LDK version 0.2.8.

**Mike Schmidt**: And all fixes, it looks like.

_LDK #5561_

**Gustavo Flores Echaiz**: Right, exactly, that's what I meant.  All of these
fixes were included in the past release.  I was able to include the release in
the past newsletter, but these fixes came in a bit after my cutoff, which is
why they're now included in this newsletter.  So, the first one, #5561, this
is about a potential loss of forwarded funds if a peer sends a message before
you send the corresponding commitment_signed message.  So, if the peer sends
the revoke_and_ack message, which he's supposed to send after your
commitment_signed message, but if he sends it before, LDK could previously
accept this premature acknowledgment and advance its internal commitment
number.  The only issue here is that LDK would have advanced its internal
commitment number, which meant that on a later commitment signature, LDK would
record a different commitment number, because remember, the previous one never
got to the commitment signature exchange.  So, it shouldn't have been
officially recorded, but LDK got tricked into recording a commitment
transaction where signatures were never exchanged, so it advanced its
commitment number, which meant that later on, it would sign another commitment
that differed from the one recorded by its onchain monitor, because it's
tracking a different commitment number.  If the peer published that
commitment, LDK would be unable to claim the incoming HTLCs, even after paying
the outgoing HTLCs, even if it knew the preimage, because it was simply
targeting the wrong commitment number.

Now, LDK rejects the premature acknowledgment.  So, if a peer sends the
revoke_and_ack message, which revokes a previous commitment and which is
supposed to be sent after exchanging commitment signatures, LDK will simply
now reject if that message is sent prematurely, and it will also force-close
the channel since it detects it sort of as an attack.

_LDK #5562 and #5545_

The next two items are two PRs that are combined.  Once again, both fixes were
released in the LDK version that was covered last week.  This is about channel
ID collision, okay, so this is an interesting one.  If a peer had an existing
channel with you, and of course he knows the channel ID, if that channel would
get force-closed and the peer opened a new channel to you and reused the
force-closed channel's ID as the new channel's temporary ID, this could create
a sort of confusion inside your LDK node, and it would prevent it from
recording a forwarded payment's preimage in the closed channel's monitor,
because it's now thinking that the new channel attempt, because it has the
same channel ID as this force-closed one, it gets confused between both.  And
that would leave the incoming HTLC unclaimed after the outgoing HTLC had been
paid.

In the second case, the peer would calculate a channel's future final ID from
its funding transaction.  Once again, the peer is in control of all these
channel attempts, and it would submit another opening request with a temporary
ID.  It's important to know that Lightning channels have a temporary ID first,
and then they have a future final ID.  So, if the original channel adopted its
final ID before the application accepted the new request, LDK could then
accept the second channel with a temporary ID that mirrors the final ID of the
first channel that passed, and the second channel would overwrite the funded
state of the first channel because of the channel ID collision.  And that
could also lead to issues around claiming HTLCs.  So, the fix is simple.  It's
for simply LDK to always reject conflicting IDs, and to recheck them at
acceptance.  Both of these fixes were included, like I said, in the latest
security release, and in Newsletter #427, precisely the DoS vulnerabilities
you were talking about earlier, Mike, that were also included in Eclair
version 0.14.1.  That was also about channel ID collisions.  So, we've seen
multiple cases of channel ID collisions in the past few weeks.

_LDK #5557_

Next, LDK #5557.  So, this is another vulnerability which the fix was also
released in LDK v0.2.8.  And this is about a malicious peer that could disrupt
transaction monitoring if you were using an Electrum backend.  So, for
example, a malicious peer could propose a channel whose claimed output reused
an already watched outpoint, but with a different locking script, which meant
that registering that channel proposal could overwrite the watched stored
script.  So, if you're watching for a specific transaction and then a peer
opens a channel using the same outpoint that you were watching, but with a
different locking script, and then that peer simply retired that channel
opening attempt or LDK rejected the channel because it wasn't a proper
channel, it would still overwrite what LDK was watching for.  And it would
simply make LDK query Electrum for transactions associated with the wrong
script, which meant that LDK would simply miss the transaction that was
spending the real output.  So, at first it's monitoring correctly, but an
attacker confuses it into monitoring something else with a different script
that doesn't really exist.  And that makes LDK miss a transaction, and it can
prevent a timely response to a channel closure, for example, in the case of a
penalty transaction.

Now, LDK now retains every distinct script registered for an outpoint.  So, a
bogus registration cannot suppress a legitimate watch.

_LDK #5558 and #5482_

The next items are overpayment issues related to the fee budget.  So, only the
first case was included in the security release, the second one wasn't yet
included in the security release.  But in the first case, if LDK omitted its
fee-limit setting for async payments, instead of applying the default, which
LDK should apply a default if the user omits a setting, in this case, LDK
would simply omit the fee limit at all.  So, a peer could get you to overpay
your fee budget, even the default fee budget, specifically for asynchronous
payments using static BOLT12 invoices.  So, the fix is simple.  LDK would
simply apply the default cap when the application omits the setting.

The second fix, the second PR addresses, retries when a route adds value to
meet an HTLC minimum.  So, for example, you want to send a payout of 1,000
sats and you're paying 100 sats in fees, let's say.  If, let's say, the HTLC
minimum is of 1,005 sats, instead of paying 1,005 sats and 100 sats in fees,
the issue here would be that LDK would include the 100 sats in fees inside the
paid amount.  So, it wouldn't just pay 1,005, it would pay 1,100.  It would
always include the fee paying inside the amount, plus it would pay the fee
extra.  So, instead of spending 1,005 sats plus 100 sats in fees, you would be
spending 1,100 sats in payment plus 100 sats in fees.  So, that extra fee
value would get added to the payment accidentally.  So, now LDK retries only
the remaining amount owed and counts any excess against the remaining fee
budget, so it never overpays on its fees.

_LND #11555_

The next items now come from the LND repo.  Many of them were also included in
a previous security release, I think only the last two.  So, the first one,
LND #11555, this is about how LND reports non-AMP invoices as settled.  So,
AMP invoices are excluded.  In the next item, we're going to talk a little bit
about them.  So, the problem here was that LND was simply marking parts as
settled, even though they hadn't fully been settled.  What triggered
previously marking them as settled was that the preimage was released.  But
now, there's a new state called PENDING_SETTLE, where the invoice enters in
that state on preimage release.  Only once every HTLC in the payment has a
final offchain or onchain outcome, that LND marks the invoice as settled if
all parts are collected.  However, if any part isn't collected, the invoice is
marked as CANCELED.  A canceled invoice can still have collected some parts
which are not refunded, so applications should credit only the amounts from
finalized successful HTLCs.

_LND #11551_

The next one might sound a bit related to this one, #11551.  This is about
fixing expiry validation when completing multipath payments and AMP payments.
So, here, the problem was that if a part arrived, LND would check its expiry,
and then the other parts could arrive later, and LND would simply not recheck
the expiry of a previously accepted part, which is obviously a mistake because
many blocks could have happened until the last parts arrive.  So, the fix is
for LDK to always recheck every part against the current block height.  And if
a previously accepted part is now too close to expiry, LND fails the complete
set and leaves the invoice open for another attempt.

_LND #11472 and #10842_

There's now two final items and both of these were included in both LND
v0.21.8 and v0.20.8, which we covered in Newsletter #431.  So, the first one
is about potential errors when making a valid sweep.  So, for example, I have
multiple channels that got force-closed, and I want to sweep the HTLCs, the
outputs, from those channels.  So, I make one transaction that can combine
multiple inputs to sweep.  However, the first would stop retrying if there was
a temporary or unclassified error.  So, for example, if you tried to broadcast
that sweeping transaction and you got a response, for example, that the node
was busy or that there's an error string that LND cannot categorize, LND would
simply stop there and would not retry sending that transaction, which was
obviously wrong, because that was just a transient or unclassified error.  So,
the fix is for LND to now treat temporary or unclassified errors as retriable.

The second part of this item is to not let one bad input poison the whole
batch.  So, for example, if you had a sweep transaction with five different
inputs, and one input had an issue such as the counterparty had already swept
that HTLC output, or it conflicted with something already in the mempool, well
of course, the mempool rejects the entire transaction.  LND previously would
simply stop there, where now the fix is for LND to build diagnostic
transactions, which means, for example, there's five inputs and one of them is
the issue, LND would try all combinations that removed either the first input
or the second input.  It would try multiple combinations against the test
mempool accept endpoint of its backend of the Bitcoin node that's broadcasting
the transaction.  So, if one combination of those subsets that removed one
input would work in that test mempool accept endpoint, then LND knows which
input to remove for the transaction to get accepted.

_LND #11542_

And the final bug fix, which is LND #11542, also shipped in these security
releases that I covered.  This fixes two edge case bugs that could leave
forwarded HTLCs stranded after a channel reconnects.  So, there were two ways
LND could drop unresolved HTLCs.  The first one was an indexing bug.  So, for
example, LND has three HTLCs in a specific index order.  The first one has
position 0, the second one has position 1, and LND is replaying them after a
channel connected, disconnected, and reconnected.  If the first one had
already been acknowledged, LND would simply skip it.  However, the problem is
that the second one was at index position 1, but because LND skipped the first
HTLC, it would assume that the second one was at index position 0, even though
it was an index position 1, and so on, right?  It would just get mistaken on
the index position of these HTLCs, which meant that it would try to look up
metadata keyed to the wrong HTLC, and that could leave an HTLC unresolved and
unclaimed.  The fix is now for LND to always look up metadata keyed to their
original position and not get confused on their index position after the fact.

The second one is a race condition.  If a channel's HTLC handler stopped right
after LND recorded a batch, but before it handed off an HTLC, that
half-finished record stuck around and tricked LND into throwing away future
retries as duplicates.  That would also make LND potentially leave unattended
forwarded HTLCs.  Now, the fix is for LND to preserve the original batch
indexes during replay, like I said for the first fix, and wipes incomplete
records when a handoff fails, so those HTLCs can actually be retried.  So,
that's the final item from this repo, from this newsletter, and that completes
the whole newsletter.  Thank you.

**Mike Schmidt**: Thanks, Gustavo.  And thanks, Jungly, for joining us and
also for hanging on for the whole newsletter, and being a sounding board and
providing some color commentary for us.  We appreciate it.  And we want to
thank everyone for listening.  We'll hear you next week.  Cheers.

{% include references.md %}
