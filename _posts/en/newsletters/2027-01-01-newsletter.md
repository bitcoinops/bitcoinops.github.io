---
title: 'Bitcoin Optech Newsletter #437'
permalink: /en/newsletters/2027/01/01/
name: 2027-01-01-newsletter
slug: 2027-01-01-newsletter
type: newsletter
layout: newsletter
lang: en
---
This week's newsletter announces an Optech workshop on wallet support for a
cryptography upgrade, describes a draft BIP for FROST signing fields in PSBTs,
summarizes an ecash design with a unilateral exit to Bitcoin, looks at a way to
protect spends from quantum computers without a soft fork, and links to a draft
BIP for proving that a transaction and its witness are in a block. Also included
are our regular sections summarizing proposals and discussion about changing
Bitcoin's consensus rules, announcing new releases and release candidates, and
describing notable changes to popular Bitcoin infrastructure software.

## News

- **Draft BIP for FROST signing fields in PSBTs:** Jean Pablo [posted][jp
  frost ml] to the Bitcoin-Dev mailing list and [Delving Bitcoin][jp frost
  delving] a [draft BIP][jp frost bip] that proposes three per-input
  [PSBT][topic psbt] fields for FROST [threshold signing][topic threshold
  signature] so that different implementations can sign the same PSBT.
  [BIP445][] specifies FROST signing (see [Newsletter #435][news435 frost])
  but defines no PSBT fields. The draft says the [MuSig2][topic musig] fields
  of [BIP373][] cannot carry a FROST signing session because every MuSig2
  participant signs and is identified by a public key, while in FROST a
  subset of participants signs and each is identified by an integer.

  The public nonce and partial signature fields follow BIP373. The third
  field lists the signers selected for an input, since BIP445 lets a
  coordinator collect nonces from more participants than will sign. The draft
  has no counterpart to BIP373's field for participant public keys because
  FROST signers must take the threshold, the number of participants, and the
  participants' public shares from their own storage. It specifies signing for
  taproot keypath spends only and includes test vectors and a Python reference
  implementation.

- **Ecash with a unilateral exit to Bitcoin:** m0wer [posted][licash del] to
  Delving Bitcoin a [paper][licash paper] and [code][licash repo] for Licash,
  an [ecash][topic ecash] design developed with Adam Gibson. An ecash issuer,
  called a mint, gives users tokens known as notes in exchange for bitcoin.
  Users can pay each other privately with notes but normally have to trust the
  mint to turn them back into bitcoin. Licash aims to let users withdraw their
  bitcoin even if the mint refuses to cooperate.

  To get that protection, a user locks bitcoin together with the mint in an
  onchain contract. The contract sets an upper limit on what the user can withdraw
  without the mint's cooperation, and the user still trusts the mint for any
  balance above that. It allows one such withdrawal, which must finish before
  the contract expires.

  To withdraw this way, the user publishes a claim onchain that identifies the
  notes and the amount requested. The contract pays that amount unless the mint
  responds in time with a lower one, for example because some notes were
  already spent. The user can accept the lower amount or dispute it. In a
  dispute, the mint must prove onchain that it does not owe more, or the
  contract pays the full claim plus a deposit from the mint. The user's wallet
  has to be online for each deadline.

  Licash builds on Gibson's Lichen (see [Newsletter #428][news428 lichen]) and
  checks the mint's proof using [BABE][babe del], without a soft fork. The
  software runs on the Mutinynet [signet][topic signet], and m0wer asked for
  feedback.

- **Quantum-resistant spending without a soft fork:** Benedikt Bünz
  [posted][pqsb del] to Delving Bitcoin a [paper][pqsb paper] and [code][pqsb
  repo] for _Practical Quantum Safe Bitcoin_ (PQSB), developed with Ben Fisch
  and the pseudonymous researcher gets. Hash-based signatures (see [Newsletter
  #386][news386 hash sigs]) are believed to stay secure if elliptic curve
  cryptography is broken, such as by a [quantum computer][topic quantum
  resistance]. However, a script cannot see the transaction it authorizes, so a
  thief could copy the secrets revealed in a pending spend into a different
  transaction.

  Earlier work such as Binohash (see [Newsletter #396][news396 binohash])
  showed how to tie such secrets to a specific transaction using Bitcoin's
  signature-checking opcode, `OP_CHECKSIG`, whose result depends on the
  transaction's contents. A PQSB script contains hashes of many secret numbers.
  To spend, the owner's software tries many versions of the transaction,
  changing details such as its locktime and sequence number but not who gets
  paid. This process, called _grinding_, stops when values calculated from one
  version land close to a few of the secret numbers, and only those few are
  published. By the authors' analysis, a thief who sees them would need to try
  far more versions to make them fit a different transaction.

  The authors estimate that grinding takes about 24 seconds on a laptop
  (compared to hours or more of GPU time for earlier schemes) using a version
  of PQSB that puts a script of nearly 10,000 bytes directly in an output.
  Nodes do not relay such nonstandard outputs by default, so its transactions
  must be sent directly to a miner. A second version uses a standard P2WSH
  output and relays normally, but is easier to forge while a spend is
  unconfirmed.

  Each address should receive only one payment, since every spend reveals some
  of its secrets. Spends also take up more than 1,000 vbytes. Bünz
  [described][pqsb stopgap] PQSB as "a stop gap not a long term solution".

- **Draft BIP for witness transaction inclusion proofs:** Jean Pablo
  [posted][witproof ml] to the Bitcoin-Dev mailing list a [draft BIP][witproof
  bip] for proving that a transaction, including its witness, is in a block.
  Ordinary merkle proofs check only the txid, which excludes [segwit][topic
  segwit] witness data such as signatures. A server could therefore give a
  light client an altered witness and the proof would still pass. The draft
  instead proves the witness transaction identifier (wtxid), which changes if
  the witness does. An Electrum developer requested such proofs for the
  wallet's LN support, and several projects have designed their own formats.

  Jean Pablo later [proposed][witproof del] keeping only one of the draft's two
  formats. In tests on mainnet blocks, it was about the same size as the other
  for one transaction and typically 30% smaller for ten.

FIXME:bitschmidty

## Changing consensus

_A monthly section summarizing proposals and discussion about changing
Bitcoin's consensus rules._

FIXME:bitschmidty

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

{% include snippets/recap-ad.md when="2027-01-05 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[jp frost ml]: https://groups.google.com/g/bitcoindev/c/oNNtHhP3X58
[jp frost delving]: https://delvingbitcoin.org/t/bip-draft-psbt-fields-for-bip-445-frost-signing/3720
[jp frost bip]: https://github.com/jeanpablojp/bips/blob/frost-psbt/bip-frost-psbt.mediawiki
[news435 frost]: /en/newsletters/2026/12/11/#bips-2070
[licash del]: https://delvingbitcoin.org/t/licash-ecash-with-a-unilateral-exit-to-bitcoin/3742
[licash paper]: https://github.com/lichenbtc-org/licash/blob/5c81a14307ae131188163e97e212a219792b5b9e/paper/licash.pdf
[licash repo]: https://github.com/lichenbtc-org/licash
[babe del]: https://delvingbitcoin.org/t/variable-payout-amounts-for-babe-as-applied-to-lichen/2963
[news428 lichen]: /en/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2
[pqsb del]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228
[pqsb paper]: https://github.com/EspressoSystems/PQSB/blob/main/Paper/introspection-pqsb.pdf
[pqsb repo]: https://github.com/EspressoSystems/PQSB
[pqsb stopgap]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228/3
[news386 hash sigs]: /en/newsletters/2026/01/02/#hash-based-signatures-for-bitcoin-s-post-quantum-future
[news396 binohash]: /en/newsletters/2026/03/13/#collision-resistant-hash-function-for-bitcoin-script
[witproof ml]: https://groups.google.com/g/bitcoindev/c/TRghxgpNc94
[witproof bip]: https://github.com/jeanpablojp/bips/blob/witness-inclusion-proofs/bip-witness-inclusion-proofs.md
[witproof del]: https://delvingbitcoin.org/t/witness-transaction-inclusion-proofs-keeping-one-format/3886
