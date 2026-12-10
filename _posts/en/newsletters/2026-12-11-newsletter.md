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
  Discussion was ongoing at the time of writing.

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
  continue to accept descriptors in any valid form.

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
  is seeking feedback and review.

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
  selection, total block reward, and reserved coinbase weight.

## Changes to services and client software

*In this monthly feature, we highlight interesting updates to Bitcoin
wallets and services.*

- **Ledger Bitcoin app 2.6.0 adds BIP322 message signing:** Version
  [2.6.0][ledger 2.6.0] of the Ledger Bitcoin app adds support for
  [BIP322][topic generic signmessage] generic signed messages, including for
  [proof of reserves][topic proof of reserves]. It also
  [changes][ingala nonces] its [MuSig2][topic musig] signing sessions (see
  [Newsletter #292][news292 musig2]) so that nonces can be generated before
  the transaction is known.

- **Passport Core firmware 2.4.0 adds miniscript support:**
  [Version 2.4.0][passport 2.4.0] of the firmware for the Passport Core
  hardware signing device adds support for registering native segwit
  [miniscript][topic miniscript] wallet policies, including those used by
  Liana, with each spending path shown in plain language for review. It also
  adds [BIP322][topic generic signmessage] message signing for
  [taproot][topic taproot] addresses.

- **Sparrow 2.5.7 adds testnet5 support:** [Sparrow 2.5.7][sparrow 2.5.7]
  adds support for [testnet5][topic testnet] and additional checks for
  [PSBTs][topic psbt] with [silent payment][topic silent payments] outputs,
  such as refusing them when an input spends a segwit version 2 or higher
  output and always applying `SIGHASH_ALL` to their inputs.

- **Floresta 0.10.0 adds SwiftSync:** [Floresta v0.10.0][floresta v0.10.0]
  adds [SwiftSync][topic swiftsync] with [Utreexo][topic utreexo]
  accumulator construction (see [Newsletter #423][news423 swiftsync]), which
  reduces the data downloaded during initial synchronization when a hints
  file is available. The release also adds support for connecting to onion
  addresses, enables JSON-RPC authentication by default, and adds validation
  checks including enforcement of BIP68 [relative timelocks][topic timelocks].

- **Exnode announced:** Bruno Garcia [announced][exnode delving] exnode, an
  experimental Bitcoin full node written in Elixir and built against
  libbitcoinkernel from Bitcoin Core v32.1. Garcia described it as mostly
  AI-generated and not production-ready, with the aim of experimenting with
  and validating architectural decisions.

- **RoundTable multisig coordination protocol announced:**
  [RoundTable][roundtable delving] is a protocol for setting up and signing
  with multisig wallets over Nostr relays without a coordinator server. Each
  member's wallet rebuilds every spend from its own view of the chain before
  signing. The [reference implementation][roundtable repo], a research
  preview for test funds, supports P2WSH, [MuSig2][topic musig], and
  [FROST][topic threshold signature] wallets. For MuSig2 and FROST, members
  publish nonces in advance so that signers need not be online together, a
  mechanism the announcement says needs more review.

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
  keypath and do not reveal the inheritance script.

- [Shamir seed backup: SLIP39 (Trezor) vs splitting a BIP39 seed into encrypted shares?]({{bse}}131155)
  LearnBitcoin notes that [SLIP39][] is a standard with independent
  implementations, and each share includes an identifier, threshold, index,
  and checksum, so errors are detected before shares are combined. A custom
  scheme depends on the tool that created it, and plain Shamir secret sharing
  of [BIP39][] entropy returns a different seed without error when given a
  wrong share.

- [Is it possible to only accept incoming connections from full nodes?]({{bse}}131062)
  LearnBitcoin answers that Bitcoin Core has no option to refuse inbound
  peers by their service bits or user agent, both of which are chosen by the
  peer. They add that Bitcoin Core by default disconnects any peer that
  sends it a [bloom filter][topic transaction bloom filtering], so peers
  with bitcoinj or Breadwallet user agents that stay connected are probably
  network crawlers.

## Releases and release candidates

_New releases and release candidates for popular Bitcoin infrastructure
projects.  Please consider upgrading to new releases or helping to test
release candidates._

FIXME:Gustavojfe

## Notable code and documentation changes

_Notable recent changes in [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement
Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition
repo], and [BINANAs][binana repo]._

FIXME:Gustavojfe

## Happy holidays!

This is Bitcoin Optech's final regular newsletter of the year.  On
Friday, December 18th, we'll publish our ninth annual year-in-review
newsletter.  Regular publication will resume on Friday, January 1st.

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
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
