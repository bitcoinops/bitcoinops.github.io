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
