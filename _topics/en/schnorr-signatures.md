---
title: Schnorr signatures

## Required.  At least one category to which this topic belongs.  See
## schema for options
topic-categories:
  - Soft Forks
  - Scripts and Addresses

## Required.  Use Markdown formatting.  Only one paragraph.  No links allowed.
excerpt: >
  **Schnorr signatures** are digital signatures that provide similar
  security to the ECDSA scheme used since Bitcoin's original
  implementation, but which provide other benefits. They were
  added to Bitcoin as part of the taproot soft fork.

## Optional.  Produces a Markdown link with either "[title][]" or
## "[title](link)"
primary_sources:
    - title: BIP340

## Optional.  Each entry requires "title", "url", and "date".  May also use "feature:
## true" to bold entry
optech_mentions:
  - title: "Executive briefing: the next soft fork"
    url: /en/2019-exec-briefing/#the-next-softfork
    date: 2019-07-14
    feature: true

  - title: Proposed schnorr BIP
    url: /en/newsletters/2018/07/10/#featured-news-schnorr-signature-proposed-bip

  - title: Continued bip-schnorr discussion
    url: /en/newsletters/2018/07/17/#continuing-discussion-about-schnorr-signatures

  - title: Proposed change to schnorr pubkeys
    url: /en/newsletters/2019/08/14/#proposed-change-to-schnorr-pubkeys

  - title: Update on changes to schnorr, taproot, and tapscript
    url: /en/newsletters/2019/10/16/#taproot-update

  - title: "Talk summary: the quest for practical threshold Schnorr signatures"
    url: /en/newsletters/2019/10/16/#the-quest-for-practical-threshold-schnorr-signatures

  - title: Announcement of structured taproot review (including schnorr)
    url: /en/newsletters/2019/10/23/#taproot-review

  - title: Bitcoin Optech schnorr/taproot workshop
    url: /en/schnorr-taproot-workshop/
    date: 2019-10-29
    feature: true

  - title: Blog post about x-only pubkeys for use in schnorr signature schemes
    url: /en/newsletters/2019/11/13/#x-only-pubkeys

  - title: Safety of precomputed public keys used with schnorr signatures
    url: /en/newsletters/2020/02/05/#safety-concerns-related-to-precomputed-public-keys-used-with-schnorr-signatures

  - title: "BIP340 alternative x-only pubkey tiebreaker and tagged hash"
    url: /en/newsletters/2020/02/05/#alternative-x-only-pubkey-tiebreaker

  - title: Discussion about taproot versus other schnorr-enabling proposals
    url: /en/newsletters/2020/02/19/#discussion-about-taproot-versus-alternatives

  - title: Proposed update to schnorr key selection and signature generation
    url: /en/newsletters/2020/03/04/#updates-to-bip340-schnorr-keys-and-signatures

  - title: BIP340 schnorr signature recommendations updated for improved security
    url: /en/newsletters/2020/03/04/#bips-886

  - title: Implementing statechains without schnorr signatures
    url: /en/newsletters/2020/04/01/#implementing-statechains-without-schnorr-or-eltoo

  - title: Mitigating differential power analysis in schnorr signatures
    url: /en/newsletters/2020/04/01/#mitigating-differential-power-analysis-in-schnorr-signatures

  - title: "BIP340 schnorr updated with alternative tiebreaker & nonce recommendation"
    url: /en/newsletters/2020/05/06/#bips-893

  - title: RFC6979 nonce generation versus BIP340's recommended procedure
    url: /en/newsletters/2020/05/27/#why-isn-t-rfc6979-used-for-schnorr-signature-nonce-generation

  - title: Presentations and discussions about schnorr signatures
    url: /en/newsletters/2020/07/01/#schnorr-signatures-and-multisignatures

  - title: Proposal to update BIP340 schnorr signatures to use evenness tiebreaker
    url: /en/newsletters/2020/08/19/#proposed-uniform-tiebreaker-in-schnorr-signatures

  - title: "BIPs #982 updates BIP340 to consistently use evenness tiebreaker"
    url: /en/newsletters/2020/09/02/#bips-982

  - title: "Libsecp256k1 #558 implements schnorr signature verification and signing"
    url: /en/newsletters/2020/09/16/#libsecp256k1-558

  - title: "Bitcoin Core #19953 merged with consensus implementation of BIP340"
    url: /en/newsletters/2020/10/21/#bitcoin-core-19953

  - title: "2020 year in review: Taproot, tapscript, and schnorr signatures"
    url: /en/newsletters/2020/12/23/#taproot

  - title: "Comparison of SSS to `OP_CHECKMULTISIG` to schnorr multisignatures"
    url: /en/newsletters/2021/02/24/#is-sharding-a-good-alternative-to-multisig

  - title: "Rust Bitcoin #589 starts implementing support for taproot and schnorr signatures"
    url: /en/newsletters/2021/05/12/#rust-bitcoin-589

  - title: "Libsecp256k1 #844 updates schnorr API to allow signing arbitrary length messages"
    url: /en/newsletters/2021/07/14/#libsecp256k1-844

  - title: "Why isn’t `OP_CHECKMULTISIG` compatible with batch verification of schnorr signatures?"
    url: /en/newsletters/2022/05/25/#why-isn-t-op-checkmultisig-compatible-with-batch-verification-of-schnorr-signatures

  - title: "LND #6722 adds support for signing arbitrary messages with schnorr signatures"
    url: /en/newsletters/2022/07/20/#lnd-6722

  - title: "BDK #718 begins verifying schnorr signatures immediately after the wallet creates them"
    url: /en/newsletters/2022/08/31/#bdk-718

  - title: "BIPs #1446 makes a small change and a number of additions to the BIP340 specification"
    url: /en/newsletters/2023/05/31/#bips-1446

  - title: "Explanation for why BIP340 uses secp256k1 instead of a different curve"
    url: /en/newsletters/2024/03/27/#why-does-bip-340-use-secp256k1

  - title: "Public key recovery for P2MR EC leaves"
    url: /en/newsletters/2026/07/03/#public-key-recovery-for-p2mr-ec-leaves

  - title: "Draft BIP for full aggregation of BIP340 signatures"
    url: /en/newsletters/2026/07/24/#draft-bip-for-full-aggregation-of-bip340-signatures

  - title: "LND #11061 signs BOLT12 messages with BIP340 signatures over a TLV Merkle root"
    url: /en/newsletters/2026/09/11/#lnd-11061

  - title: "Draft BIP for schnorr signatures on P-521"
    url: /en/newsletters/2027/01/01/#p-521-signatures

## Optional.  Same format as "primary_sources" above
see_also:
  - title: Will a schnorr soft fork introduce a new address format?
    link: https://bitcoin.stackexchange.com/questions/82952/will-a-schnorr-soft-fork-introduce-a-new-address-format-i-e-not-bech32
  - title: Taproot
    link: topic taproot
  - title: Scriptless multisignatures
    link: topic multisignature
---
Schnorr is secure under the same cryptographic assumptions as
[ECDSA][] and it is easier and faster to create secure multiparty
signatures using schnorr with protocols such as [MuSig][topic musig].  A new
signature type also provided an opportunity to change the signature
serialization format from [BER/DER][] to one that is more compact
and simpler to implement.

{% include references.md %}
[ECDSA]: https://en.wikipedia.org/wiki/Elliptic_Curve_Digital_Signature_Algorithm
[BER/DER]: https://en.wikipedia.org/wiki/Basic_Encoding_Rules
