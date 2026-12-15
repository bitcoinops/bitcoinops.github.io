---
title: 'Bitcoin Optech Newsletter #435'
permalink: /en/newsletters/2026/12/11/
name: 2026-12-11-newsletter
slug: 2026-12-11-newsletter
type: newsletter
layout: newsletter
lang: en
---
This week's newsletter summarizes a proposed design for a Bitcoin cryptography
upgrade, describes a draft BIP defining a canonical form for output script
descriptors, links to a draft BIP for the messages exchanged between wallets
and hardware signing devices, and relays a proposal for a protocol that lets
home miners mine directly against their own Bitcoin Core node. Also included
are our regular sections describing recent changes to services and client
software, summarizing popular questions and answers from the Bitcoin Stack
Exchange, announcing new releases and release candidates, and describing
notable changes to popular Bitcoin infrastructure software.

## News

- **Design for a Bitcoin cryptography upgrade:** Antoine Poinsot
  [posted][ap crypto] to Delving Bitcoin a high-level design for a new output
  type from a group of ten developers who intend to produce draft BIPs with
  code. The post follows last week's statement from developers prioritizing
  [post-quantum][topic quantum resistance] signatures (see
  [Newsletter #434][news434 statement]), but the immediate concern is not
  quantum computers. Anthropic and OpenAI [claimed][ai statement] that, while
  testing unreleased AI models, their researchers had found weaknesses in the
  mathematics underlying some widely used cryptography. They have not
  published details and said the weaknesses are not an immediate threat to
  the public. Poinsot wrote that confidence in the security of secp256k1
  appears to be eroding and that the design is consistent with the actions
  of [Google][chrome p256] and [Microsoft][edge p256], which each plan to
  stop trusting certificate authority keys that use P-256, a different
  256-bit curve, by March 15, 2027.

  The output type commits to the root of a merkle tree of
  [tapscript][topic tapscript]-like scripts, as in [BIP360][]
  pay-to-merkle-root (P2MR), and has two leaf versions. The design calls
  them post-quantum cryptography (PQC) leaves and elliptic curve cryptography
  (ECC) leaves. PQC leaves require a signature from SHRINCS (see
  [Newsletter #421][news421 shrincs]), a hash-based scheme designed to rely
  only on the security of SHA256, either alone or together with a signature
  for the NIST curve P-521. ECC leaves verify P-521 signatures without
  SHRINCS, which preserves small signatures and [BIP32][topic bip32]-style
  public key derivation for as long as elliptic curves remain secure.

  As first posted, the design made no use of secp256k1. Early replies
  objected, with James O'Beirne [saying][jo secp] that many users would be
  wary of migrating without it. In response, Poinsot
  [added][ap crypto update] options to both leaf versions that require a
  secp256k1 signature in addition to the P-521 signature. There is still no
  secp256k1-only spending path because the design aims to offer ways to
  migrate away from secp256k1, and a path that relies on it alone would run
  counter to that goal. Kevin Loaec and others [continued][kl alone] to ask
  for one.

  ECC leaves may be disabled by a later soft fork if the funds they secure
  are at imminent risk of theft, so wallets must give every output a SHRINCS
  spending path. A tripwire (see [Newsletter #412][news412 tripwire]) would
  write that expectation into consensus by disabling ECC leaves once anyone
  produces a signature for a P-521 nothing-up-my-sleeve (NUMS) point, a
  public key generated so that nobody knows its private key. The split into
  leaf versions follows a [post][pw leaves] by Pieter Wuille a day earlier
  arguing that ECC disabling is much easier to reason about when it applies
  to whole leaves than to individual opcodes.

  Many replies objected to the mandatory tripwire, which Brandon Black
  [said][bb tripwire] was reason enough not to migrate. Wuille
  [argued][pw tripwire] in a separate thread that the tripwire exists so
  that a later soft fork disabling P-521 is expected and not confiscatory.
  Wuille added that this leaves SHA256 as the design's only long-term
  cryptographic assumption and that an opt-in tripwire would not be adopted
  widely enough to preserve that property. Salvatore Ingala
  [suggested][si optin] an opt-in tripwire that wallets adopt by default,
  since opting in would cost users nothing extra. Shinobi
  [objected][sh consensus] that consensus rules have never been used to keep
  users from creating insecure scripts, to which Wuille
  [responded][pw scale] that such scripts threaten the whole ecosystem when
  adopted at scale.

  Other replies questioned whether to change consensus before a break is
  demonstrated, the choice of a NIST curve, and the verification cost of
  P-521, which Greg Sanders [estimated][gs p521 cost] from very early numbers
  at 3.6 times that of secp256k1 per byte. Ava Chow [doubted][chow shrincs]
  that a wallet restored from a backup could safely use SHRINCS's stateful
  signatures, which would leave self-custody users with stateless signatures
  about ten times larger. Among the alternatives offered, Jesse Posner
  [suggested][jp minimal] a first soft fork with only P2MR and SHRINCS,
  benthecarman [suggested][btc opcodes] a separate opcode for each signature
  scheme plus an opt-in tripwire opcode (later [detailed][ec opcodes] by
  Erick Cestari), and Maxim Orlovsky [proposed][mo simple] keeping secp256k1
  and adding opcodes for SHRINCS and the decaf448 curve with no tripwire.
  Discussion was ongoing at the time of writing. {% assign timestamp="17:19" %}

- **Draft BIP for canonical descriptors:** Craig Raw [posted][raw canon ml] to
  the Bitcoin-Dev mailing list a [draft BIP][raw canon bip] defining a
  canonical form for [output script descriptors][topic descriptors]. The
  canonical form is a deterministic way of writing a descriptor, so that
  copies differing only in how they are written produce the same string and
  the same [BIP380][] checksum. Raw notes that users are routinely asked to
  compare descriptors to check that a restored wallet matches the original or
  that each participant in a multisig holds the same wallet. Today, two valid
  copies of a descriptor can differ in the hardened derivation marker (`h` or
  `'`), the case of hexadecimal (`deadbeef` or `DEADBEEF`), or the order of
  the keys in `sortedmulti()` (which does not affect the scripts produced).

  Canonicalization changes only the text and derives no keys. Its rules
  include writing hardened derivation with `h` and hexadecimal in lowercase,
  and sorting elements whose order carries no meaning, such as the keys of
  `sortedmulti()` and `musig()`, by their canonical text. Parsers must
  continue to accept descriptors in any valid form. {% assign timestamp="1:37" %}

- **Draft BIP for signing device messages:** Pyth [posted][pyth sme ml] to the
  Bitcoin-Dev mailing list a [draft BIP][pyth sme bip] based on an earlier
  proposal for QR signing payloads (see [Newsletter #408][news408 qr]). It
  defines a binary encoding for the messages exchanged between a wallet
  coordinator and a hardware signing device when retrieving xpubs,
  registering a [descriptor][topic descriptors], verifying addresses, and
  signing [PSBTs][topic psbt]. According to Pyth, existing formats do not
  cover [miniscript][topic miniscript], [BIP388][] wallet policies,
  [MuSig2][topic musig], or [silent payments][topic silent payments]. The
  encoding is no longer specific to QR codes and can be used over any
  transport, such as USB or NFC. The draft has been assigned BIP377, and Pyth
  is seeking feedback and review. {% assign timestamp="1:11:36" %}

- **Draft BIP for a local mining protocol:** mutatrum [posted][loc stratum del]
  to Delving Bitcoin a proposal for a local mining protocol, called Stratum
  Local, to mine directly through the Bitcoin Core mining IPC interface (see
  [Newsletter #310][news310 ipc]) over a local area network (LAN). The proposal
  comes with a [draft BIP][loc stratum draft git], which does not require a
  consensus change, a [reference implementation][loc stratum ref git], and
  clients for [Bitaxe][loc stratum bitaxe git] and [Avalon][loc stratum ava git]
  miners, the latter experimental and untested on hardware.

  According to the author, while every available mining protocol solves a
  different problem, running a home miner over a LAN is still an open issue.
  [Stratum v2][topic pooled mining], being built to work with untrusted links,
  requires a Noise handshake to establish miner-to-pool sessions, which the
  author argued is unnecessary when a miner connects to its own node.

  The proposed setup requires running a small binary, called `sl-server`, which
  connects to the Bitcoin Core mining IPC and listens for miners on TCP port
  3332 (cleartext) or 4332 (TLS). The Stratum Local server decides the
  boundaries within which a miner may operate. The Bitcoin Core node, on the
  other hand, sets the parameters to follow: chain tip, mempool transaction
  selection, total block reward, and reserved coinbase weight. {% assign timestamp="55:59" %}

## Changes to services and client software

*In this monthly feature, we highlight interesting updates to Bitcoin
wallets and services.*

- **Ledger Bitcoin app 2.6.0 adds BIP322 message signing:** Version
  [2.6.0][ledger 2.6.0] of the Ledger Bitcoin app adds support for
  [BIP322][topic generic signmessage] generic signed messages, including for
  [proof of reserves][topic proof of reserves]. It also
  [changes][ingala nonces] its [MuSig2][topic musig] signing sessions (see
  [Newsletter #292][news292 musig2]) so that nonces can be generated before
  the transaction is known. {% assign timestamp="1:20:16" %}

- **Passport Core firmware 2.4.0 adds miniscript support:**
  [Version 2.4.0][passport 2.4.0] of the firmware for the Passport Core
  hardware signing device adds support for registering native segwit
  [miniscript][topic miniscript] wallet policies, including those used by
  Liana, with each spending path shown in plain language for review. It also
  adds [BIP322][topic generic signmessage] message signing for
  [taproot][topic taproot] addresses. {% assign timestamp="1:24:25" %}

- **Sparrow 2.5.7 adds testnet5 support:** [Sparrow 2.5.7][sparrow 2.5.7]
  adds support for [testnet5][topic testnet] and additional checks for
  [PSBTs][topic psbt] with [silent payment][topic silent payments] outputs,
  such as refusing them when an input spends a segwit version 2 or higher
  output and always applying `SIGHASH_ALL` to their inputs. {% assign timestamp="11:58" %}

- **Floresta 0.10.0 adds SwiftSync:** [Floresta v0.10.0][floresta v0.10.0]
  adds [SwiftSync][topic swiftsync] with [Utreexo][topic utreexo]
  accumulator construction (see [Newsletter #423][news423 swiftsync]), which
  reduces the data downloaded during initial synchronization when a hints
  file is available. The release also adds support for connecting to onion
  addresses, enables JSON-RPC authentication by default, and adds validation
  checks including enforcement of BIP68 [relative timelocks][topic timelocks]. {% assign timestamp="1:25:38" %}

- **Exnode announced:** Bruno Garcia [announced][exnode delving] exnode, an
  experimental Bitcoin full node written in Elixir and built against
  libbitcoinkernel from Bitcoin Core v32.1. Garcia described it as mostly
  AI-generated and not production-ready, with the aim of experimenting with
  and validating architectural decisions. {% assign timestamp="1:27:19" %}

- **RoundTable multisig coordination protocol announced:**
  [RoundTable][roundtable delving] is a protocol for setting up and signing
  with multisig wallets over Nostr relays without a coordinator server. Each
  member's wallet rebuilds every spend from its own view of the chain before
  signing. The [reference implementation][roundtable repo], a research
  preview for test funds, supports P2WSH, [MuSig2][topic musig], and
  [FROST][topic threshold signature] wallets. For MuSig2 and FROST, members
  publish nonces in advance so that signers need not be online together, a
  mechanism the announcement says needs more review. {% assign timestamp="1:04:55" %}

## Selected Q&A from Bitcoin Stack Exchange

*[Bitcoin Stack Exchange][bitcoin.se] is one of the first places Optech
contributors look for answers to their questions---or when we have a
few spare moments to help curious or confused users.  In
this monthly feature, we highlight some of the top-voted questions and
answers posted since our last update.*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [Should a miniscript inheritance policy use a relative or absolute timelock?]({{bse}}131127)
  LearnBitcoin recommends a relative [timelock][topic timelocks] because
  spending a UTXO back to the same [descriptor][topic descriptors] restarts
  its timelock, whereas extending an absolute timelock requires moving all
  funds to a new descriptor and giving it to each heir. They note that
  [BIP68][] limits height-based relative timelocks to 65,535 blocks, about
  455 days, and suggest using the owner's key as the
  [taproot][topic taproot] internal key so that ordinary spends use the
  keypath and do not reveal the inheritance script. {% assign timestamp="1:16:52" %}

- [Shamir seed backup: SLIP39 (Trezor) vs splitting a BIP39 seed into encrypted shares?]({{bse}}131155)
  LearnBitcoin notes that [SLIP39][] is a standard with independent
  implementations, and each share includes an identifier, threshold, index,
  and checksum, so errors are detected before shares are combined. A custom
  scheme depends on the tool that created it, and plain Shamir secret sharing
  of [BIP39][] entropy returns a different seed without error when given a
  wrong share. {% assign timestamp="1:18:03" %}

- [Is it possible to only accept incoming connections from full nodes?]({{bse}}131062)
  LearnBitcoin answers that Bitcoin Core has no option to refuse inbound
  peers by their service bits or user agent, both of which are chosen by the
  peer. They add that Bitcoin Core by default disconnects any peer that
  sends it a [bloom filter][topic transaction bloom filtering], so peers
  with bitcoinj or Breadwallet user agents that stay connected are probably
  network crawlers. {% assign timestamp="1:19:22" %}

## Releases and release candidates

_New releases and release candidates for popular Bitcoin infrastructure
projects.  Please consider upgrading to new releases or helping to test
release candidates._

- [LDK v0.2.9][] is a security release of the 0.2 branch of this library for
  building LN-enabled wallets and applications. It fixes two vulnerabilities
  that could allow a malicious channel peer to steal funds. Both affect nodes
  with untrusted channel peers, and the second affects only nodes that accept
  splices initiated by peers. In the first, a peer that broadcast a revoked
  commitment transaction could then confirm one of its [HTLC-timeout
  transactions][topic htlc] by spending the HTLC with the payment preimage
  instead of through the timeout path. LDK's signature on that transaction,
  which LDK must give its peer in advance, also satisfies the script's preimage
  path. LDK did not recognize the result as a transaction it had to
  [penalize][topic ln-penalty], so the peer kept the value of HTLCs it had
  offered. The second is the [splicing][topic splicing] vulnerability described
  in the notable code section below. The release also stops a peer from burning
  channel value to fees on nodes using LDK's alpha asynchronous signing feature,
  and fixes several DoS bugs, including the restart failures described below. It
  also fixes the HTLC limit bypasses described below. {% assign timestamp="1:29:18" %}

- [Eclair v0.14.9][] is a security release of this LN node implementation. The
  project highly recommends upgrading. It fixes a [vulnerability][eclair #3455]
  that could allow a malicious channel peer to steal the value of pending
  [HTLCs][topic htlc]. If the peer sent a `shutdown` message while Eclair had
  unsigned outgoing HTLCs, then reconnected, Eclair could fail those HTLCs back
  to the upstream peer and force close without storing the peer's revocation of
  its previous commitment. If the peer then broadcast that revoked commitment,
  Eclair could not [penalize][topic ln-penalty] it, and the peer could claim the
  HTLCs with their preimages. The release also includes the [BOLT12][topic
  offers] fix described in the notable code section below and fixes several bugs
  that let a peer stop the node, force a channel closure, or prevent the node
  from restarting. {% assign timestamp="1:33:11" %}

- [BTCPay Server 2.5.0][] is a new release of this self-hosted payment
  processor. It removes [payjoin][topic payjoin] support (see the notable code
  section below) and now requires at least one confirmation before settling an
  invoice paid onchain, including for stores that previously accepted
  unconfirmed payments. It removes the Amazon S3, Azure Blob Storage, and Google
  Cloud Storage file backends, so operators using them must move existing files
  to local storage, and it requires servers older than 2.0.0 to upgrade to 2.0.x
  first. It also adds optional expiration dates and path restrictions for API
  keys, and API endpoints for installing and managing plugins. The release notes
  report that 181 security advisory reports were closed since the previous
  release. {% assign timestamp="1:35:51" %}

- [LDK v0.3-rc5][] is the fifth release candidate for the next major version of
  this library, following the candidate described in [Newsletter #431][news431
  ldk rc]. It includes the security fixes in LDK v0.2.9. It also fixes two
  problems that stopped some nodes upgraded from LDK 0.2 from starting: one
  affected nodes with a [splice][topic splicing] waiting for signatures, and
  the other affected nodes whose channel monitors held a queued HTLC failure
  written by LDK 0.2.7 or 0.2.8. {% assign timestamp="1:39:19" %}

- [Core Lightning 26.12rc4][] is the latest release candidate for the next
  major version of this popular LN node implementation, following the candidate
  described in [Newsletter #434][news434 cln rc3]. It fixes a regression in
  Core Lightning 26.06.10: after dropping an oversized gossip message from a
  peer, the node stopped reading further messages from that peer. The
  connection then timed out and was reestablished in a loop, which one user
  reported happening about 13 times per hour. No 26.06 maintenance release
  contains the fix yet. The candidate also fixes `fetchbip353` lookups of
  [BIP353][] payment instructions for domains whose DNSSEC configuration is in
  the middle of changing signing algorithms. {% assign timestamp="1:40:15" %}

## Notable code and documentation changes

_Notable recent changes in [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement
Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition
repo], and [BINANAs][binana repo]._

- [Bitcoin Core #36506][] and [#36328][bitcoin core #36328] fix several cases
  where [one-parent-one-child (1p1c) relay][topic package relay] could stop
  propagating a [CPFP][topic cpfp] fee bump. Previously, a node assigned the
  retry of an orphaned child to one of the peers that announced it, and if that
  peer disconnected first, the child was never retried. Receiving a
  witness-stripped copy of a parent already in the mempool marked the parent's
  txid as rejected, so if the parent later left the mempool, its children were
  dropped. If the parent was still missing, a stripped copy of it could instead
  cancel the node's requests to fetch it. A package that failed the feerate
  check also discarded the child, even though it could still succeed with
  another peer's version of the parent. Some of these cases could be caused
  deliberately by a peer. The second PR lets a package that is accepted and
  then immediately evicted from a full mempool be reconsidered with a
  higher-feerate child before the next block. {% assign timestamp="1:41:49" %}

- [Bitcoin Core #36948][] fixes a bug affecting Bitcoin Core 32.1 that could
  stop a pruned node using [assumeUTXO][topic assumeutxo] with the
  `-blockfilterindex` or `-coinstatsindex` option enabled, after which the index
  could only be rebuilt with a full reindex. Since Bitcoin Core #34897 (see
  [Newsletter #414][news414 index]), an index saves its progress only up to the
  chainstate's last flush, and each flush reports the block it actually flushed.
  A flush made while connecting a block therefore reported that block before the
  index had processed it, and an older check in the index skipped saving
  whenever the reported block was not yet on the index's chain. While a snapshot
  was validated in the background, the index's saved progress stopped advancing,
  but pruning followed its unsaved progress and deleted blocks it would need
  again. When background validation finished, the index restarted from its saved
  progress, and the node stopped with a fatal error. It then refused to start
  with the index enabled. The fix removes the older check. {% assign timestamp="1:46:42" %}

- [Bitcoin Core #35433][] deprecates the `replaceable` argument of ten wallet
  and raw transaction RPCs, including `createrawtransaction`, `createpsbt`,
  `send`, `sendtoaddress`, and `bumpfee`. Passing it now returns an error
  unless the node is started with `-deprecatedrpc=bip125`. The argument sets
  the [BIP125][] opt-in [RBF][topic rbf] signal, but since full RBF became the
  default in Bitcoin Core 28.0, nodes using default policy relay replacements
  whether or not a transaction signals. This continues the removal of
  BIP125-related fields and options (see [Newsletter #407][news407 rbf]). {% assign timestamp="1:49:29" %}

- [Eclair #3452][] fixes a bug that could let a payer obtain a [BOLT12][topic
  offers] invoice for far less than an offer's price. An offer can let the
  payer buy several units of an item, and the payer's invoice request states
  how many. Eclair computed the invoice amount by multiplying the price per
  unit by that quantity, without checking for overflow. A payer requesting a
  very large quantity could make the result wrap around to a small number and
  receive an invoice for little or nothing. A merchant that delivered the
  requested quantity could lose nearly all of its value. Eclair now rejects
  such invoice requests. It also rejects a quantity of zero, which BOLT12
  already prohibits. Only offers created by Eclair plugins are affected,
  because Eclair's `createoffer` RPC cannot create offers that allow a
  quantity. {% assign timestamp="1:50:25" %}

- [LDK #5803][] fixes a vulnerability that could allow a malicious
  [splicing][topic splicing] peer to steal the value of pending [HTLCs][topic
  htlc]. During a splice, LDK sends its signature for the new commitment
  transaction before its `ChannelMonitor`, which watches the chain and
  [penalizes][topic ln-penalty] revoked commitments, records that commitment.
  Previously, if the peer then aborted the splice, LDK forgot the negotiation,
  but the peer kept the signature. After that commitment was revoked, the peer
  could negotiate the same splice transaction again, get it confirmed, and
  broadcast the revoked commitment. Without the HTLC data for that commitment,
  LDK could not claim its HTLC outputs. LDK now refuses to renegotiate a splice
  transaction it signed for in an abandoned negotiation. Only nodes that accept
  splices initiated by peers are affected, which is disabled by default. Eclair
  fixed a bug exploitable by the same attack last week (see [Newsletter
  #434][news434 eclair]). {% assign timestamp="1:52:56" %}

- [LDK #5800][] and [#5801][ldk #5801] fix two ways a channel peer could bypass
  limits on the [HTLCs][topic htlc] it sends to LDK. The first fixes LDK's
  limits on the number and total value of incoming HTLCs. They did not count
  HTLCs that LDK had removed but whose removal the peer had not yet
  acknowledged with `revoke_and_ack`. By withholding that acknowledgment, a
  peer could add HTLCs beyond both limits. The second fixes the check that the
  channel opener can afford each new HTLC. When the opener raised the feerate
  with an `update_fee` message and signed a commitment at the new rate, LDK
  kept checking new HTLCs at the old rate until the opener acknowledged an
  earlier commitment with `revoke_and_ack`. By delaying that acknowledgment,
  the opener could add HTLCs that left too little of its balance to pay the
  higher fees and keep its channel reserve. See [Newsletter #434][news434 ldk
  fee] for a related fee update fix. {% assign timestamp="1:55:53" %}

- [LDK #5788][], [#5787][ldk #5787], [#5786][ldk #5786], [#5784][ldk #5784],
  and [#5782][ldk #5782] fix several ways a channel peer could leave an LDK
  node unable to restart. In each case, the peer's actions left saved state
  that made LDK panic or fail to load on every subsequent start, so the node
  could not monitor or enforce its channels. In one, a peer opened a channel
  whose ID matched that of a channel LDK had closed and archived, without
  funding anything. LDK then mistook the new channel for the archived one when
  restarting (see [Newsletter #432][news432 ldk id] for related channel ID
  collisions). In another, a peer withheld a `commitment_signed` message it
  owed until the node restarted, after which LDK went ahead with a
  [splice][topic splicing] and saved an HTLC without recording where it came
  from. Two of the other cases affect only nodes using LDK's asynchronous
  persistence, which is still in beta, and the third requires a miner to
  confirm a nonstandard transaction. {% assign timestamp="1:57:57" %}

- [LND #11713][] allows LND release builds to receive [BOLT12 offer][topic
  offers] payments, completing a series that also includes [#11532][lnd #11532],
  [#11636][lnd #11636], [#11683][lnd #11683], [#11696][lnd #11696], and
  [#11700][lnd #11700]. Earlier work could create offers and answer invoice
  requests only in development builds, and LND could not settle the resulting
  payments (see [Newsletter #431][news431 lnd]). LND now answers an invoice
  request without storing anything: the data needed to settle the payment
  travels, authenticated, inside the [blinded path][topic rv routing] the
  payment uses, and the invoice is written to the database when the payment
  completes. New offers are blinded by default, hiding the receiving node behind
  a path that starts at one of its channel peers. New RPCs list, disable, and
  re-enable offers. Receiving is disabled by default while LND lacks a per-peer
  limit on invoice requests, and it requires LND's SQL database backend. Release
  builds still cannot pay offers. {% assign timestamp="2:00:21" %}

- [BTCPay Server #7899][] removes support for sending and receiving
  [payjoin][topic payjoin] payments using [BIP78][], which BTCPay Server added
  in 2020 (see [Newsletter #94][news94 payjoin]). When receiving, BTCPay Server
  scheduled the spender's original transaction for broadcast in case the
  payjoin transaction was never broadcast. The PR's author explains that this
  fallback could lead to duplicate payments: a customer who believed a payment
  had failed could pay again, and the original transaction would be broadcast
  later. The author judged a safe fix too complex to maintain and noted that
  some wallets have moved to the asynchronous payjoin protocol of [BIP77][],
  which BTCPay Server never implemented. After upgrading, stores that enabled
  payjoin stop offering it, and fallback transactions still waiting to be
  broadcast are deleted. [BIPs #2383][] removes BTCPay Server from BIP78's list
  of implementations. {% assign timestamp="2:01:55" %}

- [BIPs #2070][] adds [BIP445][], which specifies the FROST protocol for
  creating [threshold signatures][topic threshold signature] that are valid
  [BIP340][] schnorr signatures (see [Newsletter #315][news315 frost]). After a
  setup in which n participants each receive a share of a key, any t of them
  can jointly sign. The result is indistinguishable onchain from a
  single-signer taproot keypath spend. The BIP covers signing only:
  participants must first create the shared key with a separate protocol, such
  as ChillDKG (see [Newsletter #312][news312 chilldkg]), or a trusted dealer.
  Following the design of MuSig2 ([BIP327][]), it supports [BIP32][] and
  taproot key tweaking and lets signers verify each other's partial signatures
  to identify a participant who causes signing to fail. Groups are limited to
  128 participants. The BIP includes a reference implementation and test
  vectors. {% assign timestamp="2:04:46" %}

- [BIPs #2388][] reverts a change to [BIP360][], the P2MR proposal, that made
  an output with a single-leaf script tree spendable by anyone who reveals that
  leaf (see [Newsletter #411][news411 p2mr]). That rule was meant to discourage
  wallets from omitting a [post-quantum][topic quantum resistance] or other
  fallback leaf. The PR's author noted that wallet code reusing taproot's tree
  construction could then accidentally create a single-leaf output that miners
  could take. The leaf's script is now executed, as in tapscript, and the BIP
  notes that wallet and relay policy can still discourage single-leaf trees
  without a consensus rule. Two other PRs, [BIPs #2232][] and [#2376][bips
  #2376], add the first test vectors for spending P2MR outputs and fix a test
  vector whose script could be spent without a signature. {% assign timestamp="2:07:21" %}

## Happy holidays!

This is Bitcoin Optech's final regular newsletter of the year.  On
Friday, December 18th, we'll publish our ninth annual year-in-review
newsletter.  Regular publication will resume on Friday, January 1st.

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /en/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[ai statement]: https://www.anthropic.com/news/joint-statement-cryptography
[chrome p256]: https://blog.google/security/keeping-https-connections-safe-in-chrome/
[edge p256]: https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[jo secp]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/6
[ap crypto update]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/65
[kl alone]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/73
[news412 tripwire]: /en/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
[pw leaves]: https://delvingbitcoin.org/t/separate-leaf-types-for-ecc-and-pqc-scripts/3288
[bb tripwire]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/62
[pw tripwire]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485
[si optin]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/2
[sh consensus]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/5
[pw scale]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/9
[gs p521 cost]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/98
[chow shrincs]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/113
[jp minimal]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/104
[btc opcodes]: https://x.com/benthecarman/status/2130578719576351058
[ec opcodes]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/122
[mo simple]: https://delvingbitcoin.org/t/simply-modernized-bitcoin-cryptography/3459
[raw canon ml]: https://groups.google.com/g/bitcoindev/c/RAgajcn-gp4
[raw canon bip]: https://github.com/craigraw/bips/blob/canonical-descriptor/bip-canonical-descriptor.md
[pyth sme ml]: https://groups.google.com/g/bitcoindev/c/gmHOr6JRJyU
[pyth sme bip]: https://github.com/bitcoin/bips/pull/2353
[news408 qr]: /en/newsletters/2026/06/05/#discussion-of-qr-signing-payloads-for-miniscript-wallets
[ledger 2.6.0]: https://github.com/LedgerHQ/app-bitcoin-new/blob/master/CHANGELOG.md
[ingala nonces]: https://delvingbitcoin.org/t/state-minimization-in-musig2-signing-sessions/626/11
[news292 musig2]: /en/newsletters/2024/03/06/#psbts-for-multiple-concurrent-musig2-signing-sessions
[passport 2.4.0]: https://github.com/Foundation-Devices/passport2/releases/tag/v2.4.0
[sparrow 2.5.7]: https://github.com/sparrowwallet/sparrow/releases/tag/2.5.7
[floresta v0.10.0]: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0
[news423 swiftsync]: /en/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[exnode delving]: https://delvingbitcoin.org/t/exnode-a-bitcoin-full-node-in-elixir-otp/3144
[roundtable delving]: https://delvingbitcoin.org/t/roundtable-a-protocol-for-multisig-coordination-over-public-nostr-relays/3451
[roundtable repo]: https://github.com/cofund-org/roundtable
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[loc stratum del]: https://delvingbitcoin.org/t/stratum-local-a-binary-local-mining-protocol-for-home-miners-and-lans/3146
[news310 ipc]: /en/newsletters/2024/07/05/#bitcoin-core-30200
[loc stratum draft git]: https://git.mutatrum.com/mutatrum/stratum-local/src/branch/master/spec/bip-stratum-local.md
[loc stratum ref git]: https://git.mutatrum.com/mutatrum/stratum-local
[loc stratum bitaxe git]: https://github.com/mutatrum/ESP-Miner/tree/stratum-local
[loc stratum ava git]: https://github.com/mutatrum/canaan_sdk_for_linux/tree/stratum-local
[LDK v0.2.9]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.9
[LDK v0.3-rc5]: https://github.com/lightningdevkit/rust-lightning/tree/v0.3-rc5
[Core Lightning 26.12rc4]: https://github.com/ElementsProject/lightning/releases/tag/v26.12rc4
[LDK #5803]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5803
[LDK #5800]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5800
[ldk #5801]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5801
[LDK #5788]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5788
[ldk #5787]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5787
[ldk #5786]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5786
[ldk #5784]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5784
[ldk #5782]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5782
[news431 ldk rc]: /en/newsletters/2026/11/13/#ldk-v0-3-rc4
[news434 cln rc3]: /en/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /en/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /en/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /en/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /en/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /en/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /en/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /en/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /en/newsletters/2024/08/09/#proposed-bip-for-scriptless-threshold-signatures
[news312 chilldkg]: /en/newsletters/2024/07/19/#distributed-key-generation-protocol-for-frost
[news411 p2mr]: /en/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
