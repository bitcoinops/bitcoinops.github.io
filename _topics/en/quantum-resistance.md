---
title: Quantum resistance

## Optional.  Shorter name to use for reference style links e.g., "foo"
## will allow using the link [topic foo][].  Not case sensitive
# shortname: foo

## Optional.  An entry will be added to the topics index for each alias
title-aliases:
  - Post-quantum cryptography

## Required.  At least one category to which this topic belongs.  See
## schema for options
topic-categories:
  - Security Enhancements

## Optional.  Produces a Markdown link with either "[title][]" or
## "[title](link)"
#primary_sources:
#    - title: Test
#    - title: Example
#      link: https://example.com

## Optional.  Each entry requires "title", "url", and "date".  May also use "feature:
## true" to bold entry
optech_mentions:
  - title: Discussion of quantum computer attacks on taproot
    url: /en/newsletters/2021/03/24/#discussion-of-quantum-computer-attacks-on-taproot
    feature: true

  - title: "Question about paying public keys directly versus hash indirection"
    url: /en/newsletters/2020/04/29/#what-are-the-potential-attacks-against-ecdsa-that-would-be-possible-if-we-used-raw-public-keys-as-addresses

  - title: "Question about whether taproot create security risk from quantum threats?"
    url: /en/newsletters/2020/02/26/#could-taproot-create-larger-security-risks-or-hinder-future-protocol-adjustments-re-quantum-threats

  - title: "Question about whether hashing pubkeys really provides quantum resistance?"
    url: /en/newsletters/2019/10/30/#why-does-hashing-public-keys-not-actually-provide-any-quantum-resistance

  - title: "Bitcoin Core contributor meeting transcripts: taproot quantum discussion"
    url: /en/newsletters/2019/06/12/#taproot-accumulator-quantum

  - title: BIP151 discussion, including about NewHope quantum-resistant key exchange
    url: /en/newsletters/2018/09/11/#bip151-discussion

  - title: PR opened for initial BIP151 support, NewHope quantum resistance to follow
    url: /en/newsletters/2018/08/28/#pr-opened-for-initial-bip151-support

  - title: "Discussion about quantum-safe key exchange"
    url: /en/newsletters/2022/04/20/#quantum-safe-key-exchange

  - title: "2022 year-in-review: quantum-safe key exchange"
    url: /en/newsletters/2022/12/21/#quantum-safe-keys

  - title: "Consensus-enforcement of quantum-resistant lamport signatures without consensus changes"
    url: /en/newsletters/2024/05/08/#consensus-enforced-lamport-signatures-on-top-of-ecdsa-signatures

  - title: "Draft BIP for quantum-safe address format"
    url: /en/newsletters/2024/06/14/#draft-bip-for-quantum-safe-address-format

  - title: "Discussion about an upgrade path using taproot in case fast quantum computers are created"
    url: /en/newsletters/2025/01/03/#quantum-computer-upgrade-path

  - title: "Update on BIP360 pay-to-quantum-resistant-hash (P2QRH)"
    url: /en/newsletters/2025/03/07/#update-on-bip360-pay-to-quantum-resistant-hash-p2qrh

  - title: "Discussion about whether quantum-vulnerable bitcoins should be destroyed to prevent theft"
    url: /en/newsletters/2025/04/04/#should-vulnerable-bitcoins-be-destroyed

  - title: "Discussion of Guy Fawkes signatures to protect some current bitcoins against quantum theft"
    url: /en/newsletters/2025/04/04/#securely-proving-utxo-ownership-by-revealing-a-sha256-preimage

  - title: "Draft BIP for destroying quantum-insecure bitcoins"
    url: /en/newsletters/2025/04/04/#draft-bip-for-destroying-quantum-insecure-bitcoins

  - title: Report about quantum computing and Bitcoin
    url: /en/newsletters/2025/06/06/#quantum-computing-report

  - title: "Prototype implementation of Winternitz signatures for Bitcoin using `OP_CAT`"
    url: /en/newsletters/2025/07/04/#op-cat-enables-winternitz-signatures

  - title: "Commit/reveal function for post-quantum recovery of insecure bitcoins"
    url: /en/newsletters/2025/07/04/#commit-reveal-function-for-post-quantum-recovery

  - title: "Research indicates many Bitcoin primitives are compatible with quantum-resistant signatures"
    url: /en/newsletters/2025/07/25/#research-indicates-common-bitcoin-primitives-are-compatible-with-quantum-resistant-signature-algorithms

  - title: "Discussion about forcing migration from quantum-vulnerable outputs"
    url: /en/newsletters/2025/08/01/#migration-from-quantum-vulnerable-outputs

  - title: "Paper analyzes the security of taproot commitments against quantum computers"
    url: /en/newsletters/2025/08/01/#security-against-quantum-computers-with-taproot-as-a-commitment-scheme

  - title: "SLH-DSA (SPHINCS) post-quantum signature optimizations"
    url: /en/newsletters/2025/12/05/#slh-dsa-sphincs-post-quantum-signature-optimizations

  - title: "Technical report of hash-based post-quantum signature schemes"
    url: /en/newsletters/2026/01/02/#hash-based-signatures-for-bitcoin-s-post-quantum-future

  - title: "Brassard-Høyer-Tapp (BHT) algorithm and Bitcoin"
    url: /en/newsletters/2026/01/30/#brassard-hoyer-tapp-bht-algorithm-and-bitcoin-bip360

  - title: "SHRINCS: 324-byte stateful post-quantum signatures with static backups"
    url: /en/newsletters/2026/02/06/#shrincs-324-byte-stateful-post-quantum-signatures-with-static-backups

  - title: "Falcon post-quantum signature scheme proposal"
    url: /en/newsletters/2026/02/06/#falcon-post-quantum-signature-scheme-proposal

  - title: "SLH-DSA verification can compete with ECC"
    url: /en/newsletters/2026/02/06/#slh-dsa-verification-can-compete-with-ecc

  - title: "Hourglass V2 proposal to limit P2PK spends"
    url: /en/newsletters/2026/03/06/#hourglass-v2-update

  - title: "Discussion of cryptographic algorithm agility in Bitcoin"
    url: /en/newsletters/2026/03/06/#algorithm-agility-for-bitcoin

  - title: "Discussion of the limits of cryptographic algorithm agility in Bitcoin"
    url: /en/newsletters/2026/03/06/#the-limitations-of-cryptographic-agility-in-bitcoin

  - title: "Compact Isogeny PQC can replace HD wallets, key-tweaking, silent payments"
    url: /en/newsletters/2026/04/03/#compact-isogeny-pqc-can-replace-hd-wallets-key-tweaking-silent-payments

  - title: "SHRIMPS: 2.5 KB post-quantum signatures across multiple stateful devices"
    url: /en/newsletters/2026/04/03/#shrimps-2-5-kb-post-quantum-signatures-across-multiple-stateful-devices

  - title: "BIPs #1895 publishes BIP361, a post-quantum migration and legacy signature deprecation proposal"
    url: /en/newsletters/2026/04/24/#bips-1895

  - title: "Post-quantum HD wallets with fallback SPHINCS keys"
    url: /en/newsletters/2026/05/01/#post-quantum-hd-wallets-with-fallback-sphincs-keys

  - title: "Discussion of a post-quantum output type"
    url: /en/newsletters/2026/05/01/#discussion-of-a-post-quantum-output-type

  - title: "Proposal to embed post-quantum keys in tapscript without consensus changes"
    url: /en/newsletters/2026/05/01/#proposal-to-embed-post-quantum-keys-in-tapscript-without-consensus-changes

  - title: "Post-quantum BIP86 recovery using zk-STARK proofs of BIP32 seeds"
    url: /en/newsletters/2026/05/01/#post-quantum-bip86-recovery-using-zk-stark-proofs-of-bip32-seeds

  - title: "A post-quantum path for BIP324"
    url: /en/newsletters/2026/06/05/#a-post-quantum-path-for-bip324

  - title: "Post-quantum Lightning discussion"
    url: /en/newsletters/2026/06/05/#post-quantum-lightning-discussion

  - title: "Quantum attack game theory"
    url: /en/newsletters/2026/06/05/#quantum-attack-game-theory

  - title: "BIPs #2198 makes one-path P2MR outputs unsafe to discourage omitting a post-quantum fallback leaf"
    url: /en/newsletters/2026/06/26/#bips-2198

  - title: "Benchmarking SLH-DSA STARK aggregation"
    url: /en/newsletters/2026/07/03/#benchmarking-slh-dsa-stark-aggregation

  - title: "Bird of Prey 2 (BoP-2) non-malleable schnorr and PQ signatures"
    url: /en/newsletters/2026/07/03/#bird-of-prey-2-bop-2-non-malleable-schnorr-and-pq-signatures

  - title: "Lattice-based signatures"
    url: /en/newsletters/2026/07/03/#lattice-based-signatures

  - title: "Triggering EC disabling with a NUMS point spend or hashrate majority"
    url: /en/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority

  - title: "Segwit commitment to post-quantum witness data"
    url: /en/newsletters/2026/08/07/#segwit-commitment-to-post-quantum-witness-data

  - title: "PQC output type discussion"
    url: /en/newsletters/2026/08/07/#pqc-output-type-discussion

  - title: "Layered quantum recovery of hashed addresses"
    url: /en/newsletters/2026/08/07/#layered-quantum-recovery-of-hashed-addresses

  - title: "libshrincs, a formally verified hash-based signature implementation"
    url: /en/newsletters/2026/08/21/#libshrincs-formally-verified-hash-based-signatures

  - title: "Continued discussion of PQC output types"
    url: /en/newsletters/2026/09/04/#continued-discussion-of-pqc-output-types

  - title: "DropKick commit/reveal PQC rescue"
    url: /en/newsletters/2026/09/04/#dropkick-commit-reveal-pqc-rescue

  - title: "SHRINCS draft BIP"
    url: /en/newsletters/2026/09/04/#shrincs-draft-bip

  - title: "PQLN proposal for post-quantum security of Lightning Network offchain protocols"
    url: /en/newsletters/2026/09/25/#proposal-for-a-post-quantum-lightning-network

  - title: "Continued discussion of PQC output types"
    url: /en/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types

  - title: "Block-wide aggregation of hash-based post-quantum signatures via SNARKs"
    url: /en/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks

  - title: "QSAVE: five draft BIPs for a no-burn post-quantum transition with a second spending factor"
    url: /en/newsletters/2026/11/06/#qsave-for-unmigrated-coins

  - title: "Joint statement from nine developers prioritizing post-quantum signatures"
    url: /en/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization

  - title: "Census of BTC held in outputs whose key or script is already onchain"
    url: /en/newsletters/2026/12/04/#census-of-exposed-outputs

  - title: "Quantum landmines and auctions for quantum-vulnerable legacy coins"
    url: /en/newsletters/2026/12/04/#quantum-landmines-and-vulnerable-coin-auctions

  - title: "Post-quantum recovery framework for outputs whose owners did not prepare"
    url: /en/newsletters/2026/12/04/#post-quantum-recovery-framework

  - title: "First security analysis of the SHRINCS hash-based signature scheme"
    url: /en/newsletters/2026/12/04/#shrincs-security-analysis

  - title: "Handling post-quantum signatures larger than the 520-byte stack element limit"
    url: /en/newsletters/2026/12/04/#post-quantum-signatures-on-the-stack

  - title: "NAEST: FAEST-based signatures with viewing keys and stealth addresses"
    url: /en/newsletters/2026/12/04/#naest-for-watch-only-wallets-and-stealth-addresses

  - title: "Design for a Bitcoin cryptography upgrade"
    url: /en/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade

  - title: "BIPs #2388 reverts BIP360 rule that let anyone spend single-leaf P2MR outputs"
    url: /en/newsletters/2026/12/11/#bips-2388

  - title: "Practical Quantum Safe Bitcoin (PQSB): quantum-resistant spending without a soft fork"
    url: /en/newsletters/2027/01/01/#quantum-resistant-spending-without-a-soft-fork

  - title: "Waystone draft BIPs for a P2MR output type with P-521 and SHRINCS signatures"
    url: /en/newsletters/2027/01/01/#waystone-draft-bips

  - title: "Discussion of SHRINCS signature sizes, stateful signing, and wallet support"
    url: /en/newsletters/2027/01/01/#shrincs-signatures-and-wallets

  - title: "Arguments for and against moving quickly off secp256k1"
    url: /en/newsletters/2027/01/01/#urgency-of-moving-off-secp256k1

  - title: "Discussion of the Waystone and Hashstone cryptography upgrade proposals"
    url: /en/newsletters/2027/01/01/#finding-consensus-on-a-cryptography-upgrade

## Optional.  Same format as "primary_sources" above
see_also:
  - title: Taproot
    link: topic taproot

  - title: Version 2 P2P transport
    link: topic v2 p2p transport

## Required.  Use Markdown formatting.  Only one paragraph.  No links allowed.
## Should be less than 500 characters
excerpt: >
  **Quantum resistance** is the ability for cryptographic protocols to
  remain secure in the presence of fast quantum computers.

---

Bitcoin uses a variety of cryptographic protocols with varying degrees
of vulnerability to fast quantum computers:

- **SHA256, SHA256d, and RIPEMD160** used variously in Bitcoin's proof
  of work and to uniquely identify blocks, scripts, individual
  transactions, and collections of transactions, plus used for hash
  locks in [HTLCs][topic htlc], would have their security strength
  reduced to its square root by [Grover's algorithm][] running on an
  idealized quantum computer.  That means an algorithm like SHA256 that
  currently has an estimated second preimage resistance of 256 bits
  (2<sup>256</sup>) would be reduced to 128 bits (2<sup>128</sup> is the
  square root of 2<sup>256</sup>).  That loss can be overcome by using a
  roughly equivalent algorithm with twice as many security bits, e.g.
  going from SHA256 to SHA512.

- **ECDSA** public keys used in Bitcoin are vulnerable to a
  factorization attack using [Shor's algorithm][].  This would
  completely eliminate the security of ECDSA, assuming an idealized
  quantum computer.  Since public keys used for proposed [schnorr
  signatures][topic schnorr signatures] are essentially identical to
  those used for ECDSA, the same attack applies.  Quantum-resistant
  alternatives to ECDSA are known, but they involve much larger key and
  signature sizes, so most developers seem to prefer to delay upgrading
  until it's necessary.

- **Noise** is the [protocol framework][noise framework] used for
  encrypted communication in LN.
  Optech has not seen discussion of its quantum resistance, but we
  believe the way LN currently uses it depends on the security of ECDSA,
  so if fast quantum computers are developed, they may be able to
  decrypt old communication between LN nodes.

The worst case for attacks assumes an idealized quantum computer with
sufficient capacity and reliability to perform the attack.  It's likely
that the capacity and reliability of quantum computers will increase
gradually over time, meaning the security of the cryptography used in
Bitcoin will similarly decrease gradually over time, with attacks
progressing from computationally infeasible, to theoretically possible
but implausible, to extraordinarily expensive, to very expensive, to
practical.  As long as this progression is followed and is possible to
publicly track, it's likely Bitcoin can continue using its currently
highly space efficient cryptography while it remains safe, and then
upgrade to post-quantum cryptography when it looks like it'll soon
become necessary.

{% include references.md %}
{% include linkers/issues.md issues="" %}
[grover's algorithm]: https://en.wikipedia.org/wiki/Grover%27s_algorithm
[shor's algorithm]: https://en.wikipedia.org/wiki/Shor%27s_algorithm
[newhope]: https://newhopecrypto.org/
[noise framework]: https://duo.com/labs/tech-notes/noise-protocol-framework-intro
