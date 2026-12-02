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

- **Continued discussion of BIP54:** Following last month's [summary][news430
  bip54] of the [consensus cleanup][topic consensus cleanup] soft fork
  ([BIP54][]), LearnBitcoin.com [posted][lb delving grace] mainnet measurements
  of the [time warp][topic time warp] block timestamp seams that BIP54 would
  bound. Across all difficulty adjustments through block 973,728, the first
  block of a period was earlier than the previous period's last block only ten
  times. The worst was 1,127 seconds, at block 203,616 in October 2012. Since
  2015 the worst is 43 seconds, at block 812,448. Nothing approaches the
  7,200-second allowance. The seam list is published as a [CSV file][time warp
  seams]. Antoine Poinsot [reproduced][ap delving grace] the worst-case figure
  with a mainnet header sync patched to enforce BIP54's time warp rule on every
  block. Block 203,616 passed.

  Antoine Riard [noted][ar delving libbitcoin] that libbitcoin-system now
  implements the full list of BIP54 changes
  ([libbitcoin-system #2149][libbitcoin bip54], merged November 3). He still
  plans to review it against Bitcoin Core. Riard [pondered][ar delving mtp]
  whether the retarget-block rule, a maximum of 7,200 seconds earlier than the
  previous block, lets whoever sets that previous timestamp invalidate some
  miners' next blocks. He wrote that the pinning he described would need a
  majority of hashrate, that it could be combined with selfish mining, and that
  he does not think it changes the case for BIP54. LearnBitcoin.com [replied][lb
  delving mtp] that the rule is measured from the previous block's timestamp,
  not from the median time past, and that a node already rejects a block more
  than two hours ahead, the same margin. An honestly stamped next block still
  passes the rule for any previous block that node has accepted, as long as the
  two clocks agree. Bitcoin Core's block template is also already stricter: a
  retarget block's minimum time is the previous block's time minus 600 seconds,
  the [BIP94][] value.

- **Tapleaf 0xc2 and the Great Script Restoration:** Julian Moik and Rusty
  Russell [posted][ju ml gsr] to the Bitcoin-Dev mailing list an overview of
  five documents specifying a second [taproot][topic taproot] leaf version, leaf
  0xc2. The proposal does not modify legacy, segwit v0 or tapleaf 0xc0 scripts.
  This is the updated five-document version of the [BIP440][] and [BIP441][]
  work covered in [Newsletter #399][news399 gsr]. BIP440 generalizes the
  [BIP342][] signature-operation budget to every operation: a transaction-wide
  budget funded by weight. In the latest draft, weight from inputs that already
  have their own signature limits no longer funds the varops budget, and every
  executed opcode and data push pays a fixed charge. [Reusable macros][gsr
  macros] let a script declare a repeated instruction sequence once. Each
  reference is replaced before execution, so the script runs as if those
  instructions had been written inline. The fixed charge per operation, against
  that transaction-wide budget, is what keeps a macro-compressed script safe: it
  still pays for every operation it contains, and its validation cost stays
  within the worst case that existing scripts, including leaf 0xc0, already
  allow.

  BIP441 restores the fifteen opcodes disabled in Bitcoin 0.3.1, makes numbers
  arbitrary-length unsigned integers, and raises stack limits. `OP_TX` pushes
  selected fields from the spending transaction, the spent outputs, and the
  taproot context. The extended primitives add no new cryptography.
  `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]) and `OP_TWEAKADD`
  keep the names, values, and semantics of [BIP348][] and [BIP449][], and
  `OP_BYTEREV` reverses a stack element's bytes. They wrote that the set can
  express general [covenants][topic covenants], including recursive ones, and
  script checks of hash-based signatures as a post-quantum fallback, though
  keypath spends would still have to be disabled for that use. They proposed
  activating all five documents together as one soft fork. The updated script
  restoration proposal remains compatible with [`OP_CHECKTEMPLATEVERIFY`][topic
  op_checktemplateverify], [CSFS][topic op_checksigfromstack], or
  `OP_TEMPLATEHASH` ([BIP446][]) activating in leaf 0xc0. The specs are on the
  [gsr-full branch][gsr specs], and a fork implementing them is
  [bitcoin-gsr][gsr fork].

  They listed miner extractable value (MEV) among the open risks. If a
  shared contract's outcome depends on transaction order, as with an onchain
  exchange or auction, miners might profit by choosing that order, which
  would favor large and sophisticated miners. They also asked whether an
  opcode should let validation check the amounts several inputs claim, as
  [BIP443][] and [BIP345][] propose. An earlier iteration proposed
  `OP_MULTI`, which would make the next opcode take a variable number of
  stack items. A script could add up input amounts without a loop, and
  without an `OP_VAULT`-style deferred check. This overview
  leaves that opcode as an open question.

- **LN-Symmetry channel on signet:** AaronZhang [posted][az delving eltoo] to
  Delving Bitcoin a third run of the same toy Alice/Bob/Carol
  [LN-Symmetry][topic eltoo] channel, now that Bitcoin Inquisition 29.4 enables
  `OP_TEMPLATEHASH`. He used the scripts from Greg Sanders's [BOLT draft][eltoo
  bolt] (see [Newsletter #390][news390 eltoo]) on [signet][topic signet]:
  `OP_TEMPLATEHASH` ([BIP446][]), `OP_CHECKSIGFROMSTACK` ([CSFS][topic
  op_checksigfromstack]), and `OP_INTERNALKEY` ([BIP349][]). The update leaf is
  10 bytes, and the update witness stays a constant 143 bytes. He published an
  old state on purpose, and a newer update replaced it, skipping the state in
  between. Because `OP_TEMPLATEHASH` puts the transaction's template hash on the
  stack, CSFS can check a signature over it without the witness providing the
  hash. He noted that this is just a toy channel: one key and no HTLCs.

- **Quantum landmines and vulnerable-coin auctions:** Cory Fields [posted][cf ml
  landmines] to the Bitcoin-Dev mailing list about his thought experiments for
  [post-quantum][topic quantum resistance] rules on legacy outputs, leaving the
  soft-fork mechanics for a later writeup. After Q-day, a legacy spend would
  have to bring matching quantum-safe collateral. Before Q-day, the owner hides
  a proof of knowledge of the legacy key inside an otherwise ordinary
  quantum-safe output holding a trivial amount. An attacker who spends the
  legacy output must add their own collateral and, lacking that proof, wait out
  a timeout (his example was 30 days). If the owner reveals the proof during the
  timeout, the owner takes both the legacy coins and the attacker's collateral.
  He noted that this rewards planting bait and makes the count of vulnerable
  coins unobservable. He also sketched auctions for legacy coins that an
  attacker spends after that timeout, including a dollar auction he attributed
  to Neha Narula, and left the choice of design open.

  Conduition [replied][cd ml landmines] that someone who can plant a landmine
  could have moved the coins, so bait is the wrong incentive. Phlebas
  [answered][ph ml landmines] that an auction without the owner's consent has
  confiscated the coins. Phlebas wrote that Fields's approach is preferable to
  [Hourglass][news395 hourglass] but adds needless complexity and can force
  owners of legacy coins to reveal themselves.

- **Post-quantum recovery framework:** Tadge Dryja [posted][td delving recovery]
  to Delving Bitcoin a framework for consensus changes that add spending
  conditions to existing outputs if elliptic-curve security breaks. He was most
  interested in unprepared schemes, where the user has done nothing before Q-day
  and recovery does not depend on which post-quantum output type is chosen. An
  accidental secret, such as a key or script hidden in a hashed output, a
  [BIP32][] xpub, or a taproot internal key, is data that could be made public
  without losing control of the coins while elliptic-curve security holds, but
  that often has not been. An essential secret, such as a seed, confers control
  on its own. Requiring a BIP32 derivation for P2PK outputs from 2009-2011 would
  make those outputs unspendable, because BIP32 dates from 2012. He described a
  dilemma. Requiring essential secrets destroys some coins, and accepting
  accidental secrets lets some coins be stolen. Accepting either kind (a logical
  OR) is open to theft and equivalent to accidental-only, and requiring both (a
  logical AND) is open to destruction and equivalent to essential-only. One
  mitigation he described is eras: essential-secret proofs from Q-day until two
  years later, then accidental secrets. Under accidental secrets, a 2-of-3 P2WSH
  becomes a 1-of-3 if every signer has a cryptographically relevant quantum
  computer.

  duncan0k [replied][d0k delving recovery] with a cut of his block 975,019
  census (see the item above). Setting P2TR aside from that census's 35.6%
  headline, he counted 6,942,209 BTC, 34.5% of the 20,109,207 BTC unspent,
  in 47,351,492 outputs whose key or script is already onchain. He counted
  P2TR separately: the output key is onchain, while the internal key or
  script tree is not until a scriptpath spend.

- **SHRINCS security analysis:** Mikhail Kudinov [posted][mk ml shrincs] to the
  Bitcoin-Dev mailing list, on the thread that carried the SHRINCS draft (see
  [Newsletter #421][news421 shrincs]), a first [security analysis][shrincs
  analysis] of that scheme. The main paper argues that someone who can forge a
  signature can also break the hash function the scheme is built from (SHA256 in
  this case). A stateful signature and a stateless fallback share one public key
  and that same hash, so the two halves cannot be checked on their own and then
  added up. Because the signer chooses the shape of the stateful tree, the
  argument has to cover every tree shape. For the proposed parameters he puts
  the proven security at 121.4 to 122.7 bits against a classical computer. He
  wrote that a tighter bound on one step shared by both halves adds 34 bits to
  the classical figure for the stateless path, compared with generic bounds.
  Against a quantum computer the proof stops giving a guarantee at about 2^58.0
  to 2^59.2 hash calculations. Those figures rest on three unproven assumptions,
  and he wrote that the drafts have not had enough outside review. Kev is
  writing a machine-checked version of the proof, [Security-Analysis #1][shrincs
  lean].

- **Post-quantum signatures on the stack:** Conduition [posted][c delving stack]
  to Delving Bitcoin about the 520-byte stack element limit and post-quantum
  signatures. No scheme available today, other than isogenies, fits in 520
  bytes. A [draft BIP][shrincs stack bip], which he said is being rewritten,
  would add a [tapscript][topic tapscript] version that redefines the `CHECKSIG`
  opcodes and raises the limit to 6 kB. The worry is denial of service: a script
  can duplicate and hash a large element, which increases validation cost beyond
  anything possible under the 520-byte limit. He described the available
  options: split signatures into chunks under the current limit, make some
  opcodes reject oversized elements, optimize the interpreter (e.g. [Bitcoin
  Core #36721][]), use the [BIP440][] varops budget, or keep signatures on a
  separate stack. Anthony Towns [replied][aj delving stack] that chunking is an
  unnecessary workaround, because tapscript's limits can be raised, and that he
  prefers varops when scripts should handle non-trivial data. Julian Moik
  [wrote][ju delving stack] that if the full restoration is too large, a
  post-quantum leaf could depend only on BIP440: introduce leaf 0xc2, raise the
  stack limits, and leave the restored opcodes for later. Pieter Wuille
  [distinguished][pw delving stack] a short-term phase, which should change
  consensus, wallets, and workflow as little as possible, from a later
  migration. For that initial phase he called chunking silly and opcode
  blacklisting enough, because realistic policies do not need to duplicate,
  hash, or equality-check signatures.

- **NAEST for watch-only wallets and stealth addresses:** nazirk [posted][nz
  delving naest] to Delving Bitcoin an introduction to NAEST, a way of running
  the FAEST signature's AES step more than once. He offered it as a replacement
  for the stateless signature in [SHRINCS][news421 shrincs], which would also
  mean changing how that scheme formats its public key. He did not define an
  encoding for Bitcoin scripts using the new key. In the [FAEST v3 spec][faest
  spec] he cited, the signer proves knowledge of an AES key. The scheme is
  stateless: one key can sign repeatedly without tracking a counter. For a
  watch-only wallet the scheme runs AES twice and shares the middle result as a
  viewing key. Another device can then recognize incoming payments, while
  spending still needs the underlying secret. He estimated that signature at
  about 7,210 bytes, about 39% larger than the 5,170-byte FAEST signature he
  compared it with. Anyone who learns the viewing key can recognize the wallet's
  addresses. He compared the one-level setup with [BIP32][], noting that it has
  less capability: one viewing key sees every address under its root, and it
  does not create subtrees that can view or spend on their own. A further
  nesting level, loosely described, would let a branch have its own children. A
  stealth version uses a fresh key for each payment, somewhat like [BIP352][]
  silent payments, except that the spender includes data in each payment for the
  receiver to know which key was used. The stealth variant signatures would be
  about 8,570 bytes. That data is a ciphertext whose size depends on the key
  encapsulation mechanism chosen, and it accompanies each new output instead of
  being part of the signature.

  Conduition [replied][c delving naest] that giving someone the viewing key lets
  them sign as if they held a normal FAEST key. He wrote that this is safe if
  the public key encoding records how many times the AES step was repeated.
  Jonas Nick [replied][jn delving naest] that NAEST should be its own proposal.
  SHRINCS's stateless signature is 5,777 bytes and already has draft proofs. By
  his count the NAEST signatures are 25% and 48% larger, and each stealth
  payment adds a ciphertext (1,088 bytes with ML-KEM-768) so the receiver can
  recover that output's key. He also wrote that neither feature works alongside
  SHRINCS's small stateful signature, so users would give up its 548-byte
  signatures. He compared NAEST to a longer-term design he called SHRINCS+, at
  about 3.3 kB and about 1.3 times the signing and verification cost of the
  SHRINCS stateless signature. nazirk [agreed][nz delving naest reply] that
  NAEST's watch-only and stealth features do not carry over to SHRINCS's
  stateful signature, and wrote that a mature NAEST would warrant its own
  proposal.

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
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481,36721" %}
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
[news430 bip54]: /en/newsletters/2026/11/06/#continued-discussion-of-bip54
[lb delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/95
[time warp seams]: https://www.learnbitcoin.com/downloads/time-warp-seams.csv
[ap delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/96
[ar delving libbitcoin]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/97
[libbitcoin bip54]: https://github.com/libbitcoin/libbitcoin-system/pull/2149
[ar delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101
[lb delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101/2
[ju ml gsr]: https://groups.google.com/g/bitcoindev/c/wTUXHpzpV60
[news399 gsr]: /en/newsletters/2026/04/03/#varops-budget-and-tapscript-leaf-0xc2-aka-script-restoration-are-bips-440-and-441
[gsr specs]: https://github.com/jmoik/bips/tree/gsr-full
[gsr macros]: https://github.com/jmoik/bips/blob/gsr-full/bip-unknown-reusable-macros.md
[gsr fork]: https://github.com/bitcoin-gsr/bitcoin/tree/gsr
[az delving eltoo]: https://delvingbitcoin.org/t/eltoo-state-chain-on-signet-third-time-templatehash-csfs-internalkey/3012
[eltoo bolt]: https://github.com/instagibbs/bolts/tree/2026-01-eltoo_th
[news390 eltoo]: /en/newsletters/2026/01/30/#ln-symmetry-update
[cf ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A
[cd ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/7z91TjbGAAAJ
[ph ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/Os3tLx8IBQAJ
[news395 hourglass]: /en/newsletters/2026/03/06/#hourglass-v2-update
[td delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099
[d0k delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099/2
[mk ml shrincs]: https://groups.google.com/g/bitcoindev/c/HbVboXIFiG8
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[shrincs analysis]: https://github.com/SHRINCS/Security-Analysis
[shrincs lean]: https://github.com/SHRINCS/Security-Analysis/pull/1
[c delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128
[shrincs stack bip]: https://github.com/SHRINCS/shrincs-bip/pull/76
[aj delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/2
[ju delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/4
[pw delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/7
[nz delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139
[faest spec]: https://faest.info/faest-spec-v3.0.pdf
[c delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/2
[jn delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/4
[nz delving naest reply]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/5
