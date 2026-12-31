---
title: Tapscript

## Required.  At least one category to which this topic belongs.  See
## schema for options
topic-categories:
  - Soft Forks
  - Scripts and Addresses

## Required.  Use Markdown formatting.  Only one paragraph.  No links allowed.
excerpt: >
  **Tapscript** is the scripting language used for taproot script-path
  spends.

## Optional.  Produces a Markdown link with either "[title][]" or
## "[title](link)"
primary_sources:
    - title: bip-tapscript

## Optional.  Each entry requires "title", "url", and "date".  May also use "feature:
## true" to bold entry
optech_mentions:
  - title: "Executive briefing: Taproot and Tapscript"
    url: /en/2019-exec-briefing/#the-next-softfork
    date: 2019-06-14

  - title: BIP322 signmessage forward compatibility
    url: /en/bech32-sending-support/#message-signing-support
    date: 2019-07-10

  - title: Extended summary of bip-taproot and bip-tapscript
    url: /en/newsletters/2019/05/14/#overview-of-the-taproot--tapscript-proposed-bips
    feature: true

  - title: Overview of Taproot and Tapscript
    url: /en/newsletters/2019/05/14/#soft-fork-discussion

  - title: Tapscript resource limits
    url: /en/newsletters/2019/09/25/#tapscript-resource-limits

  - title: Update on changes to schnorr, taproot, and tapscript
    url: /en/newsletters/2019/10/16/#taproot-update

  - title: Announcement of structured taproot review (including tapscript)
    url: /en/newsletters/2019/10/23/#taproot-review

  - title: Bitcoin Optech schnorr/taproot workshop
    url: /en/schnorr-taproot-workshop/
    date: 2019-10-29
    feature: true

  - title: Discussion about position commitments using signature-checking opcodes
    url: /en/newsletters/2019/12/04/#continued-schnorr-taproot-discussion

  - title: "2019 year-in-review: taproot and tapscript"
    url: /en/newsletters/2019/12/28/#taproot

  - title: btcdeb adds `tap` command for experimenting with taproot and tapscript
    url: /en/newsletters/2020/02/05/#taproot-and-tapscript-experimentation-tool

  - title: "Bitcoin Core #16902 fixes an inefficiency in OP_IF related opcodes"
    url: /en/newsletters/2020/03/18/#bitcoin-core-16902

  - title: "Bitcoin Core #19953 merged with consensus implementation of BIP342"
    url: /en/newsletters/2020/10/21/#bitcoin-core-19953

  - title: "2020 year in review: Taproot, tapscript, and schnorr signatures"
    url: /en/newsletters/2020/12/23/#taproot

  - title: Using backup tapscript spending paths to recover from crypto breaks
    url: /en/newsletters/2021/03/24/#taproot-improvement-in-post-qc-recovery-at-no-onchain-cost

  - title: "Bitcoin Core #21365 allows the wallet to create signatures for tapscript spends"
    url: /en/newsletters/2021/06/23/#bitcoin-core-21365

  - title: "Rust Bitcoin #644 adds support for tapscript’s new opcodes"
    url: /en/newsletters/2021/10/06/#rust-bitcoin-644

  - title: "Question: why do invalid `OP_CHECKSIGADD` signatures fail their script?"
    url: /en/newsletters/2022/07/27/#why-do-invalid-signatures-in-op-checksigadd-not-push-to-the-stack

  - title: Discussion about lowering tapscript resource limits
    url: /en/newsletters/2022/10/19/#block-parsing-bug-affecting-btcd-and-lnd

  - title: "Description of tapscript signature malleability and proposed fix for SIGHASH_ANYPREVOUT"
    url: /en/newsletters/2023/02/15/#tapscript-signature-malleability

  - title: "Research showing effect of OP_SUCCESSx on covenants using output script introspection"
    url: /en/newsletters/2023/10/25/#op-success-changes-would-be-beneficial

  - title: "Draft BIP for adding elliptic curve operations to tapscript"
    url: /en/newsletters/2025/09/05/#draft-bip-for-adding-elliptic-curve-operations-to-tapscript

  - title: "Draft BIP for OP_TWEAKADD"
    url: /en/newsletters/2025/09/05/#draft-bip-for-op-tweakadd

  - title: "Draft BIPs for Script Restoration"
    url: /en/newsletters/2025/10/03/#draft-bips-for-script-restoration

  - title: "Native STARK proof verification in Bitcoin Script"
    url: /en/newsletters/2025/11/07/#native-stark-proof-verification-in-bitcoin-script

  - title: "Benchmarking the varops budget"
    url: /en/newsletters/2025/12/05/#benchmarking-the-varops-budget

  - title: "Varops budget and tapscript leaf 0xc2 (aka Script Restoration) are BIPs 440 and 441"
    url: /en/newsletters/2026/04/03/#varops-budget-and-tapscript-leaf-0xc2-aka-script-restoration-are-bips-440-and-441

  - title: "Proposal to embed post-quantum keys in tapscript without consensus changes"
    url: /en/newsletters/2026/05/01/#proposal-to-embed-post-quantum-keys-in-tapscript-without-consensus-changes

  - title: "OP_SUCCESSx opcodes as generic tapscript upgrade hooks"
    url: /en/newsletters/2026/07/31/#was-the-op-successx-reservation-in-bip342-designed-with-specific-opcode-families-in-mind

  - title: "Five-document update to tapleaf 0xc2 and the Great Script Restoration"
    url: /en/newsletters/2026/12/04/#tapleaf-0xc2-and-the-great-script-restoration

  - title: "Wayscript draft BIP defining script rules for leaf version `0xc2` in P2MR outputs"
    url: /en/newsletters/2027/01/01/#waystone-draft-bips

## Optional.  Same format as "primary_sources" above
see_also:
  - title: Taproot
    link: topic taproot
---
It shares most operations with legacy and segwit Bitcoin Script but
has a few differences:

- `OP_CHECKMULTISIG` and `OP_CHECKMULTISIGVERIFY` are replaced by a
  `OP_CHECKSIGADD` opcode.

- Many previously disabled opcodes are redefined to be `OP_SUCCESS` opcodes that
  unconditionally render the entire script valid to simplify soft fork
  upgrades.

- Signature hashes are calculated differently than in legacy script or
  BIP143 v0 segwit.

{% include references.md %}
