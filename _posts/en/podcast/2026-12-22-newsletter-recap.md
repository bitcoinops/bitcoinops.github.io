---
title: 'Bitcoin Optech Newsletter #436 Recap Podcast'
permalink: /en/podcast/2026/12/22/
reference: /en/newsletters/2026/12/18/
name: 2026-12-22-recap
slug: 2026-12-22-recap
type: podcast
layout: podcast-episode
lang: en
---
Mark "Murch" Erhardt and Mike Schmidt discuss [Newsletter #436: 2026
Year-in-Review Special]({{page.reference}}).

{% include functions/podcast-links.md %}

{% include functions/podcast-player.md url="https://d3ctxlq1ktw2nl.cloudfront.net/staging/2026-11-22/440251177-44100-2-59ac02da7909c8.m4a" %}

{% include newsletter-references.md %}

## Transcription

**Mike Schmidt**: Welcome everyone to Bitcoin Optech Newsletter #436 Recap.
This is our 2026 Year-in-Review Special.  This is the ninth time we've done a
Year-in-Review.  This is covering all of the notable developments that we
covered in Optech during the entire year of 2026.  We're going to do this one
a little differently.  As you can tell, we're live on Twitter Spaces.  It's
just Murch and I today, Gustavo is traveling.  Obviously, since it is a
Year-in-Review, it's a huge newsletter.  I think I counted 39 items across the
twelve months, and then we had seven featured summaries as well.  And so, we
will be a little bit more brief in general across those 46 or so items.  I
have a few notes of my own, and I'll probably prompt Murch with some things,
and he'll probably add some color commentary.  But for anybody listening,
you're welcome to jump in, request speaker access, ask a question, provide
commentary as we go along.  We'll try to go, for the most part, in the order
of the newsletter.

_BIP3 and BIP editors_

All right, let's jump in.  January, we had five items that we highlighted.
First one, near and dear to my co-host's heart, "BIP3 and BIP editors".
Starting in January, we had BIP3 and BIP editors.  BIP3 replaced BIP2 in
January as the guide for how the BIP process works.  Murch wrote BIP3 and he's
a BIP editor.  So, this one is largely yours, I guess, to cover.  What would
you like to touch on throughout this process?  The January item pulled in a
few different things over the year, but maybe you want to give your first-hand
take, Murch?

**Mark Erhardt**: Yeah that had been in the works for a very long time.  Can't
believe that it was actually this year that it deployed, it feels so much
longer ago!  Yeah, I think in the end the differences in rules were less than
I had anticipated when I started writing it, and it then activated pretty
smoothly with that little hiccup of former BIP editors briefly interjecting at
the last moment to try and delay it.  But yeah, so far, generally people seem
to be satisfied with it.  We've fixed up a few little kinks in it, but for the
most part it works fine.  I still think that we could use a little more active
BIP editors and I think I've said that publicly a couple of times already.  I
really need to reply to the mailing list on this, but other things have been
on my mind in the last few weeks.  So, well, I guess I can just say that I
think Daniela and Edil would be good additions and I should write that too.

**Mike Schmidt**: So, that touches on what we covered in November, I think it
was, Murch, where you sort of rekindled the call from April to encourage folks
to participate as BIP editors.  And there were some nominations that happened
in that November thread.  And then, in terms of, I guess, BIP3 itself, you did
a lot of simplification.  So, I think there were nine BIP statuses before and
it's down to four, which is good.  You mentioned the delta is maybe not as
great as you thought.  Obviously, people can throw their LLMs at the two BIPs
and see what the detailed differences were there or refer back to our post in
January.

**Mark Erhardt**: There's also a list of differences at the bottom of the
BIP3, where it says what's different from BIP2.  So, they can just read that
too.  Of course, they can use their LLM, but it's right there already.  So, we
have two BIP editors that are doing most of the day-to-day work or had been
doing most of the day-to-day work in the last, it's now over two-and-a-half
years.  And every once in a while, one of us got really busy for some time and
then it was basically one editor.  And as you might imagine in the age of
LLMs, the volume of BIPs that is being proposed has gone up drastically.  So,
if the requirement is that every BIP actually gets read by a BIP editor
themselves, then it's hard to keep up with that as a single person.  So, when
one person is just more busy, it's a little much for two BIP editors that do
most of the day-to-day.  And that's where my recommendation derives that we
should add maybe one or two more BIP editors, because I think three would be
probably my preferred count.  It's enough people that if one person is
super-busy, they can still get through the work, but not too many people that
there isn't enough work for everyone and you get a bystander effect.  So,
yeah, that's basically my thinking on the matter.

**Mike Schmidt**: And as we wrap up, I'll do my reminder that I like to do for
this particular topic, which is if you want to review BIPs, you can do that
without a title.  So, if you feel like you're interested in a particular BIP,
you're able to review it.  So, you don't need the title, you can do it
yourself, jump in, contribute.

_P2P feature negotiation_

Next item, "P2P feature negotiation", also from January.  AJ Towns proposed a
single new P2P message simply called feature, and nodes would send that during
the handshake to announce and negotiate optional features at the P2P level.
And the point is that implementations can then extend the P2P protocol without
coordinating a network-wide version bump.  That idea was eventually published
as BIP434 and it was actually part of Bitcoin Core 32.1, but there aren't any
advertising features, at least in Bitcoin Core yet, in 32.1.  I think this
one, Murch, has been a little bit under the radar.  I don't know if you have
your two cents to add on this one?

**Mark Erhardt**: Yeah, it's just a smart way of being able to negotiate some
P2P specific behavior.  And I think it's under the radar because it's such a
slam dunk.  It's a good design, it gives more flexibility.  I think the stale
tip relay might be the first thing that was trying to use it, so it's not
really rolled out yet as something that is being used on the network, but I
assume that we'll just move forward with that.

_Co-signer vaults and policies_

"Cosigner vaults and policies".  Another January item, covering the idea of a
cosigner, which as a reminder, this would be a service that holds one key in
your setup and then signs only when your rules or their rules are met.  And
the theme this year around cosigners was the ability to enforce rules without
seeing what they are signing, so some of the details being obfuscated.  This
gets into Johan's prototype, where he had a vault where the co-signers used a
blinded version of MuSig2 and before signing withdrawal, they would require a
zero-knowledge proof (ZKP) that the transaction had that particular vault's
policy timelock.  We also talked about Sigbash, which had a version of
co-signing that uses MuSig2 and ZKPs as well, that would enforce similar
policies without seeing the transaction that it signs.  This is related to
last year's coverage, I believe, which was around chain code delegation that
was eventually published as BIP89.  And so, kind of a cluster of related
topics here.

_Payment channel network theory_

In the meantime, "Payment channel network theory".  This was from a post from
René Pickhardt, who's done a lot of this sort of analysis and research on the
LN.  He had a study in a paper called, "A Mathematical Theory of Payment
Channel Networks", and it gives this framework for things like what you can
see on Lightning, like channels depleting and capital sitting idle, and it
shows how these things can be connected.  He had some conclusions and he
started a discussion, started talking about, could Ark be better used as a
channel factory, where you have one onchain output that funds many Lightning
channels and less of a sort of end user payment system.  And our January
coverage talks about how the paper models what sort of distributions of funds
are feasible, given a network-wide channel graph, and gives some ways to
estimate the likelihood that a payment would then be feasible.  So, a little
bit more on the research side on this one.

_Private transaction broadcast_

"Private transaction broadcast".  Couple of pieces to this one.  Bitcoin Core
added this privatebroadcast option.  And when you had it on, each transaction
that you would submit through sendrawtransaction in Bitcoin Core would go out
over this ephemeral or short-lived Tor or I2P connection.  So, instead of
broadcasting and all the spy nodes can see that it was maybe your node that
broadcast that Bitcoin transaction, and that maybe someone should look into if
you're the owner there, it does this ephemeral connection so that the
broadcaster or the sender retains some privacy.  So, trying to hide your IP
address and keep your transactions less linkable.  And so, that came out in
Bitcoin Core version 31.0.  But there were some scenarios in which the
privacy, I don't want to say guarantees, but the privacy promises inherent in
privatebroadcast weren't necessarily bulletproof and there were some leaks and
fixes, and the feature was marked eventually experimental.  Any comments,
Murch?

**Mark Erhardt**: Yeah, I think we should have marked it as experimental from
the get-go in hindsight.  The idea was so compelling, I think that maybe we
got a little ahead of ourselves with that one.  I haven't followed the latest
thoughts on how this project is going to progress.  I very much would love to
see a reliable way of just sort of one-step teleporting transactions to
another node on the network.  Maybe that would be sort of a sidecar program
that then has its own queue management, so that the node wouldn't behave in
any different way if it were offered back to the node or the node were
connected to by the recipient of that transaction, which I think is sort of
where some of the unexpected security problems came from.  Yeah, again, I'm
not too plugged into the latest here, but the idea is the most compelling part
of this.  I think with the way it turned out, it's maybe a little more
experimental than we initially had thought.

_Hornet Node_

Moving on to February, four items.  First one, "Hornet Node".  I think on the
Optech Podcast and Newsletter, we covered a few different things around Hornet
Node.  So, one that we highlighted here in February was Toby Sharp, who's the
author of Hornet Node, announcing this highly parallelized UTXO database that
he used for Hornet Node, which is his implementation that is spec-driven.
Yeah, so he has this experimental client, he has this executable specification
of consensus rules, which I think we've talked about previously.  And he also
has this separate UTXO data structure.  And in his benchmarks, Hornet Node
revalidated mainnet chain in 15 minutes compared to 167 minutes for Bitcoin
Core v30.  At the time this experiment was head-to-head, both of them skipped
script and signature checks.  And then, we followed up with in April, he
completed the specification of block validation rules but did not include the
script execution.  We had him on Brink's engineering call as well.  And so, if
folks are interested, he gets in some of both of these components in that
discussion as well.  And I think we've had Toby on the Optech Podcast, as I
mentioned.

**Mark Erhardt**: I think it would be really nice if we had a formal
specification of the Bitcoin protocol.  I don't know how easy it is to get all
the way there.  Yeah, so there are actually several different projects, I
think probably we have more later, that had been working towards that,
starting from different approaches.  There have been also way more
implementations that started from scratch or were building on the Bitcoin
kernel project in order to get to more Bitcoin node implementations.  I think
that's generally a good thing.  Many bugs have been discovered.  We have also
had the situation that, yeah, generally security has been a completely
different game this year than prior years.  So, there's maybe also a lot more
work for any one node software to become actually fully secure.  So, yeah, as
before, there remain trade-offs to people pooling resources to build one best
infrastructure node software versus to have many different projects that try
to aim for the same.  But yeah, having a spec would not hurt.

_OP_RETURN statistics_

**Mike Schmidt**: "OP_RETURN statistics".  As we all know, Bitcoin Core v30
relaxed its default relay limits on OP_RETURN outputs.  We had almost two
years straight of discussing this.  So, what this post that we covered did was
Anthony Towns went back and covered about 20,000 blocks, spanning since the
release of v30.  And of 24.4 million transactions with OP_RETURN outputs, just
under 400 exceeded the previous 83-byte limit, which accounted for about 0.44%
of OP_RETURN data.  And 61 transactions had more than one OP_RETURN output
because there was two changes, one multiple OP_RETURNs, and one would be the
default limit being raised.  So, Murch, does this settle the OP_RETURN debate,
or is it too early to say?

**Mark Erhardt**: I mean those numbers are really old.  I think it would be
good to take another look at them over the year.  There definitely has been a
lot of data in blocks that was from OP_RETURNs.  I still think that probably
the vast majority of them were tiny and would have been allowed before.  The
runes stuff that uses it is not particularly big.  I also think that there
might be an interesting turn of events here, where larger signature schemes
and maybe also a lot more transaction volume, because people want to rotate
their UTXOs, will lead to this sort of usage of blockspace taking a third-row
seat.  I said it.  Thanks for joining us.

_Dust attack mitigations_

**Mike Schmidt**: "Dust attack mitigations".  So, a dust attack is when
someone sends these little penny amounts to lots of different addresses hoping
that you or others spend that dust later with your other coins and link them.
The way that wallets normally handle this is by labeling or locking the dust
in some way, but that can potentially be lost when a wallet's restored or you
move devices, or however your setup is.  So, Bubb1es proposed disposing of
this sort of dust for good by being able to spend the whole dust output to
fees with an OP_RETURN output.  That idea became BIP451, which was merged in
May.  Murch, should wallets be doing this sort of thing automatically?

**Mark Erhardt**: Probably not as the default behavior.  I would say that it
would be fine if a wallet were configurable to do this.  Generally, if you
have an output script that gets dusted while you still have funds on it, you
should probably just sweep it along in the same transaction, unless it costs
more to spend the UTXO than you get out of it.  And if it's dusted after you
have no other UTXO on it, I think this is actually a pretty nifty way of
taking care of that UTXO.  If you are sure that you intend to never spend it
later, to burn it to an ash OP_RETURN is a convenient way of removing it from
the entire UTXO set and to not make that question pop up later again when you
re-import the wallet elsewhere.

_Descriptor extensions_

**Mike Schmidt**: "Descriptor extensions".  This is the last item for
February.  Descriptors are these strings that tell a wallet which scripts and
addresses are yours.  There were several extensions that we covered in Optech
Newsletters this year that were proposed.  Craig Raw was involved with a lot
of these.  He proposed silent payment descriptors for silent payments, so sp()
descriptors.  This is BIP392.  He also proposed annotations, which is a way to
attach useful metadata to a descriptor, and that is now BIP393.  And we also
had Craig on last week for his newest one, which is this idea for a canonical
form, so there's one deterministic way to write a descriptor.  And so, there's
some ordering that we got into with him last week, I believe it was.  We also
talked earlier in the year about rawtr(), which would expose a taproot output
directly; that's BIP394.  We had a discussion about specifications for making
the taproot keypath unspendable, which is somewhat related.  Yeah, so
descriptors keep growing, Murch.  Is there a risk wallets end up supporting
different subsets and stop interoperating?  I guess that's the whole point of
these discussions and what we're trying to prevent, but I guess, yeah, I don't
know if there's actual deviation going on now.

**Mark Erhardt**: I believe there is so far no actual deviation, and I think,
for the most part, this is just a huge improvement over every wallet having
their own approach to backing up wallet patterns.  So, maybe this is a type of
standard where just describing some of the best practices in a good-enough
manner leads to everybody converging on the same thing.  And that gives us
interoperability between different wallets and covers all of our needs.  So,
far it looks like it.  I think the descriptor thing has been a huge success so
far.

_Summary 2026: Vulnerability disclosures_

**Mike Schmidt**: That brings us to our first featured summary or our call-out
from the newsletter.  This category was vulnerability disclosures, which was a
big one this year.  We had more than two dozen disclosures that we covered
in 2026.  I think probably in the spectrum of Bitcoin software, that's a
little bit of a drop in the bucket.  We covered the most sort of high-profile
ones, I guess.  Three different themes.  Obviously, we saw that security
releases became frequent.  I think Gustavo gets into these every week now on
the podcast.  Several projects changed also how they ship and disclose these
fixes, including Bitcoin Core.  And obviously, the component of LLMs, AI,
helping to find some of the bugs, 'some', probably close to most or all of
these.  The one that stands out as maybe the tip of the spear here, COLDCARD.
This is back to the end of July, although it seems like a year ago, where
attackers stole funds from wallets whose seeds were generated by COLDCARD
hardware signing devices that didn't use randomness.  I think we attributed
the theft in some counts of near 1,800 bitcoin being lost to the bug.

We tried to throughout our newsletters name the discoverers who we think made
a reasonable effort to minimize harm to others, and we thank them on our
Responsible Disclosures Topic page.  There are a ton that we could get into
here.  We had Rob Hamilton on a few months ago, when this was closer to
happening.  He was locked in on that with Red Team, a group of folks that
are/were both uncovering these proactively and disclosing these.  There's
Project Loupe that we covered, which is another initiative out of Spiral, that
was doing something similar, scanning repositories, reporting things
responsibly.  So, it was great to see the ecosystem's immune system react in a
decentralized way to help mitigate this.  I think we've talked about, maybe
not necessarily on the show, but more broadly, the challenge of being able to
combat some of this with not having access to the frontier models.  And so,
that's been frustrating.  I know folks jumping to open models, open-weight
models, Chinese models and things like that, cobbling things together.

So, kudos to all of the different Red Team, Loupe teams, but also all the
maintainers that have to deal with the influx of this, some of it slop, and
some of it actual security vulnerabilities.  So, kudos to all involved there.
Murch, I think you stepped away?

**Mark Erhardt**: No, I'm back.  I just turned on the heat here.  It's kind of
cold in California today.  Yeah, I think this is basically closely related to
what I've been saying earlier.  Obviously, everyone is aware that the AI and
LLM situation has completely changed the game regarding security.  There's
been tons of efforts across the ecosystem between the Red Team, the Project
Loupe and tons of individuals pointing clankers at all sorts of projects to
find all the obvious, and not so obvious, security issues that led, of course,
on the other side to a huge amount of reports to go through, which was a whole
other thing to learn how to best approach.  And, yeah, I know Rob has a
low-orbit iron cannon of clankers that he is currently pointing at various
projects for the migration debate.  But yeah, it's just a different world this
year for security engineering.

_nVersion nonce space_

**Mike Schmidt**: Moving on to March, we covered the nVersion nonce space
topic.  This is, maybe to dig in, miners find blocks, they change different
fields in the block header and hash again and again.  The more bits that the
hardware itself can change on its own, the less often it has to go back to its
controller for new work.  So, Matt Corallo proposed reserving 24 bits of the
header's nVersion field as extra nonce space for miners up from what it was
before, which was 16 bits, which lets the mining hardware try 256 times as
many headers before it would need to go ask for new work.  This was published
eventually as BIP323.  Murch, 5 bits left for software signaling, is that
enough?

**Mark Erhardt**: Well, I hope so!  This year, there were several soft forks
that very much flew under the radar that were occupying some of those
signaling bits for some time.  I think if we hadn't reported on it and others,
many people wouldn't have even noticed that we were signaling for, I think,
five soft forks this year.  So, yeah, for the most part, if you look at the
history of Bitcoin, we've never had all too many soft forks actually get
traction at the same time.  Yes, there were many ideas floating around at many
times, but I think five serious attempts to activate something in parallel
should still be plenty in the future.  And if not, we can probably come up
with a solution.

_Splicing, taproot channels, and zero-fee commitments_

**Mike Schmidt**: Next item from March, "Splicing, taproot channels, and
zero-fee commitments.  These are three different Lightning features that made
it into the spec this year.  Splicing was merged in March, and that lets peers
add or remove channel funds without closing the channel, which is pretty cool.
Then, in May, the spec added simple taproot channels.  This uses MuSig2 to
make cooperative closes smaller and more private, also very cool.  And
zero-fee commitments, which leave the fee payment to a child transaction so
that two peers of a channel no longer need to agree on a feerate.  Couple of
other things here from our March coverage.  The merged splicing text covers
continuing to use the channel while a splice is unconfirmed, and fee bumping a
pending splice, very cool.  Unfortunately, I think a lot of this is getting
overshadowed by our discussion of cryptographic upgrades, but we want to
obviously acknowledge this very cool layer two work.  Murch, any comments?

**Mark Erhardt**: Well, I don't know, it's kind of sad how long it took for
things to roll out with taproot.  It was active for five years just a few
weeks ago.  And finally, now that we've made changes to how we propagate
transactions on the network, a lot of the discussion around how to reshape
channels, so they make the best use of being able to blend in with other
pay-to-taproot (P2TR) payments.

_Argo, BLISK, PIPEs v2, and Binohash_

**Mike Schmidt**: Meanwhile, we'll jump back to our next item, which is,
"Argo, BLISK, PIPEs v2 and Binohash".  So, given Bitcoin's restrictive
scripting and also the urge that much of the community has to innovate, you
get some weird things that squirt out when people get innovative.  You had
Argo from Liam Eagen and company, which is a garbling technique that they say
enables over 1,000 times more efficient verifiers for BitVM-style contracts.
I think at the time, they noted that building those verifiers was actually
left to later work.  We had Oleksandr, who worked on BLISK.  This compiled
AND/OR policy gates into one public key, and a spend needs just a single
schnorr signature.  So, that's pretty cool, and also has the benefit of, I
think, only the signers see the actual policy.  And then, we had PIPEs v2 and
Binohash to round this out.  One of those uses witness encryption and the
other is a hash function built inside Bitcoin Script.

So, again, each one of these could probably be and is its own Twitter Space
and podcast.  I invite you all to dig in deeper on some of that.  Yeah, I
guess, what do they say?  The theory of constraints, or something like that,
you get creative solutions when you have a restrictive and slow-to-move
ecosystem.  So, this is exhibit A for that.

_Summary 2026: Silent payments_

Next featured summary, silent payments.  So, silent payments is BIP352.  This
lets a receiver publish one reusable address, or something sort of resembling
an address-like thing, without the payments to it being linked onchain.
Several wallets could already send to these addresses and a lot of what we
covered this year actually went at the harder part, which is the receiving
side.  So, in order to receive, you have to check that every eligible or
potentially eligible transaction, you need to see if it's paying you.  So, in
2026, we got a bunch of new specifications.  There was a libsecp256k1 module
for it, and there was a bunch of faster scanning servers.  We had Sebastian
Falbesoner describing how a block filled with outputs could potentially take
several minutes to scan, so there were some limits put in place on BIP352.
There were three new BIPs, including Craig Raw's BIP392 for descriptors, we
talked about that; 393 for recovery; 376 for PSBT fields needed to spend
silent payment outputs, so a lot of innovation here.  July was actually when
that silent payments module got into secp.  That was in 0.8.0.

We had wallets that send.  We had Nunchuk; there's an Electrum plugin; there's
a Breez SDK that added support.  Sparrow added receiving support, including
for airgapped hardware signing devices; Ibis wallet added receiving; Bull
Bitcoin added experimental sending and receiving.  There's scanning servers.
We talked about Frigate that will scan on behalf of wallets, which is pretty
cool.  There's some interesting innovation that happened around there.  We had
some shows with Craig Raw that we talked about that.  We talked about light
clients, we talked about some research around this.  So, average_gary
proposing that you could pay miners to silent payment addresses directly from
the coinbase.  That was pretty cool.  There was discussion from Oleksandr
again about how MuSig2 or FROST signers could jointly send a silent payment.
So, a lot of different innovation there.

**Mark Erhardt**: So, we've been discussing a lot about the confidence of
secp256k1, or our confidence in it.  And one of the interesting things or
unfortunate things in regard to silent payments is, so if the discrete log
problem for secp256k1 can be solved, that means that people can calculate
private keys from public keys, right?  So, for silent payments, the payment
instruction is two public keys, a scan key and a spend key.  And obviously,
the spend key is used to authorize the payment.  The scan key is sufficient to
find your outputs.  And whereas when you derive a sequence of addresses with
an xpub, the steps in between include hashing, and it is not necessarily
possible, once any one of those private keys is found, to go back and forth on
that chain and to find the other ones.  So, if these keys ever get breached,
an xpub still remains unconnected for the observer.

With silent payments, once the scan key is breached, anyone that can do so
finds the entire wallet cluster, right?  So, if you're concerned about
secp256k1 not remaining secure in the next couple of years or decade, and
whether that's via cryptographically-relevant quantum computers potentially
ever being invented, or the curve just not being as secure as we used to think
it was, and someone being able to use classical methods to find a private key,
with silent payments, you will immediately also leak your entire transaction
graph and wallet cluster once it gets breached.  So, as much as I love the
idea of silent payments, in light of the concern about the security of
secp256k1, I would also recommend people that are concerned about their
privacy, if it is inconvenient for you that someone might be able to tie
together all your outputs in the next couple of decades, maybe silent payments
is also no longer the right thing for you.

_Payjoin_

**Mike Schmidt**: Moving on to April.  Starting with, "Payjoin".  So, in
payjoin, you have a receiver who also contributes an input to the actual
payment, which the whole point of this is to break the usual assumption that
every input belongs to the person spending or sending.  It was a bit of a
mixed year, I guess.  On the research side, you had Armin analyzing how
differences between the spender's and receiver's wallets can let an observer
divide a payjoin's inputs and outputs by owner and potentially recover the
payment amount.  On the adoption side, you had Payjoin Dev Kit releasing its
first stable version, yay!  And Bull Bitcoin made payjoin the default for
their exchange orders from its mobile wallet.  But also at the same time, you
had BTCPay Server removing its payjoin support.  I believe we talked about
that even last week.  So, great initiative, kind of a mixed bag this year.  I
know things have progressed.  You have the stable release supporting both
protocols, BIP78 and BIP77, which is great.  Murch, is payjoin's privacy only
as good as the two wallets looking alike?  What does it mean for payjoin that
you have things like BTCPay Server, which was one of the big BIP78 receivers,
pulling their support, at least temporarily?

**Mark Erhardt**: Yeah, I think payjoin is still a pretty cool technology.
Generally, we as an ecosystem have to work on reducing the fingerprints of
wallets for payjoin to be as effective as possible, but I wouldn't say that
it's not useful.  I think it's still something that we should work on, it's
just not on the top of my stack right now.

_Onion message and channel jamming_

"Onion message and channel jamming", we combined a couple of things here;
onion messages being how Lightning nodes pass messages around for things like
offers, and nodes relay those for free.  In April, we talked about Erick
Cestari and how attackers could potentially jam these onion messages.  They
could flood the network until peers hit their rate limits, and at that point
they could start dropping legitimate messages.  He offered some mitigations.
There's some discussion that we've had over the years on this sort of
mitigation as well.  It's related to channel jamming, which has had a lot of
research over the years.  The Lightning spec later added a feature bit for
nodes that accept onion messages only from channel peers to potentially
mitigate that.

Then, on the channel jamming front, the payment version of the same exact
problem, but with payments instead of just messages.  This is LND implementing
an experimental log-only version of the reputation scheme that we had a
simulation coverage of last year.  Antoine Riard also proposed a contract that
would charge fees based on how long a payment is held.  And then, also from
some April coverage, the spec does not enforce a maximum onion message length,
and that let an attacker get more reach out of each message when doing these
sorts of potential attacks.

_Cluster mempool_

"Cluster mempool".  We saw Bitcoin Core v31.0 include cluster mempool.  The
implementation was completed last year.  31.0 was the first version available.
What this means is your mempool now groups connected transactions into
something called clusters, which is different from previous mempool behavior,
in which you had ancestor and descendant limits.  You now have this idea of 64
transactions and 101,000 vbytes limiting these clusters, as opposed to just a
direct chain of ancestors and descendants being sort of a limitation.  And
also, replacements are now accepted if they improve the mempool's feerate
diagram.  So, I believe this was probably last year, but Pieter Wuille had a
great Delving post on this and a bunch of research around that.  31.0 in
Bitcoin Core also removed the CPFP carve-out, extended the 1p1c
(one-parent-one-child) package relay.  What else?

We talked, maybe it was earlier this year, about Pieter Wuille's
spanning-forest linearization algorithm.  32.1, AJ Towns replaced the per-peer
rate limit on transaction announcements with a global limit, and that backlog
is ordered by cluster mempool rules.  We had Abubakar also doing some
cluster-mempool-related items, coming up with a mempool-based fee estimator
that uses the chunk feerates, and Murch has his hand up.

**Mark Erhardt**: Yeah, I think cluster mempool was a great success in the
sense that nobody had talked about it.  So, the transaction propagation and
replacements and managing of unconfirmed transactions of many nodes changed
completely and it didn't cause any issues.  And where this is great is, let's
say we do have a blockspace market that is in a lot more competitive for some
reason in the next year, I think we're set up way better for that in the
future.  And so, it'll make it both easier for replacements to propagate
across the network and we can now work on packages being relayed on a network
more reliably.  Well, currently, we can already propagate a two-transaction
package with one parent and one child, but we can now think about bigger
packages, ancestor package relay or something like that.  But either way, the
feerate estimation and block building will remain fast, even if there's a lot
of churn, and at least that part of future-proofing has worked out fine.

_Nested MuSig2 for LN nodes_

"Nested MuSig2 for LN nodes".  So, ZmnSCPxj proposed using nested MuSig2 to
create this idea of a k-of-n multisignature Lightning node, which would mean
that a node that needs, say, 2-of-3 keys to sign, this sort of technique could
enable that.  Obviously, the motivation is if you have larger holders that
want to provide liquidity to the LN, and want some stronger protection for
those funds than just a single hot key, you could have 2-of-3 hot keys, for
example.  The obstacle to this idea was how Lightning would handle the
revocation keys.  The proposal would change the BOLTs so nodes can create
revocation keys without a structure.  We talked about the shachain.  It's not
suitable for k-of-n schemes.  So, I don't know where this discussion has gone
since.  I haven't revisited, I believe, that Delving thread.  Maybe it's
obvious for listeners why a single hotkey would be a problem for a big LN
node.  Murch, I don't know if you have feedback on ZmnSCPxj's galaxy-brain
item from earlier this year?  Okay.

_Bitcoin Kernel C API_

Oh, here's one.  Sedited, are you here?

**TheCharlatan**: Yes.

**Mike Schmidt**: All right, "Bitcoin kernel C API", what's going on with the
kernel this year?

**TheCharlatan**: Honestly not too much has been going on with the API
development itself.  That's been pretty incremental.  But we did see a bunch
more projects using it.  And yeah, we also saw a few people experiment with it
over the past twelve months.  And I very much hope that will continue the next
year.

**Mike Schmidt**: Murch?

**Mark Erhardt**: I have nothing, but I did turn off noise suppression, so I
hope it's not clipping anymore.

**Mike Schmidt**: A little bit.  It's like when you're particularly loud, it
gets muffled.  Yeah.  You mentioned, sedited, adoption.  We covered Floresta
0.9.0, replacing their libbitcoinconsensus with kernel, and it was 15 times
faster.  And it was April, so that's why we're in April, where the Bitcoin
kernel C API item landed.  So, yeah, and for folks that aren't aware, one of
the leading contributors to this initiative is sedited, who sort of just gave
us the overview.  And I think there was another node actually.  What was it?
Yeah, last week, the exnode, the experimental node written in Elixir, built
against kernel, that we talked about, that was from Bruno, which is pretty
cool.  I think Antoine Riard has his Backbone that's also being built against
kernel, which is cool.  Kudos, sedited.

**TheCharlatan**: Yeah, I think we are at four full-fledged, full-load
implementations at this point, which is pretty nice to see, yeah.

_Compact block filters_

"Compact block filters".  These are the small per-block filters that a light
wallet downloads so it can check for itself whether a block has anything for
that particular wallet in it.  We had this idea of binary fuse filters as an
alternative to the encoding that BIP158 specifies.  And there was some
research there that showed that they can answer each query in constant time.
There's also some preliminary benchmark on mainnet blocks that showed queries
that were somewhere between 6 to 80 times faster.  But the trade-off there was
slightly more bandwidth.  We also had Optout later in the year asking for
feedback on block range filters.  So, one filter is built from the scripts of
a whole range of blocks, so then the client fetches the individual block
filters only for the ranges that match.  And I think in that simulation,
256-block ranges reduced the total download cost by about 70% to 80%; this
would be for scripts with just a few transactions in that simulation.  Murch,
any thoughts?

_Node fingerprinting_

"Node fingerprinting".  So, fingerprinting, there's these known attacks that
you can identify the same node on multiple networks, like regular IPv4 versus
Tor.  And the attack that we talked about here was comparing the timestamps in
the address messages that a particular node sends.  And this was Naiyoma
posting candidate fixes back in May.  Now, this is maybe trickier than it
sounds, because Bitcoin Core stops sharing addresses with timestamps over 30
days old.  So, making timestamps newer could keep nodes' addresses, ones that
have left, continue to be circulating.  And then, also making them older could
drop addresses too early.  So, I think we had Naiyoma on the show to talk
about that back in May.  Also, Daniela suggested keeping these timestamps for
addresses on the requester's own network and then randomly aging the other
ones.  Bitcoin Core later did fix a separate leak that could reveal a node's
clearnet listening port to a malicious Tor or I2P peer.  I don't recall what
month that was in.  Murch, any thoughts on node fingerprinting?  Some of
these, I guess we can go quicker than others, since we have 47 of them.

_P2P UTXO set sharing_

"P2P UTXO set sharing".  So, since we have assumeUTXO, you have new nodes that
can start from a snapshot of the UTXO set, and then verify the history in the
background.  But today, you have to get that snapshot from an external source.
So, there's a few people or organizations that they keep batches of these for
you to download.  But Fabian proposed a draft that would let a new node
download the snapshot actually on the Bitcoin P2P Network.  So, the snapshot
would be split into chunks, and then the node checks each chunk hashed against
a merkle root that it already knows.  So, you can download these chunks and
you can get them faster from several peers, and then verified as they arrive.
There was a bunch of back and forth on, I believe it was the mailing list, on
this topic.  And this draft actually negotiated its messages using BIP434, the
feature negotiation item that we talked about from January.  And yeah, I guess
I don't know of any recent updates to this.  I think there was some
consternation about having such a thing.  And then, there was discussion of
whether there should be assumeUTXO at all.  And so, I don't know the latest on
this.  Murch, do you?

**Mark Erhardt**: No, honestly, I do not.  I remember that it was a topic at
CoreDev, and then, I don't know, it's been only a couple months, but other
topics were the priority since then.

**Mike Schmidt**: Yes.  So, the CoreDev meetings have their summary
transcripts up on the BTC Transcripts website.  So, there were two earlier
this year, so you can find those there if you look under, I forgot the title,
Bitcoin Core Meetings, or some such thing.

_TCP hole punching_

And actually, another item that was discussed at some of the CoreDev meetings
was this idea of TCP hole punching.  And the idea here is that most home nodes
can't accept inbound connections because they sit behind some home router.
And there were some efforts to plug that with some NAT configuration at the
Bitcoin Core level, but it didn't seem like that took, many routers didn't
support that sort of opening of the port automatically.  So, in response,
0xB10C suggested this idea of TCP hole punching, where you could have two
nodes that are behind home routers open up connections to each other at the
same moment, which sort of tricks the router.  I'll use the word 'trick', some
people may object to that, into letting each other's traffic through.  But
that only works with certain kinds of routers.  It does work but this is more
like research, but this would end up with a Bitcoin P2P Network where you
could potentially have more honest nodes that you could reach, and it's harder
for attackers to either eclipse an individual node or try to partition the
network.

And so, I think we covered a follow-on discussion to this as well.  I think
there's something like five or six ways that you could do this TCP hole
punching with coordinators and handing off, and all kinds of different ways to
actually achieve this.  Murch, would you want your home node doing this by
default?

**Mark Erhardt**: Well, I think that I was very much interested in enabling
more nodes to talk to each other directly in the past.  But now, with every
day being zero-day, maybe it's not that bad when home nodes are less on the
listening side and more on the just making outbound connection side.

_Summary 2026: Quantum_

**Mike Schmidt**: Good point.  Our next featured summary item, "Quantum".
That was a big one this year.  There was a huge uptick.  I think maybe folks
have seen the graphs.  People have plotted mailing lists and Delving
discussions regarding things like quantum over time, and there's a huge spike
this year.  So, this year's work, sort of a bunch of different categories of
post-quantum discussion: which post-quantum signature schemes could Bitcoin
use; which output types would carry them; and what should happen to the coins
that are not migrated?  But sort of this same genre of discussion about
quantum, which was this sort of far-off thing that maybe is never coming, it's
hard to build, maybe easier to see.  But then all of a sudden, December came,
and similar concerns that advances in cryptanalysis could weaken secp today
without a quantum computer, led a group of Bitcoin developers, including
Murch, to make post-quantum signatures their top priority.

**Mark Erhardt**: Yeah, I mean, let's be honest, we have very little insight
into what research is like in these labs that are working on quantum
computers.  I think Google basically is the last one that really talks about
their advances at all.  And from what I understand, it's been declared a topic
of national security interest, so the government is specifically requesting
that this sort of information becomes less available to the public.  And so,
from what I understand, is it the Toffoli gates that are the actual quantum
gates?  Those are quite elusive still.  So, so far, most of the stuff that
we've been reading is not quite properly quantum yet, and we've had news of
people making breakthroughs in quantum that then turned out to be
indistinguishable from just having a random source plugged in at the front and
getting the same result, and so forth.  So, messages are all over.  Quantum
computers still seem like a hard engineering challenge to me.  And on the
other hand, we've just seen more and more people be more and more concerned
about it.

So, while I have been seeing that the AI-powered research has been
accelerating research in so many topics to a degree that is absurd, was it
three of the seven millennium problems getting suddenly solved this year; and
we know that it also has been helping a lot with chip design and other things,
where humans just had approaches to ordering stuff on chips that had worked
fine, and then an LLM takes a stab at it and does something that is perfectly
reasonable but just unusual, and gets, I don't know, 10% to 15% more
transistors on the same chip.  And so, it seems reasonable to assume that all
of this LLM stuff having access to way more context, being able to take
knowledge from other fields and recombine it into research of one specific
field, will also lead to accelerated development of quantum computers, if
they're ever possible.

So, what I had been feeling is that there were more and more people concerned
about quantum, and that it might have been getting to a point where regardless
of whether quantum computers are possible, the concern about quantum computers
had to be addressed.  And I think that's maybe where at least I was coming
from when we started this a few weeks ago, this working group, to think about
what sort of options we have and what might be a first migration step towards
a post-quantum future.  And then, very quickly in the same day, we got news of
this potentially ECC security deterioration that we also have very little
information on.  So, yeah, it's been a strange year and I'm happy how even
though we haven't really agreed on all of the design minutia, everybody seems
to agree that it's a good idea to have more secure options very soon.

**Mike Schmidt**: Yeah, it seems like there was the initial proposal from you
all and feedback and a second proposal.  And it seems like other proposals and
the Waystone proposal are somewhat converging down to, I think, basically one
point of disagreement now.  I guess this is more of a December item.  But I
don't know if you want to comment on any of that, Murch.  I know you just put
out a tweet thread one minute before we started this space, so I don't know if
you want to summarize your thoughts?  Obviously, you can't represent other
people, but where are you thinking?

**Mark Erhardt**: I'm thinking that we've been relying on a 256-bit curve for
17 years, and it's quite common in security that the primitives that you were
using that were state of the art ten years ago, you don't even use anymore ten
years later.  And I think it's just reasonable to conservatively, as
bitcoiners, altogether deciding that the new minimum for new output type
should be higher than that at this point.  I hear that a lot of people want to
be able to use the utility of the thing we've been working on and expanding
functionality on for the last 17 years, and that they feel they should have
their own choice in assessing the risk and how long they want to use the old
stuff.  So, I see us trending towards an option that keeps secp256k1 in the
new output type.  I think it would be better if we, as a network, decided
otherwise, but I'd rather have an option to use stronger security that comes
soon and becomes available hopefully within the next quarter, than dying on
that hill of not making it available.

So, yeah, I see us agreeing in the long run and doing something that is at
least a solid improvement over the current situation.  But yeah, we're
probably going to continue discussing this for a while.  Yeah, the worst of
all worlds would be to add two new output types that basically have 75%
overlap in functionalities, but everything has slightly different syntax and
semantics.  It would be just a plethora of footguns for implementers, because
they would naturally assume that things work the same way between output types
that try to do the same thing.  So, yeah, I still think that moving to
something that doesn't allow to rely just on secp256k1 is a good choice as a
system, as Bitcoin together.  If that is not able to get rough consensus, I'd
rather have something like, say, a Hashstone than nothing at all.  I mean I'm
pragmatic that way.

**Mike Schmidt**: So, we're embedding a little bit of breaking news into the
middle of our two-and-a-half to three-hour yearly retrospective here!

**Mark Erhardt**: I mean, I'm not speaking for anyone else, it's just where
I'm at with my thinking.  So, I don't know how much breaking news that is.  I
don't think many people care what I think, but yeah.

**Mike Schmidt**: Well, there's a lot of items in this featured summary on
quantum that we are not going to get into, but they all have been front and
centre with the recent AI potential degradation secp256k1.  So, I will point
you to that segment and drill in as they're becoming more and more timely.

_Testnet5_

Moving on to June, we talked about testnet5.  Just one item for June.  Pol and
Fabian proposed testnet5 to replace testnet4, one of the problems with
testnet4 being the exception that allows a minimum-difficulty block after long
gaps.  That kept getting exploited, which would cause frequent reorgs.  And
so, what comes out of that is BIP95 and testnet5, which removes that
exception, and also raises the minimum difficulty about a million times what
it was on testnet4.  And then, we had the genesis block for testnet5 being
mined in November.  I think there's been quite an interesting amount of
activity on testnet5.  A couple of other notable things on testnet5 is that it
actually enforces the consensus cleanup rules from BIP54 from block one, so
that miners can test their software against those rules.  AJ Towns also set up
a public pool for mining that genesis block that I mentioned.  And Rust
Bitcoin and Sparrow later added support for testnet5, we covered here in the
newsletter.  Anything on testnet5, Murch?

**Mark Erhardt**: I think we should also mention that Brandon Black's
rbitcoin, that's Rearden Code, had pretty early support for testnet5.  And a
bunch of the first mempool and block explorer for testnet5, and all that, I
think were running on rbitcoin.  So, there's a new node implementation that is
all vibe coded as far as I understand, with lots of architectural decisions
made by a person, and it has support for testnet5.  So, I think the age in
which other node implementations are viable might just be here, at least for
testnet.

_Summary 2026: Soft fork proposals_

**Mike Schmidt**: We jump to another featured summary or callout section of
the newsletter, this time on soft fork proposals.  I think the one that's had
the steadiest progress was the consensus cleanup, which is BIP54, that we sort
of mentioned in the testnet5 item just now, being implemented in Inquisition,
being in testnet5.  I think libbitcoin implemented that set of rules as well.
Seemingly, that's on the back burner given the cryptographic upgrades to
Bitcoin that are being discussed.  But I think before that, it seemed like it
was something that had a lot of agreement in the community and was building
slow consensus.

On the covenant side, we had OP_TEMPLATEHASH, which had a published draft BIP,
and it was also activated on signet through Bitcoin Inquisition.  We had a
couple of proposals that didn't activate.  We had BIP110.  I think everyone's
probably familiar with that.  It was eventually marked closed after the nodes
enforcing it in August split on to another chain, etc, and I don't know what's
going on over there.  But we also had drivechains, I think we had a little
note on that as well.  But yeah, I think the biggest cluster of things outside
of the recent cryptographic discussions in BIP54 were OP_TEMPLATEHASH that we
mentioned, which has BIP448.  We had Greg Sanders migrating LN-Symmetry to
that bundle and Steven Roose doing an Ark implementation using that as well.
Yeah, Murch?

**Mark Erhardt**: Sorry, I need to jump in here.  OP_TEMPLATEHASH is BIP446.
It was proposed in the bundle called re-bindable signatures, along with
OP_CHECKSIGFROMSTACK (CSFS) and OP_INTERNALKEY, in BIP448.  And I think it's
one of the packages that would give us some of the things people have been
asking for a long time with the LN-Symmetry option for Lightning channels.
And combining TEMPLATEHASH with CSFS also allows a few more interesting things
people wanted to build.  So, yeah, anyway, the bundle is BIP448; TEMPLATEHASH
itself is BIP446.

**Mike Schmidt**: Yes, you're right, my bad.  We link off to a bunch of other
discussions.  I think maybe one worth mentioning here is script restoration,
and we talked about the varops budget, the tapscript version that restores
opcodes disabled in 2010.  There was a few times I think we had Julian on to
talk about that, representing what he and others have been working on,
including Rusty Russell.  Again, there's several others we can note here, but
just jump into the newsletter and click around.  There's too many for us to
cover in this discussion.

_Formal verification_

That brings us to July.  We have three items.  First one, "Formal
verification".  We talked about this a little bit earlier with Hornet Node,
and Murch mentioned a few different projects.  But there's also some formal
verification work just generally on software, and not just specifications,
let's say.  We talked about remix7531, publishing a machine-checked proof
showing that the code from libsecp256k1 correctly multiplies scalars.  We had
Jonas Nick and remix7531 also later publishing libshrincs, a C implementation
that is getting a lot of discussion now.  And it comes with a machine-checked
proof as well.  We've had ProofOfKeags on that's doing some formal
verification work as well using LLMs.  That's under the btc-verified project.
Pieter Wuille posted a Lean proof that two timestamp roles in the BIP54
consensus cleanup proposal bound a chain's length over a given elapsed period
of time and work.  There was also discussion about Bithoven, which was a
language that compiles to Bitcoin Script, formally verified as well.  And
yeah, Hornet Node, which we talked about earlier.  Murch, do you have any
other thoughts on formal verification and spec work?

**Mark Erhardt**: It's kind of amazing that now even very early drafts of soft
forks come with formal verifications, that implementations correctly implement
a bunch of statements that have been programmed into Lean.  With all the
annoyance and danger from stuff breaking left and right, it's also pretty
amazing that we have these new tools to firm up things.

_Cross-input signature aggregation_

**Mike Schmidt**: There was an item that I think we mentioned in the soft fork
callout, but also has its own monthly callout, which is cross-input signature
aggregation or CISA.  So, today, if you have a transaction that has ten
inputs, that would typically carry ten signatures.  CISA would let those
signatures be combined, which would reduce the size of the transaction, or any
transaction with multiple inputs.  In July, Fabian posted a draft BIP for
DahLIAS.  This would be an interactive protocol that produces a 64-byte
signature for multiple keys and messages.  He later went on to propose BIP460.
That's actually the soft fork that would add CISA.  Let's see, yeah, BIP460
has the two different aggregation schemes, half and full aggregation,
published as draft BIPs in November.  I think at some point, around the
quantum discussion, there was also the idea that you could actually pair a new
taproot-like output with CISA, which would give users a fee incentive to
migrate.  And I think that's it from my notes.  Yeah, Murch?

**Mark Erhardt**: Yeah, I mean one of the interesting things about having a
bigger curve in these migration packages is that a bigger curve would largely
be able to plug into all of the things that we've built in the past
one-and-a-half decades pretty neatly.  And while it would still be a bunch of
work, of course, we would eventually be able to do MuSig2 with the bigger
curve; we might be able to do CISA with the bigger curve.  It would be hard to
do taproot with the bigger curve because the larger output script that that
would require does not fit into native segwit outputs.  So, we would have to
do a whole new segwit-like construction or a hard fork, unless someone comes
up with a great solution in that regard, to have something like P2TRv2 with a
bigger curve, unfortunately.  But a lot of the other stuff that we have been
building on top of the smaller existing curve would pretty easily translate to
the bigger curve.  So, yeah, having the bigger curve in there is really
forward-looking and paramount for the functionality of Bitcoin wallets to get
back to the current level at higher security, if that's what we want to do.

_BOLT12 offers_

**Mike Schmidt**: Next item, "BOLT12 offers".  Offers are Lightning's idea of
a reusable payment code.  These were actually in the spec since 2024.  What we
covered this year on BOLT12 was in July, the idea of a payer proof.  So, this
is a payment preimage that proves that an invoice was paid, but not by whom it
was paid.  And it can also prove that the spender requested the invoice.  LND
also began implementing offers this year, and by December, we covered that LND
had merged support for receiving offer payments, but that was disabled by
default.  There wasn't the ability to yet pay offers.  We talked about BLIP42,
specifying how an invoice request can carry a contact secret and spender's own
offer, that would let the receiver recognize known contacts and pay them back.
And then, also from our July coverage, Core Lightning (CLN) had experimentally
implemented an early draft of the payer proofs that I mentioned previously.

_Stale tip relay_

Moving on to August, we have four items.  First one, Murch alluded to earlier
under the P2P feature message, which is, "Stale tip relay".  This is if you
have two miners that find a block at about the same time, eventually one of
them is going to lose and that block will go stale.  How often that happens
can give you some information about how well blocks are propagating in the
Bitcoin P2P Network, but it's hard to measure because a block stops being
relayed once a competing block wins.  So, that information is kind of hard to
uncover.  I think there's some folks that have kept track of those kinds of
things over the years, but because it's not widely disseminated on the
network, it's hard to know what those rates are.  And so, a few folks proposed
an opt-in stale tip P2P message, and that would essentially announce recent
stale chain tips.  And that became BIP332.  And this message would actually
use that BIP434, the feature negotiation item that we talked about from
January.  And those stale tip announcements would have the stale branch's
headers.  And there was some debate that we talked about, I forget, it must
have been last month, like, do you just have the headers broadcast or do you
actually have the full block?  There's pros and cons to that, and we got into
that discussion between Antoine and AJ.  Murch, I know you're affiliated with
some of these people.  What do you have to say on it?

**Mark Erhardt**: Yeah, I think basically for researchers, it would be
interesting to get the entire block content so they could, for example, look
at whether there are any transactions replaced in the body.  It would
therefore be nice if the entire block propagated, or at least people had the
option to do so.  On the counter side, the argument is basically that making
the entire block available might very slightly change incentives of miners.
So, usually every miner builds on top of the block they have first received,
and the second competing block would not propagate past the first row of nodes
receiving the notification of that.  They would get a block at the same height
with the same level of work and store it but not forward it.  And so, you
would sort of get a fault line in the network, where one side has seen block A
first and the other side has seen block B first.  And only the nodes on either
side of the fault line would have seen both.  So, getting the headers would at
least allow all of these researchers to be aware of how many stale chain tips
there are.  And it would not allow miners to immediately switch over to mine
on top of, say, I don't know, some big mining pools might make an alliance and
say, "If I see a competing block from you, I'll mine on top of that", and make
it presumably especially easier for larger players to support each other in
that way.  So, there are trade-offs there.  I don't know if a conclusion has
been reached.

_Static Bitcoin Core binaries_

**Mike Schmidt**: Another item from August was, "Static Bitcoin Core
binaries".  This was covering some work from fanquake that announced test
builds of static release binaries, specifically for Linux distributions.  The
idea here is that right now, I guess if we take the Linux example, Linux
binaries load the C library from your operating system in addition to other
potential dependencies.  So, you can only run Bitcoin Core on a compatible
version.  And in addition to that, binaries execute some code that is outside
the binary itself.  So, there's obviously some security reasons that you might
not want to do that.  And so, I know fanquake's been working on this for a few
years, this idea of the static build removing those last remaining sort of
runtime dependencies.  I think, yeah, I said it's been a couple of years.  I
guess the work started back in 2022, and actually required several changes to
external dependencies and GCC and glibc itself.  And those test binaries for
Linux were released for bitcoind, but also the command-line utilities as well.
I don't think I had anything more on that.

I will, I guess, plug again, a Brink Engineering call we had with Mr Michael
Ford, fanquake, that did a presentation on this and some of the motivation
behind it, the benefits of it.  And I think the call to action then, as it is
now, is try these out, see how they work on your system, provide feedback.

**Mark Erhardt**: Yeah, this might be one where sedited has something to say.
What do you think?

**TheCharlatan**: What do I think of static binaries?

**Mike Schmidt**: Yeah.

**TheCharlatan**: I mean, yeah, they're the best things in sliced bread if you
ask me.  But I think the utility that they can provide people, in terms of
getting Bitcoin to run on pretty much any Linux device that you can think of,
is really cool.  That takes some serious tooling to get right, but we're
finally there now.  So, it's going to be nice to see it running on, yeah,
really old hardware.  I'm looking forward to that.

_Opt-in replay protection_

**Mike Schmidt**: "Opt-in replay protection".  This is an item that somewhat
came out of the fallout from BIP110's unsuccessful activation attempt.  So,
maybe just conceptually, when you have a chain split, a transaction signed for
one side can be rebroadcast on the other chain as well, so effectively
spending your coins on both.  So, that's the replay.  Moonsettler proposed an
opt-in replay protection as a way to make sure that a transaction is only
valid on one side of a chain split.  And the way that's achieved is that the
transaction commits to an earlier block's hash and it's only valid on a chain
containing that block.  So, an interesting idea there.  Sjors has also
prototyped a variant using a new witness version, including using the annex,
of all things, that names a block by height, and then signatures commit to
that block's hash without actually including it.  AJ Towns got into a
BIP118-style public key encoding that would avoid that new witness version,
and he and Sjors went back and forth on some ideas there.  Some cool idea,
some cool discussion.

_HWI maintenance mode_

This is the last item from August, "HWI maintenance mode".  This is the
hardware wallet interface that Ava Chow has been tirelessly working on for
many years.  Ava announced that HWI will no longer take new features or
devices beyond completing the MuSig2 support that had already begun.  So, this
release that will include MuSig2 will likely be its last, and the plan is to
archive that repository once a replacement is ready.  I think Ava named BHWI,
which is a Rust implementation that's under development, as a promising
successor.  I think that was from the Liana team, I believe.  One of the
concerns with HWI was that its Python codebase would prevent it from being
reproducibly built and therefore being shipped in Bitcoin Core.  So, I don't
know the status of BHWI and so I guess we'll see in the new year whether that
gains traction or not.  Murch, I'm going to invite you back up as a co-host.
Sorry, hard to do the recap while also inviting you.

_Summary 2026: Ark_

Meanwhile, we'll move to another featured summary.  I think this is the most
featured summaries we had in a Year-in-Review.  We had seven.  This one is
Ark.  This is the protocol in which many users can share onchain outputs
through these trees of presigned transactions coordinated by a server.  And
each user's portion of that UTXO is called a virtual UTXO, or a VTXO.  And
then, you can transfer it offchain with that server's cooperation, or you can
withdraw onchain without cooperation from that server.  There was a lot of
progress last year, but this year was really where more of it went live.  We
talked earlier this year about Arkade launching, Second opening a public Bark
server on mainnet in June.  Lightning Labs had Wavelength, which is a payment
toolkit that is sort of an Ark-like settlement layer, and that went live in
mainnet in November.  We talked about hArk back in January, we talked about
wallets from Arké and Noah that were built on Bark, the Ibis wallet had its
support for Ark as well.  Alby Hub shipped an experimental Ark back-end.
There was Ark as a channel factory.

We mentioned René Pickhardt earlier, talking about whether Ark's best use
might be batching these Lightning channel opens and closes and splices into
its transaction trees.  There was some discussion around covenants and its
potential benefits to Ark's tree structure for not needing presigned
transactions.  Steven Roose demonstrated Bark using OP_TEMPLATEHASH on signet.
There was discussion around mining and bonds.  Yeah, a lot of Ark discussions.
I'm glad we were able to pull that into a callout.  What were you going to say
about opt-in replay protection before we lost you?

**Mark Erhardt**: I think it's an interesting idea.  I think that there will
be more forks coming in the future.  One of those candidates is, for example,
that we will -- I'm turning up the gain, by the way.  Is this better?  You
said it was clear?

**Mike Schmidt**: Yeah, it got normal.

**Mark Erhardt**: Okay, good.  Well, apparently, this other browser likes full
gain and the other one is too loud.  Anyway, so having built-in replay
protection from the get-go and being able to commit to a block that is, say,
maybe 25 blocks buried, so about 4 hours old if one of the sides has most of
the hashrate, or 8 hours old if it's a 50/50 split, would allow people to
immediately have the option to securely spend only on one side, if it had been
present in both node versions that built those two networks, before the fork
is even happening.  And I think especially with concerns about quantum and
concerns about what to do with old coins, where there are very strong opinions
regarding that the property of lost coins being held up as being lost, or the
property of nobody else being able to restrict use of UTXOs, existing as two
opposing principles or positions, I think having this built-in replay
protection would be a good thing for the network.

_Babilonia and Shielded Bitcoin_

**Mike Schmidt**: On to September, we covered, "Babilonia and Shielded
Bitcoin", sort of under the rubric of privacy proposals.  Babilonia, we had
from Adam Gibson, we had a couple of shows in a row, I believe.  He talked
about this idea of a probabilistic coinjoin, where two users make a bet using
a payjoin-like transaction, that are meant to resemble ordinary payments.  And
he went on to report that those bets were potentially identifiable, because
the winner's payout was an integer multiple of their contribution.  And then,
he published a version that splits each bet into sub-bets with different odds.
We also talked about Shielded Bitcoin from Misha, Clara, and company, which is
a metaprotocol that tries to hide transfer amounts and counterparties without
consensus changes and without trusted operators, and I've seen some additional
materials being published on that over the last few days even.  Yes, Murch?

**Mark Erhardt**: I just wanted to point out that Shielded Bitcoin should not
be confused for Shielded CSV, which is similar but different.  Shielded
Bitcoin relies on this, what was it, witness encryption primitive; and
Shielded CSV is, I think, built on, what was it called, Robin Linus' idea?

**Mike Schmidt**: BitVM?

**Mark Erhardt**: Yeah, thank you.  Well, the third version of that, or
whatever.  So, basically the idea would be in both that you sort of have
validated out-of-band communication with other participants of Shielded CSV,
in which you can prove that your coins have been securely transferred to the
other party and not all of that proof would be transparently visible on the
blockchain.  It would allow for fairly small transactions that very privately
allow to make payments.

_Utreexo and SwiftSync_

**Mike Schmidt**: And I think it was actually Shielded CSV that's had some
updates recently.  So, I guess in the new year, we'll be covering some of
that.  Next item from September, "Utreexo and SwiftSync".  Utreexo nodes,
they're the ones that don't store the whole UTXO set.  They have this fancy
moon math.  They can only store roots of a merkle forest and commits to it.
And we talked a little bit about Utreexo, but also Davidson Souza's work as
well.  And the downside here is this inclusion proof.  And Davidson went on to
do some estimates that those add about 200 GB or so to Initial Block Download
(IBD), even with some of the caching that's been worked on.  And in September,
he described how Utreexo nodes can actually complete the IBD without those
proofs, instead using SwiftSync in the hints file, which identifies the
outputs spent during the sync, so that each can be treated as deleted when
it's added to this forest, similar to the application that SwiftSync might
have in IBD, kind of know-beforehand, using this hints file what to keep and
not.  So, Utreexod 0.5 actually introduced that SwiftSync-based sync in April,
and then we had some discussion already on Floresta 0.10 adding it later on.
And we actually covered Floresta last week.  Murch, anything on Utreexo or
SwiftSync?  Again, it's like each of these items could be its own podcast, so
it feels like a disservice to do it in a couple minutes.

**Mark Erhardt**: Yeah, I mean I'm still excited about either of those, and
we're probably going to see them again next year with updates and
improvements.

_Summary 2026: Major releases of popular infrastructure projects_

**Mike Schmidt**: Another call out, this time, "Major releases of popular
infrastructure projects".  We had 14 that we listed here, so obviously we're
not going to get into all of those.  Obviously, we had Bitcoin Core v31 that
brought cluster mempool and private broadcast.  We had 32.1 from Bitcoin Core
after 32.0 was not released; it's essentially 32.  And 32.1 added
mempool-based fee estimation and made version 2 PSBTs the default, among other
things.  There was some big Lightning stuff.  CLN 26.04 was one of the bigger
items that had splicing by default, Eclair 0.14 adding splicing and simple
taproot channels, LND 0.21.0 adding also simple taproot channels.  And we
talked earlier about libsecp256k1 0.8.0 adding the silent payments module.  I
really don't think we have time to get into much more of this, but yeah, we
link off to all 14 of the major releases that we covered.  So, if you're
curious about that, jump in during your Christmas break and click through
those.  Thank you to all the contributors who released these.

_Offchain contracts_

October brought us two items.  First one, "Offchain contracts".  We talked a
little bit about Adam Gibson's work earlier with the probabilistic coinjoin
work.  He also proposed LN-GAP, which is a protocol for running two-party
contracts inside a Lightning channel.  We talked with him on the show about
his example of having this sort of layer 2 chess game, and if there's a
dispute, it actually settles onchain.  And there's also discussion there
around a potential committee that would attest to whether each signed move was
published on time, so that you couldn't stall or grief the other player.
Obviously, that's a game, but I think he's doing that to illustrate the
potential capabilities of offchain contracts.

He also then followed up with Lichen, which replaced that committee that I
mentioned earlier, with actually an onchain BitVMX dispute.  And that would
let users of this layer 2 redeem single issuers' tokens for Bitcoin without
trusting the issuer, up to the amount that you had locked up in the contract.
I think we later reported on also Adam Gibson's reported switching Lichen's
dispute from the BitVMX that I mentioned to BABE, which uses garbled circuits
and takes about five transactions, not more than 20, in the BitVMX case.
Murch, any thoughts on interesting offchain contract development, largely
monopolized by Adam Gibson?

_Wallet backups and metadata_

"Wallet backups and metadata".  So, your seed words don't back up everything,
as a reminder.  So, we had several proposals this year that addressed that
additional wallet data that a seed backup alone can't restore.  Pyth proposed
a JSON format, which became BIP139, for exporting a wallet's descriptors, its
transactions, labels and PSBTs into another wallet.  And also by Pyth, BIP138,
which specifies encrypting descriptor backups so that one of the descriptor's
xpubs is enough to decrypt them.  Pretty cool.  And also lets cosigners store
a multisig descriptor from their own seed.  We covered that Liana adopted that
BIP138 scheme.  Not surprising, I think he is a developer there.  And BIP128
also defining a format for storing presigned timelock recovery transactions.
And also, synchronizing BIP329 labels through an untrusted store -- that was
something that Jakub, we discussed with him, I forget which month that was --
between wallets that share a descriptor.  Any thoughts, Murch?

**Mark Erhardt**: Yeah, I think I mentioned this before on a different item,
but there are a lot of these little things where basically every wallet has a
solution.  And then, at some point, just someone writing up something that is
close to the best practices has a very good chance of becoming an
interoperable standard.  And all of these fit into that category, where you
just have to have something that does all of these things and it's good
enough, and if someone writes up one, people start converging on just doing it
this same way.  And if everybody does it the same way, it becomes way easier
to import backups from other wallets into each other.  And yeah, so I applaud
this work.  This is great work.

_Anti-exfil signing_

**Mike Schmidt**: Moving on to November, "Anti-exfil signing".  This is the
idea that if you're using a compromised hardware signing device, it could
potentially leak your seed through the nonces that it chooses.  And the
signatures would actually look perfectly valid, but the little bits of
information are being leaked.  So, there were two draft BIPs to standardize
exfiltration-resistant signing some devices actually already support.  And so,
the idea here is that the host software contributes some randomness to each
nonce, and then checks that the device actually used that randomness.  Murch,
we had that Ledger bug this month in the randomness that it used for signing.
Would anti-exfil signing help with an honest device that has a bug like that?

**Mark Erhardt**: I believe so.  I haven't looked at it specifically for that
detail, but yeah, the idea that you have randomness from multiple sources, and
then a proof from the device that randomness was used, really helps with
issues where the source of randomness was insufficient on the hardware device,
yeah.

**Mike Schmidt**: This is another one of those, Murch, you mentioned sort of
slow adoption, slow moving of some things.  I think we noted that actually,
the first idea around standardizing something like this was back in 2020.  So,
yes, well I guess sometimes we can move fast in Bitcoin; sometimes things move
slow, unless there's a fire.

_Compact block reconstruction_

"Compact block reconstruction".  So, compact block relay is how Bitcoin nodes
pass new blocks along quickly.  If you already have the transactions in your
mempool, you only need this short little sketch of the block to know that when
you receive that block, you already have all the transactions, you don't need
to send the whole thing.  There was some research by 0xB10C back in mid-July
that the nodes that he monitors reconstructed only 1% to 5% of blocks without
having to go back and then ask nodes for those missing transactions.  And so,
there's sort of a long thread, I think, even going back to last year, on these
compact block reconstruction rates.  But in that specific instance, folks
investigating this traced it to these missing transactions being chains of
low-fee token mints that were being pushed to nodes in an unannounced manner,
and reconstruction improved basically the day that scheme or those chains of
transactions stopped in mid-October.  I don't know if there's anything else
notable.  Yeah, Greg Sanders also corroborated that.  He noted that nearly all
the transactions his node was missing was because of those mints.

Maybe related, earlier in the year, Localhost Research relaunched the FIBRE
block relay network.  Maybe, Murch, you can comment on that.

**Mark Erhardt**: Yeah, both of these are actually stuff that are being worked
on at Localhost Research.  Maybe first as an overview, compact block relay you
can think of as -- the first way of relaying blocks was to just send the
entire block with all the transactions again.  And obviously, most of those
transactions have already been seen in the mempool as unconfirmed
transactions.  Compact blocks instead is basically the header plus a list of
what's in the block, which makes it a lot more efficient, because the items
being listed is, of course, much smaller than the entire transactions.  When
compact blocks was introduced I think in 2015, that was, I think, BlueMatt and
maybe Greg Maxwell.  I don't remember who the authors exactly were; definitely
BlueMatt.  The idea here is that making those announcements would be much
quicker if we just give people the list of things to build the block from, and
they have everything in the mempool already anyway, and it would be way more
bandwidth-efficient.  And it was already designed with an upgrade hook in
mind, where the compact block relay could include a few of the transactions
that were in the block on top.

So, this is being picked up now again, because it turns out that just sending
the transactions that you were missing in order to reconstruct the block,
along with your own compact block announcement, makes it work for many of your
recipients, because they are missing exactly the same transactions that you're
missing.  Because if they had had them, they would have sent them to you on
that same connection you have with them.  Every transaction is announced once
in either direction.  So, just sending along the transactions that you were
missing yourself in the block announcement makes it work for a lot more
people, and increases the reconstruction rate quite significantly for often
very little data.  So, that's the idea that is being worked on, in one of the
upcoming versions of Bitcoin Core, is if there were only a few transactions
missing in the block when you received it, to send them along with the compact
block announcement.

Yeah the FIBRE network is back up.  I believe that we're still working on the
exact modus operandi to not get it DoSable, but still make it available
publicly.  I think there's currently just a select few connections that are
being made.  So, I hope there will be a few more announcements about that
soon.

_Mining pool payouts_

**Mike Schmidt**: "Mining pool payouts".  So, there's a cluster of items that
we covered under here.  One is 7d5x9's analysis of how decentralized mining
pools could potentially pay miners directly from coinbase transactions.  In
it, they outline some vocabulary and challenges around when a pool has more
miners than a coinbase output can handle, and being able to sort of have a
rule that ranks miners by work and lets large miners split its hashrate across
different identities and crowd out the smallest ones, that being the
challenge, right?  So, the I forgot the name of the attack, but sort of like a
large hashrate attack, or something like that.  And obviously, one idea would
be to just have one shared output with all the presigned exits, which doesn't
work because, as we mentioned earlier, miners vary the coinbase transaction
for that extra nonce space.  But 7d5x9 believes that the leaves of a shared
output controlled by a key or a threshold of keys could be a solution, but we
need a soft fork, such as BIP448, to do that.  Also, I guess related to this
mining-pool payout topic, but unrelated to 7d5x9's post, was that average_gary
proposed that coinbase payouts could be paid via silent payment, which is
pretty cool.

There was also a proof-of-concept wallet called Landfall that showed how you
could receive OCEAN payouts over Lightning.  And then, maybe tying back to the
Ark summary, we had Steven Roose who wrote that a Covenant would or could let
a coinbase output commit to an Ark tree, paying every miner who uses that same
Ark server.  Murch, any comments on coinbase payouts from 7d5x9 or these other
mining pool payout items?

**Mark Erhardt**: No, I have nothing to add.

_Stratum v2 and Mining IPC_

**Mike Schmidt**: More mining stuff.  We have, "Stratum v2 and Mining IPC".
We had a few announcements of Stratum v2.  We had the Mara Foundation
announcing Mara's first block using Stratum v2.  We had Foundry saying it had
begun testing of Stratum v2 on its pool.  And underneath that is Bitcoin
Core's IPC mining interface, which is how other programs other than Bitcoin
Core can sort of talk to Bitcoin Core about mining.  And there's a special
interface you need, because doing things like RPCs is just a little bit more
clunky and slow, especially in mining where those milliseconds count.  We also
talked about, in December, it was mutatrum who joined us last week talking
about his draft BIP for Stratum Local, for mining against your own node over
your own local trusted network.  Anything else here?

Oh, we talked about Eric Price analyzing how pool software that adjusts a
miner's share difficulty only when a share arrives can end up with some issues
with slow miner difficulty being too high, and there was some research around
that.  We had the discussion of the Stratum v2 reference implementation using
the block submission method.  And yeah, I think there's been some other
Stratum v2 adoption that maybe we haven't covered.  But it's good to see,
after a lot of work on Stratum v2, that there is some end adoption at least
seemingly coming.

**Mark Erhardt**: I thought it was interesting that some of the players that
adopted Stratum v2 cited that it would be reducing bandwidth and latency to
have different controllers do their own block templates, and thereby they were
just using it as sort of making smaller batches work with each other.  And the
other one being that it allowed them to put the block template construction on
participants, and therefore they could reduce their responsibility for the
content of the blocks, which after this whole debate about potential block
content being illegal or obscene, I thought that was an interesting reason to
adopt Stratum v2.

_Cryptography upgrade design_

**Mike Schmidt**: I am going to skip the Optech callout for the moment, and I
guess we'll tie off December with anything else we want to talk about on the
cryptography upgrade design, and then we'll jump to the Optech feature
summary.  December brought us the big item that everyone's talking about now,
"Cryptography upgrade design".  Murch already outlined some of the scenario of
folks getting together to work on post-quantum signatures and making that
their priority.  We had the NSA and Frontier Labs, followed by Apple, Google,
Microsoft, sort of vague posting/warning about potential degradation in
secp256k1 cryptography and potentially elliptic curves, I guess they didn't
name secp256k1 but just more in elliptic curves, without providing any
details.  So, a group of nine Bitcoin developers started working on proposals.
We went through some of this with Murch already, talking about
pay-to-merkle-root (P2MR), talking about SHRINCS.  We now have Waystone
proposal.  We have all kinds of other stones and hashes and combinations
thereof as different proposals now.

Murch, you sort of gave your two cents on future looking on this.  What should
we cover, if anything, on historical, or do you think this is all top of mind
for folks?

**Mark Erhardt**: Well, I'd be surprised if this was the first thing people
heard about the whole debate that's been raging back and forth on X in the
last three weeks.  But yeah, basically there are a couple, well, there are
more like four or so proposals by now, maybe five, that are all providing some
sort of position or recommendation how the Bitcoin Network could upgrade using
a new output type that would provide post-quantum cryptography options, and
options of stronger elliptic curves, to the Bitcoin Network and the Bitcoin
users.  I think where all of these proposals align is that we agree that such
an option should be available as soon as possible, and hopefully a lot of the
Bitcoin value and many of the Bitcoin users can choose to hold their UTXOs in
more secure output types.  Where it does diverge is what exactly the
composition of that new output type would be, whether to include especially
the existing secp256k1, or not to include it as a stand-alone option for
securing outputs.

So, I think we're making very rapid progress on exploring the design space and
what might be able to reach consensus or not, especially if you think about
this debate being less than three weeks old.  And altogether, I'm very
heartened how many people have jumped in, rolled up their sleeves, and are
providing input and options for what we could be doing forward.

**Mike Schmidt**: Good summary, Murch.  I'm sure we will cover many such
developments in the coming year.  Stay tuned.

_Summary 2026: Bitcoin Optech_

We can wrap up with our featured summary on Bitcoin Optech.  Interesting to
hear some of the metrics that come out of our weekly newsletter and podcast.
So, this is our ninth year, as I mentioned; 50 weekly newsletters and then
this Year-in-Review special; if you don't include the Year-in-Review special,
something like 105,000 words about Bitcoin software research and development,
roughly a 300-page book on all this stuff.  We have the podcast that we put
out for each episode as well, totaling 70 hours of audio; over 550,000 words
in transcripts; and 83 unique guests who come on to talk about their work,
their research, their projects.  We want to thank them all.  Murch, I'm glad
we've been doing the transcriptions and the podcast, because you get to hear
straight from these individual guests.  And I think that it's also something
now that the LLMs have sucked in that would be harder to be accessible if it
was just an audio format, I think.  So, I also want to thank Ms Rachel, our
human transcriptionist, for getting those out in English.

Also want to thank our translators.  So, each newsletter this year was
translated into Chinese, French and Japanese, and also other languages
received various amounts of translations.  So, I think the total, when I
counted at time of publishing, was something like 170 different language
translations for different individual newsletters in 2026.  Also, I want to
thank Gustavo who helps author the Notable code and documentation, as well as
Releases segment.  We had various reviewers throughout the year.  Murch, you
are a co-host; Gustavo is a co-host; we had several four-time appearances from
guests.  We had Antoine Poinsot on four times; we had Conduition on four
times; and Fabian on four times.  We want to thank them for their attendance,
representing their ideas as well.  Obviously, you all, the audience for
listening, including, well, I guess we're only over just over two hours today,
Murch.  But I'm sure there's people that we missed.  Murch, any parting words
for the year before we take a week off and see everybody in January?

**Mark Erhardt**: Maybe also thanks to Brandon Black, Rearden Code, for
writing the Changing consensus segment for us.

**Mike Schmidt**: That's right.

**Mark Erhardt**: And we've had other people help with both authoring segments
and reviewing.  Honestly, I haven't had a lot of chances to review the whole
newsletter in the last few months.  So, if more people want to help read the
newsletter before it goes out, we publish on Friday morning and usually
between Monday and Wednesday most of these segments come in.  And if they get
a solid read from more people, I think they'll be ever so slightly easier to
read and more accurate.  So, thank you all for your listening and reading our
newsletter, and thank you for doing all the awesome stuff that we report on.

**Mike Schmidt**: Yeah, Rearden on the Changing consensus segment.  We also
have Tuma, who's been authoring news items throughout the year; we have Kevin,
who contributed earlier in the year.  So, yeah, thank you to all Optech
contributors.  Thank you to all the other contributors.  Everybody, have a
Merry Christmas, have a happy holiday, have a happy New Year and stay glued to
your Twitter feed to see what we're going to do about cryptographic upgrade.
Participate in consensus, everyone.  Have a good New Year.  Cheers.

**Mark Erhardt**: Cheers.  Thanks for spending some time with us.

{% include references.md %}
