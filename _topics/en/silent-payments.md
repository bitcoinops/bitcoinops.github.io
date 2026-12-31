---
title: Silent payments

## Optional.  Shorter name to use for reference style links e.g., "foo"
## will allow using the link [topic foo][].  Not case sensitive
# shortname: foo

## Optional.  An entry will be added to the topics index for each alias
#title-aliases:
#  - Foo

## Required.  At least one category to which this topic belongs.  See
## schema for options
topic-categories:
  - Privacy Enhancements

## Optional.  Produces a Markdown link with either "[title][]" or
## "[title](link)"
primary_sources:
    - title: BIP352 silent payments
      link: BIP352

## Optional.  Each entry requires "title" and "url".  May also use "feature:
## true" to bold entry and "date"
optech_mentions:
  - title: Silent payments proposed
    url: /en/newsletters/2022/04/06/#delinked-reusable-addresses

  - title: Updated alternative to BIP47 reusable payment codes compared to silent payments
    url: /en/newsletters/2022/07/06/#updated-alternative-to-bip47-reusable-payment-codes

  - title: Updated silent payments PR
    url: /en/newsletters/2022/08/24/#updated-silent-payments-pr

  - title: "BIPs #1349 adds BIP351 for a payment protocol inspired by silent payments"
    url: /en/newsletters/2022/10/05/#bips-1349

  - title: "2022 year-in-review: silent payments"
    url: /en/newsletters/2022/12/21/#silent-payments

  - title: Summaries of Bitcoin Core developers in-person meeting
    url: /en/newsletters/2023/05/17/#summaries-of-bitcoin-core-developers-in-person-meeting

  - title: Draft BIP for silent payments
    url: /en/newsletters/2023/06/14/#draft-bip-for-silent-payments

  - title: "Bitcoin Core PR Review Club summary of #28122 adding silent payments"
    url: /en/newsletters/2023/08/09/#bitcoin-core-pr-review-club

  - title: "Proposal to add expiration metadata to silent payment addresses"
    url: /en/newsletters/2023/08/16/#adding-expiration-metadata-to-silent-payment-addresses

  - title: "Human readable payment instructions proposed that are compatible with silent payment addresses"
    url: /en/newsletters/2024/02/21/#dns-based-human-readable-bitcoin-payment-instructions

  - title: Notes from Bitcoin developer discussion about multiple aspects of silent payments
    url: /en/newsletters/2024/05/01/#coredev-tech-berlin-event

  - title: "BIPs #1458 adds BIP352 for silent payments"
    url: /en/newsletters/2024/05/17/#bips-1458

  - title: "Discussion about using PSBTs with silent payments"
    url: /en/newsletters/2024/05/24/#discussion-about-psbts-for-silent-payments

  - title: "Continued discussion about using PSBTs with silent payments"
    url: /en/newsletters/2024/06/21/#continued-discussion-of-psbts-for-silent-payments

  - title: "BIPs #1620 and #1622 make minor updates to the BIP352 specification of silent payments"
    url: /en/newsletters/2024/06/28/#bips-1620

  - title: "BitBox02 hardware signing device adds silent payment support"
    url: /en/newsletters/2024/09/20/#bitbox02-adds-silent-payment-support

  - title: "Draft BIP for sending silent payments with PSBTs"
    url: /en/newsletters/2024/10/25/#draft-bip-for-sending-silent-payments-with-psbts

  - title: "Draft BIP for DLEQ proofs to support multiple signing with silent payments"
    url: /en/newsletters/2024/11/01/#draft-bip-for-dleq-proofs

  - title: "BIPs #1687 merges BIP375 to specify sending silent payments using PSBTs"
    url: /en/newsletters/2025/01/17/#bips-1687

  - title: "Draft BIP for silent payment descriptors"
    url: /en/newsletters/2026/01/09/#draft-bip-for-silent-payment-descriptors

  - title: "Electrum server for testing silent payments"
    url: /en/newsletters/2026/01/23/#electrum-server-for-testing-silent-payments

  - title: "Proposal to limit the number of per-group silent payment recipients"
    url: /en/newsletters/2026/02/13/#proposal-to-limit-the-number-of-per-group-silent-payment-recipients

  - title: "Nunchuk adds silent payment support"
    url: /en/newsletters/2026/02/20/#nunchuk-adds-silent-payment-support

  - title: "BIPs #2106 updates BIP352 to limit per-group recipients to 2323"
    url: /en/newsletters/2026/03/06/#bips-2106

  - title: "BIPs #2047 publishes BIP392, defining a descriptor format for silent payments"
    url: /en/newsletters/2026/03/13/#bips-2047

  - title: "BIPs #2089 publishes BIP376, defining new PSBTv2 fields for BIP352 tweak data"
    url: /en/newsletters/2026/04/17/#bips-2089

  - title: "BIPs #2142 adds a send/receive test vector to the BIP352 silent payments specification"
    url: /en/newsletters/2026/04/24/#bips-2142

  - title: "Sparrow Wallet 2.5.0 adds silent payments receiving"
    url: /en/newsletters/2026/06/19/#sparrow-wallet-2-5-0-adds-silent-payments-receiving

  - title: "libsecp256k1 #1765 adds an optional silentpayments module"
    url: /en/newsletters/2026/07/24/#libsecp256k1-1765

  - title: "Libsecp256k1 0.8.0 released with silent payments module"
    url: /en/newsletters/2026/08/07/#libsecp256k1-0-8-0

  - title: "Silent payments sender plugin for Electrum"
    url: /en/newsletters/2026/08/21/#silent-payments-sender-plugin-for-electrum

  - title: "Using silent payments for miner payouts in the coinbase transaction"
    url: /en/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction

  - title: "Update on silent payments light clients with BlindBit Oracle benchmarks and a convergence draft"
    url: /en/newsletters/2026/09/11/#update-on-silent-payments-light-clients

  - title: "Bitcoin Core #35301 adds silent payment address encoding, output derivation, and scanning"
    url: /en/newsletters/2026/10/02/#bitcoin-core-35301

  - title: "Bitcoin Core #36338 fixes public key extraction from modified P2PKH inputs"
    url: /en/newsletters/2026/10/09/#bitcoin-core-36338

  - title: "Ibis Wallet adds silent payments receiving"
    url: /en/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released

  - title: "Proposed AggDLEQ protocol for silent payments from multiparty wallets"
    url: /en/newsletters/2026/10/30/#silent-payments-for-multiparty-wallets

  - title: "Breez SDK adds silent payment sending"
    url: /en/newsletters/2026/11/20/#breez-sdk-adds-silent-payment-sending

  - title: "spscand watch-only silent payments scanner announced for Electrum plugin"
    url: /en/newsletters/2026/11/20/#silent-payments-scanner-for-electrum-plugin

  - title: "BIPs #2389 updates BIP375 to allow SIGHASH_DEFAULT for taproot inputs"
    url: /en/newsletters/2027/01/01/#bips-2389

## Optional.  Same format as "primary_sources" above
see_also:
  - title: Output linking
    link: topic output linking

## Optional.  Force the display (true) or non-display (false) of stub
## topic notice.  Default is to display if the page.content is below a
## threshold word count
#stub: false

## Required.  Use Markdown formatting.  Only one paragraph.  No links allowed.
## Should be less than 500 characters
excerpt: >
  **Silent payments** are a type of payment that can be made to a
  unique onchain address for every payment even though the receiver
  provided the spender with a reusable (offchain) address.  This helps
  improve privacy.

---

Traditionally, a user who receives payments should generate a new Bitcoin
address for every payment. This is because receiving multiple payments
to the same address reveals that the same user received those payments,
even if the outputs are later spent in separate transactions.
This is known as [address reuse][topic output linking].

Using a new address often requires a secure interaction between sender
and receiver so that the receiver can provide a fresh address every time.
However, interaction is often infeasible and in many cases undesirable.

With silent payments, a receiver can generate and publish a single silent
payment address, eliminating the need for interaction.
The sender then selects one or more of their chosen inputs and uses their
secret key(s) together with public key of the silent payment address to
derive a shared secret which is used to generate the destination.

The intended recipient detects the payment by scanning transactions
in the blockchain and performing an ECDH calculation with the summed
input public keys of the transaction and the scan key from their address.
The main downside is that it is more computationally expensive than
simply scanning the UTXO set for a `scriptPubKey` as in [BIP32][]-style wallets.
Additionally, using silent payments in a collaborative setting such as
[coinjoining][topic coinjoin] is left for future work, and it remains an open
question whether such collaboration can be made provably secure.

{% include references.md %}
{% include linkers/issues.md issues="" %}
