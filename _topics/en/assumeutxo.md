---
title: AssumeUTXO

## Required.  At least one category to which this topic belongs.  See
## schema for options
topic-categories:
  - Consensus Enforcement
  - P2P Network Protocol

## Required.  Use Markdown formatting.  Only one paragraph.  No links allowed.
excerpt: >
  **AssumeUTXO** is a proposed mode for bootstrapping new full nodes
  that allows them to postpone verifying old block chain history until
  after the user is able to receive recent transactions.

## Optional.  Produces a Markdown link with either "[title][]" or
## "[title](link)"
primary_sources:
    - title: AssumeUTXO proposal
      link: https://github.com/jamesob/assumeutxo-docs/tree/2019-04-proposal/proposal

    - title: AssumeUTXO project tracker
      link: https://github.com/bitcoin/bitcoin/pull/27596

## Optional.  Each entry requires "title", "url", and "date".  May also use "feature:
## true" to bold entry
optech_mentions:
  - title: Assume valid discussion
    url: /en/newsletters/2019/04/09/#discussion-about-an-assumed-valid-mechanism-for-utxo-snapshots

  - title: CoreDev.tech demo and discussion of assumeutxo
    url: /en/newsletters/2019/06/12/#assume-utxo-demo

  - title: "2019 year-in-review: AssumeUTXO"
    url: /en/newsletters/2019/12/28/#assumeutxo

  - title: Review Club summary of MuHash implementation for quickly hashing UTXO set
    url: /en/newsletters/2020/11/11/#bitcoin-core-pr-review-club

  - title: MuHash function added in preparation for tracking UTXO state hashes
    url: /en/newsletters/2021/01/13/#bitcoin-core-19055

  - title: "Bitcoin Core #19521 simplifies generating UTXO set hashes for old blocks"
    url: /en/newsletters/2021/05/05/#bitcoin-core-19521

  - title: "Bitcoin Core #23155 extends the `dumptxoutset` RPC with new information"
    url: /en/newsletters/2021/12/08/#bitcoin-core-23155

  - title: "Bitcoin Core #25740 allows background validation of bootstrapped UTXO state"
    url: /en/newsletters/2023/03/15/#bitcoin-core-25740

  - title: Summaries of Bitcoin Core developers in-person meeting
    url: /en/newsletters/2023/05/17/#summaries-of-bitcoin-core-developers-in-person-meeting

  - title: "Bitcoin Core #27596 adds assumedvalid snapshot chainstate and full validation sync in the background"
    url: /en/newsletters/2023/10/11/#bitcoin-core-27596

  - title: Bitcoin Core bug found in computation of UTXO set hash
    url: /en/newsletters/2023/10/25/#bitcoin-utxo-set-summary-hash-replacement

  - title: Notes from Bitcoin developer discussion about assumeUTXO for mainnet
    url: /en/newsletters/2024/05/01/#coredev-tech-berlin-event

  - title: "Bitcoin Core #30320 only loads a AssumeUTXO snapshot if it's the ancestor of the most-PoW chain"
    url: /en/newsletters/2024/07/26/#bitcoin-core-30320

  - title: "Bitcoin Core #30598 removes block height from the assumeUTXO snapshot file metadata"
    url: /en/newsletters/2024/08/16/#bitcoin-core-30598

  - title: "Bitcoin Core #28553 adds assumeUTXO snapshot parameters for mainnet block 840,000"
    url: /en/newsletters/2024/08/23/#bitcoin-core-28553

  - title: "Bitcoin Core #30807 has assumeUTXO nodes during background sync signal NODE_NETWORK_LIMITED"
    url: /en/newsletters/2024/09/20/#bitcoin-core-30807

  - title: "SwiftSync faster syncs compatible and complementary with assumeUTXO"
    url: /en/newsletters/2025/04/11/#swiftsync-speedup-for-initial-block-download

  - title: "Bitcoin Core #33477 improves assumeUTXO snapshot creation using a temporary chainstate"
    url: /en/newsletters/2026/04/24/#bitcoin-core-33477

  - title: "Draft BIP proposed for sharing UTXO set over P2P for assumeUTXO bootstrapping"
    url: /en/newsletters/2026/05/15/#bip-proposal-for-utxo-set-sharing-over-p2p-network

  - title: "STARK proof of the UTXO set built on Bitcoin Core's height 935,000 assumeUTXO snapshot"
    url: /en/newsletters/2026/12/04/#stark-proof-of-the-utxo-set-at-block-972-500

  - title: "Bitcoin Core #36948 fixes an index bug that could stop pruned nodes using assumeUTXO"
    url: /en/newsletters/2026/12/11/#bitcoin-core-36948

## Optional.  Same format as "primary_sources" above
see_also:
  - title: "Bitcoin Core issue #15605: AssumeUTXO discussion"
    link: https://github.com/bitcoin/bitcoin/issues/15605

  - title: "[bitcoin-dev] assumeutxo and UTXO snapshots"
    link: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2019-April/016825.html
---
Embedded in the code of the node would be a hash of the set of all
spendable bitcoins and the conditions necessary to spend them (the
UTXO set) as of a certain recent point in time.  Similar to the
existing [assumevalid][] setting and other parameters used by nodes to
converge on consensus, revisions of the assumeutxo hash would be
checked for correctness by developers during code review.  This would
allow operators of new nodes to
optionally trust that hash and download a UTXO set that matches that
hash.  For blocks produced subsequently to the UTXO set hash, the node
would verify new blocks and update their own UTXO set like any other
node without further trust.  As currently designed, the node would also
download and verify older blocks in the background so that it could eventually prove that the
hash it first started with was correct.

{% include references.md %}
[assumevalid]: https://bitcoincore.org/en/2017/03/08/release-0.14.0/#assumed-valid-blocks
