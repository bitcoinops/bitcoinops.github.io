---
title: 'Bitcoin Optech Newsletter #434 Recap Podcast'
permalink: /en/podcast/2026/12/08/
reference: /en/newsletters/2026/12/04/
name: 2026-12-08-recap
slug: 2026-12-08-recap
type: podcast
layout: podcast-episode
lang: en
---
Mark "Murch" Erhardt, Gustavo Flores Echaiz, and Mike Schmidt are joined by
Henri Lieutaud, Abubakar Sadiq Ismail, Kamilla Nazirkhanova, and Brandon Black
to discuss [Newsletter #434]({{page.reference}}).

{% include functions/podcast-links.md %}

{% include functions/podcast-player.md url="https://d3ctxlq1ktw2nl.cloudfront.net/staging/2026-11-8/438810652-44100-2-f84a3f8eac31.m4a" %}

{% include newsletter-references.md %}

## Transcription

**Mike Schmidt**: Welcome everyone to Bitcoin Optech Newsletter #434 Recap.
This is a big one in many regards, one of our longer newsletters, and also
some important topics.  We're going to be talking about the post from various
Bitcoin Core contributors and Bitcoin developers, talking about their
prioritization of post-quantum/PQAI signatures and prioritizing that; we have
discussion of STARK proof of the UTXO set; a census or a sort of overview of
how much Bitcoin sits behind keys that are already onchain that are
identifiable to a prospective quantum attacker; there's discussion of ways to
link a Bitcoin address to a node's IP address using wallet rebroadcast; we
have eight Changing consensus items with five of them being post-quantum
related.  We will jump right in after some introductions.  This week, Murch,
Gustavo and I are joined by four guests, three of which are here now and we'll
hear from them.  Henri, who are you and what are you working on?

**Henri Lieutaud**: Hey, my name is Henri, I work at the Starknet Foundation,
which maintains a network which is a validity roll-up or ZK roll-up, which is
Starknet.  And I do product there, so I work on putting deep cryptographic
primitives into use.

**Mike Schmidt**: Thanks for joining us.  Abubakar?

**Abubakar Sadiq Ismail**: Hi, I'm Abubakar Sadiq, I work on Bitcoin Core at
the 2140 Bitcoin Development Office in Amsterdam.

**Mike Schmidt**: Kamilla?

**Kamilla Nazirkhanova**: Hi, I'm Kamilla and I'm a cryptographer at Localhost
Research, where I work on post-quantum cryptography.

_Joint statement on post-quantum signature prioritization_

**Mike Schmidt**: Excellent.  And our fourth guest/co-host is Rearden Code,
Brandon Black, who will be joining us later on in the show.  We'll go a little
bit out of order, but we will start with the first item from the newsletter,
"Joint statement on post-quantum signature prioritization".  We have Murch,
co-host and special guest for this segment.  Murch, I can intro it or I'm sure
you've been thinking about it and talking about it.  Do you want to outline
it?

**Mark Erhardt**: How about you intro it.  I've been thinking and talking
about it, but I could use a prompt.

**Mike Schmidt**: Okay, sure.  Well, last Thursday, Pieter Wuille posted to
Delving Bitcoin, which is the link that we covered, but also several other
developers, I think nine in total initially, all stated independently that
they're making post-quantum signatures in Bitcoin their top priority, and plan
to have draft proposals out by the end of January.  Including Murch, they
signed as individuals, they say they're not speaking for any project or
company.  We have Murch sitting here as one of them.  Maybe a little bit of
the back story here is there's some reference to December 2 in the messaging.
Well, the NSA told owners of national security systems to speed up their move
to post-quantum, and discussed some of the work that frontier AI companies had
disclosed to them that potentially impacted cryptographic systems in use
today.  There were scarce tangible details.  And after that announcement,
there was a few other bureaucratic-related announcements, but also then posts
by Anthropic signed by Google, OpenAI, Apple and Google, I think I mentioned
Google, and others, essentially industry, also somewhat endorsing this vague
threat to crypto systems that are urgent enough to post that, but also they
know that there's nothing sort of imminent.  And so, Bitcoin Core developers
saw some of this, and Bitcoin developers more broadly, and the statements came
out the following day.  Murch, what happened?

**Mark Erhardt**: So, we got together to get a PQ proposal working and then
over the course of the first day of working on that, we started seeing a lot
of people running quite quickly in different directions, lots of rumors.  We
still don't have any details or concrete information what's going on, but the
second-hand and third-hand things we're hearing indicate that a lot of the
tech sector is migrating away from 256-bit stuff.  And all of you probably
have seen, or not all of you but those who've looked at Twitter in the last
few days have seen a lot of speculation.  Basically, we're saying we don't
know what's going on exactly, but if there is actually something that affects
256-bit EC curves, soft forks take quite some time, proposals need to be
written and vetted and then implemented and activated, and then people have to
actually start using it.  So, putting something in the pipeline now, if we
don't need it later, is better than not putting it in the pipeline now.

We have an initial idea of what we would be going for.  We're trying to
straddle sort of a combination of something that is not too complicated so it
can be implemented relatively quickly, that has components that are very
similar to what we've been using so far with the P-521 curve, which is also
based on a prime number and would basically be able to drop into a lot of the
cryptographic libraries pretty quickly.  That has to all be vetted and one of
the dangers is mistakes in implementations.  But that is very close to what
we've been building on for 15 years.  And then, as a fallback, we are
including SHRINCS, which people have been working on for the last two years,
and it has extremely conservative cryptographic assumptions.  So, we feel that
in the case that elliptic curves in some manner are generally considered less
secure than we previously knew, it would be a great fallback for people to
have in their script tree.  But the P-521 leaves would be much cheaper to use
and presumably much more secure than a 256-bit curve against any new
revelations, should there be any.

So, this is a proposal to have in the pipeline.  We posted a more concrete
idea yesterday on Delving, so we would love for people to take a look and give
us their initial gut check.  We've already collected a bunch of feedback from
yesterday and today.  So, yeah, we'll have to find a way to maybe make people
aware of what feedback we've already received.  We've gotten a lot of
duplicates, obviously.  So, we're discussing what we want to do.  We're also
still interested in more feedback.  This is at a stage where we have a rough
draft.  SHRINCS exists, the BIP, and there's the BIP360 so far, but the other
BIPs have not been written so far and we are just starting out with that.
We're working on some very rough experimental implementations.  So, right now
is a very good time to still provide feedback and let us know whether this is
working for people, and whether they agree with our approach under our assumed
understanding.

**Mike Schmidt**: So, Murch, last week we ended up covering just the
announcement to work on this.  And yesterday, you mentioned that there was a
sort of design that was articulated on Delving that was obviously after the
newsletter that we're talking about, today's cut-off, so we did not cover
that, but I do think it's worth talking about a bit more, revealing some of
the decisions that you all are thinking would be valuable in such a series of
proposals.  You sort of jumped in on a couple of those, but maybe going back a
bit high level on what you guys put out yesterday?  Talk maybe from the top
down.  We're talking about a new output type, and then maybe we can get into
the different branches or how each side of that would work, segwit version,
things like that.  Are you comfortable talking about some of that at a high
level?

**Mark Erhardt**: Absolutely, yeah.  So, we put out a first sketch of our idea
yesterday.  That's very much a request for comments.  We are building on top
of pay-to-merkle-root (P2MR), so while a lot of us had been previously
considering doing something pay-to-taproot (P2TR) v2-like, we are not pursuing
that at the moment.  The construction is without a keypath just a script tree.
We are so far thinking that we would propose to introduce two new leaf
versions.  So, tapscript is a leaf version which introduced schnorr
signatures, of course.  And these new leaf versions would, on the one hand,
introduce a signature with the P-521 curve, a 521-bit elliptic curve, that is
very like our previous elliptic curve stuff.  And then, the second leaf
version would introduce SHRINCS and also allow the use of SHRINCS in hybrid
with the P-521 elliptic curve.  So, you could rely on both of these new
signatures.

One piece of feedback that we've gotten the most is that people were like,
"Hey, throw secp into that mix, either as a pure or as a hybrid", so we're
currently talking about how that fits with what we're trying to do to make it
as lean as possible and as secure as possible, and especially under the
working assumption that there might be something with 256-bit EC that we don't
know yet.  So, right now our working assumption is that the security is
reduced from what the original was, but we don't know anything.  So, we're
preparing to be in a good position once we learn more.  The two leaves would
basically mean for each of the scripts in the tree, you can choose either type
of version.  So, you can have leaves that are P-521, and you can have leaves
that are SHRINCS or SHRINCS hybrid, and you can mix those in the tree.  The
main idea is we add a tripwire to the elliptic curve leaf version, which would
disable use of that leaf version if the elliptic curve, the 521 curve, is
shown to be broken by someone spending a NUMS point, a point for which nobody
has the private key, only the public key is known.  This would disable that
leaf version and I'm going to try to explain why that is a crucial part of our
design.

The idea that from the get-go, the leaf version that is EC-only is rigged with
a tripwire, means that safe usage requires everyone to have a PQC fallback.
We are worried about EC at some point breaking either due to quantum computers
or due to this new attack on elliptic curves that we don't know about yet.
And if that were the case, we would like everybody to have their coins saved
by having a PQC fallback.  By rigging the elliptic curve leaf with a tripwire
that would disable it if it's broken, we can state unequivocally from the
beginning, you cannot rely on only that leaf type being present because it
might go away, so you must have a PQC leaf.  This is a design where we think
hopefully for the next years, we could safely use the elliptic curve and it
would pretty much work a lot like what we're used to.  But in case it ever
breaks, everybody should have a PQC leaf and can safely migrate their coins,
because migration has been a huge concern, just talking about how many people
have been considering what to do with all the coins that are lost and so
forth.  But at least for this new output type, we could construct it in a way
that would make migration sort of built into the design that it is safe in
case the old assumption breaks, because everybody is already prepared.

So, that's sort of the thinking that we have so far.  Again, we've received a
bunch of feedback already that maybe hybridization with secp256k1 would be of
interest, and we're currently discussing that.

**Mike Schmidt**: On the tripwire point, so anything that is that leaf version
that does not include SHRINCS would then be disabled; is that right?

**Mark Erhardt**: So, when you use tapscript right now in P2TR, you just say
there's a byte that indicates which version of the script language you're
using.  So, in P2TR, that is currently tapscript.  For example, the Great
Script Restoration we talked about a while ago was introducing a new leaf
version in order to have a new language there.  We are using the same
mechanism here.  We're proposing to introduce two new script versions and two
new leaf versions that would basically just use OP_CHECKSIG in a different
manner.  In one, OP_CHECKSIG would expect a P-521 signature that is
trip-wired, as I said.  In the other one, we would expect a SHRINCS or a
SHRINCS hybrid signature.  And by including the tripwire at consensus, we're
basically showing we don't have hands on the wheel.  Any third party that has
a powerful enough computer that can break ECC can disable this leaf version,
so you'd better have the other leaf version too.  So, you can build trees
however you want.  You should include at least one version that has SHRINCS or
SHRINCS hybrid, and then you can have all the other leaves that build on EC
that would hopefully quite quickly be updated to multisig support, and other
things that we love and cherish.  But in the case of it breaking, you have a
PQC leaf and you can recover it.  You just have to pay a shit-ton of block
space to do that signature.

**Mike Schmidt**: So, because there's no guarantee of future soft forks, if
the soft fork were activated, the tripwire is included as a sort of, I don't
have a better word than 'threat', that this could be tripped and this could be
disabled, therefore you'd better have something with SHRINCS in your tree
somewhere, right?

**Mark Erhardt**: Basically, the message is the only way to safely use the
output type that we're proposing is to have a PQC fallback.  So, we would be
worried about people just implementing one.  And due to not knowing about the
nature of how elliptic curves may have been impacted, it would feel funny to
us to roll out something that is based on elliptic curves without urging
people towards also having the PQC fallback.  And we started out in the first
place because so many people have been starting to talk more about quantum
computers and we want to have a response to that.  So, basically we're urging
people to have a PQ fallback in their scripts and then if quantum computers
are not going to substantiate, which is the position many people take, then we
can just happily use P-521 forever.  But if it's classically broken, the PQC
thing is also probably going to remain secure, because it's based basically on
SHA not being broken, yeah, I think preimage resistance.  Maybe Kamilla can
correct me here.

**Mike Schmidt**: And there is no guarantee that the threat is there, and
hopefully anybody creating wallet software would obey that threat.

**Mark Erhardt**: Please don't call it a threat.  Basically, the tripwire says
this will go away eventually, we just don't know when.  And because we have
already marked it as this may go away, you have to have something else.  It's
not a threat, it's just a design decision.

**Mike Schmidt**: Makes sense.  I guess the alternatives would be you publicly
can see that there's another path, but that adds its own overhead, of course,
and privacy implications.  Or you have somebody like Henri here do some crazy
ZKP stuff, which is probably not in the cards for proving that you have a
SHRINCS path or whatever.  So, in lieu of those options, the tripwire is the
approach here.

**Mark Erhardt**: This is currently what we're thinking.  We're very much
looking for feedback on it.  A lot of people have been asking questions about
the tripwire.  Why have one in the first place?  What are we trying to
achieve?  People wanted to opt out of it, and so forth.  I think this is a
discussion worth having, whether that makes sense.  I think it might also be
difficult to explain our thought process very well.  I hope I managed in some
ways.  But yeah, so this is our initial sketch of a proposal.  We haven't
written BIPs yet.  We're just starting to have some experimental
implementations.  And as you can see, it's a lot earlier than January.  So,
you can see we're trying to move on an accelerated timeline.

**Mike Schmidt**: Yeah, and get feedback.  I know that Rob Hamilton had a
Twitter space yesterday that you and BlueMatt were on for about an
hour-and-a-half of sort of discussion and questions and answers.  So, if
people are curious of more of the details, I guess they can listen to that.
What should listeners be aware of next?  I guess there'll be some back and
forth for some period of time?  Maybe there's not necessarily a blueprint, but
I guess review is welcome as a next step, is that right, Murch?

**Mark Erhardt**: Yeah, just please throw your questions at us or please visit
the Delving thread optimally.  See if your question has been asked already.
If not, please add your questions, comments, feedback, concerns.  There are
also discussions going on everywhere else, mailing list and Twitter and
probably tons of smaller groups that are chatting.  So, yeah, we're just the
first few people that decided to spend some time on this, and we're very much
thinking that this will quickly become an ecosystem-wide effort.  So, there's
enough work.  Please feel free to offer yours.

_STARK proof of the UTXO set at block 972,500_

**Mike Schmidt**: Excellent.  Thanks, Murch, we can move on.  We're going to
jump to the STARK proof item, "STARK proof of the UTXO set at block 972,500".
We have Henri on who introduced himself earlier.

**Mark Erhardt**: Sorry, may I say one more thing?  I think that last sentence
came out wrong.  I should say we're the first ones working on this new idea.
There have been people working on PQ for the last two years, and obviously we
couldn't move in four days on this like this unless they had done all this
work already.  So, shoutout to the people that have been working on it
already.  I don't want to take credit from them.  I'm just saying we've been
working on putting together a set of proposals in the past few days.  Sorry,
Henri.

**Henri Lieutaud**: No worries, man.

**Mike Schmidt**: Henri, I think our listeners are very familiar with the idea
of IBD (Initial Block Download) and basically building up the UTXO set in, I
guess, a traditional way.  But now, we have things like STARK proofs, and you
guys have been doing some work around that.  You mentioned your day job, I
guess.  And some of that technology could be used in various places in
Bitcoin, and you guys have an idea of how to do that for the UTXO set.  So,
how does this contrast with traditional IBD?  What's going on here?

**Henri Lieutaud**: Yeah.  So, I think zero-knowledge proofs (ZKPs) generally
are a really interesting cryptographic primitive that can be applied in very
different ways in blockchain settings, but also outside of the cryptocurrency
world that can be used on a very wide variety of topics.  It just so happens
that the crypto industry is the main industry where people want to collaborate
but still are paranoid enough that they don't trust each other, and so they
want to see mathematical proofs for things that are happening.  And that's why
we're seeing their usage pop up here more.  And so, basically, ZKPs enable one
person to prove that they computed something properly, and to convince
somebody mathematically that they did that computation properly, without the
second person having to recompute everything.  And that has several
applications.  One is in the privacy field, not going to go into that.  The
other one is to enable saving time, right?  So, the person verifying the proof
saves a lot of time compared to recomputing everything.  And so, as such,
there are many ways to use this.  And the one thing I was trying to do,
because it's been an interesting thing for me, was to prove the correct
execution of Bitcoin.  At the end of the day, when you run a Bitcoin node,
what you want to verify is that you have a correct view of the current UTXO
set; you want to verify that you know which coins are available to be spent so
that you're able to process new blocks as they come.  And ideally, you want to
do this fast and at a low cost.

So, what I set out to build was a ZKP that somebody had computed the chain, up
until a certain height and reached a specific UTXO set, so that anyone who
wants to run a Bitcoin node can just use the proof, download the UTXO set,
check that they match, and then get going.  So, how does this contrast to IBD?
I'm not super-familiar with IBD, so correct me if I'm saying something stupid
here.  But my understanding is that the way you would do a fast initiation of
a Bitcoin node at the moment is by downloading the UTXO set at a specific
height, which is written inside of Bitcoin Core for fast sync.  And so,
there's a lot of things at stake in setting those block heights and setting
those hashes for the UTXO set at those heights.  The project I'm working on
aims to make this trustless and anyone could come up with those snapshots and
enable people to sync from there.  At the end of the day, it makes the stack a
little bit more trustless, and if you pull the thread long enough,
coordinating around having those snapshots in Bitcoin Core is a lot of effort.
If anyone can produce those proofs, then you can imagine having them way more
often.  So, there's a lot of ways, a lot of directions this could go into.

I think another interesting aspect of it is you could run a Bitcoin node
without having the full UTXO set as well.  You could just download some subset
of the UTXO set to verify what's in it.  And I think one of the things that I
was thinking was interesting was also you probably can run nodes that you run
very sporadically.  They don't need to be on all the time, just need to
receive proofs regularly enough.  And so, I think this is something that can
be used for Lightning quite efficiently, because one of the issues with
Lightning, as far as I understand today, is if you want to make sure your
coins are safe, you need to have a node running most of the time, so that if
the counterparty exits the channel, you get notified early on.  And here, you
can basically just connect once a day, check a proof and verify if there is a
UTXO that concerns your wallet in there, and then take action if you need.
So, I think also being able to run Bitcoin nodes at a lower cost and smaller
machines and faster isn't just theoretical.  I think it enables more
sovereignty for users.  Does that make sense?  Is that helpful?

**Mike Schmidt**: Yeah, it makes sense.  I have a few follow-up questions.  My
understanding is that the actual proof, once it's generated is, I guess, the
one that you have here is less than 2 MB; is that right?

**Henri Lieutaud**: It is.

**Mike Schmidt**: And, then the verifier can verify that.  I think you guys
even did something in the browser in half a second; is that right?

**Henri Lieutaud**: Yeah.  So, there's two things.  There is verifying that
the proof is valid, and then verifying the inclusion of a specific UTXO set.
So, verifying that the proof is valid and it gives you a commitment to the
UTXO set and a commitment to the header, that's half a second.  Then,
verifying that a single UTXO set is in the commitment is, I don't know how
much, but going through the whole UTXO set and verifying every single UTXO
takes about 70 seconds.

**Mike Schmidt**: And then, what about on the prover side of things?  How does
that work?  Because I think, well, I guess it's the same for the prover and
the verifier, but I'm curious about the specs on the proving side, and then
also how, like, Amish bitcoiners like us would trust this prover and verifier
is implementing the rules correctly?

**Henri Lieutaud**: Yeah.  So, I think there's two sides.  There's the specs
of the prover, and then there is technically which machine did I use.  I
proved it with GPUs and I proved it with a few relatively big GPUs which are
H100s.  So, they cost, like, $3 to $4 an hour and generating this proof costs
a few hundred dollars, including a few tests that I did.  I could prove it
from genesis for probably less than $1,000.  This can likely be optimized but
that's up to where I optimized it.  The good thing is you only need to
generate it once.  Once you generate it, you don't need to do it again.  Now,
how can you trust it as a bitcoiner?  The way I approached it is I wanted
things to be as easy to check as possible, and so I went with a Lean-driven
design.  So, what the program does is it encoded all of Bitcoin Core's
consensus rules, or most of them, into a 200-line Lean statement.  So, that's
where the meat is; that's what you would want to review.  And if you think
that Lean statement is valid, then all of the rest is proven in Lean.  So, if
you are comfortable with that statement, then you can be confident with the
code that derives from it.  You can compile the verifier code yourself and you
don't really need to trust the prover.  As long as you have a correct
verifier, the proof can be generated using that stack or another stack, it
doesn't matter.  A proof is either valid or it's not.  Does that answer your
question?

**Mike Schmidt**: Yeah, thank you.  There was some feedback from your thread.
I'm curious what you thought feedback was to the idea, in notable things.

**Henri Lieutaud**: I think the feedback that I was most grateful for is I was
happy that it seemed to be useful for some people.  There were some
interesting thoughts around how to structure the commitment in a way that
discloses more information.  There were also some comments on some consensus
rules that I had skipped, which I've added in the latest version.  And the
comments that I was expecting, but I'm still expecting, is how do we use it?
How do we make this useful?  It feels like an interesting primitive, but I
don't know where to apply it yet.  And so, I've seen some people have some
comments there.  So, that was good.

**Mike Schmidt**: Do you have sort of next steps in mind of what this might
look like?  Are you going to continue working on it?  Are you looking for
other contributors?

**Henri Lieutaud**: I'm not sure.  I'm not sure what to do with it.  It's one
application of the proving tech that we have.  I think the next steps I want
to get is ideally, I would want to figure out one context where it can be
used, and then I would generate a proof from genesis.  I think right now, what
I did, I wanted to have a proof of concept, so I took a UTXO snapshot from
Bitcoin Core and I proved a set of blocks, and so this doesn't prove from
genesis.  I'd like to have the real deal; I'd like to have it proven from
genesis.  But I want to do it in a way that since it's going to cost some
money, I want to make sure that I'm doing something that is useful and that
can be a basis for further innovation.  And the thing I'm looking at right now
is I'm wondering whether, so I work for a network that is not Bitcoin and
there are some bridges between Bitcoin and that, which are multisig bridges
between Bitcoin and that network.  And so, I'm looking at ways to make this
more trustless.  So, for example, when there is a deposit that is made or when
there is a withdrawal that is made, you can prove that this actually happened,
and so if we move some of the trust you have on the multisig on there.

**Mike Schmidt**: Well, we have a creative and curious audience, so I wonder
if you'll get additional feedback from listeners.  Obviously, they can check
out the Delving post and connect with you there.

**Henri Lieutaud**: Yeah.  Feel free to reach out.

**Mike Schmidt**: Anything else for a call to action?

**Henri Lieutaud**: Reach out, tell me how this can be made better.  Challenge
the design, look at the Lean spec.  I've done my best, but I'm not the
smartest person in this room, let alone in the broader ecosystem.  So, please
challenge what I did, make it better, and let me know how we can collaborate.

**Mike Schmidt**: Anyway, thanks for your time today explaining this to us.
We appreciate it.  You're free to hang on if you want.  If you have other
things to do, we understand.

**Henri Lieutaud**: I have a small thing running in the background, so I'll
drop.  But thanks a lot.  Cheers, guys.

_Linking addresses to nodes through wallet rebroadcast_

**Mike Schmidt**: All right, cheers.  Next item, "Linking addresses to nodes
through wallet rebroadcast".  Abubakar, you're back on the show, it's good to
have you.  Can you talk about maybe foundationally, what is rebroadcast; and
then, we can get into potential threat vectors here?

**Abubakar Sadiq Ismail**: Sure, thanks for having me again, Mike.  So,
rebroadcast is a behavior that Bitcoin Core wallet does to increase user
experience, which is to ensure that user's transactions confirm.  So, after
you receive a payment or you sent a payment and it has been, I think, hours
later and the payment has not confirmed in the mainchain yet, you rebroadcast
the transaction because you are not sure whether it reached the network or
not, and you want your transaction to confirm.  It has been added way back and
it has been discussed multiple times.  And I think it has been known that
rebroadcasting your transaction again is a privacy leak.  But it has not been
solved yet because the Bitcoin Core wallet relies on that behavior for doing
things like CPFPs.  So, yeah, the issue has come up again recently and Bitcoin
Core developers are discussing how to fix that problem.  And I think it is a
problem because we have recently shipped private broadcast as a feature in
Bitcoin Core node, but the wallet rebroadcast feature and private broadcast
feature does not correlate.  Like, even if you broadcast your transaction
using private broadcast, the wallet broadcast kind of may give that away.  So,
yeah, the post is just pulling things from all the discussions that have been
going in the past and seeing how we can solve the issue.

**Mike Schmidt**: Yeah, I think we've talked about rebroadcast on the show,
but mostly in the context of your outgoing transaction and rebroadcasting
that.  Maybe you can walk through the potential, I don't know if you want to
call it risk, or what about receiving; walk through that scenario how, like,
an attacker could potentially manipulate or take advantage of the behavior in
Bitcoin Core on rebroadcast if you receive something?

**Abubakar Sadiq Ismail**: Yeah, so the attacker can just see your UTXO that
they are interested in and just plant a payment to that, like a dust payment.
And that is likely not going to confirm until that rebroadcast behavior kicks
in.  So, the adversary will basically be like a LinkingLion and connect to all
listening nodes, then plant the payment and then wait.  So, after the
broadcast feature kicks in, you are the only node that is going to rebroadcast
that transaction.  And you rebroadcast the transaction that is not just you
sending, but you receiving too.  So, that gives the attacker leverage to know
your IP address.  So, it's like an active attack instead of the
non-LinkingLion passive one, where an attacker just listens.  But here, they
can cheaply know the IP address of any UTXO that they are interested in, as
long as that UTXO is loaded in a watch-only wallet or in a Bitcoin Core
wallet.

**Mike Schmidt**: Yeah, that's a little bit scary.  And obviously these
entities are out there.  Chainalysis are public about it, BNOC and those folks
have identified LinkingLion.  What do we do about it?

**Abubakar Sadiq Ismail**: Yeah, so there are multiple proposals now that have
been discussed, and I think there is a short-term solution and long-term
solution.  So, the short-term solution that has been proposed is to not
rebroadcast anything that is not yours.  If a payment is not you initiating
that payment, you are not going to rebroadcast that.  But that is conflicting
with the wallet behavior, just like CPFP.  Sometimes you want to CPFP a
payment that you do not initiate, like, you receive a payment, you want to
CPFP that to ensure that it confirms, you want to rebroadcast that CPFP.
Maybe it legitimately falls out of the node's mempool due to fee pressure.
So, this short-term solution has been knocked by some contributors.

I think the preferable long-term solution is to just not rebroadcast your own
transaction.  It's to have a rebroadcast feature of the top block template of
the mempool.  That way, you kind of obfuscate your own transaction and other
nodes will also help in propagating that.  I think that was pursued in the
past, but has been abandoned.  And I just replied, if we don't want to do the
rebroadcast of the top block template in the mempool, we can extend that rule.
Instead of us not rebroadcasting anything that we are not initiating, we can
rebroadcast if we have at least one transaction in the package that is ours.
So, if you have a CPFP, then the child is from your wallet.  Even though the
parent is not from your wallet, then you can broadcast both of them.  But if
it is just one transaction and it's not from your wallet, then you do not
rebroadcast that.  So, that should fix the concern that some contributors
have.  But I think in the long term, we may want to do just general top block
template rebroadcast, or do something like sendtemplate.

**Mike Schmidt**: Abubakar, any call to action for the audience here, other
than we would encourage folks to read the discussion?

**Abubakar Sadiq Ismail**: Yeah, I think I basically posted it for people to
know, because during discussion at Bitcoin Research Week, we found out it's
not just Bitcoin Core wallet, other wallets are also affected.  So, if you are
using private broadcasts, you should be aware of this leak.  And we saw just
how you can fix that by just setting -walletbroadcast=0 and just broadcast
using sendrawtransaction.  But for now, I think we may want to either revive
the discussion of general wallet rebroadcast or ship the short-term fix.  So,
I'm curious to know what people think.  So, anyone is free to reply in the
thread.

**Mike Schmidt**: Awesome.  Any questions from guests or co-hosts for
Abubakar?  All right.  Abubakar, we appreciate your time.  We understand if
you have other things to do; you're free to hang on as well.

_NAEST for watch-only wallets and stealth addresses_

Next item, and this is one of those words where I've only read it, I've never
said it.  And so, Kamilla, I think I'm going to butcher this: NAEST?

**Kamilla Nazirkhanova**: We haven't settled on it yet!

**Mike Schmidt**: Okay, well I don't feel as bad then.  "NAEST for watch-only
wallets and stealth addresses".  This is pulled forward from the Changing
consensus, if you're following along at home.  Kamilla's here.  You're from
Localhost Research, you said, which is the group behind the write-up that was
posted to Delving.  What's going on here?  And I guess maybe you can introduce
us to FAEST, again, pronunciation; but tell us about the original and then
what you guys have iterated on here, and why it's important in the discussions
we've been having?

**Kamilla Nazirkhanova**: Yeah, totally.  So, NAEST is an early-stage proposal
for a Bitcoin post-quantum signature scheme that we put on Delving a week ago.
But obviously, since then, so much has happened.  So, before we dive into
that, I wanted to stress that with this new push to get post-quantum
signatures into Bitcoin, it totally makes sense to start with more
conservative, well-known proposals that are further along, like SHRINCS, or
even the hybrid proposal that Murch talked about in the beginning.  But once
that's in place, the question then becomes how much of today's wallet
functionality we can keep.  As you all know, a lot of that flexibility comes
from elliptic curves.  They have a lot of structure.  And so, we at Localhost
have been looking into what functionality we can actually carry over.  And so
far, we've been primarily focusing on watch-only wallets and stealth
addresses.  And that led us to FAEST.  So, it's a post-quantum signature that
is currently in round three of the NIST process.  And what first caught our
attention was that FAEST builds on very well-studied primitives, like hash
functions and AES.  They've been around for a while, they've had a lot of
cryptanalysis.  And the signatures themselves, they can be very small.  So,
for example, at NIST security level 1, the smallest FAEST signature is about
3.5 kB.  And for example, the smallest SLH-DSA signature for the same level of
security is about 8 kB.  So, we get quite a lot of savings there.

But the part that makes these particularly interesting for the wallets is that
a signature itself is a ZKP.  I'm quite lucky I went after Henri, so he gave
you a quick primer of ZKPs.  But so, the proof there is that you know a secret
input into a one-way function for a particular output.  And in the FAEST
construction, that function is AES.  And so, in the case of AES, the secret
input is the AES key, and the output is the pair of the plaintext and the
ciphertext.  So, if you tweak the relation you're proving, you can get more
functionality, and that's exactly what we did with NAEST.  So, NAEST stands
for nested FAEST.  We nest the AES computations and pretty much use the same
proof machinery to check, but now a slightly different relation.

So, for watch-only wallets, the first part is just the standard FAEST, which
is one AES computation.  But then, the output of that computation becomes the
key for the second computation.  And the watch-only wallet gets that
intermediate value and the derivation seed, so it can generate new receiving
addresses.  But when the time comes to spend, the verifier needs to check a
proof of both these steps all the way back to the root spending key.  And the
watch-only wallet does not have that key, only the signer knows that key.  So,
we preserve that functionality.  You can find more details on the Delving
post, of course.

So, for stealth addresses, the functionality with the idea is pretty similar,
but they are a little bit trickier.  So, the way they work is they need a
fresh shared secret for each address.  And again, with elliptic curves, it's
very simple, because each side can just derive that secret using its own
private key and the public key of the person it wants to send a payment to.
But in our design, because we use all these one-way functions and all these
super-conservative primitives, unfortunately we cannot do that, because there
is a well-known black box impossibility result for building key exchange from
hash functions or from one-way functions.  So, because of that, we're somewhat
forced to use a separate post-quantum key exchange mechanism.  And once that
is done, we use that shared secret key to derive the AES key for the payment's
output.

So, in terms of performance, the nested construction still needs benchmarking.
So, we have some very rough estimates for signature size.  So, for the simple
watch-only version, it's about 7 kB and 8.6 kB for the version that also
supports stealth addresses.  And those come from the FAEST size formula.  So,
they give a heuristic for how to get the final signature size if your witness
becomes larger.  But as I said, these are just rough upper bounds, and one
thing we would like to measure is to have an end-to-end implementation of this
new signature of NAEST.  But before we do that, as I mentioned, the design is
still open.  So, if a watch-only wallet is what people care about the most,
then we can focus on making that version smaller and faster to verify.  If
reusable stealth addresses are a priority too, we can optimize around that.
There are also other directions we're exploring, like threshold signing.  But
what we would really like to hear from people is which wallet features they
would most want to keep, and that would tell us what we should optimize for.

**Mike Schmidt**: I saw Murch's hand up and I saw Rearden nodding, so whoever
wants to say something.

**Mark Erhardt**: I was wondering whether you could maybe define AES for some
of our audience, in case not everyone is familiar with that?  And then,
Brandon can ask you more.

**Kamilla Nazirkhanova**: I think for this discussion, you can just think of
AES as a potential one-way function.  You can just think of it as a one-way
function for this discussion.

**Brandon Black**: So, my question was with SHRINCS and SLH-DSA and these
other hash-based constructions, we've seen that the parameters that are chosen
for the public specifications are not always needed for Bitcoin.  So, that's
where the SHRINCS proposal reduced the potential number of signatures on the
stateless portion from 2<sup>32</sup> to 2<sup>20</sup> to reduce the
signature size.  Are there similar tunable parameters in FAEST and NAEST that
we could tune specifically for Bitcoin?

**Kamilla Nazirkhanova**: Not immediately, because AES you can have a 256-bit
version, you have, like, 128.  So, I guess that's the only flexibility you get
in terms of that security budget.  I think SLH-DSA and SHRINCS, you can do
that just because those schemes are not truly stateless.  So, by pruning the
tree you can get better parameters.  But FAEST is truly stateless, so you
can't really play with that.  But what you can play with is the proof
generation.  So, there's been already three different versions of FAEST out
there that optimize the prover and the verifier heavily.  It's all about how
you represent the circuit.  So, there's still some room for improvement, and
especially once we finalize the design, we can also optimize there too.

**Brandon Black**: Very cool, thank you.

**Mike Schmidt**: What has feedback been to the idea?  And I should also point
out that there is a blog post on the Localhost Research website in addition to
the Delving thread in addition to our summary thereof.  But what's feedback
been so far?

**Kamilla Nazirkhanova**: Well, I feel like people have been pretty
interested.  Some of them didn't even know the scheme existed, like the FAEST
scheme itself.  And some people were quite surprised that we can actually keep
some of those functionalities, even in the post-quantum setting, and that was
exactly the goal, to show the community that this is possible.  But as I said,
with the recent events, all the attention was moved to more important things.

**Mike Schmidt**: Kamilla, anything else that you want listeners to know
before we wrap up this item?

**Kamilla Nazirkhanova**: I guess if people are interested, they can read more
on the Delving post.  And yes, as I said, we would really like to hear more
feedback and what features people would like to see.

**Mike Schmidt**: Kamilla, thank you for your time.  Thanks for joining us.
We appreciate it.

**Kamilla Nazirkhanova**: Thank you for having me.

_Census of exposed outputs_

**Mike Schmidt**: Before we dig more into Changing consensus items, we are
just going to wrap up the News section.  And we do not have a guest for this
one, so we will all contribute accordingly.  "Census of exposed outputs".
I've seen some of these over the years, I guess, which is some analysis of
coins and whether they are exposed to a potential quantum attacker.  And
duncan0k posted to Delving about this, essentially how much Bitcoin which sits
in outputs as public key or script is already onchain.  And I think the
analysis goes through somewhere around block 975,000.  And the headline item
is 35.6% of the value in the UTXO set is exposed, corresponding to
approximately 7 million bitcoin worth.  And this post follows some work that
this author also did around a draft BIP, which is BIP362, which sort of
defines some labels of how exposed a particular output is.

I guess maybe worth noting, I think, that given the news of the last week,
there has been a change.  I don't know if there's been a follow-up in this
thread, I haven't checked it, but I know Binance, for example, has moved a lot
of their coins recently.  I think River did the same.  I think there are some,
I'll say early miners, that have moved their coins, trickling them over the
last several days.  And so, I think that 7 million number first of all,
there's other analyses as well, but I think all the analyses would show that
number has gone down with the vague posting threats from our overlords.  Murch
or Rearden or Gustavo, any insights before we can rattle off some more stats,
I guess, on this item?

**Mark Erhardt**: I think there is some good work here with trying to properly
define exactly what a threat model each of the output types should be
considered, and how to define the language so everybody talks about the same
thing.  One thing that I feel a little ambiguous about, or not ambiguous, but
a lot of the wallet interactions and features and generally cryptography are
built around the assumption that public keys are public.  And suddenly
expecting everyone to have really good hygiene at keeping their public keys
secret is just an approach that makes me generally queasy.  The concept of
suddenly starting to treat your public key material as a secret, when this is
not true in so many different ways, when you use a multisig setup with other
people, when you use a third party to scan for your outputs, when you have an
escrow, when you have spent coins on a different cryptocurrency, when you have
a Lightning channel, in all of those cases, public keys are public as is
always assumed in cryptography.  So, also in the case that there's actually an
issue with ECC, or also depending on what technology is used for quantum
computers, I don't know if it's a safe assumption that after quantum computers
or an ECC break is available, it'll take longer than ten minutes for them to
derive the private key from the public key.

So, under the recently developing rumor mill and all the smoke that we're
seeing that we can't rule out a fire, I feel relying on public keys remaining
private secrets is just an uncomfortable approach.  So, I think there's good
data, this is more orthogonal, but a lot of how P2MR was developed, with the
motivation of giving people better ways of keeping their public keys secret, I
feel is just maybe an approach that fewer people favor now.

**Mike Schmidt**: Maybe to put a name on it for listeners, Murch, you
mentioned wallet interactions, things like this that are not captured by
analysis like this, where you might give up your xpub to some service provider
who's doing something on your behalf, in which knowing that xpub is
advantageous or helps with usability or some such thing that is not captured
here.  So, that number is unknowable and is another contributor to leakage of
public keys, which as Murch said, traditionally has been something that should
be public.  Rearden, do you have thoughts?

**Brandon Black**: No, you guys have covered it really well.  I will add just,
you know, we used to consider public keys a risk to our privacy.  So, if you
leaked your public keys, that would weaken your privacy, but it didn't weaken
your security.  And this has now begun to potentially shift, if there is a
chance of reversing public keys into their secret keys.  And so, the one thing
I wanted to just add that you already said, Mike, but it's important to really
think through, is if you've ever used a watch-only wallet where you send an
xpub, in order for that wallet to watch your funds, they have your public
keys.  And if that watch-only wallet, you've given it some app you download on
Google Play, that server log now has your xpub in it.  So, yeah, we should
definitely not consider the fact that they're not exposed onchain as some kind
of strong security for other coins.

**Mark Erhardt**: Also, maybe to broaden the scenarios, in the case that we
would have a short-term migration, where a lot of people are moving coins and
feerates spike, keys might be public for a lot longer than ten minutes.  Also,
generally miners can always just delay confirmation by not including your
transactions.  So, making assumptions about, "Oh, it'll just be a few minutes
if I spend enough", might just not hold if there's a limited amount of block
space that might have more than usual demand because some of the biggest
players are starting to make stateless signatures with 5,700 bytes, then you
might not be able to get into the next block.  So, building on public keys
being secrets is just uncomfortable.

**Mike Schmidt**: Well, then we get back to our concern of last year, I guess,
which is then folks wanting to pass their transactions privately to miners to
be able to handle these things, and that whole discussion from last year
essentially about how that's bad for Bitcoin, because I'm not going to go to
miner number 172 in the rankings, I'm going to go to the top miners.  And so,
yeah, definitely some challenges there.  All right, we can wrap that item.
We'll go back to the Changing consensus segment.  We have our Changing
consensus extraordinaire expert, Rearden, who is the author.  Rearden, are you
on the website?

**Brandon Black**: I think I am now, yeah.

_Continued discussion of BIP54_

**Mike Schmidt**: Okay, good.  I just feel like people don't know that you
author this segment, but let's pick up.  "Continued discussion of BIP54".
I'll let you take this in whatever direction you want.

**Brandon Black**: Yeah, we've been covering this now for several months in a
row.  BIP54 is kind of an important thing.  It was the highest priority change
to Bitcoin, it seemed like, until, as people have talked about already, the
events of the last week or so.  But I still think it's an important thing to
be working on for Bitcoin.  So, the ongoing discussions are continuing, I
would say, to harden BIP54, let's say, getting it ready for a potential
activation attempt.  So yeah, most recently, there's been further research
into the impact of BIP54.  In particular, one of the concerns in how BIP54 was
specified was how much wiggle room we give on timestamps.  We want to give
enough wiggle room that realistic miners with reasonably well-set system
clocks won't have their blocks rejected.  But we don't want to give so much
wiggle room that we can end up with these severe time warp attacks that can
create too many blocks, or things of that sort.

So, LearnBitcoin.com, not sure who's behind that actually, went back and
researched all past blocks to see how many would have violated the proposed
BIP54 consensus rule on timelock movement, and found only, what was it, 11?
I've lost the number.  Anyway, a very small number, and it's gotten less over
time as well.  As the Bitcoin ecosystem has matured, the drift in clocks among
miners has gotten smaller.  And so, there's very few blocks that actually
would violate the BIP54 rules as it is, even with miners not intentionally
enforcing it, which is great news.

The other news around BIP54 is that libbitcoin-system now has a full
implementation.  I believe it's active on their regtest, although I don't see
that mentioned in the post here.  So, more software is adopting BIP54 without
it being an official activation, it's just kind of moving through the
ecosystem, which is a good sign.  We talk so much and have talked a lot about
what it takes to build consensus, and you can kind of feel a bit more
consensus around BIP54 as software, just without really asking or waiting for
it to be in an activation, just people are merging changes for it.  Some
miners already make compliant blocks, as we've talked about before.  All of
this is evidence that this is moving towards consensus activation over time.

**Mike Schmidt**: Rearden, as maintainer of the reference implementation, does
rbitcoin implement BIP54?

**Brandon Black**: We do have a regtest implementation as well.

**Mark Erhardt**: And you have the testnet5 explorer up which is, I think, the
only testnet5 explorer so far?

**Brandon Black**: Yeah, the amazing nitesh_btc made rbitcoin.space.  And as
soon as rbitcoin had testnet5, he had testnet5 on the explorer as well.

**Mark Erhardt**: Oh, that's not your site.  Okay, cool.

**Brandon Black**: Well, I mean, we're affiliated.

**Mike Schmidt**: Rearden, you mentioned there were violations, but in the
write-up here, the worst violation was 1,127 seconds back in 2012.  The
allowance is 7,200, so there hasn't been any violations.  And actually, the
worst, as you point out here in the summary, since 2015 was actually only 43
seconds.  So obviously, more shenanigans going on in the early days of Bitcoin
and sort of tightened up.  So, I guess that's good data to have.

**Brandon Black**: Yeah, thanks for the correction.  I had a false memory that
there had been a few, but no, you're right, there haven't been.

_Tapleaf 0xc2 and the Great Script Restoration_

**Mike Schmidt**: All right, let's move along.  Next item, "Tapleaf 0xc2 and
the Great Script Restoration".  Oh, poor Great Script Restoration!

**Brandon Black**: I know, they're pushing so hard right when the stuff hits
the fan, yeah.

**Mike Schmidt**: I know, it's an unfortunate disruption, but it is heartening
to see a lot of the community coming together and people coming out of the
woodwork to pursue anti-vague posting mitigations against AI and quantum.  So,
what's going on here in the tapleaf, or Great Script Restoration?

**Brandon Black**: Yeah.  So, the biggest thing is that they've continued to
refine the proposal.  It's gone through several iterations here.  I think I
mentioned in the write-up here, they used to have a thing called OP_MULTI.
That was a bit more controversial, so that has been removed.  Now, they're
discussing whether something like it should come back.  There's work to be
done, I would say, to see if all the functionality we would want from a
restored script is still included without that OP_MULTI.  The one thing that
is in question is whether actually usable reactive security vaults can be
built in script restoration script without that OP_MULTI.  The rest of the
changes and updates here are kind of smaller.  They're just refining the
specific opcodes and further refining the cost model, making it easier to
calculate the cost of different opcodes so that it's easier to write a
validator that knows exactly whether a transaction will be valid under these
rules statically.  Because one of the challenges with the earlier versions of
script restoration was that calculating the cost of a given opcode required
basically running the whole script to know what operand it was going to take.
And those costs have been reduced.  So, it's easier to statically analyze the
script and know whether it's valid or not under the restored script budget.

So, that's kind of the summary of what's changed.  There's a bit more detail
in the post here.  I don't think we need to go through every little thing.  I
think it's worth mentioning, because it's happening right now as we speak,
that Julian is doing an advent calendar of restored script possibilities, just
trying to show all the stuff that we can do within restored script, most of
which or all of which we can't do with existing tapscript 0xc0.  And because
we're talking about post-quantum or post-secp256k1 cryptography a lot right
now, some of the things you can do in very reasonable code sizes is actually a
lot of the post-quantum signature types.  He showed demonstrations of at least
SHRINCS and Falcon, but I think at least one other, that you can build these
signature algorithms in a restored script.  And they're only 20% bigger than
if you do it with a raw opcode.  They're not, "It's not a way huger thing",
because restored script has a pretty nice structure for building cryptography
in it.  You don't have to necessarily have opcodes specific to each
post-quantum or post-secp256k1 algorithm you want to do, you can just do it
straight in script if we had this.  So, I'm not making an argument as to
what's the right path for Bitcoin.  Just saying that if we really need more
options for cryptography, restored script is one way to get them, and that's
what they're demonstrating.

**Mike Schmidt**: The advent calendar idea, didn't Jeremy do a CTV advent
calendar a few years ago as well?

**Brandon Black**: Yeah, he did that many years ago, yeah.

_LN-Symmetry channel on signet_

**Mike Schmidt**: Okay, next Changing consensus item, "LN-Symmetry channel on
signet".  This is AaronZhang, who posted to Delving.  What is he doing on
Inquisition/signet?

**Brandon Black**: Yeah, so this is kind of just follow-on work from other
things that have been done already.  We've had Eltoo or LN-Symmetry channels
on signet in the past and on regtest in the past, or not on Inquisition
signet, but on Jeremy's signet.  I think we have one on Inquisition too with
APO (ANYPREVOUT).  Yeah, we had an APO one.  Anyway, so this is an updated
LN-Symmetry channel open and close on signet using OP_TEMPLATEHASH, kind of
the more modern proposal that's actively being worked on for bringing
re-bindable signatures to tapscript.  And so, it shows that the leafs are
small, it works like all the basic stuff that we expected, but now it's been
actually done on a real network.

**Mark Erhardt**: Yeah, that's really cool, exciting stuff.

**Brandon Black**: Yeah.  And just one thing to add as we're talking about,
you know, we have different kinds of proposals happening right now in the
Changing consensus world, where script restoration is this overarching kind of
global change to script that would give us a whole new way of evaluating
scripts, still within our mental model of how script works, but it would give
us way more functionality.  And then, at the same time, we have this very
small, concise change with BIP448, that's kind of the minimal useful change,
but still brings a lot of great functionality.  And there's a lot of stuff for
the community to evaluate here.

**Mike Schmidt**: For authors of these posts that we're covering and we don't
have guests on, I'll apologize that we just had a very beefy newsletter this
week and that we can't dig as deep as maybe we normally would for some of
these.  So, that's apologies from me for that.

_Quantum landmines and vulnerable-coin auctions_

"Quantum landmines and vulnerable-coin auctions".  I find this one
interesting, but maybe, Rearden, why don't you explain what it is first?

**Brandon Black**: I am blanking on that.

**Mike Schmidt**: This is Cory's post.

**Brandon Black**: I'm re-reading it now so I can bring my memory back.

**Mark Erhardt**: Okay, let me try to give the first couple sentences, and
then you can read meanwhile and jump in.  So, obviously, the broader Bitcoin
ecosystem community has been chatting about what happens with all the coins
that cannot be moved or will not be moved.  Do we just let them sit there
while maybe security of existing output types is lowered, and eventually they
will be appropriated by any party?  Or do we want to have some sort of
influence on what happens with those coins?  So, there've been a number of
other proposals.  One is to give a timeline that is pretty generous.  Things
that don't move will never move again.  Other people have been proposing,
don't do anything.  It's up to people to secure their coins.  If they don't,
they'll be redistributed.  It might be a supply shock briefly, but so whoever
has the keys gets to appropriate the coins, and if that's not the original
owner, that's on them.  Other people have been talking about limiting the
amount of coins that can be moved per block.  That's the Hourglass proposal
series.  And so, there's been a number of different ones.

This one is completely different in the sense that it takes a game-theoretic
approach to who is going to be allowed to spend existing UTXOs, by having
secret encumbrances on previously existing UTXOs.  You can sort of make a
commitment to, "I have some vested interest in this UTXO".  And if you happen
to be the first person that puts aside a bunch of money that commits to being
able to spend this coin, you may be able to oust later commitments.  And I
don't remember exactly how it goes from here.  Can you take over?

**Brandon Black**: Yeah, the biggest thing is that it basically relies on the
same kinds of secret data proofs that some of the other proposals, that we'll
talk about next, do, and that kind of gives a summary of all the stuff that's
happening.  And so, we have this idea that's been talked about of most coins,
although given the analysis shown above, it's not all, it's most, the majority
have some kind of secret data, either in the form of a taproot internal key or
in the form of a BIP32 secret, or various secret data.  And so, the landmine
here says, in the event of a quantum break, anyone who has a quantum computer,
or let's say a classical computer of sufficient power, can reverse your key
and can try to spend your coins.  But we put a delay on that, during which if
you can prove you had some secret data beforehand, you take their bond that
they put up to try and spend as well as the coins themselves.  And so, this
discourages people from taking coins that they're not sure are unowned at the
time they try to take them, because they have to put up a bond to try and take
them and their bond's at risk if someone does have the secret data for that
particular coin.

**Mark Erhardt**: Basically, you offer a signature much earlier than quantum
computers hopefully will be available.  And by putting a proof into the
blockchain at an earlier time, you prove that you were already able to sign
for this output.  And then if later, someone commits to this output, they have
to put up a bond with I think the same amount of money as the output itself.
And if you can show, "Oh, I was able to sign for this output a year ago", you
get their money and the original UTXO.  So, it puts mines, landmines, on
existing UTXOs in the sense that if you're trying to steal someone else's
coins willy-nilly, you might trigger a landmine and lose the coins that you
put up in order to collect it, which I think is an interesting game-theoretic
approach to this.

**Brandon Black**: Right.  So, you're only going to initially go after coins
that you're very confident the keys are lost for, for one reason or another.

**Mike Schmidt**: Right.  So, you maybe go after Satoshi's coins and that's a
huge swath of these potential candidates.  But there's the auction side of
this that covers that.  I don't know if anybody's read up on that piece.  So,
for legacy coins that, I guess the term being used here is guarding.  So, if
nobody's guarding Satoshi's coins, those legacy coins, Cory sketched out this
auction process, which I think he credits Neha from MIT for, and there can
sort of be an auction.  And I guess there's a similar penalty, but the auction
mechanism is a little bit unclear to me if either of you read up on it.

**Brandon Black**: It was also unclear to me.  It seems like a lot of open
questions in it.

**Mark Erhardt**: I was not able to get the exact mechanism.  But I think this
might be a little further down the road now for getting cleared up more.

**Mike Schmidt**: Or maybe not further down the road, because now we're
fighting about it, we're fighting about the freeze versus steal.  Anyways,
good on that item, guys?

**Mark Erhardt**: Yeah, I think so.

_Post-quantum recovery framework_

**Mike Schmidt**: All right, "Post-quantum recovery framework".  This is a
Delving post by Tadge.  What's the framework here, Rearden?

**Brandon Black**: Yeah.  So, Tadge has been already working for a long time
on these various kinds of lifeboat and other related schemes, for recovering
coins in the event that it's no longer safe to sign with elliptic curve keys
secp256k1 in particular.  And I think he's being very realistic about human
behavior in it.  And so, he's focusing on what he calls unprepared schemes,
meaning schemes where you don't have to make a commitment ahead of time, as
Murch mentioned.  You have to do that pre-commitment phase with your key
before the break is effective, let's say, for the landmine approach.  But for
the approaches that Tadge is focusing on, these are ways where if we turned
off elliptic curve cryptography, you could still recover your coins, even if
you took no action ahead of time.  And so, that's why he's focusing on what I
mentioned earlier of secret data you have hidden that's not viewable on the
blockchain, but that you have as the owner of the coins, that you could use to
form some proof of ownership without using a schnorr or ECDSA signature as the
sole proof of ownership at a later time.

So, he specifies the types of secrets you might have, don't want you to go
through all the details of it, and kind of points out that there's one kind of
keys that very likely have no secret data, which is older P2PK coins that were
made before BIP32.  They almost certainly have no secret they can use.  Those
are unrecoverable under Tadge's unprepared scheme type.  So, users of those
coins, like the miners that are moving them already, as you said, Mike, they
have to move them ahead of time.  Whereas other users, if we were to kind of
move forward with specifying and proposing activation for one of Tadge's
schemes, would be able to recover later with their secret data that they have,
even if we were to turn off secp256k1.

**Mark Erhardt**: Hey, nobody's proposing that!

**Brandon Black**: Nobody's proposing that, yes!  It is worth pointing out
that no one has yet proposed actually a kind of activation for turning off
secp256k1, although it's been discussed.

**Mark Erhardt**: So, I also find that unlikely, and let's use that as a
moment to maybe talk about that.  I don't think we can just take away
cryptographic assumptions everybody has been relying on for the longest time.
That's part of why we are proposing the tripwire, because then we would make
that agreement before we activate the output.  Everybody has to know from the
get-go this will go away, and you have to assume that it'll go away at an
undetermined time, because anyone with enough compute can do it.  So, my
operating assumption right now is we are not going to take away secp.  We're
probably also not, I mean just look at the discussions, we cannot probably
turn off old UTXOs.  And if we find a game-theoretic mechanism that doesn't
disenfranchise users, if it makes it again sort of a personal responsibility
thing, it also mitigates the unfettered appropriation concern.

So, this kind of out-of-box thinking makes me a little hopeful that it's not
just a burn-versus-steal debate, but there might be a third possibility that's
more elegant and more helpful.  But either way, it would still require people
to take action, right?  So, anyway, nobody is proposing to disable secp,
either in our proposal or in other proposals that I'm aware of.  Well,
actually, BIP361 kind of does, but yeah, okay, already disproving myself.  But
I don't think that is where the Overton window is right now.

**Brandon Black**: I agree.  I do think that one of the nice things about what
Tadge is proposing here, and the research he's doing, is that the same kinds
of research could also offer people -- we talked about whether mempools are
going to be safe and whether we can count on blocks happening in a timely
manner.  There could be a future where we both provide, I guess it would end
up being a hard fork technically, but we have to do one of those eventually
anyway for the timestamp.  In that kind of timeframe, we could also have a
situation where similar to landmines but different, someone can make a prior
claim to a UTXO ahead of time, or have a superior claim, let's say, to a spend
if they have a proof of some secret data.  And so, your spend with just an
elliptic curve signature might have a second claim only if someone has a
better claim against that UTXO.  And so, I like the avenue of research here,
because it might give options for families way down the road, in 50 or 100
years, to recover coins in a way that doesn't expose the only spend path at
spend time to the mempool and attackers of various types.  So, I think even if
we never are going to turn off secp256k1, this is still valuable research into
how we can prove ownership in different ways.

_SHRINCS security analysis_

**Mike Schmidt**: Next Changing consensus item somewhat timely, "SHRINCS
security analysis".  This was a post by Mikhail Kudinov.  What are we
analyzing and proving here, if at all, Rearden?

**Brandon Black**: The easiest way to talk about this is just that SHRINCS is
now shown to very likely have similar security, in terms of bit security, to
the existing assumptions we use in Bitcoin.  He puts the range in his
particular work here between 121.4 and 122.7 bits of security, which is in
that range of, "It's plenty.  We can accept this as a security assumption for
Bitcoin".  It's worth pointing out that this isn't strictly a proof of
security, it's an analysis.  But under this analysis, we come up with that
level of security.  He also points out what we kind of knew already, but it's
worth explicitly saying that quantum computers also do reduce the security of
hashes, but they reduce it by a smaller factor than they reduce the security
of elliptic curves.  And so, there would be something in the order of
2<sup>58</sup> to 2<sup>59</sup> hash functions in a quantum computer in order
to also attack SHRINCS under this analysis.  So, anyway, that's the basic
summary of it.

It's interesting, just me as a math-y person, to see that quantum computers,
if they were ever to exist and be cryptographically relevant, reduce hash
security by the same amount that classical computers, under the best
algorithms, have already reduced elliptic curve security, right?  So, 256-bit
elliptic curve has 2<sup>128</sup> security, and a hash function that under
classical assumptions has 2<sup>121</sup> security.  Actually, it has
2<sup>58</sup> security under a quantum computer.  It's a similar reduction.
I just find those kinds of mathematical coincidences interesting.  It seems to
be kind of the structure of math that these things happen that way.

**Mark Erhardt**: Maybe also just to reiterate what you wrote before, these
figures rest on three unproven assumptions and he needs more outside review.
But yeah.  So, the SHRINCS team is also trying to get more help from the
outside.  I've had a number of people reach out to me, also a few
cryptographers.  I think especially cryptographers, if they want to help right
now, there is a draft that has been published already of the SHRINCS BIP, and
that could use more eyes of professionals.

_Post-quantum signatures on the stack_

**Mike Schmidt**: "Post-quantum signatures on the stack".  This is a
conduition Delving post.  What's going on here?  Is there a problem with
post-quantum signatures on the stack?

**Brandon Black**: There would be if we wanted to put them into existing
tapscript versions, which is actually funnily something I posted on Delving
without remembering about this, this morning.  So, if you wanted to put a
SHRINCS signature into tapscript 0xc0 in the existing taproot outputs, that
limits stack element size to 520 bytes, and SHRINCS signatures are several kB,
not 520 bytes.  So, it just wouldn't fly without some kind of mechanism.
Either we would use an OP_SUCCESS opcode to extend the stack limit size, which
is possible but kind of a messy upgrade then; or, we would have a different
tapscript version; or we would chunk it.  In the discussion here, it basically
seemed like if we were to want to do this, which is not a direction currently
being explored by the working group that Murch is on, but if we wanted to, the
simplest thing is chunking and you would just say, "Look, this opcode takes
this many chunks and that's the way it works".

So, it doesn't seem like it's a major issue, but it was worth a quick
discussion to show that we could put SHRINCS into existing tapscript if we
wanted to.  We probably don't want to.  Here's how it would look, here's the
trade-offs involved.

**Mark Erhardt**: Again, we're thinking that two new tapleaf versions, leaf
versions -- I'm trying to always use the same term.  The BIP453 draft says
'leaf version', so that's my pick.  Also, I have to get back to that
eventually.  So, leaf version seems the cleanest.  Also, it's just really
difficult to analyze what exactly the security assumptions and spectrum of
things that people would build are, if you can mix together all sorts of
different schemes with huge stacks.  So, that's one of the reasons why we use
different leaf versions, the other one being the tripwire, of course.  And so,
our proposal so far -- sorry, on every point I bring back our proposal, which
is totally unfair.

**Mike Schmidt**: Well, it's kind of important.

**Mark Erhardt**: But in the context, we would be using OP_CHECKSIG with the
different new signature types that we introduce for that respective leaf
version, and then yeah, one of the things we have to look at is sigops limits,
another thing is the stack limit.  And one of the concerns is validation times
and validation time per byte, because of course higher-order curves take more
work to compute and SHRINCS itself is also a completely different type of
computation.  I think for SHRINCS, the computation per byte is actually
fine-ish; maybe you remember.

**Brandon Black**: I think it's lower than secp.

**Mark Erhardt**: Yeah, but for a bigger elliptic curve, it would be a
significant increase in computation time.  So, all of that, I think when
people say, "Just put everything into one leaf", they're thinking about the
flexibility that that would afford them.  But if you really dig into all of
the considerations, for example, DoS protection, and so forth, it is not such
a clean choice.

**Brandon Black**: That makes sense.  And just the trade-offs are real and how
you specify the budget for different leaf versions is going to be an
interesting part of this proposal as it moves forward, because you're probably
going to have essentially different signature budget calculations depending on
the leaf version.  Yeah, and that also relates to the choice of curve.

**Mark Erhardt**: Yeah, and then if you want to finish all that analysis
before having something ready to go, simpler is better.  Simpler just means
less analysis, faster maturation of a proposal, easier to implement by wallets
and to adopt.  So, being able to do everything, we could still do a second
version of this that brings back more flexibility, that brings more bells and
whistles and features.  Maybe someone proves to us that quantum computers are
a myth and can never exist, and then we just maybe do something completely
different.  Maybe we do a new taproot version with 521, for which we need a
whole new segwit version.  So, anyway, all of that are great ideas and we love
getting such suggestions, and some of them are just more down the road than
what we're trying to do right now.

**Mike Schmidt**: Anything else on this one, gentlemen?  All right.  Rearden,
I don't know if you're a guest or a co-host, but I'll give you the out of a
guest right now, and thank you for joining us.  We appreciate your time.
You're welcome to hang on for the Releases and Notable code, but we understand
if you have other things to do.

**Brandon Black**: Thanks.  I do have a kid wanting my attention, so I'm going
to go run off to the kid, and thank you, guys.

**Mike Schmidt**: Okay, good timing.  Cheers.

**Brandon Black**: See you.

**Mike Schmidt**: Gustavo, we made you wait long on this one.  Yeah, but it
was good discussion.  So, we'll hand it off to you for Releases and Notable
code items.

_Eclair 0.14.7 and 0.14.8_

**Gustavo Flores Echaiz**: Great, thank you.  No, it was really interesting.
It was worth the wait.  So, we have two release items this week.  The first
one includes both security releases from Eclair, so version 0.14.7 and 0.14.8,
which came out, I believe, the day of the publication.  So, both come with
recommendations to users to upgrade as soon as possible.  The first one
includes two bugs related to splicing that we're going to describe a little
bit more in detail in the Notable code section, but there's simply multiple
bug fixes, right?  One, for example, is a peer could send invalid data to a
node that would leave an incoming HTLC (Hash Time Locked Contract) unanswered,
until the upstream peer force closed the channel, or it could also make Eclair
force close the channel itself.  There's also another DDoS bug that we're
going to discuss in detail, because LND also applies a similar fix.  But it's
related to the announcement_signatures message.  There was simply no cap on
the size of these messages that could be sent by peers; there was a cap in the
number of messages.  So, potentially, a peer could make you hit a DDoS without
this cap.

There's also the version 0.14.8.  This fixes additional crashes in the HTLC
cleanup process, and also very importantly, it requires Bitcoin Core v32 and
above.  Very important to note that the release credits multiple people for
responsible disclosures, Erick Cestari, Matt Corallo, and tcp-raw.  They were
all helpful in disclosing responsibly many of the bugs fixed in this release.

_Core Lightning 26.12rc3_

The next item is from the Core Lightning (CLN) repo.  This is the third RC for
version 26.12.  However, I just saw this morning that RC number 4 got released
today or yesterday.  So, if listeners want to test this new RC, you're better
off looking at the latest RC, number 4, and we're going to be discussing two
major changes and fixes in the Notable code section below.  But something very
interesting, specifically about RC3, is that this is the first time that CLN
now publishes a static, reproducibly built binary per architecture instead of
separate binaries for each Linux distribution.

_Bitcoin Core #34193_

We jump in now to the Notable code section.  The first two items come from the
Bitcoin Core repo.  So, in the first one, #34193, this is a bug fix where a
migration could fail, similar to something we've covered, where a bug could
delete the wallet directory when a migration failed.  This one was a little
bit less extreme.  So, the problem here is that if something failed when
writing the new SQLite database, the previous Berkeley DB (BDB) wallet file
had already been deleted.  So, it required a user to manually find the backup
file and restore from backup.  And now, the fix is for Bitcoin Core to write
the new database in a temporary separate directory, which means that it leaves
alone the original file after the new database is complete.  So, if writing
fails, the original file was left untouched, and there's no need for a user to
manually restore from the backup file.  However, if a later step fails and the
original database had already been deleted, Bitcoin Core will manage the
restoring from backup automatically.

So, in either situation, this is all handled automatically.  A user no longer
needs to intervene manually to recover from an automatically created backup if
something goes wrong during the migration of a legacy wallet to a descriptor
wallet.

**Mark Erhardt**: Actually, I think there's also some investigation of whether
we can just write the new database into memory; and once all the migration is
complete, only then sort of start writing to disk, maybe even with a test of
whether we are able to write.  And that way, we wouldn't even have any
outdated files or partial write, but that is a pretty big change right now.
So, we'll have to see whether, well, there might also be other priorities for
other parts of the wallet right now.  So, yeah, we'll have to see where that
goes next.

**Gustavo Flores Echaiz**: Okay, so that could be something that we could
expect eventually, but unsure for now.

_Bitcoin Core #36895_

Okay.  Next item, #36895.  So, this is actually an improvement in how memory
is used by transaction witnesses.  So, this applies to some extreme cases
where there's multiple witness elements.  Most Bitcoin transactions only have
two witness elements, so the improvement here is marginal.  But basically, the
change here is that it will now store each witness into a single serialized
allocation instead of a separate allocation for every stack element, which
reduces the allocation overhead that each element carried.  And like I said,
in an ordinary Bitcoin transaction, there's only two witness elements, so the
memory gain here is marginal.  However, if a user constructed a specially
crafted transaction with potentially even thousands of witness elements, then
the author reports that the memory savings are considerable.  Roughly, it
drops from 28 bytes to 1.6 bytes per weight unit in that extreme scenario.

There's a trade-off here, however, because now that the elements are in a
single serialized allocation instead of a separate allocation for each
element, when parsing through that single serialized allocation, there's a
longer time to validate and to find the specific elements.  However, once
again, it's extremely marginal.  It's about 50 to 70 ms longer to validate.
So, the trade-off was considered worth it for the benefits of memory savings
in the specific case where there would be multiple witness elements.

_Core Lightning #9684_

The next two items come from the CLN repo.  We have PR #9684.  So, this is a
bug that was targeting, I believe, all nodes since the 25.05 release.  So, the
problem here was related to peer storage, which is a system that allows a CLN
node, and other implementations also have it, to back up all their channel
state encrypted with peers.  So, for example, if your node was to lose its
channel state, it can always claim it back, because it was properly stored
with peers and it was encrypted so they could never really access the
information in there.  However, the problem here was that CLN was properly
sending the encrypted backup of all its channels to each peer when the peer
connected.  However, it was supposed to send it on all channel updates, right,
because there's no purpose to just send it at first and not send it when your
channel state gets updated.

The problem here was specifically, if CLN had more than two eligible peers,
the selection loop would sort of return too early and would fail to select two
peers if there were more than two eligible peers.  This means that CLN would
only back up the channel state when a peer connected and not in the later
stages.  This meant that a user could then lose his channel state, try to
recover it from the peers, and find out that it was outdated.  So, now the fix
is for CLN not to return early in that selection loop, and to always select
two eligible peers at random, and make sure that these peer storage updates
stay updated and don't get outdated, which could then lead to a bad situation
for a user.

_Core Lightning #9380_

The next item, #9380.  So, these are two new RPC commands that are added in
askrene, as we've covered multiple times.  In CLN, askrene is the main path
finding plugin.  Used automatically by xpay, the RPC command used to pay
invoices over the LN.  So, in Newsletter #418, we covered how when making a
payment with xpay, it was automatically recording that the payment was
successful with askrene to sort of adjust the liquidity estimates for
subsequent routing attempts, right?  However, the problem with that, it was
incomplete, because if a payment failed or if a payment, for example, was
accepted but never fully succeeded in the end, that was not properly recorded.
So, now two RPCs are added to askrene, the first one called
askrene-channel-observation.  And this one records whether a payment attempt
either failed, accepted or fully succeeded.  Previously, it was only recorded
on full success; and previously, the bounds were not flexible.  So, for
example, if a later payment failed, it would not properly adjust the new
liquidity constraints of that specific channel.

So, the previous RPC, called askrene-inform-channel is now deprecated, but a
new one called askrene-constrain-channel is also introduced, which is
basically a copy of askrene-inform-channel, because it sets hard bounds that
are never relaxed.  The use case for that would be, for example, you have your
own channels and you want to set hard bounds that never get relaxed, you could
potentially do that with that RPC command.  Xpay will now report observations
automatically.  So, these RPC commands could be used by a user potentially,
but they're more for internal use.  So, whenever a payment is made, xpay lets
askrene know about the different liquidity changes in the channels of the
network.

_Eclair #3438 and #3444_

The next item comes from the Eclair repo and it combines two PRs, #3438
and #3444.  And these were the ones that I described very briefly at the
beginning in the Releases section.  So, the first one is a bug where there's a
multiple sequence of events.  So, the first one requires a user to appear to
send splice_init or tx_init_rbf messages that are usually sent after
requesting quiescence.  So, if a peer sends you that message but the channel
is still active, Eclair obviously replies with tx_abort, because the channel
has to first reach that state in order for a splice to be initiated.  However,
Eclair replies with tx_abort, expecting the peer to reply back with tx_abort,
and the issue here is that Eclair doesn't disconnect from the peer.  So,
Eclair completely stops signing and this could leave, for example, an HTLC
that was relayed but unsigned, it would just leave it there.  And then, the
peer could simply wait until the downstream HTLC goes past its expiry, which
means the upstream peer could claim back that HTLC.  And the peer would then
reply with tx_abort after that time.  So, Eclair would immediately sign the
HTLC upstream.  And this is the classic scenario we've been covering for
multiple weeks, right, where Eclair simply finds itself losing the downstream
HTLC and losing the upstream HTLC, basically getting double spent.

So, the fix here is now for Eclair to disconnect a peer that simply tries to
initialize, for example, a splice in an active channel without first
requesting quiescence state.  And when Eclair disconnects from that peer, it
lets it fail back the HTLC immediately instead of leaving it hanging there.

The second case actually is an interesting one because if, for example, a peer
is negotiating with you a splice transaction, and even in that negotiation, it
arrives to a point where the first commitment transaction of that splice gets
signed, the peer could abandon the splice.  Then, the peer could re-initiate a
new splice.  He could renegotiate the same splice transaction, based on the
same funding state, so the txids could simply collide.  You're just
renegotiating the same transactions.  It means that a commitment signed during
the first attempt, although later revoked, could still be broadcast once the
new renegotiation splice transaction gets confirmed.  The problem here was
that Eclair, because it had aborted a previous splice, it had deleted the HTLC
data on confirmation of the new splice.  But because it was the same splice
transaction that was renegotiated, the peer already had that commitment
transaction, it broadcast that commitment transaction.  Eclair has forgotten
the HTLC data, so it doesn't reply, and that just means the peer can consume
those HTLCs without Eclair being able to reply.

The fix is for Eclair to only delete the HTLC data for commitments that
predate the funding transaction that the splice spends.  So, potentially, the
HTLC data of a previously signed commitment transaction of an abandoned
splice, it doesn't delete that data because a new splice could reflect that
same commitment transaction.

_LDK #5741_

The next three items come from the LDK repo.  So, the first one is #5741.
This is a case where there's two systems inside LDK, ChannelManager and
ChannelMonitor.  The ChannelManager is the one signing, for example, channel
commitment updates.  The ChannelMonitor is the fallback system.  It's
completely in charge of all onchain operations.  It watches for revoked
transactions to reply with penalty transactions; it watches the HTLCs that are
expiring.  So, ChannelMonitor always stays up to date.  However,
ChannelManager could be a bit behind.  This is a case we've covered already
twice, in Newsletters #392 and #426.  If somehow ChannelManager is behind
ChannelMonitor, LDK on restart force closes the channels.  And this is the
correct behavior, because it can simply not trust anymore its ChannelManager
that it will reply correctly, let's say, to a peer signature, so it force
closes the channels.

The problem here is that LDK would fail back upstream every HTLC that the
ChannelManager thought was in the holding cell.  The problem here is that the
ChannelManager has outdated state, and it's possible that those HTLCs had
already been sent to the downstream peer.  So, in this case, LDK once again
fails back HTLCs upstream while having already sent them downstream, which
means that a peer downstream could simply reveal the preimage, take these
HTLCs, while LDK lost them on the other side as well.

The fix is for LDK to continue force closing the channels because the
ChannelManager state is outdated, but to leave the HTLCs there for the monitor
to resolve, not let the outdated ChannelManager try to resolve HTLCs.

_LDK #5745_

The next item is #5745.  So, this is a case where one-block reorg could make
LDK stop rebroadcasting or fee bumping two kinds of onchain transactions.  So,
this is an interesting one where, for example, if a funding transaction gets
confirmed at block, let's say, 900,000, then LDK wants to force close the
channel, so it broadcasts the commitment transaction at block 900,000, for
example.  The problem here was that LDK was tagging 910,000 the moment it
broadcast the commitment transaction, as if the funding transaction had
happened at that height, which meant that if one-block reorged the commitment
transaction, LDK simply forgot that the funding transaction had already
confirmed at an earlier height.  So, it would check its tag, it would see that
910,000 was reorged out, and it would simply drop the commitment transaction,
because it got confused thinking that the funding transaction was confirmed at
that height, when obviously the funding transaction was confirmed way earlier.

So, now the fix is for LDK to tag the transactions at the proper height and
not get confused with the different heights.  And this also happens in the
case of a late HTLC claim transaction.  So, it's the same mechanism but with a
different type of transaction.  And the fix is for LDK to now tag properly the
height where the output confirmed, because you are spending an output, you
care at the confirmation height of that output, because that allows you to
count the difference between the height of the blocks.

_LDK #5731_

The next item, #5731, this is one where a fee update message from the channel
opener could make LDK forget the feerate of a fee update already included in
the commitment.  So, this means that BOLT2 allows the opener to send multiple
fee updates.  So, for example, we're at feerate 10.  As the opener, I could
tell you, "Let's switch up to feerate 20", and we could sign a transaction,
and immediately I could say, "Let's switch up to fee 30".  And this is fine
because LDK or any Lightning node should track both announced and committed
fee updates separately.  However, the issue here was that LDK wasn't leaving
room for two fee updates in sequence, which meant that it was overwriting the
latest fee update with the previous one.  So, this meant that in this case
specifically, LDK looked at the new fee update, which was 30, saw that this
fee hadn't been committed because there was simply no commitment transaction
that used it, and then, when making the next commitment transaction, it would
fall back to the feerate from before both updates, which obviously would
produce a signature that the peer would reject, because this fee had
completely been forgotten by the other peer.

So, now the fix is for LDK to track separately the announced and committed fee
updates so that it can handle when a peer sends two fee updates in a row, as
BOLT2 allows.

_LND #11422_

The next two items are from the LND repo.  So, #11422, this is LND stopping
from accepting or opening new channels that use the static remote key
commitment format.  So, this can be confusing because there's been so many
different formats in Lightning.  But in the early Lightning days, back in
2019, the option static remote key was introduced, because it was useful if a
user had lost data.  Previously, the legacy channel format required you to
keep in state the commitment key, the key you were using to sign each
commitment output.  So, if you were to lose the key data for a specific
commitment update, you couldn't properly recover that channel.  So, this new
option static remote key kept the same key for signing each commitment update,
so it required keeping less data.  However, the problem with this specific
type of channel is that a force close cannot reliably be fee bumped, and
that's what anchor outputs fix.

So, now LND is completely stopping from opening or accepting the static remote
key format, which is something that Eclair had done and we covered in
Newsletter #378.  So, there's multiple details about this, such as, for
example, there's a configuration option called protocol.no-anchors.  This
simply has no longer any effect.  And automatic channel type negotiation
requires both peers to support anchor outputs, else it would simply fail.  So,
yeah, this is a major change in LND and something that had been expected for a
while, since other implementations have already done.

_LND #11632_

The next item is #11632.  So, this is actually implementing a BOLTs
change, #1341, which was merged in October, which forbids control characters,
format characters and a few other Unicode categories in text fields such as
node aliases and invoice descriptions.  I think LND is the first
implementation to actually update these new text rules, which means that
potentially another implementation could produce a BOLT11 invoice that LND
will simply reject.  And from my understanding here, the point is to sort of
close potential issues such as, how do you call this?  Terminal injection.
So, by excluding these fields, you're protecting against the field that could
cause a terminal injection, or also log forging.  By including a new line
inside of an invoice description, an attacker can inject fake lines into your
node's log files.  And this can confuse monitoring tools or cover the tracks.
So, there's multiple ways an attacker could exploit that, which is why it was
banned in the BOLT specification.  Now, LND implements it, which could make it
incompatible with other implementations.

This PR also limits a cache of premature gossip messages by size rather than
message count.  This is exactly what I was saying earlier, that Eclair also
included in its latest release.  So, this was a potential DDoS attack that LND
is now protecting against.

_BTCPay Server #7874_

And finally, the latest item comes from the BTCPay Server repo #7874.  This is
about a bug in a feature called pull payments.  So, BTCPay Server has support
for pull payments via LNURL withdraw.  So, here, when reconciling in-progress
Lightning payouts, BTCPay Server canceled any payout that had no proof of
payment recorded.  This is obviously safe for most Lightning payments because
they're push payments.  But in the case of pull payments, if BTCPay Server
cancels the payout, it means that the payee can retry the pull payment.
However, if the pull payment was already in progress but the proof had not
been saved yet, this meant that the pull payment could be paid twice.  So, now
BTCPay Server leaves such payouts in progress for the merchant to manually
resolve, in order to avoid a potential double payment.  So, that's the end of
it.  Thank you.  Thank you, Mike, and listeners.

**Mike Schmidt**: Thanks, Gustavo.  We want to thank our guests, Henri,
Abubakar, Kamilla and Rearden for joining us this week.  Gustavo, thank you
for co-hosting.  Murch had to drop, but we thank him for his work and for
co-hosting as well.  And we'll hear you all next week.  Cheers.

{% include references.md %}
