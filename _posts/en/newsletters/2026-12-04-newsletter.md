---
title: 'Bitcoin Optech Newsletter #434'
permalink: /en/newsletters/2026/12/04/
name: 2026-12-04-newsletter
slug: 2026-12-04-newsletter
type: newsletter
layout: newsletter
lang: en
---
This week's newsletter relays a joint statement from nine developers
prioritizing post-quantum signatures for Bitcoin, describes a STARK proof of
the UTXO set, summarizes a census of outputs whose keys or scripts are already
onchain, and examines an attack that links addresses to nodes through wallet
rebroadcast. Also included are our regular sections summarizing proposals and
discussion about changing Bitcoin's consensus rules, announcing new releases
and release candidates, and describing notable changes to popular Bitcoin
infrastructure software.

## News

- **STARK proof of the UTXO set at block 972,500:** l-henri [posted][lh stark]
  to Delving Bitcoin about a 1.6 MB STARK proof of the UTXO set after block
  972,500 that a browser verifies in about half a second. A STARK is a
  succinct proof that a computation was performed correctly. According to
  l-henri, this one shows that a header chain from the genesis block has the
  stated chainwork and follows Bitcoin Core's header rules, except the rule
  against timestamps too far in the future, and that replaying blocks 935,001
  through 972,500 on top of the [assumeUTXO][topic assumeutxo] snapshot whose
  hash Bitcoin Core hardcodes for height 935,000 yields a UTXO set whose
  `hash_serialized` matches the one Bitcoin Core computes. Because the replay
  starts from that snapshot, the result relies on the same trust as loading
  it and is not a proof from genesis. ZeroSync previously demonstrated a STARK
  proof of the header chain (see [Newsletter #269][news269 zerosync]).

  As with Bitcoin Core's `assumevalid` setting, the proof does not check
  scripts or signatures. l-henri later [added][lh stark fix] that, unlike
  `assumevalid`, it also does not enforce [BIP68][] relative timelocks or
  count P2SH and witness signature operations toward the block limit.
  Machine-checked Lean 4 proofs show that its constraints enforce a Lean
  specification of the rules, but that specification was differentially
  fuzzed against Bitcoin Core's code rather than proven equivalent to it. The
  proof also assumes the soundness of the underlying proof system, including
  when it is used recursively (see [Newsletter #425][news425 snark]), and the
  work has had no external review.

  l-henri plans to try a patch that lets Bitcoin Core load a snapshot attested
  by such a proof and skip background validation, but expects that to be
  controversial and asked for opinions first. Anthony Towns [argued][towns
  stark] that proofs of UTXO set updates would stay useful longer than proofs
  of full block validation, since soft forks generally change only the latter.
  Towns also [asked][towns stark hash] whether Bitcoin Core should output a
  merklized hash of the UTXO set, which l-henri [replied][lh stark hash] would
  allow per-coin inclusion and exclusion proofs and checking a snapshot in
  chunks.

- **Census of exposed outputs:** duncan0k [posted][exposed del] to Delving
  Bitcoin a census of the UTXO set at block 975,019 that counts the value held
  in outputs whose public key or script has already been published onchain. This
  census follows the author's proposal for a draft BIP362 ([BIPs #2294][]) that
  defines a classification for exposed outputs in four levels:
  `EXPOSED_AT_REST`, which identifies long exposure as described in [BIP360][],
  `EXPOSED_ON_SPEND`, which identifies short exposure as described in the same
  BIP, `NOT_EXPOSED`, which identifies outputs that require a valid post-quantum
  signature on every spending path, and `UNDETERMINED`, which identifies those
  outputs for which the script semantics could not be inferred.

  The census took into consideration all the UTXOs up to block height 975,019.
  According to the research, 35.6% of the value of the UTXO set sits in outputs
  whose public key or script is already public, for a total of 7,164,754.12 BTC.
  Of these, 1,937,232.46 BTC sits in P2TR, P2PK, and bare multisig outputs,
  whose plain public keys are in the outputs, while the rest is in P2PKH,
  P2WPKH, P2SH and P2WSH outputs, which count because their keys or scripts were
  published onchain. These numbers were found by taking the various hashes in
  the UTXO set and comparing them with every script or key published onchain, up
  to the specified block height. For more information about the methods adopted,
  readers can refer to the [repository][exposed repo].

  duncan0k pointed out that the census's count differs from the
  `EXPOSED_AT_REST` classification expressed in BIP362. He also stated that the
  count of uncounted outputs does not match the draft's `EXPOSED_ON_SPEND`
  classifications, since some uncounted outputs are classified as
  `UNDETERMINED`.

- **Linking addresses to nodes through wallet rebroadcast:** Abubakar Sadiq
  Ismail [posted][ismail rebroadcast] to Delving Bitcoin about an attack,
  brainstormed with Pol Espinasa, that uses Bitcoin Core's wallet rebroadcast
  to link an address to the IP address of the node whose wallet tracks it. A
  node does not normally announce a transaction already in its mempool to a
  newly connected peer, but Bitcoin Core's wallet re-announces unconfirmed
  transactions it sent or received every 12 to 36 hours. An attacker pays a
  small amount to a target address at a feerate unlikely to confirm quickly,
  so the wallet tracking that address later rebroadcasts the payment. The
  attacker then connects a new peer to each candidate node and sees which one
  announces it. The leak has been known since 2014 (see [Bitcoin Core #3828][]
  and [Newsletter #64][news64 rebroadcast]). Ismail's regtest simulation
  identified the correct node in 30 of 30 attempts, and he estimated the cost
  at about 300 to 570 sat per transaction.

  Ismail noted that the attack works against any Bitcoin Core wallet,
  including watch-only wallets and those used by software such as Sparrow,
  Specter Desktop, Liana, JoinMarket, and Eclair. He also noted that the
  rebroadcast does not use [private broadcast][topic transaction origin
  privacy], even for a transaction first sent that way, and that a node with
  both [Tor][topic anonymity networks] and clearnet peers reveals its clearnet
  IP address.

  Setting `-walletbroadcast=0` stops the rebroadcast but also disables the
  wallet's initial broadcast of its own transactions. Three open PRs propose
  narrower changes. They are not mutually exclusive, but developers disagree
  about whether the wallet should stop rebroadcasting transactions it
  receives. [Bitcoin Core #36482][] by Ava Chow only rebroadcasts a
  transaction that was not already in the node's mempool. Martin Zumsande
  [replied][zumsande rebroadcast] that an attacker could still use
  [replacements][topic rbf] to remove the planted transaction from mempools
  while leaving it valid for the wallet to rebroadcast. Zumsande suggested
  adding his [Bitcoin Core #36398][], which stops the wallet from
  rebroadcasting transactions that do not spend its own inputs or re-adding
  them to the node's mempool, and Chow's [Bitcoin Core #36481][], which adds a
  `rebroadcastwallettx` RPC and GUI action so that receivers can rebroadcast
  manually. Chow had earlier [objected][chow rebroadcast] to Zumsande's PR,
  arguing that rebroadcasting received transactions helps them confirm and
  that [CPFP][topic cpfp] fee bumping requires the parent to be in the node's
  mempool. Chow suggested instead having nodes also rebroadcast transactions
  unrelated to their wallets (see [Newsletter #148][news148 rebroadcast]).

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

{% include snippets/recap-ad.md when="2026-12-08 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481" %}
[lh stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070
[news269 zerosync]: /en/newsletters/2023/09/20/#stark-header-chain-verifier-demo
[lh stark fix]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/4
[news425 snark]: /en/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
[towns stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/3
[towns stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/5
[lh stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/6
[exposed del]: https://delvingbitcoin.org/t/how-much-btc-sits-behind-keys-or-scripts-already-on-chain-block-975-019/3088
[exposed repo]: https://github.com/duncan0k/btc-exposure-index
[ismail rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123
[news64 rebroadcast]: /en/newsletters/2019/09/18/#bitcoin-core-rebroadcasting-logic
[zumsande rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123/2
[chow rebroadcast]: https://github.com/bitcoin/bitcoin/pull/36398#issuecomment-5936779475
[news148 rebroadcast]: /en/newsletters/2021/05/12/#bitcoin-core-pr-review-club
