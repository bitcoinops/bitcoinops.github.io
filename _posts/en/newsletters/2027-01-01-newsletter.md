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

- **Optech workshop on wallet support for a cryptography upgrade:** Bitcoin
  Optech will hold an in-person [workshop][qr workshop] at [Bitcoin Park][] in
  Nashville on January 26-27, 2027. It is for engineers working on wallets,
  hardware signing devices, custody systems, and the libraries wallets build
  on. It will discuss a proposed pay-to-merkle-root (P2MR) output type with
  support for secp521r1 (a larger elliptic curve) and SHRINCS (hash-based)
  signatures, and follows recent discussion of several proposals for a
  cryptography upgrade (see
  [below](#finding-consensus-on-a-cryptography-upgrade)).
  Possible topics include recommending a default script tree, key
  derivation and backups, signing on constrained devices, changes to
  [PSBTs][topic psbt] and [descriptors][topic descriptors], multisig, and
  migrating users' coins. Due to capacity, only a few engineers from each
  company or project can attend, and materials will be made public afterwards for those
  who cannot. Engineers who would like to attend should fill out the
  [signup form][qr workshop form].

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

## Changing consensus

_A monthly section summarizing proposals and discussion about changing
Bitcoin's consensus rules._

_Note: authors and reviewers of this section may have worked on some of the
proposals it describes._

- **Finding consensus on a cryptography upgrade:** Several proposals would
  prepare Bitcoin for a possible break of secp256k1 (see *Urgency of moving off
  secp256k1* below) by adding a new segwit
  version 2 output type and new signature schemes. Two of
  them, Waystone and Hashstone, both use pay-to-merkle-root (P2MR) outputs, add
  signatures from P-521 (a larger elliptic curve) and SHRINCS (a hash-based
  scheme), and allow secp256k1-only keys. However, they define
  leaf version `0xc2` with different rules for how keys are typed and combined
  and how large stack elements are limited.

  - **Waystone draft BIPs:** The developers behind Waystone [posted][waystone
    updates] first drafts of BIPs for [Waystone][waystone draft],
    [Wayscript][wayscript draft], and [schnorr signatures on secp521r1][p521
    draft] (P-521). Because of disagreement over whether to avoid secp256k1
    entirely, the proposal now allows keys that use secp256k1 alone, which its
    earlier version left out. It still strongly recommends that every spending path
    require a P-521 or SHRINCS signature. The Waystone draft proposes to replace
    [BIP360][], keeping its P2MR output construction. Wayscript defines rules
    for leaf version `0xc2`, used only in the new output type, and includes
    signature validation for [BIP363][bip363] SHRINCS and the P-521 draft
    described below. As these are early drafts, the P-521 specification
    may change in incompatible ways, and test vectors, reference
    implementations, and deployment details for Waystone and Wayscript are still
    to follow.

    - *P2MR output:* Waystone uses [segwit][topic segwit] version 2 outputs
      that commit to the merkle root of a script tree, with no
      [keypath][topic taproot], so someone who breaks secp256k1 cannot bypass
      the scripts. [Tapscript][topic tapscript] (leaf version `0xc0`) is not
      included because Wayscript's functionality is a superset of it. Existing
      tapscripts cannot safely be reused unchanged: a `0xc0` leaf can be spent
      without running its script, and Wayscript keys need the key type byte
      described below.

    - *Key types:* In Wayscript, each public key starts with a key type byte that says
      which of secp256k1, P-521, and SHRINCS it uses, alone or in any
      combination, similar to that proposed in [CHECKSIGMUX][checksigmux].
      Undefined values are left for future soft forks to add signing schemes.

    - *Hybrid keys:* A hybrid key combines two or three component keys,
      requires a valid signature for each, and still counts as one key in
      threshold scripts. Hybrid keys are intended for a single signer.

    - *Large stack elements:* Initial stack elements can be up to 6,000 bytes to
      fit SHRINCS and hybrid signatures, but only `OP_SIZE` and signature checks
      can read elements over 520 bytes.

    - *Earlier proposal:* About two weeks before the draft BIPs, Pieter Wuille
      [posted][waystone post] the original Waystone proposal, a revised version
      of the design summarized in [Newsletter #435][news435 design], for the
      group behind that design. It dropped that design's mandatory
      tripwire, which would have disabled elliptic-curve-only spending paths
      once anyone signed for a nothing-up-my-sleeve (NUMS) public key (one whose
      private key nobody is known to have), after pushback, with
      the group [noting][waystone tripwire] that a migration needs consensus and
      adoption. It also
      provided no key type that used secp256k1 alone. Antoine Poinsot, one of
      the authors, [wrote][poinsot sham] that allowing one risked a "sham
      migration", where users move to the new output type but keep a
      secp256k1-only path because it is easiest. Anthony Towns
      [suggested][towns wallets] pursuing the same goal through wallet
      standards, such as [descriptors][topic descriptors] for hybrid signature
      checks but not secp256k1 alone. Poinsot also [wrote][poinsot p521] that
      the strongest criticism of the proposal was that most of the economy would
      likely choose standalone P-521 keys, making P-521 a systemic risk as
      secp256k1 is today.

  - **Hashstone draft BIP:** James O'Beirne and others had earlier proposed
    [Hashcover][hashcover del] to add P2MR and SHRINCS, and, two days after the
    original Waystone proposal, [posted][hashstone del] Hashstone, adding P-521
    after requests for a larger elliptic curve. O'Beirne
    [described][hashstone philosophy] Hashstone as the minimal change responsive
    to a possible failure of secp256k1, arguing that weakened secp256k1 could
    still be useful, that P2MR was useful on its own, and that using SHRINCS or
    a larger curve should not force unrelated rules on the user.

    Brandon Black, Eric Voskuil, and O'Beirne then posted a [draft][bip c2]
    which unified Hashstone with libbitcoin's Post-AI Newly Integrated Crypto
    ([PANIC][panic news]) by adding a new leaf version (`0xc2`) available in
    both P2TR and P2MR. In that draft, secp256k1, P-521, and
    SHRINCS signatures share a single set of signature checking opcodes, leaf
    `0xc0` remains available unmodified in P2MR, key length determines key type,
    and a script can require any combination of keys without explicit hybrid key
    types, which O'Beirne [called][hashstone hybrid] "needlessly complicated and
    constrained" in the original Waystone proposal. The draft comes with test
    vectors and a Bitcoin Core implementation.

    Much of the discussion comparing the two came before Waystone allowed
    secp256k1-only keys. 7d5x9 [framed][fog waystone] the split between the
    proposals, writing that if a sudden large loss of secp256k1 security is
    plausible enough to plan for, omitting a secp256k1-only path is logical;
    Hashstone's premise, as 7d5x9 [described][fog hashstone] it, was that no
    weakness is known, so new signature schemes should be added while the scheme
    already trusted in Bitcoin stays available even in new outputs. Tim Ruffing,
    an author of the P-521 draft, [replied][fog reply] in favor of Waystone, writing that relying on small
    amounts being uneconomical to attack pushes complexity onto users instead of
    letting cryptography handle it.

    - *Standalone secp256k1 and spend-time choice:* O'Beirne
      [wrote][hashstone k1] that keeping standalone secp256k1 in the new output
      type let existing layer-two protocols and wallets move to it while adding
      fallback leaves. O'Beirne's economical mode was a secp256k1-only leaf plus
      another leaf using P-521, SHRINCS, or both. As long as the address is not
      reused and its public keys are not otherwise revealed, ordinary spends can
      use a compact secp256k1 signature, with the other leaf available if
      secp256k1 breaks. The Waystone draft now allows this too, but recommends
      against it. Greg Maxwell [wrote][gm risk] that a
      risk a user understands and chooses is not a systemic one, and that
      restricting the protocol is the wrong way to solve an education problem. Maxwell also [wrote][gm spend] that wallets not dependent on sharing
      an extended public key could hold several schemes and choose one when
      spending based on the risk and feerate at the time. Matt Corallo,
      an author of the Waystone drafts, [argued][mc keys] that users could upgrade and be told they were safe
      without the precautions needed to keep their public keys private.

    - *Wallet defaults:* Hugo Nguyen, founder of Nunchuk,
      [described][hugo hs] an early mockup with three safety levels. The
      recommended default required secp256k1 and P-521 on everyday spends, about
      30% more costly than a secp256k1-only everyday spend, with a SHRINCS
      fallback. A lower-fee level used only secp256k1 for everyday spends, also
      with a SHRINCS fallback, and a higher-fee level put all three signatures on every spend, at about ten
      times the cost. The first two depended on avoiding address reuse and on
      keeping the wallet configuration private. Nguyen noted that P-521 is still
      an elliptic curve, so a classical break of elliptic curves, or a practical
      quantum computer, breaks both secp256k1 and P-521.

    - *Hidden public keys:* Jordi [listed][jordi del] the ways wallet public
      keys that are hashed onchain still become known: watch-only extended keys,
      hardware signing device coordinators, custody and accounting exports,
      [coinjoin][topic coinjoin], Lightning, and swaps. Protocols that aggregate
      keys, agree on shared keys, or verify signatures in advance need a
      redesign to keep public keys secret. Shinobi [wrote][shinobi del] that
      wallets need a way to learn balances without public keys in either
      proposal, and posted an LLM-generated draft, based on an earlier version
      of Hashstone, for watch-only address export
      and address-indexed [PSBT][topic psbt] signing. The Waystone draft points
      to similar exposure of public keys when it strongly recommends against
      relying on public key hiding as a primary security mechanism.

    - *Stack element limits:* The [Hashstone draft][bip c2 assume] lets most
      opcodes use stack elements of up to 6,000 bytes, and relies on
      implementations to keep that cheap. On hardware without SHA256
      acceleration, a block could take about 22 seconds to validate without
      those optimizations, compared with [0.31 seconds][bip c2 ref] with them. Towns
      [preferred][towns stack] limiting which opcodes can use large elements, as
      Wayscript does. Voskuil [replied][ev gh] that reviewing an implementation
      to prevent the slowdown is easier than maintaining consensus rules across
      many opcodes.

  - **Opt-in tripwires:** Instead of a mandatory tripwire, several proposals
    would let users choose one. In [Hashcover and beyond][bb beyond], Brandon
    Black proposed three separate soft forks; the third added a tripwire that
    individual keys could opt in to. Spending a NUMS leaf for a key type tripped
    that type, after which opted-in keys of that type
    would never verify. Miguel Medeiros [posted][freestone del] Freestone,
    which adds an optional tripwire to Hashstone, and shafemtol's
    [Stonehedge][stonehedge del] added standalone secp256k1 to the original
    Waystone proposal with a tripwire that could be overridden at spend time.

    Jeremy Rubin [proposed][utxo del] `OP_UTXOEXISTS`, which would let a script
    check that a particular output is still unspent. Using it, someone could
    create an output, called a _canary_, that can only be spent by breaking a
    particular signature scheme. Users who opted in would add a check for the
    canary to their corresponding spending path, which would stop working once
    the canary was spent. Towns's [SCRAM][scram del] works similarly but lists
    the outputs in the transaction itself, making dependencies visible without
    executing scripts. With either approach, a valid transaction [could later
    become invalid][utxo reply], though Rubin [argued][utxo rubin] that, if the
    dependencies are made explicit, this would be no worse than a reorg.

  - **RegScript language:** Jeremy Rubin [posted][reg del] an alpha of
    RegScript, a register-based language with a fixed working memory, as a new P2MR leaf version, and posted
    the same design to the [mailing list][reg ml]. Rubin referred to [Great Script Restoration][news434 gsr]
    and [Simplicity][topic simplicity] as inspirations, and
    is seeking feedback and review.

  - **Golditree soft fork:** Maxim Orlovsky [posted][gold del] a set
    of draft BIPs, called [Golditree][gold site], for an alternative segwit
    version 2 output type. Like P2MR, its outputs commit only to a script tree.
    Instead of P-521, it adds schnorr signatures on Decaf448, which is built on
    a different large elliptic curve. Hash-based signatures are left
    to a later soft fork, on the assumption that quantum computers able to break
    elliptic curves will not arrive in the near term.

- **P-521 signatures:** Olaoluwa Osuntokun [posted][p521 del] to Delving
  Bitcoin an experimental library, libp521, for schnorr signatures,
  [BIP32][topic bip32]-style derivation, and [MuSig2][topic musig] on the NIST
  curve secp521r1 (P-521).
  Tim Ruffing, Pieter Wuille, and Osuntokun have now
  posted a [draft BIP][p521 draft] for P-521 schnorr signatures alongside the Waystone
  drafts. It specifies 66-byte public keys and 131-byte signatures, rather than
  the 132-byte format used by libp521 and the Hashstone draft. Unlike
  [BIP340][], it does not use [x-only][topic x-only public keys] encodings:
  public keys and the nonce point include a parity bit to
  identify the full point.

  The signing challenge is the 256-bit output of SHA256, much shorter than the
  521-bit scalars. One of the two scalar multiplications in verification
  can therefore use a 256-bit number, and the scheme specifies batch verification, both of which
  improve performance. The BIP targets 128 bits
  of classical security like BIP340; the larger curve provides a margin
  against advances in elliptic-curve cryptanalysis rather than a higher
  security level. It includes test vectors, a Python reference implementation,
  and formal specifications that
  have not been manually reviewed.

  Osuntokun's post noted that because [BIP32][]'s 64-byte HMAC output is too small to hold a 66-byte scalar, BIP32-style derivation has
  to change. The draft says
  multiparty protocols such as MuSig2 and FROST can be adapted, but notes that
  their security proofs may assume a challenge hash that maps to the entire
  scalar group and need to be revisited; no concrete attack exploiting the
  difference is known.

  On the Bitcoin-Dev mailing list Osuntokun [argued][p521 ml] for moving to a larger
  elliptic curve alongside a [post-quantum][topic quantum resistance] signature, so MuSig2, [threshold
  signing][topic threshold signature], and [adaptor signatures][topic adaptor signatures] could continue to be used.

  In Wayscript, a P-521 check costs 131 units of the per-input signature operation budget
  (compared with 50 for secp256k1), matching its signature size in bytes.
  Without batch verification, signature checking in a block full of P-521 checks
  takes longer than in today's worst case. The Wayscript draft accepts the increase so
  that each P-521 signature pays for its own check, and notes that batch
  verification can bring worst-case signature checking back to today's level without a
  consensus change.

- **SHRINCS signatures and wallets:** Discussion of SHRINCS, the hash-based
  scheme in [BIP363][bip363] (see [Newsletter #421][news421 shrincs] and the
  security analysis in [Newsletter #434][news434 shrincs]), continued on the
  size of its signatures and on whether a stateful path belongs in consensus.
  A stateful signature can be as small as 548 bytes when the signer can
  reliably store and update a counter. Stateless signatures under the same
  public key are 5,777 bytes and need no counter. The stateful path can allow forgeries when any
  one-time key signs two different messages.

  Dustin Ray, of Anchorage, [argued][stateful ml] that relying on a counter is
  a poor fit for Bitcoin signers. Signers routinely copy and restore state:
  a second machine, a cloud restore, a cloned virtual machine, the
  same seed on two devices, or a crash between signing and saving the counter.
  The stateless fallback
  only solves this when the wallet knows its state is missing or wrong. A cloned wallet
  has state, but it could be the wrong state. Because the stateful signature
  is cheaper, Ray expects wallets to use it, including software that should
  not. Ray would rather see the effort go into smaller stateless signatures, but later [wrote][ray stateful] that LN nodes that already treat a rollback as fatal are the right users for stateful signing.
  In an earlier discussion, Pieter Wuille [wrote][wuille backup] that stateful
  signing is unsuitable for the vast majority of wallets, described the design
  in [Newsletter #435][news435 design] as a "migration to secp521r1, with
  SHRINCS backups", and did not oppose dropping the stateful path but also
  considered keeping it defensible.

  Jonas Nick [replied][nick stateful] to Ray that the stateful path may make
  [threshold signing][topic threshold signature] much more practical. A [prototype][shrincs mpc] by Paul Gerhart produced a stateless
  signature jointly among four parties in 152 seconds, assuming at least three
  are honest. Nick has not seen a practical stateless protocol with
  security against a dishonest majority for both key generation and signing.

  arbedout [described][crabs del] CRABS, a design that lets chosen groups of
  signers produce an ordinary SHRINCS signature under one public key, with no
  change to verification. It builds on an earlier scheme that needs a trusted
  dealer to hand out key material, and replaces the dealer with multiparty
  computation during key setup, so that routine stateful signing stays
  relatively cheap. The current work assumes an honest majority during that
  setup, and the post does not consider stateless recovery solved.
  A [related][prawns reply] threshold signing scheme for hash-based signatures,
  [PRAWNS][prawns paper], lets any authorized quorum
  sign using the same set of one-time keys instead of preparing separate keys
  for each group, but requires any two quorums to share at least one honest
  signer to prevent key reuse.

  Faycal [described][faycal del] rearranging the internal structure of SHRINCS's
  stateless signatures to make them about 11% smaller (5,131 bytes instead of
  5,777), while also slightly reducing the work needed to generate keys, sign,
  and verify. A full security analysis of the change has not been completed.

  A SHRINCS key restored from backup can [only make][fruits del] the larger
  5,777-byte stateless signatures, since its signature counter must not be backed
  up.
  Sjors Provoost [posted][sjors sub] a draft for recovery subaccounts, so one
  seed can keep a stateful path after a restore. A restored device signs
  statefully only in a new subaccount of its own, and signs statelessly
  everywhere else.

- **`mr()` descriptors for pay-to-merkle-root:** Jean Pablo [posted][mr ml]
  a [draft BIP][mr bip] for an `mr()` [output script descriptor][topic
  descriptors] for [BIP360][] P2MR. It takes a [BIP386][]
  script tree and no internal key, and the merkle root is the witness program.
  A tree can be a single leaf, because BIP360 no longer makes
  a depth-zero tree anyone-can-spend.
  BIP386 has no syntax for leaf
  versions other than the default (`0xc0`), so describing the `0xc2` leaves in
  the Waystone or Hashstone drafts will need an extension. José Airosa
  [replied][airosa mr] with a draft in which the types of keys in a leaf
  determine its version, so a leaf containing a SHRINCS key uses a different
  version than one with only secp256k1 keys.

  Jean Pablo also [posted][p2mr psbt del] a separate [draft BIP][p2mr psbt bip] that adds
  [PSBT][topic psbt] fields for P2MR leaf scripts and signatures, after finding
  that several existing parsers reject some P2MR inputs carried in the taproot
  fields. The draft covers only 32-byte x-only keys.

- **Urgency of moving off secp256k1:** Tim Ruffing [posted][ruffing urgent] to
  Delving Bitcoin an argument for quickly moving Bitcoin off secp256k1, after
  two AI labs claimed to have found weaknesses in widely used cryptography but
  published no details (see [Newsletter #435][news435 design]). Ruffing
  considers it plausible that there is a severe attack that does not need a
  quantum computer, that it could improve, and that it might require a large
  computation only once, after which breaking each key would be cheap. If breaking a
  key is also fast, hiding a public key behind a hash might not help, because an
  attacker could derive the private key before a spend confirms. Ruffing also
  wrote that the first public evidence of such an attack might be its use
  against real keys.
  Pieter Wuille [agreed][wuille urgent], highlighting that any attack faster
  than the best generic ones would mean that elliptic curves have exploitable
  structure, so better attacks would likely follow. Sjors Provoost was [not
  convinced][provoost urgent] that the public statements call for moving
  quickly.

- **Cross-input delegation, script compression, and `SIGHASH_NOFEE`:** Jeremy Rubin made several
  additional proposals intended to improve block
  space and fee management with larger signing schemes.

  - *Input delegation:* Rubin [proposed][cisa ml] in a [draft BIP][cisa bip]
    letting one P2MR input authorize others in the same transaction, so that a
    large post-quantum signature does not have to be repeated for each input.
    Rubin later [named][rubin cigar] the technique Cross Input Grouped
    Authentication Reuse (CIGAR). Unrelated inputs, such as those in a
    coinjoin, cannot share a signature. Abubakar Sadiq Ismail
    [replied][ismail cisa] that, in its simplest form, spending this way can let others link a
    wallet's outputs, including ones not yet spent, and Rubin outlined a
    speculative version that would use zero-knowledge proofs to hide which
    input authorizes another.

  - *Compression:* Rubin [proposed][compress ml] optional LZ4 compression of
    tapleaf scripts in a P2MR witness, proposing it now because it is more
    efficient as part of an output-type change than as a later leaf version.

  - *NOFEE:* Rubin also [proposed][nofee del] having signatures commit explicitly to the transaction fee by default, with a `SIGHASH_NOFEE`
    signature hash (sighash) flag to keep today's behavior. Rubin argued that this makes both anyone-can-pay
    signatures and wallet fee handling safer and works with
    [ephemeral anchors][topic ephemeral anchors].

## Releases and release candidates

_New releases and release candidates for popular Bitcoin infrastructure
projects.  Please consider upgrading to new releases or helping to test
release candidates._

- [Bitcoin Core 32.2][], [31.4][Bitcoin Core 31.4], and [30.6][Bitcoin Core
  30.6] are maintenance releases of the predominant full node implementation.
  All three include a follow-up to the fix for the memory-exhaustion
  vulnerability described in [Newsletter #429][news429 tcp]. On some platforms,
  TCP urgent data from a peer could still cause a node to repeatedly check an
  idle connection. Version 32.2 also fixes a bug that could require a full
  reindex on pruned nodes using [assumeUTXO][topic assumeutxo] with
  `-blockfilterindex` or `-coinstatsindex` (see [Newsletter #435][news435
  index]). It reduces memory use for transaction witnesses (see [Newsletter
  #434][news434 witness]) and restores [PSBT][topic psbt]v0 for unsigned
  transactions and fee bumps exported from the GUI. External signing software
  configured with `-signer` still needs to support PSBTv2 (see [Newsletter
  #430][news430 psbt]).

- [Core Lightning 26.12][] is a major release of this popular LN node
  implementation. It adds the `lightning-hsmtool recoverhtlc` command to help
  users recover [HTLC][topic htlc] outputs after losing channel state (see
  [Newsletter #432][news432 recoverhtlc]). A new `maxparts` parameter for
  `xpay` limits how many parts of a [multipath payment][topic multipath
  payments] can be in flight at once. The release also fixes vulnerabilities in
  [splicing][topic splicing], [dual funding][topic dual funding], and access
  controls. Version 26.06.11 was the first on the 26.06 series to include the
  same security fixes; 26.06.12, described below, is now the newest. The project
  strongly recommends upgrading.

- [Core Lightning 26.12.1][] and [26.06.12][Core Lightning 26.06.12] are
  maintenance releases that fix two problems with restarting a node. If a
  closed channel was still being resolved onchain, the node could consume
  excessive memory and CPU time and stop responding. A channel opened using the
  original single-funded protocol could remain unusable if the peer's first
  `channel_ready` message arrived after the restart and the funding transaction
  was too old for the startup rescan. Both problems clear on the first restart
  after upgrading, without manual changes to the database.

- [Eclair v0.14.10][] is a security release of this LN node implementation. A
  peer responsible for paying commitment transaction fees could exploit an
  integer overflow to make Eclair accept an HTLC worth more than the channel's
  capacity. Once Eclair revoked its previous commitment, it had no valid
  commitment transaction with which to claim its balance onchain. The negative
  balance saved in the channel database also prevented Eclair from restarting.
  A separate overflow could cause a [trampoline node][topic trampoline
  payments] to open or [splice][topic splicing] a channel with a downstream
  wallet for a payment it couldn't forward, leaving the incoming HTLCs pending until the upstream peer
  force closed the channel. The release also fixes an overflow in
  interactive transaction construction. The project strongly recommends
  upgrading.

- [LND v0.22.0-beta][] is a major release of this popular LN node
  implementation. Nodes using LND's native SQL backend can now opt in to
  receiving payments via [BOLT12 offers][topic offers] (see [Newsletter
  #435][news435 offers]). LND cannot yet pay offers. All native SQL nodes need
  two new tables, `offers` and `bolt12_invoices`, even if offers are disabled.
  Operators who skip automatic migrations must create both tables before
  starting LND. Native SQL nodes [cannot safely downgrade][lnd 0.22 database]
  to 0.21.x. Separately, new onchain wallets can use SQLite or PostgreSQL
  directly. LND cannot automatically convert existing key-value wallets to this
  format. Both peers must now support [anchor outputs][topic anchor outputs] to
  open a channel (see [Newsletter #434][news434 anchors]). Existing static
  remote key and legacy channels remain usable.

- [Rust Bitcoin 0.32.103][] is a maintenance release of this library for
  working with Bitcoin data structures. When a coinbase transaction includes a
  witness commitment, the library now checks for the 32-byte witness reserved
  value required by [BIP141][] even if no other transaction in the block uses
  [segwit][topic segwit] (see [Newsletter #408][news408 witness]). It also
  fixes the difficulty calculation when the last block in an adjustment period
  has an earlier timestamp than the first.

- [BTCPay Server 2.5.1][] is a maintenance release of this self-hosted payment
  processor. To run a built-in report, users and API keys now need permission for
  the underlying data as well as permission to view reports. Merchants should
  review the roles and API keys they use for reporting. The Greenfield API withholds each LN
  invoice's preimage until that invoice is paid. When creating invoices, BTCPay
  Server now ignores notification URLs supplied by Pay Buttons or
  unauthenticated requests to its BitPay-compatible API. Merchants relying on
  these notifications should use store webhooks or authenticate their BitPay
  API requests.

## Notable code and documentation changes

_Notable recent changes in [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement
Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition
repo], and [BINANAs][binana repo]._

- [Bitcoin Core #37036][] fixes a bug that could cause wallet passphrases and
  private keys to be written to `debug.log`. Since Bitcoin Core 32.1,
  `bitcoin-cli` uses inter-process communication (IPC) by default when the node
  is started with `-ipcbind` (see [Newsletter #399][news399 ipc]). Previously,
  enabling trace logging for IPC recorded the contents of every request and
  response, including passphrases passed to the `walletpassphrase` RPC and
  private keys passed to the `signrawtransactionwithkey` RPC. Bitcoin Core now
  logs only the type of each IPC call. Generic troubleshooting settings such as
  `-debug=1 -loglevel=trace` also enabled this logging, so users who ran
  `bitcoin-cli` over IPC with them should check `debug.log` for secrets before
  sharing it.

- [Bitcoin Core #36481][] adds a `rebroadcastwallettx` RPC that allows users to
  manually rebroadcast an unconfirmed wallet transaction by specifying its
  txid. Users can also right-click a transaction in the GUI and select
  *Rebroadcast transaction*. Previously, manually rebroadcasting a transaction
  required retrieving its raw hexadecimal representation and passing it to the
  `sendrawtransaction` RPC.
  Rebroadcasting may [reveal][topic transaction
  origin privacy] to peers that the node belongs to either the spender or
  receiver of the transaction (see [Newsletter #434][news434 rebroadcast]).

- [BIPs #2389][] updates [BIP375][], which specifies how to send [silent
  payments][topic silent payments] using [PSBTs][topic psbt] (see [Newsletter
  #337][news337 bip375]), to allow `SIGHASH_DEFAULT` for [taproot][topic
  taproot] inputs. Previously, BIP375 required all inputs to use `SIGHASH_ALL`
  to prevent subsequent changes to the transaction's inputs or outputs that
  could invalidate the computed silent payment output scripts. Taproot's
  `SIGHASH_DEFAULT` provides the same guarantees while saving one byte per
  signature. The specification also clarifies that signers must check the
  sighash type of existing signatures in addition to the `PSBT_IN_SIGHASH_TYPE`
  field.

- [Core Lightning #9846][] ports dozens of fixes from versions 26.12 and
  26.06.11 to the master branch, including two related to onchain enforcement.
  One fixes a bug that caused CLN to provide [watchtowers][topic watchtowers]
  with invalid [penalty transactions][topic ln-penalty] when channel
  counterparties specified different `to_self_delay` values. Another ensures
  that CLN continues monitoring outgoing [HTLC][topic htlc] outputs on a peer's
  unilateral close even when recovering them would cost more in fees than
  they're worth. If the peer claims such an output, CLN can extract the
  preimage and use it to settle the corresponding incoming HTLC.

- [LDK #5847][] fixes a privacy leak that allowed a peer to determine whether a
  node had a particular [unannounced channel][topic unannounced channels].
  Previously, when a peer sent a `channel_update` message containing an unknown
  short channel ID (SCID), LDK silently ignored it. However, if the SCID
  matched an unannounced channel and the sender wasn't its counterparty, LDK
  returned an error message containing the full channel ID. LDK now silently
  ignores both cases. LDK previously fixed a similar privacy leak involving
  [onion message][topic onion messages] forwarding (see [Newsletter
  #429][news429 ldk5314]).

- [LDK #5248][] and [LND #11778][] improve the handling of dummy hops on
  [blinded payment paths][topic rv routing]. Receivers can add dummy hops to
  obscure their distance from the introduction node (see [Newsletter
  #389][news389 dummy]). LDK now pads the payloads of all intermediate hops to
  the same length before encrypting them, preventing payers from using
  differences in payload length to distinguish dummy hops from real ones. LDK
  previously fixed a similar privacy leak affecting [onion messages][topic
  onion messages] (see [Newsletter #427][news427 dummy]). Separately, LND now
  sets the forwarding fees of dummy hops to zero. Previously, payers paid
  additional fees for these hops, which receivers retained as an overpayment.

- [LND #11739][] adds an `invoices.usestatuspendingsettle` config option to
  expose the new `PENDING_SETTLE` invoice and [HTLC][topic htlc] state and the
  `FAILED` HTLC state through the RPC interface (see [Newsletter #432][news432
  settle]). To maintain compatibility with existing applications, the option is
  disabled by default. LND instead reports invoices and HTLCs pending
  settlement as `ACCEPTED` and failed HTLCs as `CANCELED`. The
  `SubscribeSingleInvoice` RPC also skips intermediate pending settlement
  updates unless the option is enabled.

- [LND #10889][] removes the `--sat_per_byte` flag from `lncli`, which was
  deprecated in version 0.13.0 in favor of `--sat_per_vbyte`. The `SendCoins`,
  `SendMany`, `OpenChannel`, `OpenChannelSync`, `CloseChannel`, and `BumpFee`
  RPCs now return an error if the `sat_per_byte` field is set to a nonzero
  value. Applications should use `sat_per_vbyte` instead. Both fields already
  expressed feerates in sat/vbyte, so no numerical conversion is necessary.

- [LND #10584][] and [#11786][lnd #11786] improve [PSBT][topic psbt]
  interoperability. The first allows the `FinalizePsbt` RPC to use [BIP32][]
  derivation paths to sign inputs spending outputs that aren't tracked in the
  wallet's UTXO database, such as P2WSH [multisig][topic multisignature]
  outputs. The `SignPsbt` RPC now checks all derivation paths associated with
  each input and avoids adding duplicate signatures. The second fixes a bug
  in LND v0.22.0-beta where the `FundPsbt` RPC reversed the byte order of the master key
  fingerprint for newly created [taproot][topic taproot] change outputs,
  potentially preventing external signers from recognizing them as change.

- [LND #11883][] fixes a bug where a peer that stopped responding to gossip
  queries without disconnecting could stall the initial synchronization of
  [channel announcements][topic channel announcements]. While waiting for
  synchronization to complete, LND wouldn't request routing information updates
  from other peers until the next scheduled synchronization attempt, up to an
  hour later by default. LND now switches to another eligible peer if a query
  makes no progress for five minutes. LND previously fixed a similar issue
  involving invalid or oversized responses (see [Newsletter #425][news425
  gossip]).

{% include snippets/recap-ad.md when="2027-01-05 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="37036,36481,2389,9846,5847,5248,11778,11739,10889,10584,11786,11883" %}
[qr workshop]: /en/workshops/#wallet-workshop
[bitcoin park]: https://bitcoinpark.com/
[qr workshop form]: https://docs.google.com/forms/d/e/1FAIpQLSch2rngo9uDuupxGNVKRrQDpESzTjcipPkNXv5dhk0JeKwGPQ/viewform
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

[p521 del]: https://delvingbitcoin.org/t/exploring-p-521-for-bitcoin-bip-32-schnorr-and-musig2/3723
[p521 ml]: https://groups.google.com/g/bitcoindev/c/jDDOx4V9ABo/m/5tt6zdJGCQAJ
[bip c2]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md
[bip c2 assume]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#implementation-assumption
[bip c2 ref]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#reference-implementation
[bip363]: https://github.com/bitcoin/bips/pull/2407
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[news434 gsr]: /en/newsletters/2026/12/04/#tapleaf-0xc2-and-the-great-script-restoration
[news434 shrincs]: /en/newsletters/2026/12/04/#shrincs-security-analysis
[stateful ml]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/gbqnFpM7AAAJ
[ray stateful]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/P8TpxbtdAAAJ
[wuille backup]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/225
[nick stateful]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/5SllAiroAAAJ
[shrincs mpc]: https://github.com/pGerhart/SHRINCS-MPC
[crabs del]: https://delvingbitcoin.org/t/crabs-an-idea-for-dealerless-coalition-signatures-for-shrincs/3754
[prawns reply]: https://delvingbitcoin.org/t/crabs-an-idea-for-dealerless-coalition-signatures-for-shrincs/3754/4
[prawns paper]: https://eprint.iacr.org/2026/2142
[faycal del]: https://delvingbitcoin.org/t/reducing-the-stateless-shrincs-signature-size-constructions-trade-offs-and-open-research/3454#p-9767-h-11-mixed-layers-646-bytes-smaller-and-lower-across-all-measured-costssup2sup-2
[fruits del]: https://delvingbitcoin.org/t/deriving-shrincs-keys-from-a-bip39-seed-phrase/3583
[sjors sub]: https://delvingbitcoin.org/t/shrincs-subaccounts-for-stateful-signatures-after-a-seed-restore/3666
[mr ml]: https://groups.google.com/g/bitcoindev/c/4SIcEyQyOAM/m/ksuWaKLbCAAJ
[airosa mr]: https://groups.google.com/g/bitcoindev/c/4SIcEyQyOAM/m/xqbaWWmZCQAJ
[mr bip]: https://github.com/jeanpablojp/bips/blob/mr-descriptors/bip-mr.mediawiki
[p2mr psbt del]: https://delvingbitcoin.org/t/bip-draft-p2mr-fields-for-psbt/4051
[p2mr psbt bip]: https://github.com/jeanpablojp/bips/blob/00c46952accbf8228766054ecb7c7bf4f3bf8a46/bip-p2mr-psbt.mediawiki
[ruffing urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588
[wuille urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588/29
[provoost urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588/85
[news435 design]: /en/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade
[waystone updates]: https://delvingbitcoin.org/t/waystone-updates/4108
[waystone draft]: https://github.com/BitcoinWaystone/bips/pull/2
[wayscript draft]: https://github.com/BitcoinWaystone/bips/pull/1
[p521 draft]: https://github.com/BitcoinWaystone/bips/pull/3
[checksigmux]: https://github.com/pqc-workgroup/CHECKSIGMUX/blob/ae38afd094107eb123dd9c947f541d47a7c3be413029e9520d0975c62ff2df18/leaf-version-0xc2.mediawiki
[waystone post]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789#p-10792-proposal-2
[waystone tripwire]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789#p-10792-tripwire-1
[hashstone del]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835
[hashstone philosophy]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-philosophy-1
[hashstone hybrid]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-familiar-verification-opcodes-5
[hashstone k1]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-standalone-secp256k1-4
[fog waystone]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980#p-11595-waystone-1
[fog hashstone]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980#p-11595-hashstone-2
[poinsot p521]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/37
[poinsot sham]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/35
[towns wallets]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789/143
[fog reply]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/2
[mc keys]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/103
[gm risk]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/72
[gm spend]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/118
[hugo hs]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/178
[jordi del]: https://delvingbitcoin.org/t/is-public-key-confidentiality-desirable-important-or-even-possible/3802
[shinobi del]: https://delvingbitcoin.org/t/querying-for-balances-without-public-keys/3858
[bb beyond]: https://delvingbitcoin.org/t/hashcover-and-beyond-a-three-tier-path-with-shrincs-bigger-curves-and-tripwires/3567
[freestone del]: https://delvingbitcoin.org/t/freestone-opt-in-tripwire-per-leaf-on-top-of-hashstone/3953
[stonehedge del]: https://delvingbitcoin.org/t/stonehedge-secp256k1-on-waystone-with-spend-time-optional-tripwire/3838
[utxo del]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995
[scram del]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/100
[utxo reply]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995/8
[utxo rubin]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995/10
[hashcover del]: https://delvingbitcoin.org/t/hashcover-safeguard-ecc-break-with-mimimal-change/3559
[panic news]: https://libbitcoin.org/news/#2026-12-22-panic-and-hashstone-unified
[reg del]: https://delvingbitcoin.org/t/regscript-a-formally-verified-register-based-bitcoin-script-upgrade-for-post-quantum-signatures/4052
[reg ml]: https://groups.google.com/g/bitcoindev/c/KV95p3uu6xY/m/liVW-F8gCgAJ
[cisa ml]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/zOA5RVkgCgAJ
[ismail cisa]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/LoV7-BbpCAAJ
[cisa bip]: https://github.com/bitcoin/bips/pull/2435
[rubin cigar]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/boDIHhcWAwAJ
[gold del]: https://delvingbitcoin.org/t/golditree-a-modular-non-coercive-soft-fork-proposal-for-hardening-bitcoin-cryptography-6-draft-bips-bip-54/3663
[gold site]: https://golditree.org/
[compress ml]: https://groups.google.com/g/bitcoindev/c/hA9Jr9Ak2sk/m/1gaRjOunCgAJ
[towns stack]: https://github.com/bitcoin-hashstone/bips/pull/4#discussion_r5042112927
[ev gh]: https://github.com/bitcoin-hashstone/bips/pull/4#discussion_r5104494375
[nofee del]: https://delvingbitcoin.org/t/sighash-nofee-safer-signatures-in-a-pqai-world/3916
[Bitcoin Core 32.2]: https://bitcoincore.org/bin/bitcoin-core-32.2/
[Bitcoin Core 31.4]: https://bitcoincore.org/bin/bitcoin-core-31.4/
[Bitcoin Core 30.6]: https://bitcoincore.org/bin/bitcoin-core-30.6/
[Core Lightning 26.12]: https://github.com/ElementsProject/lightning/releases/tag/v26.12
[Core Lightning 26.12.1]: https://github.com/ElementsProject/lightning/releases/tag/v26.12.1
[Core Lightning 26.06.12]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.12
[Eclair v0.14.10]: https://github.com/ACINQ/eclair/releases/tag/v0.14.10
[LND v0.22.0-beta]: https://github.com/lightningnetwork/lnd/releases/tag/v0.22.0-beta
[lnd 0.22 database]: https://github.com/lightningnetwork/lnd/blob/v0.22.0-beta/docs/release-notes/release-notes-0.22.0.md#database
[Rust Bitcoin 0.32.103]: https://github.com/rust-bitcoin/rust-bitcoin/blob/bitcoin-0.32.103/bitcoin/CHANGELOG.md
[BTCPay Server 2.5.1]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.1
[news408 witness]: /en/newsletters/2026/06/05/#rust-bitcoin-6250
[news429 tcp]: /en/newsletters/2026/10/30/#bitcoin-core-36665
[news430 psbt]: /en/newsletters/2026/11/06/#bitcoin-core-36539
[news432 recoverhtlc]: /en/newsletters/2026/11/20/#core-lightning-9730
[news434 anchors]: /en/newsletters/2026/12/04/#lnd-11422
[news434 rebroadcast]: /en/newsletters/2026/12/04/#linking-addresses-to-nodes-through-wallet-rebroadcast
[news434 witness]: /en/newsletters/2026/12/04/#bitcoin-core-36895
[news435 index]: /en/newsletters/2026/12/11/#bitcoin-core-36948
[news435 offers]: /en/newsletters/2026/12/11/#lnd-11713
[LDK #5847]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5847
[LDK #5248]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5248
[news399 ipc]: /en/newsletters/2026/04/03/#bitcoin-core-32297
[news337 bip375]: /en/newsletters/2025/01/17/#bips-1687
[news429 ldk5314]: /en/newsletters/2026/10/30/#ldk-5314
[news389 dummy]: /en/newsletters/2026/01/23/#ldk-4152
[news427 dummy]: /en/newsletters/2026/10/16/#ldk-5087
[news432 settle]: /en/newsletters/2026/11/20/#lnd-11555
[news425 gossip]: /en/newsletters/2026/10/02/#lnd-11173
