---
title: 'Bitcoin Optech Newsletter #436: 2026 Year-in-Review Special'
permalink: /en/newsletters/2026/12/18/
name: 2026-12-18-newsletter
slug: 2026-12-18-newsletter
type: newsletter
layout: newsletter
lang: en

excerpt: >
  The ninth annual Bitcoin Optech Year-in-Review special summarizes notable
  developments in Bitcoin during all of 2026.
---

{{page.excerpt}} It's the sequel to our summaries from [2018][yirs 2018],
[2019][yirs 2019], [2020][yirs 2020], [2021][yirs 2021], [2022][yirs 2022],
[2023][yirs 2023], [2024][yirs 2024], and [2025][yirs 2025].

## Contents

* January
  * [BIP3 and BIP editors](#bipprocess)
  * [P2P feature negotiation](#featurenegotiation)
  * [Co-signer vaults and policies](#cosigners)
  * [Payment channel network theory](#pcntheory)
  * [Private transaction broadcast](#privatebroadcast)
* February
  * [Hornet Node](#hornet)
  * [OP_RETURN statistics](#opreturnstats)
  * [Dust attack mitigations](#dustdisposal)
  * [Descriptor extensions](#descriptors)
* March
  * [nVersion nonce space](#nversion)
  * [Splicing, taproot channels, and zero-fee commitments](#lnspecs)
  * [Argo, BLISK, PIPEs v2, and Binohash](#nosoftfork)
* April
  * [Payjoin](#payjoinadoption)
  * [Onion message and channel jamming](#lnjamming)
  * [Cluster mempool](#clustermempool)
  * [Nested MuSig2 for LN nodes](#kofnln)
  * [Bitcoin Kernel C API](#kernelapi)
* May
  * [Compact block filters](#filters)
  * [Node fingerprinting](#fingerprinting)
  * [P2P UTXO set sharing](#utxosetsharing)
  * [BIP322 generic signed messages](#bip322)
  * [TCP hole punching](#holepunching)
* June
  * [Testnet5](#bip95)
* July
  * [Formal verification](#formalverification)
  * [Cross-input signature aggregation](#cisa)
  * [BOLT12 offers](#offers)
* August
  * [Stale tip relay](#staletiprelay)
  * [Static Bitcoin Core binaries](#staticbinaries)
  * [Opt-in replay protection](#replayprotection)
  * [HWI maintenance mode](#hwi)
* September
  * [Babilonia and Shielded Bitcoin](#privacyprotocols)
  * [Utreexo and SwiftSync](#utreexo)
* October
  * [Offchain contracts](#lngap)
  * [Wallet backups and metadata](#walletbackups)
* November
  * [Anti-exfil signing](#antiexfil)
  * [Compact block reconstruction](#compactblocks)
  * [Mining pool payouts](#miningpayouts)
  * [Stratum v2 and Mining IPC](#stratumv2)
* December
  * [Cryptography upgrade design](#cryptoupgrade)
* Featured summaries
  * [Vulnerability disclosures](#vulns)
  * [Silent payments](#silentpayments)
  * [Quantum](#quantum)
  * [Soft fork proposals](#softforks)
  * [Ark](#ark)
  * [Major releases of popular infrastructure projects](#releases)
  * [Bitcoin Optech](#optech)

---

## January

{:#bipprocess}

- **BIP3 and BIP editors:** Following the discussion that went on [in
  2025][yir25 bip3] about updating the BIP process, [BIP3][] was
  [deployed][news388 bip3] this January, replacing BIP2. Among other changes,
  it reduces the number of statuses for a BIP from nine to four (Draft,
  Complete, Deployed, and Closed), introduces a changelog section to keep track
  of significant changes in a BIP, and abolishes the comment system. In August,
  Luke Dashjr was [removed][news418 dashjr removal] from the list of BIP
  editors. In November, Mark "Murch" Erhardt [resurfaced][news433 bip editors]
  a proposal to refresh the BIP editor team, citing a backlog of submissions
  awaiting editor review. Erhardt preferred a team of three editors who all
  contribute regularly and added that volunteers could serve a limited term.
  During the same discussion, several people volunteered and BIP editor
  Olaoluwa Osuntokun indicated plans to step down at the end of the year. {% assign timestamp="1:10" %}

{:#featurenegotiation}

- **P2P feature negotiation:** Anthony Towns [proposed][news386 feature] a
  single `feature` P2P message, sent between `version` and `verack`, for
  announcing and negotiating optional features. It is designed to let
  implementations extend the P2P protocol without coordinating a version bump.
  The proposal was published as [BIP434][] and [implemented][news410 bip434]
  in Bitcoin Core 32.1, which does not yet advertise any feature.
  [Stale tip relay](#staletiprelay) relies on it, as does Towns's draft
  [BIP333][], which [lets][news426 aliases] each peer choose its own one-byte
  message type IDs for [v2 P2P transport][topic v2 p2p transport]. {% assign timestamp="5:59" %}

{:#cosigners}

- **Co-signer vaults and policies:** Johan T. Halseth [posted][news386 vault]
  a prototype [vault][topic vaults]-like scheme whose co-signers use a blinded
  version of [MuSig2][topic musig] so they learn as little as possible about
  what they sign. Before signing a withdrawal, the co-signers require a
  zero-knowledge proof that the blinded transaction has the vault's relative
  timelock. Sigbash [announced][news393 sigbash] a version of its co-signing
  service that uses MuSig2 and zero-knowledge proofs to enforce a user's
  policy without seeing the transactions it signs, and last year's
  [chain code delegation][yir25 ccdelegation] proposal was
  [published][news392 bip89] as [BIP89][]. In October, Luke Carriere
  [posted][news430 policies] a draft standardizing the policies co-signers
  enforce so that wallets and co-signers from different designs interoperate. {% assign timestamp="7:30" %}

{:#pcntheory}

- **Payment channel network theory:** René Pickhardt [published][news389
  channel theory] a comprehensive study on the Lightning Network called "A
  Mathematical Theory of Payment Channel Networks". In his work, Pickhardt
  provides a geometric framework to analyze several phenomena observable on
  Lightning, such as channel depletion and capital inefficiencies, and how
  these are interconnected. Based on the conclusions drawn during his study,
  Pickhardt started a discussion on whether the [Ark protocol][topic ark] could
  be used more as [channel factories][topic channel factories] to improve
  efficiency of Lightning rather than an end-user payment solution (see
  [Newsletter #387][news387 channel factories]). Later on, in August,
  8144225309 published an implementation of SuperScalar, ZmnSCPxj's channel
  factory design (see [Newsletter #419][news419 superscalar]). {% assign timestamp="8:43" %}

{:#privatebroadcast}

- **Private transaction broadcast:** Also in January, Bitcoin Core
  [added][news388 private] a `privatebroadcast` option that sends each
  transaction submitted through `sendrawtransaction` over its own short-lived
  Tor or I2P connections. It is designed to [conceal][topic transaction origin
  privacy] the originator's IP address and keep separate transactions
  unlinkable. The option was released in [Bitcoin Core 31.0][news402 core31],
  and [31.1][news413 private] fixed a connection retry that could bypass Tor.
  Later fixes addressed leaks from how misbehaving peers were
  [disconnected][news425 private] and from [canceled][news426 private]
  broadcast attempts, and the feature was marked experimental. In November,
  Abubakar Sadiq Ismail [posted][news434 rebroadcast] about an attack that
  links an address to a node through Bitcoin Core's wallet rebroadcast, which
  does not use private broadcast, and several PRs propose limiting what the
  wallet rebroadcasts. {% assign timestamp="9:49" %}

## February

{:#hornet}

- **Hornet Node:** Toby Sharp [announced][news391 hornet] a highly parallel
  UTXO database for Hornet Node, Sharp's experimental client built around an
  executable specification of Bitcoin's consensus rules. In Sharp's preliminary
  benchmarks on a 32-core machine with 128 GB of RAM, Hornet Node revalidated
  the mainnet chain in 15 minutes, compared with 167 minutes for Bitcoin Core
  30.0. Both skipped script and signature checks. In April, Sharp
  [completed][news402 hornet] the specification of block validation rules other
  than script execution, which is left for future work. At the time, it had 34
  rules, each stated in English and checked by its own C++ function. The code,
  which wasn't public in February, is now [available][hornet gh]. Sharp hopes a
  complete specification will eventually allow [formal
  verification](#formalverification) that Bitcoin clients follow it. {% assign timestamp="12:22" %}

{:#opreturnstats}

- **OP_RETURN statistics:** After Bitcoin Core 30.0 [relaxed][yir25 opreturn]
  its default relay limits on OP_RETURN outputs, Anthony Towns [posted][news393
  opreturn] statistics in February on their use over about 20,000 blocks
  spanning the release. Of 24.4 million transactions with such outputs, 396
  exceeded the previous 83-byte limit, accounting for 0.44% of OP_RETURN data,
  and 61 had more than one. Two consensus proposals about embedded data, BIP110
  and SegData, are covered in the [soft fork summary](#softforks). {% assign timestamp="15:14" %}

{:#dustdisposal}

- **Dust attack mitigations:** Bubb1es [proposed][news391 dust disposal] a way
  to dispose of UTXOs sent during [dust attacks][topic output linking]. Wallets
  usually take care of a dust output by labeling or locking it, but that
  marking can be lost when a wallet is restored from its keys. Bubb1es proposed
  instead to make that UTXO unspendable by creating a transaction spending the
  whole value and having an OP_RETURN output. Later on, in May, a dedicated
  specification, [BIP451][], was merged to define a standardized way for
  wallets to correctly dispose of those outputs (see [Newsletter #404][news404
  bip451]). The draft BIP requires spending the dust UTXO to a single
  zero-value OP_RETURN output, with the entire input value paid as transaction
  fees. {% assign timestamp="17:11" %}

{:#descriptors}

- **Descriptor extensions:** Several extensions to [output descriptors][topic
  descriptors] were proposed this year. Craig Raw [proposed][news387 sp desc] a
  new top-level descriptor expression `sp()` for [silent payments][topic silent
  payments], specified in [BIP392][]. He also [proposed][news394 annot desc] a
  specification for adding useful metadata in the form of annotations to
  descriptors in [BIP393][]. Jean Pablo [proposed][news419 rawtr] `rawtr()` to
  express a P2TR output directly by its output key, which was specified in
  [BIP394][]. NTL [proposed][news423 unspend] a specification to make the
  [taproot][topic taproot] keypath unspendable, while João Dias
  [proposed][news428 hash preim] to add a private form for hash fragments to
  [miniscript][topic miniscript]. Finally, Raw [proposed][news435 canon]
  another BIP to define a canonical form to write a descriptor in a
  deterministic way. {% assign timestamp="19:06" %}

<div markdown="1" class="callout" id="vulns">

## Summary 2026: Vulnerability disclosures

In 2026, Optech summarized more than two dozen vulnerability disclosures, and
several projects changed how they ship and disclose fixes. Large language models
(LLMs) also helped find some of the bugs.

_Note: Optech only publishes the names of vulnerability discoverers if we think
they made a reasonable effort to minimize the risk of harm to users. We thank
all the individuals mentioned in this section for their insight and clear
concern for user safety._

In October, Bitcoin Core [amended][news429 policy] its security policy for bugs
it classifies as easily discoverable, such as those found with a simple LLM
prompt. It now backports their fixes to every maintained release and publishes
an advisory alongside the point releases, rather than waiting out an embargo.
Core Lightning took a different approach in August: it [released][news420 cln
embargo] version 26.06.7 as binaries and withheld the source code for 14 days,
relying on [reproducible builds][topic reproducible builds] for later
verification. Its [subsequent][news424 cln] security releases published the
source immediately but temporarily withheld some tests.

AI-assisted review also produced many reports. BTCPay Server 2.4.7
[fixed][news430 btcpay] 85 findings from Anthropic's OSS Scanner program.
Spiral's Project Loupe found bugs in [LDK][news430 loupe] and [Bitcoin
Core][news433 orphan], and its scanner was used to [audit][news415 coinswap]
Coinswap. Security releases also became frequent. From August to December,
Eclair shipped eight point releases with security fixes ([0.14.2][yir eclair
0.14.2], [0.14.3][yir eclair 0.14.3], [0.14.4 and 0.14.5][yir eclair 0.14.4],
[0.14.6][yir eclair 0.14.6], [0.14.7 and 0.14.8][yir eclair 0.14.7], and
[0.14.9][news435 eclair]), BTCPay Server six ([2.4.2][news418 btcpay],
[2.4.3][yir btcpay 2.4.3], [2.4.4][yir btcpay 2.4.4], [2.4.5][yir btcpay 2.4.5],
[2.4.6][yir btcpay 2.4.6], and [2.4.7][news430 btcpay]), Core Lightning five
([26.06.7][yir cln 26.06.7], [26.06.8][news424 cln], [26.06.9][yir cln 26.06.9],
[26.06.10][yir cln 26.06.10], and [26.06.11][yir cln 26.06.11]), and LDK five
([0.2.5][yir ldk 0.2.5], [0.2.6][yir ldk 0.2.6], [0.2.7][yir ldk 0.2.7],
[0.2.8][yir ldk 0.2.8], and [0.2.9][news435 ldk release]). BTCPay Server 2.5.0
[reported][news435 btcpay release] 181 security advisory reports closed since
the previous release.

In January, Bitcoin Core [warned][news387 migration] that a failed migration of
an unnamed legacy wallet in versions 30.0 and 30.1 could delete the wallet
directory, potentially losing funds. Version 30.2 [fixed][news388 core] the bug.

In May, Niklas Gögge [disclosed][news405 uaf] CVE-2024-52911, a use-after-free
bug in Bitcoin Core's parallel script validation that was discovered by Cory
Fields and fixed in 29.0. A miner could crash nodes with a specially crafted
invalid block, though at the cost of the proof of work. Also in May, Chandra
Pratap [disclosed][news407 cln] that a channel-opening message with an all-zero
funding txid crashed Core Lightning. In June, Nishant Bansal [disclosed][news411
lnd] that [gossip][topic channel announcements] messages with a zero timestamp
crashed LND. Both LN bugs were found by fuzzing.

At the end of July, attackers stole funds from wallets whose seeds had been
[generated by COLDCARD][news416 coldcard] hardware signing devices. Galaxy
Research later [attributed][galaxy coldcard] the theft of at least 1,778 BTC to
the bug. A 2021 firmware change had unintentionally switched seed generation
from the hardware random number generator to a predictable software one, leaving
seeds generated without supplemental dice rolls on Mk2 and Mk3 devices running
firmware 4.0.1 through 4.1.9 with roughly 40 bits of entropy instead of 128.
Seeds generated on Mk4, Mk5, and Q devices before the fixed firmware released on
July 31 were harder to attack but still well below the intended security level.
Several developers quickly reproduced the attack with the help of AI models.
Updating the firmware does not repair an existing seed, so affected users need
to move their funds to a new wallet.

Also in July, Pratap [disclosed][news416 cln] two memory-exhaustion bugs in how
Core Lightning handles gossip. In August, BTCPay Server 2.4.2 [fixed][news418
btcpay] a critical vulnerability that exposed LND credential files to
unauthenticated remote attackers, who used it to steal funds. Later that month,
Bastien Teinturier [disclosed][news419 lnd] that LND versions before 0.21.0
forgot a cooperatively closed channel after one confirmation. If a block reorg
then removed the closing transaction, a peer could confirm a revoked commitment
transaction and drain the channel without being penalized. The disclosure and
our original coverage said 0.20.0 included the fix, but a backport was
[reverted][lnd 10523] before 0.20.1, and the fix first shipped in 0.21.0. Users
of 0.20 releases should upgrade.

From late August to November, several disclosures described ways for a peer to
crash an LN node, many without needing a channel:

- *Core Lightning:* Erick Cestari [described][news421 cln] a flood of `ping`
  messages whose replies were never read. Bansal [reported][news429 cln] a crash
  from a channel announcement naming the same node at both ends, and later
  [another][news433 cln] from two channels sharing a `channel_id`, one variant
  of which was found by Eugene Siegel.

- *Eclair:* Matt Morehouse [disclosed][news425 eclair] two bugs, finding
  the first with his smite fuzzer and the second by having an LLM search the
  codebase for similar problems. Cestari [disclosed][news427 eclair] two more in
  channel opening, the first found by Morehouse using smite, and rorp
  [disclosed][news432 eclair] memory exhaustion through the `start_batch`
  message.

Other LN fixes addressed theft by a malicious peer or payer. In October, LDK
[fixed][news426 ldk] a bug in which a reconnecting peer could falsely claim to
have missed a commitment and then steal a forwarded [HTLC][topic htlc]. Eclair
fixed a [trampoline payments][topic trampoline payments] bug that
[allowed][news428 trampoline] an outgoing HTLC to expire after the incoming one,
and a [splicing][topic splicing] bug in which it [signed][news428 splice] an
invalid transaction based on unverified data from its peer. Also in October,
[BOLT11][] was [updated][news428 bolt11] to require exactly one payment hash per
invoice after attackers exploited LNP2PBot, whose invoice parser and
LN node picked different hashes from the same invoice. The bot treated completed
payouts as unpaid, so attackers were paid twice.

In December, first [Eclair][news434 eclair] and then [LDK][news435 ldk] fixed
the same splicing attack: a peer could abort a splice, negotiate the same
transaction again, and later broadcast a revoked commitment from the first
attempt whose HTLCs the node could no longer claim. [Eclair 0.14.9][news435
eclair] and [LDK 0.2.9][news435 ldk release] each fixed another bug that could
let a channel peer use a revoked commitment to steal the value of HTLCs.

Bitcoin Core published seven advisories in October and November. The [first
three][news429 core] used the new policy, were all found by Project Loupe, and
covered two memory-exhaustion bugs and an undo-file overflow that was considered
impractical to exploit. Antoine Poinsot then [announced][news431 core] three
more for bugs fixed in 29.2 and 30.0: a high-severity bug that could stop miners
from creating block templates after a reorg, one that on some nodes gave every
inbound [Tor][topic anonymity networks] peer whitelist permissions, and one that
let a peer stall processing of a [compact block][topic compact block relay].
Finally, Greg Sanders [disclosed][news433 orphan] a bug, reported by Project
Loupe and independently by stutxo, that let a peer temporarily stop a node from
processing blocks and transactions.

At the end of October, LND [mitigated][news430 lnd] a Linux kernel vulnerability
by disabling Multipath TCP listeners by default, which the demonstrated remote
exploit requires. Operators still need a patched kernel.

{% assign timestamp="21:23" %}

</div>

## March

{:#nversion}

- **nVersion nonce space:** Matt Corallo [proposed][news395 nversion]
  reserving 24 bits of the block header's `nVersion` field as extra nonce
  space for miners, up from 16. That lets mining hardware try 256 times as
  many headers before it needs new work from its controller. Some devices had
  already started using bits of `nTime` for the same purpose, which can
  distort block timestamps. The proposal was published as [BIP323][], which
  would replace [BIP320][] and leaves 5 bits for
  [soft fork signaling][topic soft fork activation]. Bitcoin Core now
  [excludes][news409 bip323] the reserved bits from its warning about unknown
  soft forks. {% assign timestamp="25:45" %}

{:#lnspecs}

- **Splicing, taproot channels, and zero-fee commitments:**
  [Splicing][topic splicing], which lets peers add or remove channel funds
  without closing the channel, was [merged][news398 splicing] into the LN
  specification in March, following last year's
  [implementation progress][yir25 lnsplicing]. In May, the specification added
  [simple taproot channels][news404 taproot], which use MuSig2 to make
  cooperative closes smaller and more private but must stay
  [unannounced][topic unannounced channels] pending a
  [gossip upgrade][news429 gossip], and [zero-fee commitments][news404 0fc],
  which leave fee payment to a child transaction so peers no longer need to
  agree on a feerate. Core Lightning 26.04 [enabled][news402 cln] splicing by
  default, LND 0.21.0-beta [added][news409 lnd] production-ready simple
  taproot channels, and Eclair 0.14.0 [supported][news407 eclair] all three,
  with zero-fee commitments experimental. {% assign timestamp="27:35" %}

{:#nosoftfork}

- **Argo, BLISK, PIPEs v2, and Binohash:** Four proposals early in the year
  described ways to enforce richer spending conditions under existing
  consensus rules. Following last year's [garbled locks][yir25 garbled], Liam
  Eagen and Ying Tong Lai [published][news390 argo] Argo, a garbling technique
  over arithmetic circuits that they say enables over 1,000 times more
  efficient garbled SNARK verifiers for [BitVM][topic acc]-style contracts,
  although constructing those verifiers is left to later work. Oleksandr
  Kurbatov [introduced][news392 blisk] BLISK, which compiles an AND/OR
  authorization policy into one public key, using [MuSig2][topic musig] for
  AND gates and Diffie-Hellman key exchange for OR gates. A spend needs a
  single [schnorr signature][topic schnorr signatures], and only the signers
  see the policy. Misha Komarov [described][news393 pipes] PIPEs v2, which
  uses witness encryption to release a private key only when a condition is
  met, such as the existence of a valid zero-knowledge proof. The key comes
  from a distributed setup designed to keep it secret if any participant is
  honest. Komarov called the result a binary [covenant][topic covenants]
  because it controls whether an output can be spent but not how, and
  [estimated][pipes cost] about $100 to $200 of rented computation per use.
  Robin Linus [presented][news396 binohash] Binohash, a hash function for
  Bitcoin Script with about 84 bits of collision resistance. It combines
  proof-of-work signature grinding with the `FindAndDelete` behavior of legacy
  `OP_CHECKMULTISIG` and, according to the paper, enables limited transaction
  introspection. {% assign timestamp="29:19" %}

<div markdown="1" class="callout" id="silentpayments">

## Summary 2026: Silent payments

[Silent payments][topic silent payments], specified in [BIP352][], let a
receiver publish one reusable address without linking the payments made to it
onchain. Several wallets could already send to these addresses. In 2026, new
specifications, a libsecp256k1 module, and faster scanning servers addressed the
harder part: receiving, which requires checking every eligible transaction for a
payment.

BIP352 itself received one protocol change. In February, Sebastian Falbesoner
[described][news392 kmax] how a block filled with outputs to a single recipient
could take that recipient several minutes to scan. The BIP now [limits][news395
kmax] a transaction to 2,323 outputs per recipient group, the most taproot
outputs that fit in a standard transaction, which reduces the worst case to tens
of seconds. The limit is theoretically incompatible with earlier versions, but
no existing wallet was expected to be affected. The BIP also now [warns][news400
filter] wallets to keep scanning after finding an output they choose to ignore,
such as dust, because they could otherwise miss later outputs in the same
transaction.

Three new BIPs cover wallet backups and spending. Craig Raw's [BIP392][news396
descriptor] defines `sp()` [descriptors][topic descriptors], and his
[BIP393][news400 annotations] lets any descriptor carry recovery hints, such as
the block height where scanning should start. [BIP376][news401 psbt], by nymius,
adds the [PSBT][topic psbt] fields needed to spend silent payment outputs,
complementing [BIP375][]'s fields for creating them.

In July, Bitcoin Core's `libbitcoinkernel` library [began exposing][news414
kernel] the input data that external programs need to scan for silent payments,
sparing them from parsing raw transactions themselves. Later that month,
libsecp256k1 [merged][news415 libsecp] a silent payments module for sending and
for scanning by full nodes, which was [released][news417 libsecp] in version
0.8.0. Bitcoin Core then [used][news425 core] it to begin its own BIP352
implementation and soon [fixed][news426 core] a bug that could have caused it to
miss payments. Users can't send or receive silent payments with Bitcoin Core
yet: the PRs for [sending][core sp send] and [receiving][core sp receive] were
still open in mid-December.

Wallet support grew throughout the year:

- *Sending:* [Nunchuk][news393 nunchuk], an [Electrum plugin][news419 electrum],
  and the [Breez SDK][news432 breez] added support for paying silent payment
  addresses.

- *Receiving:* Sparrow [added][news410 sparrow] receiving wallets, including for
  airgapped hardware signing devices, after [adding][news397 sparrow] BIP375
  support earlier in the year. [Ibis Wallet][news428 ibis sp] also added
  receiving, and Bull Bitcoin Mobile [added][news432 bull sp] experimental
  sending and receiving.

- *Scanning:* The Frigate server, [covered][news389 frigate] in January, scans
  on behalf of wallets and [gained][news401 frigate] support for more types of
  GPUs. Sparrow's receiving wallets rely on it. The server must be given the
  wallet's scan key, so its operator can see incoming payments but can't spend
  them. A separate scanner, [spscand][news432 spscand], lets the Electrum plugin
  receive payments too and can scan using the user's own node.

Research continued on harder cases. Rob Segers [measured][news422 light] how
much data light clients must download to scan for themselves. With the BlindBit
server's current design, they download more than twice as much as they would
using [compact block filters][topic compact block filters] that cover only
taproot outputs. In exchange, they get no false matches and don't need to
download a full block each time they find a match. average_gary
[proposed][news421 coinbase] paying miners to silent payment addresses directly
from the coinbase transaction. Oleksandr Kurbatov [described][news429
multiparty] how signers using [MuSig2][topic musig] or [FROST][topic threshold
signature] could jointly send a silent payment, which BIP352 doesn't recommend
because it lacks a security proof. A paper with proofs is under internal review.

{% assign timestamp="31:01" %}

</div>

## April

{:#payjoinadoption}

- **Payjoin:** Armin Sabouri [analyzed][news399 payjoin] how differences
  between the spender's and receiver's wallets can let an observer divide a
  [payjoin][topic payjoin] transaction's inputs and outputs by owner and
  potentially recover the payment amount. [BIP77][], the asynchronous version
  of the protocol, was [updated][news409 bip77] to specify how a receiver
  replies to a spender that supports only the original [BIP78][]. Payjoin Dev
  Kit [released][news419 pdk] its first stable version with both protocols,
  and Bull Bitcoin [made][news432 bull] payjoin the default for exchange
  orders from its mobile wallet. BTCPay Server [removed][news435 btcpay] its
  BIP78 support, citing a risk of duplicate payments and wallets' move to
  BIP77. {% assign timestamp="35:53" %}

{:#lnjamming}

- **Onion message and channel jamming:** In April, Erick Cestari
  [described][news402 jamming] how attackers could jam [onion messages][topic
  onion messages], which nodes relay for free, by flooding the network until
  peers hit their rate limits and drop legitimate messages. Cestari surveyed
  four mitigations, from upfront fees to rate limits that trace spam toward its
  source. The LN specification later [added][news416 bit] a feature bit for
  nodes that accept onion messages only from channel peers. For [channel
  jamming][topic channel jamming attacks], LND [implemented][news428 lnd] an
  experimental, log-only version of the reputation scheme [simulated][yir25
  channeljamming] last year, and Antoine Riard [proposed][news418 cmtc] a
  contract that would charge fees based on how long a payment is held. {% assign timestamp="37:52" %}

{:#clustermempool}

- **Cluster mempool:** April also saw the [release][news402 core31] of Bitcoin
  Core 31.0 with the [cluster mempool][topic cluster mempool] design, whose
  implementation was completed [last year][yir25 clustermempool]. The release
  replaces ancestor and descendant limits with default limits of 64
  transactions and 101,000 vbytes per cluster of connected transactions,
  removes the [CPFP carve out][topic cpfp carve out], accepts replacements only
  if they improve the mempool's feerate diagram, and [extends][news386 1p1c]
  one-parent-one-child package relay of parents paying below the minimum relay
  feerate to transactions that are not [TRUC][topic v3 transaction relay]. Each
  cluster is ordered by Pieter Wuille's [spanning-forest linearization][news386
  sfl] algorithm, with a [cost model][news395 cost] used to bound the CPU time
  spent. In Bitcoin Core 32.1, Anthony Towns [replaced][news418 ratelimit]
  per-peer rate limits on transaction announcements with a global limit whose
  backlog is ordered by cluster mempool rules, and Abubakar Sadiq Ismail
  [added][news420 estimator] a mempool-based fee estimator that uses chunk
  feerates and by default can only lower existing estimates. {% assign timestamp="39:27" %}

{:#kofnln}

- **Nested MuSig2 for LN nodes:** ZmnSCPxj [proposed][news401 musigln] to
  leverage nested [MuSig2][topic musig] to create k-of-n multisignature
  Lightning nodes. The proposal would modify the BOLTs specifications to allow
  nodes to create revocation keys without using a shachain, which is not
  suitable for k-of-n multisignature schemes. ZmnSCPxj noted the trade-off that
  the node's channel peers would need to store individual revocation keys
  instead of the compact shachain representation, tripling the on-disk space
  needed for channel history. Because nested MuSig2 is an n-of-n protocol,
  ZmnSCPxj added that the k-of-n threshold could come from FROST, specified in
  [BIP445][news435 FROST] in December, whose signing protocol is similar to
  MuSig2's. {% assign timestamp="42:40" %}

{:#kernelapi}

- **Bitcoin Kernel C API:** Following the introduction of `bitcoinkernel` APIs
  [in 2025][yir2025 c api], several additions have been made to the library.
  One PR [added][news390 header api] methods for block header manipulation and
  validation, while a follow-up PR [extended][news401 header ser] the API for
  header serialization. Developers [added][news398 timelock api] interfaces for
  accessing [timelock][topic timelocks] fields and for context-free checks of
  [blocks][news400 cont free blocks] and [transactions][news404 cont free
  trans]. APIs were extended to add support for [retrieving ancestors by block
  height][news403 ancestor] and to expose each transaction input's [witness
  stack and `scriptSig`][news414 witness]. Notably, [Floresta 0.9.0][news401
  floresta] replaced libbitcoinconsensus with Bitcoin Kernel for approximately
  15x faster script validation. {% assign timestamp="44:03" %}

## May

{:#filters}

- **Compact block filters:** Csaba Purszki [proposed][news403 fuse] binary
  fuse filters, which answer each query in constant time, as an alternative
  to the Golomb-Rice coded sets that [BIP158][] specifies for [compact block
  filters][topic compact block filters]. Preliminary benchmarks on mainnet
  blocks showed queries 6 to 80 times faster at the cost of slightly more
  bandwidth. Optout later [requested feedback][news420 range] on block-range
  filters, each built from the scripts of a range of blocks, so that a client
  fetches individual block filters only for ranges that match. In preliminary
  simulations, 256-block ranges reduced total download size by about 70% to
  80% for scripts with few transactions. {% assign timestamp="45:56" %}

{:#fingerprinting}

- **Node fingerprinting:** Naiyoma [posted][news404 fingerprinting] candidate
  fixes for the [attack][yir25 fingerprinting] that identifies the same node
  on multiple networks, such as IPv4 and [Tor][topic anonymity networks], by
  comparing the timestamps in its `addr` messages. Bitcoin Core stops sharing
  addresses with timestamps over 30 days old, so making timestamps newer could
  keep departed nodes' addresses circulating and making them older could drop
  addresses too early. Daniela Brozzoni [suggested][fingerprinting reply]
  keeping real timestamps for addresses on the requester's network and randomly
  aging the rest, which Naiyoma supported. Bitcoin Core later
  [fixed][news432 port] a separate leak that could reveal a node's clearnet
  listening port to a malicious Tor or I2P peer. {% assign timestamp="47:12" %}

{:#utxosetsharing}

- **P2P UTXO set sharing:** In May, Fabian Jahr [proposed][news405 utxoshare] a
  draft BIP that lets a new node using [assumeUTXO][topic assumeutxo] download
  its UTXO set snapshot from peers instead of from an external source. The
  snapshot is split into chunks whose hashes the node checks against a merkle
  root it knows, so chunks can be fetched from several peers and verified as
  they arrive. The draft now negotiates its messages using
  [BIP434](#featurenegotiation). Separately, l-henri [posted][news434 stark] a
  succinct STARK proof intended to show that a newer snapshot results from
  replaying blocks on top of one whose hash Bitcoin Core hardcodes, without
  checking scripts or signatures. {% assign timestamp="48:38" %}

{:#bip322}

- **BIP322 generic signed messages:** Oliver Gugger [proposed][news406 bip322]
  changes to [BIP322][topic generic signmessage], the 2018 draft that lets a
  wallet sign a message for any script it could spend. The
  [merged][news405 bip322] update makes breaking changes, prefixing each
  signature with its variant and including UTXO information in
  [proofs of funds][topic proof of reserves] so their witnesses can be
  validated offline. It also specifies PSBT-based signing with a field that
  lets signing devices display the message. The BIP was advanced to Complete,
  and the [Ledger Bitcoin app][news435 ledger] and
  [Passport Core][news435 passport] later added support.

{:#holepunching}

- **TCP hole punching:** 0xB10C [suggested][news406 holepunch] TCP hole
  punching, in which two nodes behind home routers open connections to each
  other at the same moment so that each router lets the other's traffic
  through. It followed data indicating that [enabling][news365 natpmp]
  automatic port forwarding by default in Bitcoin Core 30.0 had not made many
  more home nodes reachable. More reachable honest nodes could make it harder
  for attackers to [eclipse][topic eclipse attacks] a node. 0xB10C later
  [explored][news430 holepunch] a design that needs no third-party
  coordinator. {% assign timestamp="50:29" %}

<div markdown="1" class="callout" id="quantum">

## Summary 2026: Quantum

Bitcoin's signatures are secure only while nobody can compute a private key
from its public key. A sufficiently powerful quantum computer could do so,
allowing theft of any coins whose public key is known. Work on [quantum
resistance][topic quantum resistance] this year [continued][yir25 quantum] to
address which post-quantum signature schemes Bitcoin could use, which output
types would carry them, and what should happen to coins that are not migrated.
In December, concern that advances in cryptanalysis could weaken Bitcoin's
current signatures without a quantum computer led nine developers, who said
they knew of no concrete attack, to make post-quantum signatures their top
priority.

- *Signature schemes:* Much of the work focused on hash-based signatures, whose
  security rests only on a hash function such as SHA256. Mikhail Kudinov and
  Jonas Nick's [evaluation][news386 hash], published at the end of last year,
  found ways to shrink them but no efficient way to derive child public keys
  from parent public keys and no practical multisignature or threshold schemes.
  The smallest hash-based signatures are stateful, and a signer that loses its
  state, for example by restoring a backup, can reuse a one-time key and let an
  observer forge signatures. Nick's [SHRINCS][news391 shrincs] signs statefully
  in normal operation and falls back to larger stateless signatures when its
  state may have been lost. Its [draft BIP][news421 shrincs] (since assigned
  BIP363) specifies stateful signatures starting at 548 bytes and a 5,777-byte
  stateless fallback, compared with 64 bytes for schnorr. SHRINCS also received
  a [library][news419 libshrincs] with machine-checked proofs of its one-time
  signature component and a first [security analysis][news434 shrincs].
  [SHRIMPS][news399 shrimps] is a related design for keys used from several
  devices.

  Conduition [reported][news391 slhdsa] that optimized verification of SLH-DSA
  hash-based signatures performed about as well under load as single-threaded
  schnorr verification. Developers [compared][news412 lattice] hash-based
  schemes with smaller lattice-based ones such as [Falcon][news391 falcon], and
  Conduition [wrote][news399 isogeny] that isogeny-based schemes are smaller
  still and could preserve BIP32-style derivation. Pieter Wuille
  [described][news412 bop2] BoP-2, which combines schnorr with a post-quantum
  scheme so that someone who breaks either one cannot alter the combined
  signature. Conduition [listed][news434 stack] options for signatures above
  Script's 520-byte stack element limit, which even the smallest SHRINCS
  signature exceeds. To offset signature size, remix7531 [benchmarked][news412
  stark] aggregating many signature verifications into one STARK proof, and
  Conduition [sketched][news425 snark] compressing a block's post-quantum
  signatures into one SNARK. Conduition also [designed][news403 hd] BIP32-like
  wallets that derive fallback SPHINCS keys alongside secp256k1 keys.

- *Output types:* [BIP360][] was [published][news393 p2mr], specifying
  pay-to-merkle-root (P2MR), an output type like taproot without the keypath
  spend. Its outputs commit to a script tree's merkle root and not to a public
  key, so an output itself reveals no public key. Protecting keys revealed
  while spending still requires a post-quantum signature scheme. Ethan Heilman
  [proposed][news395 agility] that P2MR scripts include a costlier fallback
  signature algorithm in case the primary one breaks. Wuille [replied][news395
  limits] that Bitcoin as a whole depends on every signature scheme adopted at
  scale, so moving to a new one eventually requires disabling the old. Antoine
  Poinsot [argued][news403 pqout] for a plain post-quantum output type, so that
  letting users migrate would not wait on deciding whether to disable
  quantum-vulnerable spends.

  Wuille [argued][news412 trigger] that an output type keeping cheap elliptic
  curve spends offers unclear quantum resistance unless users are confident
  those spends will be disabled, and proposed writing that expectation into
  consensus with a tripwire. The tripwire disables the type's elliptic curve
  spends once anyone spends from a public key generated so that nobody knows
  its private key. Wuille wrote that the tripwire is not expected to trigger
  and that, because users must always be prepared for disabling, a later soft
  fork that disables those spends could not be considered confiscatory. A
  second mechanism would let a hashrate majority trigger the disabling.

  Wuille's [comparison][news417 pqout] of candidate output types favored
  deploying two. P2TRv2, a taproot-like type with those triggers, would keep
  today's transaction costs to ease migration before a sufficiently powerful
  quantum computer exists. A longer-term P2MR-based type with a [new witness
  style][news417 pqwit] would let elliptic curve and post-quantum spends be
  priced independently. Conduition [argued][news421 pqout] that pairing P2TRv2
  with [cross-input signature aggregation](#cisa) would give users a fee
  incentive to migrate, but several developers [preferred][news425 pqout] not
  to bundle the two.

- *Unmigrated coins:* A census by duncan0k [found][news434 census] 35.6% of the
  UTXO set's value in outputs whose public key or script is already onchain.
  Tadge Dryja [described][news434 framework] a dilemma in recovering coins
  whose owners have not prepared. Requiring proof of a secret that alone
  controls the coins, such as a BIP32 seed, destroys coins not derived from
  one, including every output from before BIP32 existed. Accepting information
  that merely has not been published, such as the public key behind a hashed
  address, allows theft by anyone the owner shared it with.

  Jameson Lopp [examined][news408 game] the incentives of market participants
  if an attacker suddenly gained large amounts of bitcoin, and the updated
  [Hourglass][news395 hourglass] proposal aims to limit that impact by allowing
  one P2PK spend per block that removes at most one bitcoin from its output.
  [BIP361][] was [published][news402 bip361], outlining a first phase that
  prohibits sending to quantum-vulnerable addresses and a second in which ECDSA
  and schnorr spends must also satisfy a quantum-safe rescue protocol. Olaoluwa
  Osuntokun [implemented][news403 recovery] a long-discussed mechanism for such
  a rescue, a zk-STARK proof that a key was derived from a BIP32 seed, which an
  attacker who computed only the private key could not produce.

  Shinobi [proposed][news417 layered] accepting any of several recovery methods
  for hashed addresses, since no single method covers every way keys have been
  generated. Conduition's [DropKick][news421 dropkick] has users commit to a
  post-quantum key before revealing proof of ownership, and James Tagg's
  [QSAVE][news430 qsave] would send unmigrated coins spent without a second
  factor to recovery outputs instead of destroying them. Other ideas included
  bitKingAE's [proof-of-decay][news430 decay], which gradually reduces the
  value of exposed outputs that are not moved, and Cory Fields's [thought
  experiment][news434 landmines] in which anyone spending a legacy output must
  post collateral that a prepared owner could claim.

- *Other protocols:* Osuntokun [outlined][news408 bip324] options for a
  post-quantum upgrade of [BIP324][] encrypted transport, which would not need
  a consensus change, and [analyzed][news408 ln] LN layer by layer, concluding
  that it would likely have to give up its single node key. Ahmet Kurt
  [proposed][news424 pqln] PQLN, which upgrades LN's offchain layers and leaves
  its onchain parts for a consensus change.

In December, nine developers [said][news434 statement] that making post-quantum
signatures available in Bitcoin was their top priority. The statement
attributed the faster timeline to recent events, including discoveries that AI
labs have described as weaknesses in the mathematics underlying some widely
used cryptography and that government agencies have cited in urging a faster
move to post-quantum cryptography. The signers wrote that they were not aware
of any concrete attacks and had no non-public information. They intend to draft
proposals by the end of January 2027 for a signature scheme, its integration
into Script, and at least one new output type.

Four days after the statement, its signers and one other developer posted a
high-level design (see [Cryptography upgrade design](#cryptoupgrade)) whose
immediate concern is not a quantum computer but eroding confidence in secp256k1
after those reports. As first posted, it used a P2MR-like output type, SHRINCS
as its long-term signature scheme, and a tripwire on its elliptic curve spends,
which use the larger P-521 curve. The tripwire would have applied only to the
new output type, and the authors wrote that as a group they take no position on
freezing or burning vulnerable coins. After many objections, the group dropped
the tripwire in a [revision][waystone] posted on December 17. The design and
many alternative proposals were still being actively discussed at the time of
writing.

{% assign timestamp="52:34" %}

</div>

## June

{:#bip95}

- **Testnet5:** In June, Pol Espinasa and Fabian Jahr [proposed][news409
  testnet5] testnet5 to replace [testnet4][topic testnet]. Persistent
  exploitation of testnet4's exception allowing minimum-difficulty blocks after
  long gaps caused frequent small reorgs. The resulting [BIP95][] removes the
  exception, raises the minimum difficulty about a millionfold, and enforces
  the proposed [consensus cleanup][topic consensus cleanup] rules of BIP54 from
  block 1 so miners can test software against them. Anthony Towns [set
  up][news431 testnet5] a public pool for mining the genesis block, which
  commits to a mainnet block hash so nobody could mine blocks in advance. The
  block was [mined][news432 testnet5] in November, and [Rust Bitcoin][news433
  rust] and [Sparrow][news435 sparrow] later added support. {% assign timestamp="1:01:59" %}

<div markdown="1" class="callout" id="softforks">

## Summary 2026: Soft fork proposals

This summary covers the year's consensus change proposals other than
post-quantum proposals, which are in the [quantum summary](#quantum), and
cross-input signature aggregation, which has [its own item](#cisa).

- *Consensus cleanup:* The [consensus cleanup][topic consensus cleanup]
  proposal ([BIP54][]) was [implemented][news392 inquisition] in Bitcoin
  Inquisition and is enforced from block 1 on [testnet5](#bip95). Antoine
  Poinsot [demonstrated][news403 slow] on [signet][topic signet] the kind of
  slow-to-validate blocks it prevents. Bitcoin Core's block templates now
  [follow][news422 template] both of its timestamp rules, and libbitcoin
  [implemented][news434 bip54] the full set of rules.

  Discussion [continued][news391 bip54] on the rule fixing the coinbase
  transaction's `nLockTime`, which some worried takes potential nonce space
  from miners, and on the rule invalidating transactions whose
  witness-stripped size is 64 bytes. Jeremy Rubin [described][news408 64byte]
  possible uses for such transactions and [proposed][news412 merkle] instead
  invalidating blocks whose merkle tree contains an internal node with a
  preimage that could be parsed as one. Several replies preferred BIP54's
  simpler rule, and its rationale was [updated][news414 rationale] to
  describe the alternative. Josh Doman [asked][news386 relax] whether BIP54's
  timestamp rules should be relaxed so that the overflow of block timestamps
  in 2106 could be fixed with a soft fork.

- *Transaction templates:* `OP_TEMPLATEHASH` was [published][news397 bip448]
  as draft [BIP446][], along with [BIP448][], which bundles it with
  `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]) and
  `OP_INTERNALKEY`. Antoine Poinsot [described][news395 tooling] preliminary
  work adding the bundle to [miniscript][topic miniscript] and
  [PSBTs][topic psbt], and Bitcoin Inquisition [activated][news415
  inquisition] `OP_TEMPLATEHASH` on signet. Greg Sanders [migrated][news390
  symmetry] an [LN-Symmetry][topic eltoo] proof of concept to the bundle.
  AaronZhang [ran][news434 symmetry] a toy LN-Symmetry channel on signet in
  which a newer state replaced a deliberately published old one. Steven Roose
  [demonstrated][news419 ark] an [Ark](#ark) implementation using the opcode.

  Ademan [released][news408 vault] a [vault][topic vaults] built from
  `OP_CHECKTEMPLATEVERIFY` ([CTV][topic op_checktemplateverify]) alone, and
  Lillian Wang [compared][news425 vaults] vault constructions under several
  covenant proposals. John Law [described][news425 depots] depots, in which
  many users' LN channels share one output and each small claim is replaced
  by a chance at a large one. Depots need both CTV and CSFS.

- *Other opcode proposals:* Draft BIPs were published for
  [`OP_TXHASH`][news390 txhash] (BIP346), [`OP_PAIRCOMMIT`][news395
  paircommit] (BIP442), and [`OP_TWEAKADD`][news407 tweakadd] (BIP449).
  billymcbip [proposed][news386 cc] `OP_CHECKCONSOLIDATION` to make
  consolidating outputs that share a `scriptPubKey` cheaper.

- *Script Restoration:* The varops budget, which limits the validation cost
  of scripts, and the [tapscript][topic tapscript] version that restores
  opcodes disabled in 2010 were [published][news400 gsr] as draft [BIP440][]
  and [BIP441][]. In November, Julian Moik and Rusty Russell [posted][news434
  gsr] an overview of the five documents now specifying that tapscript
  version, which also add an `OP_TX` introspection opcode, CSFS,
  `OP_TWEAKADD`, and reusable macros. They proposed activating all five
  together as one soft fork.

- *Embedded data:* [BIP110][], a proposed one-year restriction on some
  types of data-carrying techniques within transactions, was
  [published][news392 bip110] and then [marked][news418 bip110] Closed after
  nodes enforcing it split in August onto a chain that stalled. MrHash
  [drafted][news417 segdata] Segregated Data, a prunable block region for
  arbitrary data.

- *Other proposals:* Asher Haim [urged][news386 2106] developers to prepare to
  migrate block timestamps from 32 to 64 bits before they overflow in 2106.
  Josh Doman [proposed][news417 expiry] letting a spend expire if its parent
  transaction confirmed too late, which avoids the [free relay][topic free
  relay] problem of earlier transaction expiry proposals. Ori Newman
  [argued][news430 bip300] that a miner with 26% of hashrate could indefinitely
  censor a withdrawal under the [drivechains][topic sidechains] proposal
  (BIP300).

{% assign timestamp="1:04:09" %}

</div>

## July

{:#formalverification}

- **Formal verification:** A machine-checked Rocq proof by remix7531
  [showed][news401 secp] that C code taken from libsecp256k1 correctly
  multiplies scalars modulo the curve order. With Jonas Nick, remix7531 later
  [published][news419 libshrincs] libshrincs, a C implementation of the
  one-time signature scheme used by the [post-quantum][topic quantum
  resistance] SHRINCS proposal, with machine-checked proofs of functional
  correctness and an unforgeability bound. Keagan McClelland
  [announced][news414 btcverified] btc-verified, which specifies parts of the
  Bitcoin protocol in Lean, and proved that, in its model, no two transaction
  lists passing Bitcoin Core's merkle root mutation check can share a root
  without a SHA256 collision. Pieter Wuille [posted][news425 bounds] a Lean
  proof that the two timestamp rules in the [consensus cleanup][topic consensus
  cleanup] proposal bound a chain's length for a given elapsed time and total
  work. Hyunhum Cho [introduced][news391 bithoven] Bithoven, an imperative
  language that compiles to Bitcoin Script, with formally defined semantics and
  proofs of safety properties. {% assign timestamp="1:07:18" %}

{:#cisa}

- **Cross-input signature aggregation:** In July, Fabian Jahr [posted][news415
  dahlias] a draft BIP for [DahLIAS][yir25 dahlias], an interactive protocol
  that produces a single 64-byte signature for multiple keys and messages. Jahr
  later [proposed][news417 cisa] BIP460, a soft fork adding [cross-input
  signature aggregation][topic cisa] (CISA) to reduce the size of transactions
  with multiple inputs. Keypath spends of outputs using a new witness version
  could share one DahLIAS signature, use non-interactive half aggregation to
  roughly halve their signature data, or opt out. Scriptpath spends would not
  be aggregated. BIP460 and the two aggregation schemes it uses were
  [published][news430 cisa] as draft BIPs in November. {% assign timestamp="1:09:18" %}

{:#offers}

- **BOLT12 offers:** In July, [payer proofs][topic proof of payment] were
  [added][news416 proofs] to the BOLT12 specification of [offers][topic
  offers], which was [merged][yir24 offers] in 2024. A payment preimage proves
  that an invoice was paid but not by whom. A payer proof also proves that the
  spender requested the invoice and can omit selected invoice fields. Earlier,
  BLIP42 [specified][news406 contacts] how an invoice request can carry a
  contact secret and the spender's own offer, letting the receiver recognize
  known contacts and pay them back. LND [began][news410 lnd] implementing
  offers and by December had [merged][news435 lnd] support for receiving offer
  payments, disabled by default, but not for paying offers. {% assign timestamp="1:11:56" %}

## August

{:#staletiprelay}

- **Stale tip relay:** Ram and w0xlt [proposed][news417 staletip] an opt-in
  `staletip` P2P message, negotiated using [BIP434](#featurenegotiation), for
  announcing recent stale chain tips. The stale block rate
  [indicates][yir25 stalerates] how well blocks propagate, but it is hard to
  measure because a block stops being relayed once a competing block wins.
  Each announcement carries the stale branch's headers and says whether the
  sender will serve the block data. The proposal was
  [published][news423 staletip] as draft [BIP332][]. Antoine Poinsot
  [suggested][news432 staletip] relaying only headers at first because
  relaying block data could change mining incentives, an effect both Poinsot
  and BIP co-author Anthony Towns expected to be small. {% assign timestamp="1:13:06" %}

{:#staticbinaries}

- **Static Bitcoin Core binaries:** In August, Michael Ford (fanquake)
  [announced][news418 static bin] test builds for Bitcoin Core's static release
  binaries on Linux, using the existing [Guix infrastructure][topic
  reproducible builds] and removing the last remaining runtime dependencies.
  Current Linux release binaries load the C library (glibc) from the user's
  operating system, so they only run on systems with a compatible version and
  execute some code outside the binary that reproducible builds let users
  verify. Ford released test binaries for `bitcoind` and the other command-line
  utilities. The work, which started back in 2022, required several changes to
  external dependencies, such as the GCC compiler and glibc itself. {% assign timestamp="1:16:44" %}

{:#replayprotection}

- **Opt-in replay protection:** Following [BIP110](#softforks)'s unsuccessful
  activation attempt, Moonsettler [proposed][news420 replay] opt-in replay
  protection, a way to make a transaction valid on only one side of a chain
  split. The transaction would commit to an earlier block's hash in its
  [taproot annex][topic annex] and be valid only on a chain containing that
  block. Sjors Provoost later [prototyped][news430 replay] a variant using a
  new witness version. Its annex names a block by height, and signatures
  commit to that block's hash without including it. Anthony Towns replied that
  a [BIP118][]-style public key encoding would avoid the new witness version,
  but Provoost believed it would not work for keypath spends. {% assign timestamp="1:19:15" %}

{:#hwi}

- **HWI maintenance mode:** Also in August, Ava Chow [announced][news420 hwi]
  that the Hardware Wallet Interface ([HWI][topic hwi]), which lets Bitcoin
  Core and other software communicate with hardware signing devices, will take
  no new features or devices beyond completing the [MuSig2][topic musig]
  support begun in [HWI 3.2.0][news392 hwi]. A release with MuSig2 will likely
  be its last, and the repository will be archived once a replacement is ready.
  Chow said HWI's Python codebase prevents it from being [reproducibly
  built][topic reproducible builds] and shipped with Bitcoin Core, and named
  [BHWI][bhwi], a Rust implementation under development, as a promising
  successor. {% assign timestamp="1:20:41" %}

<div markdown="1" class="callout" id="ark">

## Summary 2026: Ark

[Ark][topic ark] is a protocol in which many users share onchain outputs
through trees of presigned transactions coordinated by a server. Each user's
portion, called a virtual UTXO (VTXO), can be transferred offchain with the
server's cooperation or withdrawn onchain without it.

In January, Second's Bark implementation [moved][news393 hark] to hashlock Ark
(hArk), which lets users who are offline during a round delegate signing for
their new VTXOs to a set of cosigners, trusting that the cosigners do not all
collude. Second [opened][news410 bark] a public Bark server on mainnet in
June, following last year's [launch][news381 arkade] of Arkade, another
implementation. Lightning Labs [released][news415 wavelength] an alpha of
Wavelength, a payments toolkit that uses an Ark-like settlement layer, on test
networks in July and made it [available][news432 wavelength] to everyone on
mainnet in October. New wallets [Arké][news410 arke] and [Noah][news410 noah]
were built on Bark, [Ibis Wallet][news428 ibis] added Ark support using it,
and Alby Hub [shipped][news410 alby] an experimental Ark backend. Because
implementations construct VTXOs differently, Jgmcalpine [proposed][news395
vpack] V-PACK, a common format and verifier that aims to let hardware signers
check a VTXO's unilateral exit path.

René Pickhardt [asked][news387 channel factories] whether Ark's best use might
be as an LN [channel factory][topic channel factories], batching channel
opens, closes, and [splices][topic splicing] in its transaction trees to
reduce onchain costs at the expense of additional liquidity. Greg Sanders
replied that hArk could be used to move a channel's state from one tree to the
next.

Second [wrote][hark explained] that most [covenant][topic covenants] proposals
would let it enforce Ark's tree structure without presigned transactions, so
users who are offline during a round would not need cosigners. Steven Roose
[demonstrated][news419 ark] Bark using `OP_TEMPLATEHASH` on signet (see the
[soft fork summary](#softforks)). Ademan [described][news421 bond] a bond that
could be slashed with proof that an Ark server assigned the same preallocated
VTXO to more than one [just-in-time channel][topic jit channels]. The design
needs `OP_CHECKSIGFROMSTACK` and a template opcode such as `OP_TEMPLATEHASH`.
In a discussion of [mining pool payouts](#miningpayouts), Roose
[wrote][news432 payouts] that a covenant would let a coinbase transaction
output commit to an Ark transaction tree paying every miner who uses the same
Ark server.

{% assign timestamp="1:21:57" %}

</div>

## September

{:#privacyprotocols}

- **Babilonia and Shielded Bitcoin:** Adam Gibson [proposed][news422 babilonia]
  Babilonia, a probabilistic [coinjoin][topic coinjoin] in which two users
  make a fair bet using [payjoin][topic payjoin]-like transactions meant to
  resemble ordinary payments. Gibson later [reported][babilonia fingerprint]
  that bets were identifiable because a winner's payout was an integer
  multiple of their contribution, and published a version that splits each
  bet into sub-bets with unequal odds. Separately, Misha Komarov, Clara
  Shikhelman, and Aleksei Moskvin [described][news426 shielded] Shielded
  Bitcoin, a metaprotocol that aims to hide transfer amounts and
  counterparties without consensus changes or trusted operators. Users publish
  Zcash-style encrypted notes and zero-knowledge proofs in Bitcoin
  transactions, and anyone can run an indexer to verify them. The reference
  proof system needs a one-time trusted setup, and
  [PIPEs](#nosoftfork)-based peg-ins and peg-outs are left to a companion
  paper. {% assign timestamp="1:25:43" %}

{:#utreexo}

- **Utreexo and SwiftSync:** In September, Davidson Souza [described][news423
  utreexo] how [Utreexo][topic utreexo] nodes, which store only the roots of a
  merkle forest committing to the UTXO set, can complete initial block download
  (IBD) without the inclusion proofs that, by Souza's estimate, add about 200
  GB to the download even with caching. A [SwiftSync][topic swiftsync] hints
  file, verified by the node when the sync ends, identifies the outputs spent
  during the sync, so each can be treated as deleted when it is added to the
  forest. Proofs are still needed after IBD. Utreexod 0.5 had
  [introduced][news401 utreexod] SwiftSync-based IBD in April, and Floresta
  0.10.0 later [added][news435 floresta] it. {% assign timestamp="1:28:09" %}

<div markdown="1" class="callout" id="releases">

## Summary 2026: Major releases of popular infrastructure projects

{% assign timestamp="1:30:02" %}

- [BTCPay Server 2.3.0][] added its Subscriptions feature to the user
  interface and API and improved payment requests.

- [Bitcoin Inquisition 29.2][] implemented the proposed
  [consensus cleanup][topic consensus cleanup] soft fork (BIP54) for testing
  on [signet][topic signet] and disabled [testnet4][topic testnet].

- [Rust Bitcoin 0.33.0-beta][] introduced a `bitcoin-consensus-encoding`
  crate, added encoding traits for P2P network messages, and began rejecting
  transactions with duplicate inputs or output sums above `MAX_MONEY` during
  decoding.

- [BDK wallet 3.0.0][] added UTXO locking that persists across restarts,
  structured wallet events, and import and export of the Caravan wallet
  format.

- [Bitcoin Core 31.0][] implemented the [cluster mempool](#clustermempool)
  design, added the `-privatebroadcast` option for
  [private transaction broadcast](#privatebroadcast), shipped with embedded
  `asmap` data that users can enable for protection against
  [eclipse attacks][topic eclipse attacks], and raised the default `-dbcache`
  to 1024 MiB on systems with at least 4096 MiB of RAM.

- [Core Lightning 26.04][] enabled [splicing][topic splicing] by default,
  added `splicein` and `spliceout` commands and parallel pathfinding in
  `askrene`, and removed support for the legacy onion format.

- [Eclair v0.14.0][] added splicing and simple taproot channels as
  [specified](#lnspecs) in the BOLTs, added experimental zero-fee commitments
  and peer scoring, and removed support for channels without
  [anchor outputs][topic anchor outputs].

- [Core Lightning 26.06][] began deprecating `pay` in favor of `xpay` and
  added several new RPCs and experimental support for [BOLT12][topic offers]
  payment proofs.

- [LND 0.21.0-beta][] added basic [onion message][topic onion messages]
  forwarding, production-ready simple taproot channels with [RBF][topic rbf]
  fee bumping for cooperative closes, reorg protection for channel closes, and
  faster initial sync for Neutrino-backed nodes.

- [BTCPay Server 2.4.0][] added global search, passkey authentication, guided
  multisig wallet setup, and more granular wallet permissions.

- [Bitcoin Inquisition 29.4][] activated on signet the proposed
  `OP_TEMPLATEHASH` opcode ([BIP446][]), which pushes a hash of the spending
  transaction onto the stack.

- [Libsecp256k1 0.8.0][] added a [silent payments][topic silent payments]
  module, allowed applications to supply hardware-optimized SHA256 compression
  implementations, and sped up signature verification by up to about 11% in
  some builds.

- [Bitcoin Core 32.1][], released after 32.0 was tagged but never fully
  released, added mempool-based [fee estimation][topic fee estimation], made
  version 2 [PSBTs][topic psbt] the default, added watch-only wallet exports,
  and sped up block validation.

- [BTCPay Server 2.5.0][] removed [payjoin][topic payjoin] support, began
  requiring a confirmation before settling invoices paid onchain, removed its
  cloud storage backends, and added optional expiration dates and path
  restrictions for API keys.

</div>

## October

{:#lngap}

- **Offchain contracts:** In October, Adam Gibson [proposed][news427 lngap]
  LN-GAP, a protocol for running two-party contracts such as a chess game
  inside an LN channel, with disputes settled onchain in a constant number of
  transactions. A committee attests whether each signed move was published on
  time, so a player who stalls can be penalized, but a majority of its members
  colluding with one player could steal funds. Gibson's [Lichen][news428
  lichen] replaces the committee with an onchain [BitVMX][topic acc] dispute.
  It lets users of a layer 2 redeem a single issuer's tokens for bitcoin
  without trusting the issuer, up to the amount locked in their contract with
  it. Gibson later [reported][lichen update] switching the dispute to BABE,
  which uses garbled circuits and takes about five transactions instead of more
  than 20. {% assign timestamp="1:31:22" %}

{:#walletbackups}

- **Wallet backups and metadata:** Several proposals addressed wallet data
  that a seed backup alone cannot restore. Pyth [proposed][news399 metadata] a
  JSON format, since [published][news429 bip139] as draft [BIP139][], for
  exporting a wallet's [descriptors][topic descriptors], transactions,
  [labels][topic wallet labels], and PSBTs to another wallet. [BIP138][], also
  by Pyth, [specifies][news424 bip138] encrypting descriptor backups and BIP139
  exports so that one of the descriptor's xpubs is enough to decrypt them,
  letting a co-signer restore a multisig descriptor from their own seed. Liana
  [adopted][news432 liana] the scheme. [BIP128][] now [defines][news395 bip128]
  a format for storing presigned timelock recovery transactions. Jakub
  [proposed][news425 labels] synchronizing [BIP329][] labels through an
  untrusted store between wallets that share a descriptor. {% assign timestamp="1:33:02" %}

## November

{:#antiexfil}

- **Anti-exfil signing:** A compromised hardware signing device can leak its
  seed through the nonces it chooses for otherwise valid signatures. In
  November, Connor Avila [posted][news431 antiexfil] two draft BIPs to
  standardize [exfiltration-resistant signing][topic exfiltration-resistant
  signing], which some devices already support. The first specifies a two-round
  protocol for [schnorr][topic schnorr signatures] and ECDSA in which the host
  software contributes randomness to each nonce and checks that the device used
  it. The second adds [PSBT][topic psbt] fields for running it.
  [BIP461][news424 bip461], merged in September, instead specifies
  deterministic ECDSA signing, so a mismatch between two independent signers
  given the same key and message reveals a deviation. {% assign timestamp="1:35:09" %}

{:#compactblocks}

- **Compact block reconstruction:** [Continuing][yir25 compactblockstats]
  measurements of [compact block relay][topic compact block relay], 0xB10C
  [reported][news431 compact] that from mid-July the monitored nodes
  reconstructed only 1% to 5% of blocks without requesting transactions.
  Investigators traced the missing transactions to chains of low-feerate
  token mints pushed to nodes unannounced, each spending the previous
  transaction's [pay-to-anchor][topic ephemeral anchors] output. Other
  transactions spent those anyone-can-spend outputs mid-chain, replacing the
  rest of the chain on nodes that accepted them. 0xB10C suspected the
  combination caused much of the difference between mempools.
  Reconstruction improved the day the chains stopped in mid-October. Earlier
  in the year, Localhost Research [relaunched][news397 fibre] the FIBRE
  block relay network. {% assign timestamp="1:36:42" %}

{:#miningpayouts}

- **Mining pool payouts:** 7d5x9 [analyzed][news432 payouts] how decentralized
  [mining pools][topic pooled mining] can pay miners directly from coinbase
  transactions. When a pool has more miners than coinbase outputs, the post
  argued, any rule ranking miners by work lets a large miner split its
  hashrate across identities to crowd out the smallest ones. Miners vary the
  coinbase transaction for extra nonce space, so unilateral exits from an
  output shared by all miners cannot be presigned. 7d5x9 believes that leaves
  the output controlled by a key or threshold of keys absent a soft fork such
  as [BIP448](#softforks). Earlier, average_gary [proposed][news421 spc]
  coinbase payouts to [silent payment][topic silent payments] addresses, and
  the proof-of-concept Landfall wallet [showed][news428 landfall] how to
  receive OCEAN pool payouts over LN. {% assign timestamp="1:41:10" %}

{:#stratumv2}

- **Stratum v2 and Mining IPC:** MARA Foundation [announced][news432 sv2]
  MARA's first block mined using [Stratum v2][topic pooled mining], and
  Foundry said it had begun testing the protocol on its pool. Earlier in the
  year, Bitcoin Core's inter-process communication ([IPC][yir25 stratumv2])
  mining interface gained methods for [submitting][news408 ipc] complete
  blocks and [looking up][news413 ipc] mempool transactions, both useful when
  miners propose their own block templates. The Stratum v2 reference
  implementation later began using the submission method. Eric Price
  [analyzed][news423 vardiff] how pool software that adjusts a miner's share
  difficulty only when shares arrive can hold a slowing miner's difficulty too
  high. In December, mutatrum [posted][news435 local] a draft BIP for Stratum
  Local, a protocol for mining against one's own node over a trusted local
  network through that interface. {% assign timestamp="1:43:16" %}

<div markdown="1" class="callout" id="optech">

## Summary 2026: Bitcoin Optech

{% assign timestamp="1:49:30" %}

{% comment %}<!-- Numbers as of 2026-12-17: newsletters through #435, podcast
episodes through the #435 recap.  Words count the 50 weekly newsletters only,
not this file, as in 2025.

wc -w of _posts/en/newsletters/2026-* without this file (1 book page = 350
words, rounded to the nearest 25 pages)
ls _posts/{cs,fr,ja,pt,zh}/newsletters/2026-* | wc -l
podcast hours: sum itunes:duration for 2026 items in
  https://anchor.fm/s/d9918154/podcast/rss
transcript words: wc -w of the Transcription sections in
  _posts/en/podcast/2026-*
guests: the "joined by" line of each _posts/en/podcast/2026-* page
-->{% endcomment %}

In Optech's ninth year, we published 50 weekly [newsletters][] and this
Year-in-Review special. Altogether, Optech published over 105,000 English words
about Bitcoin software research and development this year, the rough equivalent
of a 300-page book.

Each newsletter was translated into Chinese, French, and Japanese, with other
languages also receiving translations, for a total of over 170 translations in
2026.

In addition, every newsletter this year was accompanied by a [podcast][]
episode, totaling over 70 hours in audio form and over 550,000 words in
transcript form. Many of Bitcoin's top contributors were guests on the show,
some of them on more than one episode, with a total of 83 unique
guests in 2026:

- 0xB10C (x2)
- Abubakar Sadiq Ismail (x2)
- Adam Gibson (x3)
- Ahmet Kurt
- Andrew Toth
- Anthony Towns
- Antoine Poinsot (x4)
- arbedout
- Armin Sabouri
- average_gary
- Bastien Teinturier
- Brandon Black
- Bruno Garcia
- Chandra Pratap (x2)
- Chris Hyunhum Cho
- Clara Shikhelman
- Conduition (x4)
- Craig Raw (x3)
- Daniel Roberts
- Daniela Brozzoni
- Davidson Souza
- Dusty Daemon
- Elias Rohrer (x2)
- Eric Price
- Erick Cestari (x2)
- Erik De Smedt
- Ethan Heilman
- Fabian Jahr (x4)
- fabohax
- Greg Sanders (x3)
- Henri Lieutaud
- Jan B
- Jarol Rodriguez
- Jeremy Rubin
- João Dias
- Jon McAlpine
- Jonas Nick (x2)
- Jonathan Harvey-Buschel
- Julian Moik
- jungly
- Kamilla Nazirkhanova
- Keagan McClelland
- Kruw
- Liam Eagen
- Luis Schwab
- Luke Carriere
- Martin Zumsande
- Matt Corallo
- Matt Morehouse
- Matthew Zipkin
- Michael Ford
- Mike Casey
- Mikhail Kudinov
- Misha Komarov
- Mojo
- Moonsettler
- mutatrum
- Naiyoma
- Níckolas Goline
- Nishant Bansal (x3)
- Olaoluwa Osuntokun
- Oleksandr Kurbatov (x2)
- Oliver Gugger
- Optout
- PortlandHODL (x2)
- Pyth (x2)
- Ram
- Remix7531
- René Pickhardt (x2)
- rkrux
- Rob Hamilton
- Rob Segers
- Roland Bewick
- Salvatore Ingala
- Sebastian Falbesoner
- Sebastian van Staa
- Sjors Provoost (x2)
- spacebear
- Steven Roose
- Thomas Voegtlin
- Toby Sharp (x2)
- Vasil Dimov
- Vincenzo Palazzo

</div>

## December

{:#cryptoupgrade}

- **Cryptography upgrade design:** In December, four days after nine developers
  made post-quantum signatures their [top priority](#quantum), Antoine Poinsot
  [posted][news435 design] a high-level design from the same nine and one other
  developer for an output type that lets users migrate away from secp256k1.
  Like [BIP360][] P2MR, it commits to a merkle tree of scripts. As first
  posted, leaves of one version required a signature from the hash-based
  SHRINCS scheme, alone or together with one for the larger elliptic curve
  P-521. Leaves of the other accepted P-521 signatures without SHRINCS,
  preserving small signatures and BIP32-style public key derivation while
  elliptic curves remain secure. Those leaves could later be disabled, so
  wallets were expected, by convention and not by consensus rule, to give every
  output a SHRINCS path. A tripwire would have disabled those leaves once
  anyone signed for a P-521 public key generated so that nobody knows its
  private key.

  After objections that the design made no use of secp256k1, both leaf versions
  gained options requiring a secp256k1 signature in addition to a P-521 one,
  but no path relies on secp256k1 alone. Many replies objected to making the
  tripwire mandatory. Pieter Wuille argued that an opt-in tripwire would not be
  adopted widely enough to avoid long-term reliance on P-521, and Salvatore
  Ingala suggested one that wallets adopt by default, since opting in costs
  users nothing. Among the alternatives offered, Jesse Posner suggested a first
  soft fork with only P2MR and SHRINCS. On December 17, the group
  [posted][waystone] a revised proposal, named Waystone, that drops the
  tripwire and the expectation that every output have a SHRINCS path.
  Discussion was ongoing at the time of writing, with the developers' draft
  proposals expected by the end of January 2027. {% assign timestamp="1:46:03" %}

*We thank all of the Bitcoin contributors named above, plus the many
others whose work was just as important, for another incredible year of
Bitcoin development. The Optech newsletter will return to its regular
Friday publication schedule on January 1st.*

<style>
#optech ul {
  max-width: 800px;
  display: flex;
  flex-wrap: wrap;
  list-style: none;
  padding: 0;
  margin: 0;
  justify-content: center;
}

#optech li {
  flex: 1 0 220px;
  max-width: 220px;
  box-sizing: border-box;
  padding: 5px;
  margin: 5px;
}

@media (max-width: 720px) {
  #optech li {
    flex-basis: calc(50% - 10px);
  }
}

@media (max-width: 360px) {
  #optech li {
    flex-basis: calc(100% - 10px);
  }
}
</style>

{% assign current_epoch_time = site.time | date: "%s" %}
{% assign recap_epoch_time = "2026-12-22 17:30" | date: "%s" %}
{% if recap_epoch_time > current_epoch_time %}
<div markdown="1" class="callout">

## Want more?

For more discussion about the topics mentioned in this newsletter, join us for
the Bitcoin Optech Recap on [X/Twitter Spaces][recap space] at 17:30 UTC on
December 22. The discussion is also recorded and will be available from our
[podcasts][podcast] page.

</div>
{% endif %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[yirs 2018]: /en/newsletters/2018/12/28/
[yirs 2019]: /en/newsletters/2019/12/28/
[yirs 2020]: /en/newsletters/2020/12/23/
[yirs 2021]: /en/newsletters/2021/12/22/
[yirs 2022]: /en/newsletters/2022/12/21/
[yirs 2023]: /en/newsletters/2023/12/20/
[yirs 2024]: /en/newsletters/2024/12/20/
[yirs 2025]: /en/newsletters/2025/12/19/
[yir25 bip3]: /en/newsletters/2025/12/19/#bip3
[news388 bip3]: /en/newsletters/2026/01/16/#bip-process-updated
[news433 bip editors]: /en/newsletters/2026/11/27/#discussion-on-refreshing-bip-editors
[news418 dashjr removal]: /en/newsletters/2026/08/14/#bips-2248
[news386 feature]: /en/newsletters/2026/01/02/#peer-feature-negotiation
[news410 bip434]: /en/newsletters/2026/06/19/#bitcoin-core-35221
[news426 aliases]: /en/newsletters/2026/10/09/#dynamic-one-byte-message-type-ids-for-bip324
[news386 vault]: /en/newsletters/2026/01/02/#building-a-vault-using-blinded-co-signers
[news393 sigbash]: /en/newsletters/2026/02/20/#sigbash-v2-announced
[yir25 ccdelegation]: /en/newsletters/2025/12/19/#ccdelegation
[news392 bip89]: /en/newsletters/2026/02/13/#bips-2004
[news430 policies]: /en/newsletters/2026/11/06/#bip-draft-for-standardized-co-signer-spending-policies
[news389 channel theory]: /en/newsletters/2026/01/23/#a-mathematical-theory-of-payment-channel-networks
[news387 channel factories]: /en/newsletters/2026/01/09/#using-ark-as-a-channel-factory
[news419 superscalar]: /en/newsletters/2026/08/21/#superscalar-implementation-announced
[news388 private]: /en/newsletters/2026/01/16/#bitcoin-core-29415
[news402 core31]: /en/newsletters/2026/04/24/#bitcoin-core-31-0
[news413 private]: /en/newsletters/2026/07/10/#bitcoin-core-31-1
[news425 private]: /en/newsletters/2026/10/02/#bitcoin-core-36312
[news426 private]: /en/newsletters/2026/10/09/#bitcoin-core-36277
[news434 rebroadcast]: /en/newsletters/2026/12/04/#linking-addresses-to-nodes-through-wallet-rebroadcast
[yir25 opreturn]: /en/newsletters/2025/12/19/#opreturn
[news393 opreturn]: /en/newsletters/2026/02/20/#recent-op-return-output-statistics
[news391 dust disposal]: /en/newsletters/2026/02/06/#discussion-of-dust-attack-mitigations
[news404 bip451]: /en/newsletters/2026/05/08/#bips-2150
[news387 sp desc]: /en/newsletters/2026/01/09/#draft-bip-for-silent-payment-descriptors
[news394 annot desc]: /en/newsletters/2026/02/27/#draft-bip-for-output-script-descriptor-annotations
[news419 rawtr]: /en/newsletters/2026/08/21/#draft-bip-for-rawtr-output-script-descriptor
[news423 unspend]: /en/newsletters/2026/09/18/#new-bip-draft-for-unspendable-internal-keys
[news428 hash preim]: /en/newsletters/2026/10/23/#descriptor-syntax-for-hash-preimages
[news435 canon]: /en/newsletters/2026/12/11/#draft-bip-for-canonical-descriptors
[news395 nversion]: /en/newsletters/2026/03/06/#draft-bip-for-expanded-nversion-nonce-space-for-miners
[news409 bip323]: /en/newsletters/2026/06/12/#bitcoin-core-34779
[news398 splicing]: /en/newsletters/2026/03/27/#bolts-1160
[yir25 lnsplicing]: /en/newsletters/2025/12/19/#lnsplicing
[news404 taproot]: /en/newsletters/2026/05/08/#bolts-995
[news429 gossip]: /en/newsletters/2026/10/30/#lnd-11164
[news404 0fc]: /en/newsletters/2026/05/08/#bolts-1228
[news402 cln]: /en/newsletters/2026/04/24/#core-lightning-26-04
[news409 lnd]: /en/newsletters/2026/06/12/#lnd-0-21-0-beta
[news407 eclair]: /en/newsletters/2026/05/29/#eclair-v0-14-0
[yir25 garbled]: /en/newsletters/2025/12/19/#garbledlocks
[news390 argo]: /en/newsletters/2026/01/30/#argo-a-garbled-circuits-scheme-with-more-efficient-off-chain-computation
[news392 blisk]: /en/newsletters/2026/02/13/#blisk-boolean-circuit-logic-integrated-into-the-single-key
[news393 pipes]: /en/newsletters/2026/02/20/#bitcoin-pipes-v2
[pipes cost]: https://delvingbitcoin.org/t/bitcoin-pipes-v2/2249
[news396 binohash]: /en/newsletters/2026/03/13/#collision-resistant-hash-function-for-bitcoin-script
[news399 payjoin]: /en/newsletters/2026/04/03/#wallet-fingerprinting-risks-for-payjoin-privacy
[news409 bip77]: /en/newsletters/2026/06/12/#bips-2186
[news419 pdk]: /en/newsletters/2026/08/21/#payjoin-dev-kit-rust-payjoin-1-0-0-released
[news432 bull]: /en/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news435 btcpay]: /en/newsletters/2026/12/11/#btcpay-server-7899
[news402 jamming]: /en/newsletters/2026/04/24/#onion-message-jamming-in-the-lightning-network
[news416 bit]: /en/newsletters/2026/07/31/#bolts-1343
[news428 lnd]: /en/newsletters/2026/10/23/#lnd-10919
[yir25 channeljamming]: /en/newsletters/2025/12/19/#channeljamming
[news418 cmtc]: /en/newsletters/2026/08/14/#conditional-message-transfer-contract-to-solve-jamming
[yir25 clustermempool]: /en/newsletters/2025/12/19/#clustermempool
[news386 1p1c]: /en/newsletters/2026/01/02/#bitcoin-core-33892
[news386 sfl]: /en/newsletters/2026/01/02/#bitcoin-core-32545
[news395 cost]: /en/newsletters/2026/03/06/#bitcoin-core-34616
[news418 ratelimit]: /en/newsletters/2026/08/14/#replacing-per-peer-transaction-rate-limiting-with-global-rate-limits
[news420 estimator]: /en/newsletters/2026/08/28/#bitcoin-core-34075
[news401 musigln]: /en/newsletters/2026/04/17/#discussion-of-using-nested-musig2-in-the-lightning-network
[news435 FROST]: /en/newsletters/2026/12/11/#bips-2070
[yir2025 c api]: /en/newsletters/2025/12/19/#bitcoin-kernel-c-api-introduced
[news390 header api]: /en/newsletters/2026/01/30/#bitcoin-core-33822
[news401 header ser]: /en/newsletters/2026/04/17/#bitcoin-core-34401
[news398 timelock api]: /en/newsletters/2026/03/27/#bitcoin-core-34846
[news400 cont free blocks]: /en/newsletters/2026/04/10/#bitcoin-core-33908
[news404 cont free trans]: /en/newsletters/2026/05/08/#bitcoin-core-33796
[news403 ancestor]: /en/newsletters/2026/05/01/#bitcoin-core-34885
[news414 witness]: /en/newsletters/2026/07/17/#bitcoin-core-35380
[news401 floresta]: /en/newsletters/2026/04/17/#floresta-0-9-0-released
[news403 fuse]: /en/newsletters/2026/05/01/#binary-fuse-filters-as-an-alternative-to-bip158-s-gcs
[news420 range]: /en/newsletters/2026/08/28/#request-for-comments-on-using-block-range-filters
[news404 fingerprinting]: /en/newsletters/2026/05/08/#possible-solutions-to-node-fingerprinting
[yir25 fingerprinting]: /en/newsletters/2025/12/19/#fingerprinting
[fingerprinting reply]: https://delvingbitcoin.org/t/fingerprinting-nodes-possible-solutions/2466/2
[news432 port]: /en/newsletters/2026/11/20/#bitcoin-core-36757
[news405 utxoshare]: /en/newsletters/2026/05/15/#bip-proposal-for-utxo-set-sharing-over-p2p-network
[news434 stark]: /en/newsletters/2026/12/04/#stark-proof-of-the-utxo-set-at-block-972-500
[news406 bip322]: /en/newsletters/2026/05/22/#significant-updates-to-bip322-generic-signed-message-format
[news405 bip322]: /en/newsletters/2026/05/15/#bips-2141
[news435 ledger]: /en/newsletters/2026/12/11/#ledger-bitcoin-app-2-6-0-adds-bip322-message-signing
[news435 passport]: /en/newsletters/2026/12/11/#passport-core-firmware-2-4-0-adds-miniscript-support
[news406 holepunch]: /en/newsletters/2026/05/22/#tcp-hole-punching-for-bitcoin-nodes-behind-nats
[news365 natpmp]: /en/newsletters/2025/08/01/#bitcoin-core-33004
[news430 holepunch]: /en/newsletters/2026/11/06/#continued-discussion-of-tcp-hole-punching-for-home-nodes
[yir25 quantum]: /en/newsletters/2025/12/19/#quantum
[news386 hash]: /en/newsletters/2026/01/02/#hash-based-signatures-for-bitcoin-s-post-quantum-future
[news391 shrincs]: /en/newsletters/2026/02/06/#shrincs-324-byte-stateful-post-quantum-signatures-with-static-backups
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[news434 shrincs]: /en/newsletters/2026/12/04/#shrincs-security-analysis
[news399 shrimps]: /en/newsletters/2026/04/03/#shrimps-2-5-kb-post-quantum-signatures-across-multiple-stateful-devices
[news391 slhdsa]: /en/newsletters/2026/02/06/#slh-dsa-verification-can-compete-with-ecc
[news412 lattice]: /en/newsletters/2026/07/03/#lattice-based-signatures
[news391 falcon]: /en/newsletters/2026/02/06/#falcon-post-quantum-signature-scheme-proposal
[news399 isogeny]: /en/newsletters/2026/04/03/#compact-isogeny-pqc-can-replace-hd-wallets-key-tweaking-silent-payments
[news412 bop2]: /en/newsletters/2026/07/03/#bird-of-prey-2-bop-2-non-malleable-schnorr-and-pq-signatures
[news434 stack]: /en/newsletters/2026/12/04/#post-quantum-signatures-on-the-stack
[news412 stark]: /en/newsletters/2026/07/03/#benchmarking-slh-dsa-stark-aggregation
[news425 snark]: /en/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
[news403 hd]: /en/newsletters/2026/05/01/#post-quantum-hd-wallets-with-fallback-sphincs-keys
[news393 p2mr]: /en/newsletters/2026/02/20/#bips-1670
[news395 agility]: /en/newsletters/2026/03/06/#algorithm-agility-for-bitcoin
[news395 limits]: /en/newsletters/2026/03/06/#the-limitations-of-cryptographic-agility-in-bitcoin
[news403 pqout]: /en/newsletters/2026/05/01/#discussion-of-a-post-quantum-output-type
[news412 trigger]: /en/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
[news417 pqout]: /en/newsletters/2026/08/07/#pqc-output-type-discussion
[news417 pqwit]: /en/newsletters/2026/08/07/#segwit-commitment-to-post-quantum-witness-data
[news421 pqout]: /en/newsletters/2026/09/04/#continued-discussion-of-pqc-output-types
[news425 pqout]: /en/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types
[news434 census]: /en/newsletters/2026/12/04/#census-of-exposed-outputs
[news434 framework]: /en/newsletters/2026/12/04/#post-quantum-recovery-framework
[news408 game]: /en/newsletters/2026/06/05/#quantum-attack-game-theory
[news395 hourglass]: /en/newsletters/2026/03/06/#hourglass-v2-update
[news402 bip361]: /en/newsletters/2026/04/24/#bips-1895
[news403 recovery]: /en/newsletters/2026/05/01/#post-quantum-bip86-recovery-using-zk-stark-proofs-of-bip32-seeds
[news417 layered]: /en/newsletters/2026/08/07/#layered-quantum-recovery-of-hashed-addresses
[news421 dropkick]: /en/newsletters/2026/09/04/#dropkick-commit-reveal-pqc-rescue
[news430 qsave]: /en/newsletters/2026/11/06/#qsave-for-unmigrated-coins
[news430 decay]: /en/newsletters/2026/11/06/#proof-of-decay-for-unmigrated-outputs
[news434 landmines]: /en/newsletters/2026/12/04/#quantum-landmines-and-vulnerable-coin-auctions
[news408 bip324]: /en/newsletters/2026/06/05/#a-post-quantum-path-for-bip324
[news408 ln]: /en/newsletters/2026/06/05/#post-quantum-lightning-discussion
[news424 pqln]: /en/newsletters/2026/09/25/#proposal-for-a-post-quantum-lightning-network
[news434 statement]: /en/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[waystone]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789
[news409 testnet5]: /en/newsletters/2026/06/12/#draft-bip-for-testnet5
[news431 testnet5]: /en/newsletters/2026/11/13/#testnet5-genesis-block-to-be-mined
[news432 testnet5]: /en/newsletters/2026/11/20/#bips-2356
[news433 rust]: /en/newsletters/2026/11/27/#rust-bitcoin-7160
[news435 sparrow]: /en/newsletters/2026/12/11/#sparrow-2-5-7-adds-testnet5-support
[news392 inquisition]: /en/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[news403 slow]: /en/newsletters/2026/05/01/#bip54-demonstration-of-slow-blocks-on-signet
[news422 template]: /en/newsletters/2026/09/11/#bitcoin-core-35949
[news434 bip54]: /en/newsletters/2026/12/04/#continued-discussion-of-bip54
[news391 bip54]: /en/newsletters/2026/02/06/#addressing-remaining-points-on-bip54
[news408 64byte]: /en/newsletters/2026/06/05/#bip54-64-byte-transactions-and-potential-legitimate-uses
[news412 merkle]: /en/newsletters/2026/07/03/#prohibit-merkle-internal-node-preimages-that-encode-minimal-64-byte-transactions
[news414 rationale]: /en/newsletters/2026/07/17/#bips-2208
[news386 relax]: /en/newsletters/2026/01/02/#relax-bip54-timestamp-restriction-for-2106-soft-fork
[news397 bip448]: /en/newsletters/2026/03/20/#bips-1974
[news395 tooling]: /en/newsletters/2026/03/06/#extensions-to-standard-tooling-for-templatehash-csfs-ik-support
[news415 inquisition]: /en/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[news390 symmetry]: /en/newsletters/2026/01/30/#ln-symmetry-update
[news434 symmetry]: /en/newsletters/2026/12/04/#ln-symmetry-channel-on-signet
[news419 ark]: /en/newsletters/2026/08/21/#op-templatehash-ark-demonstration
[news408 vault]: /en/newsletters/2026/06/05/#ctv-only-vault-proof-of-concept
[news425 vaults]: /en/newsletters/2026/10/02/#comparing-covenant-proposals-for-vaults
[news425 depots]: /en/newsletters/2026/10/02/#depots-for-probabilistic-lightning-channels
[news390 txhash]: /en/newsletters/2026/01/30/#bips-1500
[news395 paircommit]: /en/newsletters/2026/03/06/#bips-1699
[news407 tweakadd]: /en/newsletters/2026/05/29/#bips-1944
[news386 cc]: /en/newsletters/2026/01/02/#op-checkconsolidation-to-enable-cheaper-consolidations
[news400 gsr]: /en/newsletters/2026/04/10/#bips-2118
[news434 gsr]: /en/newsletters/2026/12/04/#tapleaf-0xc2-and-the-great-script-restoration
[news392 bip110]: /en/newsletters/2026/02/13/#bips-2017
[news418 bip110]: /en/newsletters/2026/08/14/#bips-2225
[news417 segdata]: /en/newsletters/2026/08/07/#segregated-data-segdata-bip-draft
[news386 2106]: /en/newsletters/2026/01/02/#year-2106-timestamp-overflow-uint64-migration
[news417 expiry]: /en/newsletters/2026/08/07/#input-triggered-transaction-expiry
[news430 bip300]: /en/newsletters/2026/11/06/#bip300-bundle-censorship
[news401 secp]: /en/newsletters/2026/04/17/#formal-verification-of-secp256k1-modular-scalar-multiplication
[news419 libshrincs]: /en/newsletters/2026/08/21/#libshrincs-formally-verified-hash-based-signatures
[news414 btcverified]: /en/newsletters/2026/07/17/#formal-verification-of-the-bitcoin-protocol
[news425 bounds]: /en/newsletters/2026/10/02/#bounds-on-chain-length-with-bip54-time-warp-fixes
[news391 bithoven]: /en/newsletters/2026/02/06/#bithoven-a-formally-verified-imperative-language-for-bitcoin-script
[news415 dahlias]: /en/newsletters/2026/07/24/#draft-bip-for-full-aggregation-of-bip340-signatures
[yir25 dahlias]: /en/newsletters/2025/12/19/#dahlias
[news417 cisa]: /en/newsletters/2026/08/07/#cisa-for-taproot-keypath-spends-bip460
[news430 cisa]: /en/newsletters/2026/11/06/#bips-2205
[news416 proofs]: /en/newsletters/2026/07/31/#bolts-1346
[yir24 offers]: /en/newsletters/2024/12/20/#offers
[news406 contacts]: /en/newsletters/2026/05/22/#blips-42
[news410 lnd]: /en/newsletters/2026/06/19/#lnd-10789
[news435 lnd]: /en/newsletters/2026/12/11/#lnd-11713
[news417 staletip]: /en/newsletters/2026/08/07/#draft-bip-for-stale-tip-relay
[yir25 stalerates]: /en/newsletters/2025/12/19/#stalerates
[news423 staletip]: /en/newsletters/2026/09/18/#bips-2241
[news432 staletip]: /en/newsletters/2026/11/20/#continued-discussion-of-stale-tip-relay
[news418 static bin]: /en/newsletters/2026/08/14/#static-bitcoin-core-binaries-available-for-testing
[news420 replay]: /en/newsletters/2026/08/28/#discussion-on-universal-opt-in-replay-protection
[news430 replay]: /en/newsletters/2026/11/06/#opt-in-replay-protection-prototype
[news420 hwi]: /en/newsletters/2026/08/28/#hwi-repository-to-enter-maintenance-mode
[bhwi]: https://github.com/wizardsardine/bhwi
[news392 hwi]: /en/newsletters/2026/02/13/#hwi-3-2-0
[news393 hark]: /en/newsletters/2026/02/20/#second-releases-hark-based-ark-software
[news410 bark]: /en/newsletters/2026/06/19/#bark-live-on-bitcoin-mainnet
[news381 arkade]: /en/newsletters/2025/11/21/#arkade-launches
[news415 wavelength]: /en/newsletters/2026/07/24/#wavelength-alpha-released
[news432 wavelength]: /en/newsletters/2026/11/20/#wavelength-released-on-mainnet
[news410 arke]: /en/newsletters/2026/06/19/#arke-ark-wallet-announced
[news410 noah]: /en/newsletters/2026/06/19/#noah-ark-wallet-announced
[news428 ibis]: /en/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news410 alby]: /en/newsletters/2026/06/19/#alby-hub-v1-23-0-released
[news395 vpack]: /en/newsletters/2026/03/06/#a-standard-for-stateless-vtxo-verification
[hark explained]: https://second.tech/blog/hark-explained/
[news421 bond]: /en/newsletters/2026/09/04/#bip448-and-csfs-ctv-demos-and-applications
[news432 payouts]: /en/newsletters/2026/11/20/#framework-for-decentralized-mining-pool-payouts
[news422 babilonia]: /en/newsletters/2026/09/11/#a-protocol-for-probabilistic-coinjoin-and-covert-betting
[babilonia fingerprint]: https://delvingbitcoin.org/t/babilonia-probabilistic-coinjoin-and-covert-betting/2704/6
[news426 shielded]: /en/newsletters/2026/10/09/#proposal-for-onchain-private-bitcoin-transfers-with-no-consensus-changes
[news423 utreexo]: /en/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[news401 utreexod]: /en/newsletters/2026/04/17/#utreexod-0-5-released
[news435 floresta]: /en/newsletters/2026/12/11/#floresta-0-10-0-adds-swiftsync
[BTCPay Server 2.3.0]: /en/newsletters/2026/01/02/#btcpay-server-2-3-0
[Bitcoin Inquisition 29.2]: /en/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[Rust Bitcoin 0.33.0-beta]: /en/newsletters/2026/02/27/#rust-bitcoin-0-33-0-beta
[BDK wallet 3.0.0]: /en/newsletters/2026/03/13/#bdk-wallet-3-0-0-rc-1
[Bitcoin Core 31.0]: /en/newsletters/2026/04/24/#bitcoin-core-31-0
[Core Lightning 26.04]: /en/newsletters/2026/04/24/#core-lightning-26-04
[Eclair v0.14.0]: /en/newsletters/2026/05/29/#eclair-v0-14-0
[Core Lightning 26.06]: /en/newsletters/2026/06/05/#core-lightning-26-06
[LND 0.21.0-beta]: /en/newsletters/2026/06/12/#lnd-0-21-0-beta
[BTCPay Server 2.4.0]: /en/newsletters/2026/06/26/#btcpay-server-2-4-0
[Bitcoin Inquisition 29.4]: /en/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[Libsecp256k1 0.8.0]: /en/newsletters/2026/08/07/#libsecp256k1-0-8-0
[Bitcoin Core 32.1]: /en/newsletters/2026/10/30/#bitcoin-core-32-1
[BTCPay Server 2.5.0]: /en/newsletters/2026/12/11/#btcpay-server-2-5-0
[news427 lngap]: /en/newsletters/2026/10/16/#offchain-contracts-in-lightning-channels
[news428 lichen]: /en/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2
[lichen update]: https://gnusha.org/pi/bitcoindev/eed59d04-8620-4b04-b97e-48d2432e74fbn@googlegroups.com/
[news399 metadata]: /en/newsletters/2026/04/03/#draft-bip-for-a-wallet-backup-metadata-format
[news429 bip139]: /en/newsletters/2026/10/30/#bips-2130
[news424 bip138]: /en/newsletters/2026/09/25/#bips-1951
[news432 liana]: /en/newsletters/2026/11/20/#liana-v16-0-released
[news395 bip128]: /en/newsletters/2026/03/06/#bips-2068
[news425 labels]: /en/newsletters/2026/10/02/#proposal-for-wallet-label-synchronization
[news431 antiexfil]: /en/newsletters/2026/11/13/#draft-bips-for-anti-exfil-signing
[news424 bip461]: /en/newsletters/2026/09/25/#bips-2224
[yir25 compactblockstats]: /en/newsletters/2025/12/19/#compactblockstats
[news431 compact]: /en/newsletters/2026/11/13/#continued-discussion-of-compact-block-reconstruction-stats
[news397 fibre]: /en/newsletters/2026/03/20/#fibre-network-relaunched
[news421 spc]: /en/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news428 landfall]: /en/newsletters/2026/10/23/#landfall-wallet-for-lightning-mining-payouts
[news432 sv2]: /en/newsletters/2026/11/20/#stratum-v2-releases-and-pool-adoption
[yir25 stratumv2]: /en/newsletters/2025/12/19/#stratumv2
[news408 ipc]: /en/newsletters/2026/06/05/#bitcoin-core-34644
[news413 ipc]: /en/newsletters/2026/07/10/#bitcoin-core-34020
[news423 vardiff]: /en/newsletters/2026/09/18/#vardiff-controllers-that-strand-slowing-miners
[news435 local]: /en/newsletters/2026/12/11/#draft-bip-for-a-local-mining-protocol
[news435 design]: /en/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade
[newsletters]: /en/newsletters/
[news429 policy]: /en/newsletters/2026/10/30/#bitcoin-core-security-policy-update
[news420 cln embargo]: /en/newsletters/2026/08/28/#prepare-for-an-upcoming-core-lightning-security-release
[news424 cln]: /en/newsletters/2026/09/25/#core-lightning-26-06-8
[news430 btcpay]: /en/newsletters/2026/11/06/#btcpay-server-2-4-7
[news435 btcpay release]: /en/newsletters/2026/12/11/#btcpay-server-2-5-0
[news430 loupe]: /en/newsletters/2026/11/06/#ldk-5089
[news433 orphan]: /en/newsletters/2026/11/27/#disclosure-of-a-medium-severity-vulnerability-in-bitcoin-core
[news415 coinswap]: /en/newsletters/2026/07/24/#coinswap-v0-2-2-released
[news435 eclair]: /en/newsletters/2026/12/11/#eclair-v0-14-9
[news387 migration]: /en/newsletters/2026/01/09/#bitcoin-core-wallet-migration-bug
[news388 core]: /en/newsletters/2026/01/16/#bitcoin-core-30-2
[news405 uaf]: /en/newsletters/2026/05/15/#bitcoin-core-script-interpreter-remote-crash-disclosure
[news407 cln]: /en/newsletters/2026/05/29/#core-lightning-assertion-dos-disclosure
[news411 lnd]: /en/newsletters/2026/06/26/#lnd-zero-timestamp-gossip-dos-disclosure
[news416 coldcard]: /en/newsletters/2026/07/31/#wallets-generated-by-coldcard-at-risk-of-theft
[news416 cln]: /en/newsletters/2026/07/31/#disclosure-of-two-dos-vulnerabilities-in-core-lightning
[news418 btcpay]: /en/newsletters/2026/08/14/#btcpay-server-2-4-2
[news419 lnd]: /en/newsletters/2026/08/21/#reorg-vulnerability-in-lnd-channel-closes
[news421 cln]: /en/newsletters/2026/09/04/#responsible-disclosure-of-a-denial-of-service-vulnerability-in-cln
[news425 eclair]: /en/newsletters/2026/10/02/#disclosure-of-two-dos-vulnerabilities-in-eclair
[news426 ldk]: /en/newsletters/2026/10/09/#ldk-5057
[news427 eclair]: /en/newsletters/2026/10/16/#disclosure-of-two-dos-vulnerabilities-fixed-in-eclair-v0-14-1
[news428 trampoline]: /en/newsletters/2026/10/23/#eclair-3409
[news428 splice]: /en/newsletters/2026/10/23/#eclair-3411
[news429 cln]: /en/newsletters/2026/10/30/#cln-self-referential-channel-announcement-dos-disclosure
[news429 core]: /en/newsletters/2026/10/30/#bitcoin-core-36665
[news430 lnd]: /en/newsletters/2026/11/06/#lnd-v0-21-6-beta
[news431 core]: /en/newsletters/2026/11/13/#disclosure-of-three-vulnerabilities-in-bitcoin-core
[news432 eclair]: /en/newsletters/2026/11/20/#disclosure-of-a-dos-vulnerability-in-eclair
[news433 cln]: /en/newsletters/2026/11/27/#disclosure-of-a-dos-vulnerability-in-cln
[news434 eclair]: /en/newsletters/2026/12/04/#eclair-3438
[news435 ldk]: /en/newsletters/2026/12/11/#ldk-5803
[news435 ldk release]: /en/newsletters/2026/12/11/#ldk-v0-2-9
[galaxy coldcard]: https://www.galaxy.com/insights/research/coldcard-exploit-abates-as-total-losses-climb-to-at-least-1700-btc
[news428 bolt11]: /en/newsletters/2026/10/23/#bolts-1357
[lnd 10523]: https://github.com/lightningnetwork/lnd/pull/10523
[yir eclair 0.14.2]: /en/newsletters/2026/08/28/#eclair-0-14-2
[yir eclair 0.14.3]: /en/newsletters/2026/09/18/#eclair-0-14-3
[yir eclair 0.14.4]: /en/newsletters/2026/10/23/#eclair-0-14-4
[yir eclair 0.14.6]: /en/newsletters/2026/10/30/#eclair-0-14-6
[yir eclair 0.14.7]: /en/newsletters/2026/12/04/#eclair-0-14-7
[yir btcpay 2.4.3]: /en/newsletters/2026/08/28/#btcpay-server-2-4-3
[yir btcpay 2.4.4]: /en/newsletters/2026/09/11/#btcpay-server-2-4-4
[yir btcpay 2.4.5]: /en/newsletters/2026/10/09/#btcpay-server-2-4-5
[yir btcpay 2.4.6]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.6
[yir cln 26.06.7]: /en/newsletters/2026/09/04/#core-lightning-26-06-7
[yir cln 26.06.9]: /en/newsletters/2026/10/09/#core-lightning-26-06-9
[yir cln 26.06.10]: /en/newsletters/2026/11/06/#core-lightning-26-06-10
[yir cln 26.06.11]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.11
[yir ldk 0.2.5]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.5
[yir ldk 0.2.6]: /en/newsletters/2026/09/11/#ldk-v0-2-6
[yir ldk 0.2.7]: /en/newsletters/2026/10/09/#ldk-v0-2-7
[yir ldk 0.2.8]: /en/newsletters/2026/11/13/#ldk-v0-2-8
[news389 frigate]: /en/newsletters/2026/01/23/#electrum-server-for-testing-silent-payments
[news392 kmax]: /en/newsletters/2026/02/13/#proposal-to-limit-the-number-of-per-group-silent-payment-recipients
[news393 nunchuk]: /en/newsletters/2026/02/20/#nunchuk-adds-silent-payment-support
[news395 kmax]: /en/newsletters/2026/03/06/#bips-2106
[news396 descriptor]: /en/newsletters/2026/03/13/#bips-2047
[news397 sparrow]: /en/newsletters/2026/03/20/#sparrow-2-4-0-and-2-4-2-released
[news400 annotations]: /en/newsletters/2026/04/10/#bips-2099
[news400 filter]: /en/newsletters/2026/04/10/#bips-2134
[news401 frigate]: /en/newsletters/2026/04/17/#frigate-1-4-0-released
[news401 psbt]: /en/newsletters/2026/04/17/#bips-2089
[news410 sparrow]: /en/newsletters/2026/06/19/#sparrow-wallet-2-5-0-adds-silent-payments-receiving
[news414 kernel]: /en/newsletters/2026/07/17/#bitcoin-core-35380
[news415 libsecp]: /en/newsletters/2026/07/24/#libsecp256k1-1765
[news417 libsecp]: /en/newsletters/2026/08/07/#libsecp256k1-0-8-0
[news419 electrum]: /en/newsletters/2026/08/21/#silent-payments-sender-plugin-for-electrum
[news421 coinbase]: /en/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news422 light]: /en/newsletters/2026/09/11/#update-on-silent-payments-light-clients
[news425 core]: /en/newsletters/2026/10/02/#bitcoin-core-35301
[news426 core]: /en/newsletters/2026/10/09/#bitcoin-core-36338
[news428 ibis sp]: /en/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news429 multiparty]: /en/newsletters/2026/10/30/#silent-payments-for-multiparty-wallets
[news432 breez]: /en/newsletters/2026/11/20/#breez-sdk-adds-silent-payment-sending
[news432 bull sp]: /en/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news432 spscand]: /en/newsletters/2026/11/20/#silent-payments-scanner-for-electrum-plugin
[core sp send]: https://github.com/bitcoin/bitcoin/pull/35302
[core sp receive]: https://github.com/bitcoin/bitcoin/pull/32966
[news391 hornet]: /en/newsletters/2026/02/06/#a-constant-time-parallelized-utxo-database
[news402 hornet]: /en/newsletters/2026/04/24/#hornet-node-s-declarative-executable-specification-of-bitcoin-consensus-rules
[hornet gh]: https://github.com/tobysharp/hornet
[recap space]: https://x.com/i/spaces/1brXeKNLoyoaWR
