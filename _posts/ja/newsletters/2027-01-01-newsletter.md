---
title: 'Bitcoin Optech Newsletter #437'
permalink: /ja/newsletters/2027/01/01/
name: 2027-01-01-newsletter-ja
slug: 2027-01-01-newsletter-ja
type: newsletter
layout: newsletter
lang: ja
---
今週のニュースレターでは、暗号技術のアップグレードに向けたウォレットのサポートに関するOptechワークショップ開催のお知らせや、
PSBTのFROST署名用フィールドに関するBIPドラフト、Bitcoinへの一方的な退出が可能なecashの設計、
ソフトフォークを行うことなく量子コンピューターから支払いを保護する方法、
トランザクションとそのwitnessがブロックに含まれていることを証明するためのBIPドラフトを掲載しています。
また、Bitcoinのコンセンサスルールの変更に関する提案と議論、新しいリリースとリリース候補の発表、
人気のBitcoin基盤ソフトウェアの注目すべき更新について解説する恒例のセクションも含まれています。

## ニュース

- **暗号技術のアップグレードに向けたウォレットのサポートに関するOptechワークショップ:**
  Bitcoin Optechは、2027年1月26日〜27日にナッシュビルの[Bitcoin Park][]で対面形式の[ワークショップ][qr workshop]を開催します。
  対象は、ウォレット、ハードウェア署名デバイス、カストディシステム、および
  ウォレットの基盤となるライブラリに取り組むエンジニアです。ワークショップでは、
  secp521r1（より大きな楕円曲線）とSHRINCS（ハッシュベース）の署名をサポートする
  P2MR（Pay-to-Merkle-Root）アウトプットタイプの提案について議論します。
  これは、暗号技術のアップグレードに関する複数の提案についての最近の議論
  （[以下](#finding-consensus-on-a-cryptography-upgrade)参照）を受けたものです。
  議題の候補には、推奨するデフォルトのスクリプトツリー、鍵の導出とバックアップ、
  リソースに制約のあるデバイスでの署名、[PSBT][topic psbt]と[ディスクリプター][topic descriptors]の変更、
  マルチシグ、ユーザーのコインの移行などが挙げられます。定員の都合上、参加できるのは各企業・プロジェクトから数名のエンジニアのみですが、
  参加できない方のために資料は後日公開されます。参加を希望するエンジニアは、[申込フォーム][qr workshop form]から申し込みを行ってください。

- **PSBTのFROST署名用フィールドに関するBIPドラフト:**
  Jean Pabloは、FROST[閾値署名][topic threshold signature]用にインプットごとに3つの[PSBT][topic psbt]フィールドを提案する
  [BIPドラフト][jp frost bip]をBitcoin-Devメーリングリストと[Delving Bitcoin][jp frost delving]に
  [投稿しました][jp frost ml]。これにより、異なる実装が同じPSBTに署名できるようになります。
  [BIP445][]はFROSTの署名を規定していますが（[ニュースレター #435][news435 frost]参照）、
  PSBTフィールドは定義していません。ドラフトによると、[BIP373][]の[MuSig2][topic musig]フィールドではFROSTの署名セッションを扱えません。
  MuSig2では参加者全員が署名し、各参加者は公開鍵で識別されるのに対し、FROSTでは参加者の一部が署名し、各参加者は整数値によって識別されるためです。

  パブリックnonceと部分署名のフィールドはBIP373に倣っています。3つめのフィールドは、
  インプットに対して選ばれた署名者のリストです。これは、BIP445ではコーディネーターが実際に署名する人数よりも多くの参加者から
  nonceを収集できるためです。BIP373にある参加者の公開鍵用のフィールドに相当するものは、このドラフトにはありません。
  FROSTの署名者は、閾値、参加者数、参加者の公開シェアを自身のストレージから取得しなければならないためです。
  このドラフトはTaprootのkeypathによる支払いの署名のみを規定しており、テストベクトルとPythonのリファレンス実装が含まれています。

- **Bitcoinへの一方的な退出が可能なecash:** m0werは、Adam Gibsonと共同で開発した
  [ecash][topic ecash]の設計であるLicashの[論文][licash paper]と[コード][licash repo]を
  Delving Bitcoinに[投稿しました][licash del]。ミントと呼ばれるecashの発行者は、ビットコインと引き換えに、
  ノートと呼ばれるトークンをユーザーに渡します。ユーザーはノートを使ってプライベートに支払いをし合うことができますが、
  通常、ミントがノートをビットコインに戻してくれることを信頼する必要があります。Licashは、
  ミントが協力を拒否した場合でも、ユーザーが自身のビットコインを引き出せるようにすることを目指しています。

  この保護を得るために、ユーザーはミントと共同でオンチェーンコントラクトにビットコインをロックします。
  コントラクトはミントの協力なしにユーザーが引き出せる上限額を定めており、
  それを超える残高については引き続きミントを信頼することになります。このような引き出しは1回だけ可能で、
  コントラクトの期限が切れる前に完了する必要があります。

  この方法で引き出すには、ユーザーは対象となるノートと希望額を明示した請求（クレーム）をオンチェーンで公開します。
  ミントが期限内に、一部のノートがすでに使用済みであるなどの理由でより低い金額を提示しない限り、
  コントラクトはその請求額を支払います。ユーザーは低い金額を受け入れるか、異議を申し立てることができます。
  異議が申し立てられた場合、ミントはそれ以上の債務がないことをオンチェーンで証明しなければならず、
  証明できなければ、コントラクトは請求額の全額に加えてミントの保証金を支払います。
  ユーザーのウォレットは、各期限においてオンラインである必要があります。

  LicashはGibsonのLichen（[ニュースレター #428][news428 lichen]参照）をベースにしており、
  ソフトフォークなしで[BABE][babe del]を使ってミントの証明を検証します。ソフトウェアはMutinynet
  [signet][topic signet]上で動作しており、m0werはフィードバックを求めています。

- **<!--quantum-resistant-spending-without-a-soft-fork-->ソフトフォーク不要の耐量子支払い:**
  Benedikt Bünzは、Ben Fischおよび仮名の研究者getsと共同で開発した _Practical Quantum Safe Bitcoin_ （PQSB）の
  [論文][pqsb paper]と[コード][pqsb repo]をDelving Bitcoinに[投稿しました][pqsb del]。
  ハッシュベースの署名（[ニュースレター #386][news386 hash sigs]参照）は、
  [量子コンピューター][topic quantum resistance]などによって楕円曲線暗号が破られても安全であり続けると考えられています。
  しかし、Bitcoinのスクリプトからは自身が承認するトランザクションを参照できないため、
  支払処理の途中で秘密情報が露呈した場合、攻撃者がその秘密を別のトランザクションにコピーして悪用する恐れがあります。

  Binohash（[ニュースレター #396][news396 binohash]参照）などの先行研究では、
  トランザクションの内容によって結果が変わるBitcoinの署名検証opcode`OP_CHECKSIG`を使用して、
  こうした秘密を特定のトランザクションに紐付ける方法が示されました。PQSBのスクリプトには、多数の秘密の数値のハッシュが含まれています。
  支払いをする際、所有者のソフトウェアは、支払先は変えずに、ロックタイムやシーケンス番号などの細部を変えながら、
  多くのバージョンのトランザクションを試します。 _グラインディング_ と呼ばれるこの処理は、
  あるバージョンから計算された値が秘密の数値のうちのいくつかに近い値になった時点で終了し、
  そのいくつかの数値のみが公開されます。著者らの分析によると、それを見た攻撃者が別のトランザクションに適合させるには、
  はるかに多くのバージョンを試す必要があります。

  著者らは、約10,000 byteのスクリプトをアウトプットに直接配置するバージョンのPQSBを使用した場合、
  グラインディングにはノートPCで約24秒かかると推定しています（以前のスキームではGPUで数時間以上かかっていました）。
  ノードはデフォルトではこのような非標準のアウトプットをリレーしないため、そのトランザクションはマイナーに直接送る必要があります。
  2つめのバージョンは標準のP2WSHアウトプットを使用し、通常どおりリレーされますが、支払いが未承認の間は攻撃者によって偽造されやすくなります。

  支払いをするたびに秘密の一部が公開されるため、各アドレスで受け取る支払いは1回のみにすべきです。
  また、支払いのサイズは1,000 vbyteを超えます。Bünzは、
  PQSBを「長期的な解決策ではなく、一時しのぎの策」と[表現しました][pqsb stopgap]。

- **witnessトランザクションの包含証明に関するBIPドラフト:** Jean Pabloは、
  witnessを含むトランザクションがブロックに含まれていることを証明するための[BIPドラフト][witproof bip]を
  Bitcoin-Devメーリングリストに[投稿しました][witproof ml]。通常のマークルプルーフが検証するのはtxidのみで、
  txidには署名などの[Segwit][topic segwit]のwitnessデータが含まれません。そのため、
  サーバーが改変されたwitnessを軽量クライアントに渡しても、証明の検証は通ってしまいます。このドラフトでは代わりに、
  witnessが変わると値が変わるwitnessトランザクション識別子（wtxid）を証明します。Electrumの開発者は、
  同ウォレットのLNサポートのためにこのような証明を要望しており、いくつかのプロジェクトは独自のフォーマットを設計しています。

  Jean Pabloはその後、ドラフトにある2つのフォーマットのうち1つだけを残すことを[提案しました][witproof del]。
  メインネットのブロックを使ったテストでは、残す方のフォーマットは、1件のトランザクションではもう一方とほぼ同じサイズで、
  10件では概ね30%小さくなりました。

## コンセンサスの変更

_Bitcoinのコンセンサスルールの変更に関する提案と議論をまとめた月次セクションです。_

_注: このセクションの著者およびレビュアーは、ここで説明する提案の一部に携わっている可能性があります。_

- **<!--finding-consensus-on-a-cryptography-upgrade-->暗号技術のアップグレードに関するコンセンサスの模索:**
  いくつかの提案が、新しいSegwitバージョン2のアウトプットタイプと新しい署名スキームを追加することで、
  secp256k1が破られる可能性（後述の _secp256k1からの移行の緊急性_ 参照）にBitcoinを備えさせようとしています。
  そのうちWaystoneとHashstoneの2つは、いずれもP2MR（Pay-to-Merkle-Root）アウトプットを使用し、
  P-521（より大きな楕円曲線）とSHRINCS（ハッシュベースのスキーム）の署名を追加し、secp256k1のみの鍵を許可しています。
  ただし、両者が定義するリーフバージョン`0xc2`では、鍵の種類の指定と組み合わせの方法、
  大きなスタック要素の制限方法に関するルールが異なります。

  - **WaystoneのBIPドラフト:** Waystoneの開発者らは、[Waystone][waystone draft]、[Wayscript][wayscript draft]、および
    [secp521r1上のSchnorr署名][p521 draft]（P-521）のBIPの最初のドラフトを[投稿しました][waystone updates]。
    secp256k1を完全に避けるべきかどうかで意見が分かれていることを理由に、この提案では、
    以前のバージョンで除外されていたsecp256k1のみを使用する鍵が許可されるようになりました。ただし、
    すべての使用パスでP-521またはSHRINCSの署名を必須とすることを引き続き強く推奨しています。Waystoneのドラフトは、
    P2MRアウトプットの構成を維持しつつ、[BIP360][]を置き換えることを提案しています。
    Wayscriptは、新しいアウトプットタイプでのみ使用されるリーフバージョン`0xc2`のルールを定義し、
    [BIP363][bip363]のSHRINCSと後述するP-521ドラフトの署名検証を含みます。これらは初期のドラフトであるため、
    P-521の仕様は互換性のない形で変更される可能性があります。また、WaystoneとWayscriptのテストベクトル、
    リファレンス実装、デプロイの詳細はまだ公開されていません。

    - *P2MRアウトプット:* Waystoneは、スクリプトツリーのマークルルートにコミットする
      [Segwit][topic segwit]バージョン2のアウトプットを使用します。[keypath][topic taproot]は存在しないため、
      secp256k1を破った者がスクリプトを迂回することはできません。
      Wayscriptは[Tapscript][topic tapscript]（リーフバージョン`0xc0`）の機能をすべて含んでいるため、Tapscriptはサポートされていません。
      なお、既存のTapscriptをそのまま安全に再利用することはできません。`0xc0`のリーフはスクリプトを実行せずに使用でき、
      またWayscriptの鍵には後述する鍵タイプのバイトが必要なためです。

    - *<!--key-types-->鍵タイプ:* Wayscriptでは、[CHECKSIGMUX][checksigmux]で提案されているものと同様に、
      各公開鍵は鍵タイプを示す1 byteで始まります。このバイトは、secp256k1、P-521、SHRINCSのどれを、
      単独または任意の組み合わせで使用するかを示します。未定義の値は、将来のソフトフォークで署名スキームを追加するために残されています。

    - *<!--hybrid-keys-->ハイブリッド鍵:* ハイブリッド鍵は、2つまたは3つの構成要素の鍵を組み合わせたもので、
      それぞれの有効な署名を必要としますが、閾値スクリプトでは1つの鍵として数えられます。ハイブリッド鍵は単一の署名者向けのものです。

    - *<!--large-stack-elements-->大きなスタック要素:* SHRINCSとハイブリッドの署名が収まるよう、
      初期スタックの要素は最大6,000 byteまで許容されますが、520 byteを超える要素を読み取れるのは`OP_SIZE`と署名検証のみです。

    - *<!--earlier-proposal-->以前の提案:* BIPドラフトの約2週間前に、Pieter Wuilleは、
      [ニュースレター #435][news435 design]で取り上げた設計の改訂版である最初のWaystoneの提案を、
      その設計を手がけたグループを代表して[投稿しました][waystone post]。この提案では、元の設計にあった必須のトリップワイヤーが廃止されました。
      これは、NUMS（Nothing-Up-My-Sleeve）公開鍵（秘密鍵を誰も知らないとされる公開鍵）に対する署名を誰かが行った時点で、
      楕円曲線のみの使用パスを無効にするというものでした。廃止は反発を受けてのことで、グループは、
      移行にはコンセンサスと採用が必要だと[述べています][waystone tripwire]。また、この提案にはsecp256k1を単独で使用する鍵タイプもありませんでした。
      著者の1人であるAntoine Poinsotは、それを許可すると「見せかけの移行」のリスクがあると[書きました][poinsot sham]。
      これは、ユーザーが新しいアウトプットタイプに移行しても、最も簡単だという理由でsecp256k1のみのパスを使い続けることを指します。
      Anthony Townsは、ハイブリッドの署名検証には対応するもののsecp256k1単独には対応しない[ディスクリプター][topic descriptors]など、
      ウォレットの標準を通じて同じ目標を追求することを[提案しました][towns wallets]。Poinsotはまた、この提案に対する最も強い批判は、
      経済の大部分がおそらくP-521単独の鍵を選択し、現在のsecp256k1と同じようにP-521がシステミックリスクになるというものだったと
      [書きました][poinsot p521]。

  - **HashstoneのBIPドラフト:** James O'Beirneらは以前、P2MRとSHRINCSを追加する[Hashcover][hashcover del]を提案していました。
    そして、最初のWaystoneの提案の2日後に、より大きな楕円曲線を求める声を受けてP-521を追加したHashstoneを
    [投稿しました][hashstone del]。O'Beirneは、Hashstoneを、
    secp256k1が破られる可能性に対応する最小限の変更であると[説明しました][hashstone philosophy]。その上で、
    弱体化したsecp256k1でも依然として有用であり得ること、P2MRはそれ自体で有用であること、
    SHRINCSやより大きな曲線を使用することで無関係なルールをユーザーに強いるべきではないことを主張しました。

    その後、Brandon Black、Eric Voskuil、O'Beirneは、
    HashstoneとlibbitcoinのPANIC（[Post-AI Newly Integrated Crypto][panic news]）を統合した[ドラフト][bip c2]を投稿しました。
    これは、P2TRとP2MRの両方で利用できる新しいリーフバージョン（`0xc2`）を追加するものです。
    このドラフトでは、secp256k1、P-521、SHRINCSの署名が1組の署名検証opcodeを共有し、リーフ`0xc0`はP2MRでも変更なしで引き続き利用でき、
    鍵の長さによって鍵タイプが決まります。また、スクリプトは明示的なハイブリッド鍵タイプなしで任意の組み合わせの鍵を要求できます。
    O'Beirneは、最初のWaystoneの提案にあった明示的なハイブリッド鍵タイプを「不必要に複雑で制約が多い」と[評しました][hashstone hybrid]。
    ドラフトにはテストベクトルとBitcoin Coreの実装が付属しています。

    両者を比較する議論の多くは、Waystoneがsecp256k1のみの鍵を許可する前に行われたものです。7d5x9は、両提案の相違を[整理し][fog waystone]、
    secp256k1のセキュリティが突然大きく失われることに備えるべきだと言えるほどその可能性があるなら、
    secp256k1のみのパスを除外するのは論理的だと書きました。一方、7d5x9の[説明][fog hashstone]によると、Hashstoneの前提は、
    弱点は知られていないのだから、Bitcoinですでに信頼されているスキームを新しいアウトプットでも利用可能なまま残しつつ、
    新しい署名スキームを追加すべきだというものです。P-521ドラフトの著者の1人であるTim Ruffingは、Waystoneを支持する立場から、
    少額であれば攻撃しても割に合わないということに依存するのは、暗号技術に任せるべき複雑さをユーザーに押し付けることになると
    [返信しました][fog reply]。

    - *<!--standalone-secp256k1-and-spend-time-choice-->secp256k1単独の使用と支払い時の選択:* O'Beirneは、
      新しいアウトプットタイプでsecp256k1単独を維持すれば、既存のレイヤー2プロトコルやウォレットが、
      フォールバックリーフを追加しながらそこに移行できると[書きました][hashstone k1]。O'Beirneのエコノミーモードは、
      secp256k1のみのリーフと、P-521、SHRINCS、またはその両方を使用する別のリーフで構成されるものでした。
      アドレスが再利用されておらず、公開鍵が他の方法で明かされてもいなければ、通常の支払いではコンパクトなsecp256k1の署名を使用でき、
      secp256k1が破られた場合にはもう一方のリーフを利用できます。現在はWaystoneのドラフトでもこれが可能ですが、ドラフトはそうしないことを推奨しています。
      Greg Maxwellは、ユーザーが理解した上で選択したリスクはシステミックリスクではなく、
      プロトコルを制限するのは教育の問題を解決する方法として誤っていると[書きました][gm risk]。またMaxwellは、
      拡張公開鍵の共有に依存しないウォレットであれば、複数のスキームを保持し、
      その時点のリスクと手数料率に基づいて支払い時に1つを選択できると[書きました][gm spend]。Waystoneのドラフトの著者の1人であるMatt Coralloは、
      公開鍵を秘密に保つために必要な予防策を講じていないのに、ユーザーがアップグレードしただけで安全だと告げられる可能性があると[主張しました][mc keys]。

    - *<!--wallet-defaults-->ウォレットのデフォルト:* Nunchukの創設者Hugo Nguyenは、
      3つの安全レベルを持つ初期のモックアップを[説明しました][hugo hs]。推奨されるデフォルトでは、日常の支払いにsecp256k1とP-521を要求し、
      SHRINCSをフォールバックとします。このコストは、secp256k1のみの日常の支払いより約30%高くなります。
      手数料がより低いレベルでは、日常の支払いにsecp256k1のみを使用し、同じくSHRINCSをフォールバックとします。
      手数料がより高いレベルでは、すべての支払いに3つの署名すべてを付け、コストは約10倍になります。
      最初の2つのレベルは、アドレスの再利用を避け、ウォレットの構成を非公開に保つことに依存していました。Nguyenは、
      P-521も楕円曲線であるため、楕円曲線に対する古典的な解読や実用的な量子コンピューターによって、
      secp256k1とP-521の両方が破られることを指摘しました。

    - *<!--hidden-public-keys-->隠された公開鍵:* Jordiは、オンチェーンでハッシュされているウォレットの公開鍵が、
      それでも知られてしまう経路を[列挙しました][jordi del]。監視専用の拡張鍵、ハードウェア署名デバイスのコーディネーター、
      カストディや会計用のエクスポート、[Coinjoin][topic coinjoin]、ライトニング、スワップです。鍵を集約したり、共有鍵に合意したり、
      事前に署名を検証したりするプロトコルで公開鍵を秘密に保つには、再設計が必要です。Shinobiは、どちらの提案でも、
      ウォレットが公開鍵なしで残高を知る方法が必要だと[書き][shinobi del]、監視専用のアドレスのエクスポートと、
      アドレスをインデックスとする[PSBT][topic psbt]署名に関する、Hashstoneの以前のバージョンに基づくLLM生成のドラフトを投稿しました。
      Waystoneのドラフトも、公開鍵の秘匿を主要なセキュリティメカニズムとして依存しないよう強く推奨する際に、
      同様の公開鍵の露出を指摘しています。

    - *<!--stack-element-limits-->スタック要素の制限:* [Hashstoneのドラフト][bip c2 assume]は、
      ほとんどのopcodeで最大6,000 byteのスタック要素を使用できるようにし、その処理を安価に保つことは実装に委ねています。
      SHA256アクセラレーションのないハードウェアでは、そのための最適化を行わない場合、ブロックの検証に約22秒かかる可能性がありますが、
      最適化を行えば[0.31秒][bip c2 ref]です。Townsは、Wayscriptのように、
      大きな要素を使用できるopcodeを制限する方が[好ましい][towns stack]としました。Voskuilは、
      多くのopcodeにわたるコンセンサスルールを維持するよりも、速度低下を防ぐために実装をレビューする方が簡単だと[返信しました][ev gh]。

  - **<!--opt-in-tripwires-->オプトインのトリップワイヤー:** 必須のトリップワイヤーの代わりに、ユーザーが選択できるようにする提案もいくつかあります。
    [Hashcover and beyond][bb beyond]で、Brandon Blackは3つの個別のソフトフォークを提案し、その3つめで、
    個々の鍵がオプトインできるトリップワイヤーを追加しました。ある鍵タイプのNUMSリーフが使用されると、
    そのタイプのトリップワイヤーが作動し、以降、オプトインしたそのタイプの鍵は決して検証に成功しなくなります。Miguel Medeirosは、
    Hashstoneに任意のトリップワイヤーを加えたFreestoneを[投稿しました][freestone del]。shafemtolの
    [Stonehedge][stonehedge del]は、最初のWaystoneの提案に、secp256k1単独の使用と、
    支払い時に上書き可能なトリップワイヤーを追加しました。

    Jeremy Rubinは、特定のアウトプットがまだ未使用であることをスクリプトで確認できるようにする`OP_UTXOEXISTS`を[提案しました][utxo del]。
    これを使うと、特定の署名スキームを破らなければ使用できない _カナリア_ と呼ばれるアウトプットを誰かが作成できます。
    オプトインするユーザーは、対応する使用パスにカナリアのチェックを追加します。カナリアが使用されると、そのパスは機能しなくなります。
    Townsの[SCRAM][scram del]も同様の仕組みですが、アウトプットをトランザクション自体に列挙することで、スクリプトを実行しなくても依存関係が分かるようにします。
    いずれの方法でも、有効なトランザクションが[後で無効になる可能性があります][utxo reply]が、Rubinは、依存関係が明示されていれば、
    これはブロックの再編成より悪いものではないと[主張しました][utxo rubin]。

  - **RegScript言語:** Jeremy Rubinは、固定サイズの作業メモリを持つレジスタベースの言語であるRegScriptのアルファ版を、
    新しいP2MRのリーフバージョンとして[投稿し][reg del]、同じ設計を[メーリングリスト][reg ml]にも投稿しました。Rubinは、
    [Great Script Restoration][news434 gsr]と[Simplicity][topic simplicity]に着想を得たとしており、フィードバックとレビューを求めています。

  - **<!--golditree-soft-fork-->Golditreeソフトフォーク:** Maxim Orlovskyは、代替のSegwitバージョン2アウトプットタイプのための、
    [Golditree][gold site]と呼ばれる一連のBIPドラフトを[投稿しました][gold del]。P2MRと同様に、そのアウトプットはスクリプトツリーにのみコミットします。
    P-521の代わりに、別の大きな楕円曲線をベースに構築されたDecaf448上のSchnorr署名を追加します。
    楕円曲線を破れる量子コンピューターは近いうちには登場しないという仮定に基づき、ハッシュベースの署名は後のソフトフォークに委ねられています。

- **P-521署名:** Olaoluwa Osuntokunは、NISTの曲線secp521r1（P-521）上でのSchnorr署名、
  [BIP32][topic bip32]スタイルの導出、[MuSig2][topic musig]のための実験的なライブラリlibp521を
  Delving Bitcoinに[投稿しました][p521 del]。そして今回、Tim Ruffing、Pieter Wuille、Osuntokunが、
  WaystoneのドラフトとあわせてP-521のSchnorr署名の[BIPドラフト][p521 draft]を公開しました。このドラフトは、
  66 byteの公開鍵と、libp521やHashstoneのドラフトで使われている132 byteのフォーマットではなく131 byteの署名を規定しています。
  [BIP340][]とは異なり、[x-only][topic x-only public keys]エンコーディングは使用せず、
  公開鍵とnonceの点には、完全な点を特定するためのパリティビットが含まれます。

  署名のチャレンジはSHA256の256 bitの出力で、521 bitのスカラーよりもはるかに短くなっています。そのため、
  検証における2つのスカラー倍算のうちの1つで256 bitの数値を使用できます。また、このスキームはバッチ検証も規定しており、
  いずれも性能を向上させます。このBIPは、BIP340と同じく128 bitの古典的セキュリティを目標としています。より大きな曲線は、
  より高いセキュリティレベルを提供するためではなく、楕円曲線の暗号解読の進歩に対する余裕を持たせるためのものです。
  このBIPには、テストベクトル、Pythonのリファレンス実装、および人手によるレビューを受けていない形式仕様が含まれています。

  Osuntokunの投稿では、[BIP32][]の64 byteのHMAC出力は66 byteのスカラーを格納するには小さすぎるため、
  BIP32スタイルの導出を変更する必要があると指摘されています。ドラフトでは、
  MuSig2やFROSTなどのマルチパーティプロトコルを適応させることは可能としつつ、
  それらの安全性証明は、チャレンジハッシュがスカラー群全体に写像されることを仮定している可能性があり、
  再検討が必要だと記しています。この違いを悪用する具体的な攻撃は知られていません。

  Osuntokunは、MuSig2、[閾値署名][topic threshold signature]、[アダプター署名][topic adaptor signatures]を引き続き使用できるよう、
  [耐量子][topic quantum resistance]署名とあわせてより大きな楕円曲線に移行することをBitcoin-Devメーリングリストで[主張しました][p521 ml]。

  Wayscriptでは、P-521の検証1回のコストは、インプットごとの署名操作のバジェットの131単位で（secp256k1は50単位）、
  署名のバイトサイズと一致しています。バッチ検証を使用しない場合、P-521の検証で満たされたブロックの署名検証には、
  現在のワーストケースよりも長い時間がかかります。Wayscriptのドラフトは、
  各P-521署名が自身の検証コストを賄うようにするためにこの増加を受け入れており、
  バッチ検証を使えば、コンセンサスの変更なしにワーストケースの署名検証を現在の水準に戻せると記しています。

- **SHRINCS署名とウォレット:** [BIP363][bip363]のハッシュベースのスキームであるSHRINCS
  （[ニュースレター #421][news421 shrincs]および[ニュースレター #434][news434 shrincs]のセキュリティ分析参照）について、
  署名のサイズと、ステートフルなパスをコンセンサスに含めるべきかどうかに関する議論が続きました。
  署名者がカウンターを確実に保存・更新できる場合、ステートフル署名は最小で548 byteになります。
  同じ公開鍵でのステートレス署名は5,777 byteで、カウンターは不要です。ステートフルなパスでは、
  いずれかのワンタイム鍵が2つの異なるメッセージに署名すると、偽造が可能になる恐れがあります。

  AnchorageのDustin Rayは、カウンターに依存することはBitcoinの署名者には適していないと[主張しました][stateful ml]。
  2台めのマシン、クラウドからの復元、仮想マシンのクローン、2台のデバイスでの同じシードの使用、
  署名からカウンターの保存までの間のクラッシュなど、署名者は日常的に状態をコピーしたり復元したりします。
  ステートレスなフォールバックでこの問題を解決できるのは、状態が失われているか誤っていることをウォレットが把握している場合だけです。
  クローンされたウォレットは状態を持っていますが、それが誤った状態である可能性があります。ステートフル署名の方が安価であるため、
  Rayは、使うべきではないソフトウェアも含め、ウォレットがそれを使うようになると予想しています。Rayは、
  より小さなステートレス署名に労力を注ぐ方が望ましいとしていますが、後に、
  状態の巻き戻りをすでに致命的なものとして扱っているLNノードは、ステートフル署名に適したユーザーであると[書きました][ray stateful]。
  それ以前の議論では、Pieter Wuilleが、ステートフル署名は大多数のウォレットには適さないと[書き][wuille backup]、
  [ニュースレター #435][news435 design]の設計を「SHRINCSバックアップを伴うsecp521r1への移行」と表現しました。Wuilleは、
  ステートフルなパスを削除することには反対しないものの、維持することにも妥当性があると考えています。

  Jonas NickはRayに対し、ステートフルなパスによって[閾値署名][topic threshold signature]がはるかに実用的になる可能性があると
  [返信しました][nick stateful]。Paul Gerhartの[プロトタイプ][shrincs mpc]は、少なくとも3者が正直であるという仮定の下、
  4者共同で152秒かけてステートレス署名を生成しました。Nickは、
  鍵生成と署名の両方で不正な多数派に対して安全な、実用的なステートレスのプロトコルは見たことがないとしています。

  arbedoutは、検証を変更することなく、選ばれた署名者グループが1つの公開鍵の下で通常のSHRINCS署名を生成できるようにする設計、
  CRABSについて[説明しました][crabs del]。これは、鍵素材を配布する信頼できるディーラーを必要とする以前のスキームをベースに、
  鍵のセットアップ時にディーラーをマルチパーティ計算で置き換えることで、日常的なステートフル署名を比較的安価に保つものです。
  現在の成果はセットアップ時に正直な多数派を仮定しており、投稿ではステートレスでのリカバリーは解決済みとはみなされていません。
  ハッシュベース署名の[関連する][prawns reply]閾値署名スキームである[PRAWNS][prawns paper]では、
  グループごとに個別の鍵を準備する代わりに、承認された任意のクォーラムが同じワンタイム鍵のセットを使って署名できます。ただし、
  鍵の再利用を防ぐため、どの2つのクォーラムも少なくとも1人の正直な署名者を共有している必要があります。

  Faycalは、SHRINCSのステートレス署名の内部構造を組み替えることで、署名を約11%小さくし（5,777 byteから5,131 byte）、
  同時に鍵生成、署名、検証に必要な計算もわずかに削減する方法を[説明しました][faycal del]。
  この変更の完全なセキュリティ分析はまだ完了していません。

  署名カウンターはバックアップしてはならないため、バックアップから復元されたSHRINCS鍵では、より大きな5,777 byteのステートレス署名
  [しか作成できません][fruits del]。Sjors Provoostは、復元後も1つのシードでステートフルなパスを維持できるようにする、
  リカバリー用サブアカウントのドラフトを[投稿しました][sjors sub]。復元されたデバイスは、
  自身の新しいサブアカウントでのみステートフルに署名し、それ以外ではすべてステートレスに署名します。

- **P2MR用の`mr()`ディスクリプター:** Jean Pabloは、[BIP360][]のP2MR用の
  [アウトプットスクリプトディスクリプター][topic descriptors]である`mr()`の[BIPドラフト][mr bip]を[投稿しました][mr ml]。
  これは[BIP386][]のスクリプトツリーを受け取り、内部鍵は取りません。マークルルートがwitness programとなります。
  BIP360では、深さゼロのツリーを誰でも使用できるとするルールがなくなったため、ツリーは単一のリーフでも構いません。
  デフォルト（`0xc0`）以外のリーフバージョンについてはBIP386に構文がないため、
  WaystoneやHashstoneのドラフトの`0xc2`リーフを記述するには拡張が必要です。これに対しJosé Airosaは、
  リーフ内の鍵の種類によってそのバージョンが決まるドラフトを[返信しました][airosa mr]。この方式では、
  SHRINCS鍵を含むリーフは、secp256k1鍵のみのリーフとは異なるバージョンを使用します。

  Jean Pabloはまた、いくつかの既存のパーサーが、Taproot用のフィールドに格納された一部のP2MRインプットを拒否することを確認した後、
  P2MRのリーフスクリプトと署名用の[PSBT][topic psbt]フィールドを追加する別の[BIPドラフト][p2mr psbt bip]を
  [投稿しました][p2mr psbt del]。このドラフトが対象とするのは32 byteのx-only鍵のみです。

- **secp256k1からの移行の緊急性:** Tim Ruffingは、2つのAI研究機関が広く使われている暗号技術に弱点を発見したと主張しながら詳細を公開しなかったこと
  （[ニュースレター #435][news435 design]参照）を受けて、Bitcoinをsecp256k1から早急に移行すべきだとする主張を
  Delving Bitcoinに[投稿しました][ruffing urgent]。Ruffingは、量子コンピューターを必要としない深刻な攻撃が存在し、
  それが今後改良される可能性があり、さらに大規模な計算が必要なのは一度だけで、
  その後は各鍵を安価に破れるようになる可能性も十分にあると考えています。鍵を破るのが高速でもある場合、
  攻撃者は支払いが承認される前に秘密鍵を導出できるため、公開鍵をハッシュで隠しても役に立たないかもしれません。Ruffingはまた、
  そのような攻撃の存在を示す最初の公の証拠は、実際の鍵に対してその攻撃が使われることかもしれないと書いています。Pieter Wuilleはこれに[同意し][wuille urgent]、
  最良の汎用攻撃よりも高速な攻撃が存在するなら、それは楕円曲線に悪用可能な構造があることを意味し、
  さらに優れた攻撃が続く可能性が高いと強調しました。Sjors Provoostは、公の声明が迅速な移行を求める根拠になるとは
  [確信していません][provoost urgent]。

- **<!--cross-input-delegation-script-compression-and-sighash-nofee-->インプット間の委任、スクリプト圧縮、`SIGHASH_NOFEE`:**
  Jeremy Rubinは、より大きな署名スキームにおけるブロックスペースと手数料の管理を改善するため、さらにいくつかの提案を行いました。

  - *<!--input-delegation-->インプットの委任:* Rubinは、1つのP2MRインプットが同じトランザクション内の他のインプットを承認できるようにすることを
    [BIPドラフト][cisa bip]で[提案しました][cisa ml]。これにより、大きな耐量子署名をインプットごとに繰り返す必要がなくなります。
    Rubinはその後、この手法をCIGAR（Cross Input Grouped Authentication Reuse）と[名付けました][rubin cigar]。
    Coinjoinのインプットのように、互いに無関係なインプットは署名を共有できません。Abubakar Sadiq Ismailは、
    最も単純な形でこの方法による支払いをすると、まだ使用されていないものも含め、
    ウォレットのアウトプットを第三者に紐付けられる可能性があると[返信しました][ismail cisa]。これに対しRubinは、
    どのインプットが別のインプットを承認しているかをゼロ知識証明で隠す、構想段階のバージョンの概要を示しました。

  - *<!--compression-->圧縮:* Rubinは、P2MRのwitness内のTapleafスクリプトに対する任意のLZ4圧縮を[提案しました][compress ml]。
    今提案するのは、後のリーフバージョンとして導入するよりも、アウトプットタイプの変更の一部として導入する方が効率的だからです。

  - *NOFEE:* Rubinはまた、署名がデフォルトでトランザクション手数料に明示的にコミットするようにし、
    現在の動作を維持するための`SIGHASH_NOFEE` sighashフラグを設けることを[提案しました][nofee del]。Rubinは、
    これによりAnyone-Can-Payの署名とウォレットの手数料の取り扱いの両方がより安全になり、
    [エフェメラルアンカー][topic ephemeral anchors]とも併用できると主張しました。

## リリースとリリース候補

_人気のBitcoinインフラストラクチャプロジェクトの新しいリリースとリリース候補。
新しいリリースにアップグレードしたり、リリース候補のテストを支援することを検討してください。_

- [Bitcoin Core 32.2][]、[31.4][Bitcoin Core 31.4]および[30.6][Bitcoin Core 30.6]は、
  この主要なフルノード実装のメンテナンスリリースです。3つのリリースにはいずれも、
  [ニュースレター #429][news429 tcp]で説明したメモリ枯渇の脆弱性の修正に対する追加の修正が含まれています。
  一部のプラットフォームでは、ピアからのTCP緊急データによって、ノードがアイドル状態の接続を繰り返しチェックし続ける可能性が残っていました。
  バージョン32.2では、`-blockfilterindex`または`-coinstatsindex`を有効にして[assumeUTXO][topic assumeutxo]を使用する
  プルーニングノードで、完全な再インデックスが必要になる可能性のあるバグも修正されました（[ニュースレター #435][news435 index]参照）。
  また、トランザクションのwitnessのメモリ使用量を削減し（[ニュースレター #434][news434 witness]参照）、
  GUIからエクスポートされる未署名トランザクションと手数料の引き上げについて[PSBT][topic psbt]v0を復元しました。
  `-signer`で設定された外部署名ソフトウェアは、引き続きPSBTv2をサポートする必要があります（[ニュースレター #430][news430 psbt]参照）。

- [Core Lightning 26.12][]は、この人気のLNノード実装のメジャーリリースです。チャネルの状態を失った後に
  ユーザーが[HTLC][topic htlc]アウトプットを回収するのを支援する`lightning-hsmtool recoverhtlc`コマンドを追加しました
  （[ニュースレター #432][news432 recoverhtlc]参照）。`xpay`の新しい`maxparts`パラメーターは、
  [マルチパスペイメント][topic multipath payments]で同時に処理できるパーツの数を制限します。このリリースではまた、
  [スプライシング][topic splicing]、[デュアルファンディング][topic dual funding]、アクセス制御の脆弱性も修正されています。
  26.06系で同じセキュリティ修正が最初に含まれたのはバージョン26.06.11で、現在の最新は後述する26.06.12です。プロジェクトはアップグレードを強く推奨しています。

- [Core Lightning 26.12.1][]および[26.06.12][Core Lightning 26.06.12]は、
  ノードの再起動に関する2つの問題を修正するメンテナンスリリースです。1つめは、閉鎖済みチャネルのオンチェーンでの解決がまだ完了していない場合に、
  ノードがメモリとCPU時間を過剰に消費して応答しなくなる可能性があるというものです。2つめは、
  従来の単独ファンディングのプロトコルで開設されたチャネルが、再起動後にピアから最初の`channel_ready`メッセージが届き、
  かつファンディングトランザクションが起動時の再スキャンの対象外となるほど古い場合に、使用できないままになる可能性があるというものです。
  どちらの問題も、データベースを手動で変更することなく、アップグレード後の最初の再起動で解消されます。

- [Eclair v0.14.10][]は、このLNノード実装のセキュリティリリースです。コミットメントトランザクションの手数料を負担するピアは、
  整数オーバーフローを悪用して、チャネルの容量を超える金額のHTLCをEclairに受け入れさせることができました。
  Eclairが以前のコミットメントを失効させると、自身の残高をオンチェーンで請求するための有効なコミットメントトランザクションがなくなります。
  さらに、チャネルデータベースに保存された負の残高によって、Eclairは再起動もできなくなっていました。別のオーバーフローでは、
  [トランポリンノード][topic trampoline payments]が、転送できない支払いのために、
  下流のウォレットとのチャネルの開設や[スプライシング][topic splicing]を行ってしまう可能性がありました。この場合、
  上流のピアがチャネルを強制閉鎖するまで、受信HTLCは保留されたままになります。
  このリリースでは、インタラクティブなトランザクション構築におけるオーバーフローも修正されています。
  プロジェクトはアップグレードを強く推奨しています。

- [LND v0.22.0-beta][]は、この人気のLNノード実装のメジャーリリースです。LNDのネイティブSQLバックエンドを使用するノードは、
  [BOLT12オファー][topic offers]による支払いの受け取りにオプトインできるようになりました（[ニュースレター #435][news435 offers]参照）。
  LNDはまだオファーへの支払いはできません。オファーが無効であっても、ネイティブSQLを使用するすべてのノードには、
  `offers`と`bolt12_invoices`という2つの新しいテーブルが必要です。自動マイグレーションをスキップする運用者は、
  LNDを起動する前に両方のテーブルを作成しなければなりません。ネイティブSQLのノードは、
  0.21.xに[安全にダウングレードすることはできません][lnd 0.22 database]。これとは別に、
  新しいオンチェーンウォレットではSQLiteまたはPostgreSQLを直接使用できるようになりました。
  LNDは、既存のキーバリュー形式のウォレットをこの形式に自動変換することはできません。また、チャネルを開設するには、
  両方のピアが[アンカーアウトプット][topic anchor outputs]をサポートする必要があります（[ニュースレター #434][news434 anchors]参照）。
  既存の静的リモートキー形式およびレガシー形式のチャネルは引き続き使用できます。

- [Rust Bitcoin 0.32.103][]は、Bitcoinのデータ構造を扱うためのこのライブラリのメンテナンスリリースです。
  コインベーストランザクションにwitnessコミットメントが含まれる場合、ブロック内の他のトランザクションが[Segwit][topic segwit]を使用していなくても、
  [BIP141][]で要求される32 byteのwitness reserved valueをチェックするようになりました（[ニュースレター #408][news408 witness]参照）。
  また、難易度調整期間の最後のブロックのタイムスタンプが最初のブロックより早い場合の難易度計算も修正されています。

- [BTCPay Server 2.5.1][]は、このセルフホスト型のペイメントプロセッサーのメンテナンスリリースです。
  組み込みのレポートを実行するには、ユーザーとAPIキーに、レポートの閲覧権限に加えて、その元となるデータに対する権限も必要になりました。
  販売者は、レポートに使用しているロールとAPIキーを確認する必要があります。Greenfield APIは、
  各LNインボイスのプリイメージを、そのインボイスが支払われるまで返さなくなりました。また、インボイスの作成時に、
  Pay Buttonや、BitPay互換APIへの未認証のリクエストで指定された通知URLを無視するようになりました。
  これらの通知に依存している販売者は、ストアのWebhookを使用するか、BitPay APIへのリクエストを認証する必要があります。

## 注目すべきコードとドキュメントの更新

_最近の[Bitcoin Core][bitcoin core repo]、[Core
Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、
[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[Hardware Wallet
Interface (HWI)][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay
Server][btcpay server repo]、[BDK][bdk repo]、[Bitcoin Improvement
Proposals (BIPs)][bips repo]、[Lightning BOLTs][bolts repo]、
[Lightning BLIPs][blips repo]、[Bitcoin Inquisition][bitcoin inquisition
repo]および[BINANAs][binana repo]の注目すべき変更点。_

- [Bitcoin Core #37036][]は、ウォレットのパスフレーズと秘密鍵が`debug.log`に書き込まれる可能性のあるバグを修正しました。
  Bitcoin Core 32.1以降、ノードが`-ipcbind`で起動されている場合、`bitcoin-cli`はデフォルトでプロセス間通信（IPC）を使用します
  （[ニュースレター #399][news399 ipc]参照）。これまでは、IPCのトレースログを有効にすると、
  `walletpassphrase` RPCに渡されたパスフレーズや、`signrawtransactionwithkey` RPCに渡された秘密鍵を含む、
  すべてのリクエストとレスポンスの内容が記録されていました。現在は、各IPC呼び出しの種類のみが記録されます。
  `-debug=1 -loglevel=trace`のような一般的なトラブルシューティング用の設定でもこのログは有効になっていたため、
  これらの設定でIPC経由の`bitcoin-cli`を実行したことがあるユーザーは、`debug.log`を共有する前に、
  秘密情報が含まれていないか確認する必要があります。

- [Bitcoin Core #36481][]は、txidを指定してウォレットの未承認トランザクションを手動で再ブロードキャストできる
  `rebroadcastwallettx` RPCを追加しました。GUIでトランザクションを右クリックし、
  *Rebroadcast transaction* を選択することもできます。これまでは、トランザクションを手動で再ブロードキャストするには、
  トランザクションの16進数表現を取得して`sendrawtransaction` RPCに渡す必要がありました。再ブロードキャストすると、
  ノードがトランザクションの支払人または受取人のいずれかのものであることがピアに[明らかになる][topic transaction origin privacy]可能性があります
  （[ニュースレター #434][news434 rebroadcast]参照）。

- [BIPs #2389][]は、[PSBT][topic psbt]を使用した[サイレントペイメント][topic silent payments]の送信方法を規定する[BIP375][]
  （[ニュースレター #337][news337 bip375]参照）を更新し、[Taproot][topic taproot]インプットで`SIGHASH_DEFAULT`を許可しました。
  これまでBIP375は、計算済みのサイレントペイメントのアウトプットスクリプトを無効にする可能性のある、
  トランザクションのインプットやアウトプットの後からの変更を防ぐため、すべてのインプットで`SIGHASH_ALL`の使用を要求していました。
  Taprootの`SIGHASH_DEFAULT`は、署名ごとに1 byteを節約しながら同じ保証を提供します。また仕様では、
  署名者は`PSBT_IN_SIGHASH_TYPE`フィールドに加えて、既存の署名のsighashタイプもチェックしなければならないことが明確化されました。

- [Core Lightning #9846][]は、バージョン26.12と26.06.11の数十件の修正をmasterブランチに移植しました。
  これには、オンチェーンでの強制執行に関する2つの修正が含まれます。1つは、チャネルの両当事者が異なる`to_self_delay`の値を指定した場合に、
  CLNが無効な[ペナルティトランザクション][topic ln-penalty]を[ウォッチタワー][topic watchtowers]に提供してしまうバグの修正です。
  もう1つは、ピアによる一方的な閉鎖における送信[HTLC][topic htlc]アウトプットについて、回収にかかる手数料がその価値を上回る場合でも、
  CLNが監視を継続するようにするものです。ピアがそのようなアウトプットを請求した場合、
  CLNはプリイメージを抽出し、対応する受信HTLCの決済に使用できます。

- [LDK #5847][]は、ノードが特定の[非公開チャネル][topic unannounced channels]を持っているかどうかをピアが判別できてしまう
  プライバシー漏洩を修正しました。これまで、未知のショートチャネルID（SCID）を含む`channel_update`メッセージをピアが送信した場合、
  LDKはそれを黙って無視していました。しかし、SCIDが非公開チャネルと一致し、かつ送信者がそのチャネルの相手方でない場合には、
  完全なチャネルIDを含むエラーメッセージを返していました。現在は、どちらの場合も黙って無視します。LDKは以前、
  [オニオンメッセージ][topic onion messages]の転送に関する同様のプライバシー漏洩を修正しています（[ニュースレター #429][news429 ldk5314]参照）。

- [LDK #5248][]と[LND #11778][]は、[ブラインドペイメントパス][topic rv routing]におけるダミーホップの処理を改善しました。
  受信者は、導入ノードからの距離を隠すためにダミーホップを追加できます（[ニュースレター #389][news389 dummy]参照）。
  LDKは、暗号化する前にすべての中間ホップのペイロードを同じ長さにパディングするようになり、
  支払人がペイロードの長さの違いを利用してダミーホップと実際のホップを区別することを防ぎます。LDKは以前、
  [オニオンメッセージ][topic onion messages]に影響する同様のプライバシー漏洩を修正しています（[ニュースレター #427][news427 dummy]参照）。
  一方、LNDはダミーホップの転送手数料をゼロに設定するようになりました。これまで、支払人はこれらのホップに対して追加の手数料を支払っており、
  受信者はそれを過払い分として受け取っていました。

- [LND #11739][]は、インボイスと[HTLC][topic htlc]の新しい`PENDING_SETTLE`状態、およびHTLCの`FAILED`状態を
  RPCインターフェースで公開するための`invoices.usestatuspendingsettle`設定オプションを追加しました（[ニュースレター #432][news432 settle]参照）。
  既存のアプリケーションとの互換性を維持するため、このオプションはデフォルトで無効になっています。その場合LNDは、
  決済待ちのインボイスとHTLCを`ACCEPTED`、失敗したHTLCを`CANCELED`として報告します。また、このオプションが有効でない限り、
  `SubscribeSingleInvoice` RPCは決済待ちという途中の状態の更新をスキップします。

- [LND #10889][]は、バージョン0.13.0で`--sat_per_vbyte`に置き換えられ非推奨となっていた`--sat_per_byte`フラグを、`lncli`から削除しました。
  `SendCoins`、`SendMany`、`OpenChannel`、`OpenChannelSync`、`CloseChannel`、`BumpFee`の各RPCは、
  `sat_per_byte`フィールドにゼロ以外の値が設定されている場合、エラーを返すようになりました。
  アプリケーションは代わりに`sat_per_vbyte`を使用する必要があります。どちらのフィールドもすでに手数料率をsat/vbyteで表していたため、
  数値の変換は不要です。

- [LND #10584][]と[#11786][lnd #11786]は、[PSBT][topic psbt]の相互運用性を改善しました。1つめは、
  `FinalizePsbt` RPCが[BIP32][]の導出パスを使用して、P2WSH[マルチシグ][topic multisignature]アウトプットなど、
  ウォレットのUTXOデータベースで追跡されていないアウトプットを使用するインプットに署名できるようにします。
  `SignPsbt` RPCは、各インプットに関連付けられたすべての導出パスをチェックし、重複した署名の追加を避けるようになりました。
  2つめは、LND v0.22.0-betaの`FundPsbt` RPCが、新しく作成した[Taproot][topic taproot]のお釣り用アウトプットについて、
  マスター鍵のフィンガープリントのバイト順を逆にしていたバグを修正しました。
  このバグにより、外部署名者がそれらをお釣りとして認識できない可能性がありました。

- [LND #11883][]は、切断しないままゴシップクエリに応答しなくなったピアが、
  [チャネルアナウンスメント][topic channel announcements]の初期同期を停止させる可能性のあるバグを修正しました。
  LNDは同期の完了を待っている間、次に予定された同期の試行（デフォルトでは最大1時間後）まで、
  他のピアにルーティング情報の更新を要求しませんでした。現在は、クエリが5分間進展しない場合、別の適格なピアに切り替えます。
  LNDは以前、無効またはサイズが大きすぎるレスポンスに関する同様の問題を修正しています（[ニュースレター #425][news425 gossip]参照）。

{% include snippets/recap-ad.md when="2027-01-05 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="37036,36481,2389,9846,5847,5248,11778,11739,10889,10584,11786,11883" %}
[qr workshop]: /en/workshops/#wallet-workshop
[bitcoin park]: https://bitcoinpark.com/
[qr workshop form]: https://docs.google.com/forms/d/e/1FAIpQLSch2rngo9uDuupxGNVKRrQDpESzTjcipPkNXv5dhk0JeKwGPQ/viewform
[jp frost ml]: https://groups.google.com/g/bitcoindev/c/oNNtHhP3X58
[jp frost delving]: https://delvingbitcoin.org/t/bip-draft-psbt-fields-for-bip-445-frost-signing/3720
[jp frost bip]: https://github.com/jeanpablojp/bips/blob/frost-psbt/bip-frost-psbt.mediawiki
[news435 frost]: /ja/newsletters/2026/12/11/#bips-2070
[licash del]: https://delvingbitcoin.org/t/licash-ecash-with-a-unilateral-exit-to-bitcoin/3742
[licash paper]: https://github.com/lichenbtc-org/licash/blob/5c81a14307ae131188163e97e212a219792b5b9e/paper/licash.pdf
[licash repo]: https://github.com/lichenbtc-org/licash
[babe del]: https://delvingbitcoin.org/t/variable-payout-amounts-for-babe-as-applied-to-lichen/2963
[news428 lichen]: /ja/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2-2
[pqsb del]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228
[pqsb paper]: https://github.com/EspressoSystems/PQSB/blob/main/Paper/introspection-pqsb.pdf
[pqsb repo]: https://github.com/EspressoSystems/PQSB
[pqsb stopgap]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228/3
[news386 hash sigs]: /ja/newsletters/2026/01/02/#bitcoin
[news396 binohash]: /ja/newsletters/2026/03/13/#bitcoin
[witproof ml]: https://groups.google.com/g/bitcoindev/c/TRghxgpNc94
[witproof bip]: https://github.com/jeanpablojp/bips/blob/witness-inclusion-proofs/bip-witness-inclusion-proofs.md
[witproof del]: https://delvingbitcoin.org/t/witness-transaction-inclusion-proofs-keeping-one-format/3886

[p521 del]: https://delvingbitcoin.org/t/exploring-p-521-for-bitcoin-bip-32-schnorr-and-musig2/3723
[p521 ml]: https://groups.google.com/g/bitcoindev/c/jDDOx4V9ABo/m/5tt6zdJGCQAJ
[bip c2]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md
[bip c2 assume]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#implementation-assumption
[bip c2 ref]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#reference-implementation
[bip363]: https://github.com/bitcoin/bips/pull/2407
[news421 shrincs]: /ja/newsletters/2026/09/04/#shrincs-bip
[news434 gsr]: /ja/newsletters/2026/12/04/#tapleaf-0xc2-great-script-restoration
[news434 shrincs]: /ja/newsletters/2026/12/04/#shrincs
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
[news435 design]: /ja/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade-bitcoin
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
[gm risk]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/72
[mc keys]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/103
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
[news408 witness]: /ja/newsletters/2026/06/05/#rust-bitcoin-6250
[news429 tcp]: /ja/newsletters/2026/10/30/#bitcoin-core-36665
[news430 psbt]: /ja/newsletters/2026/11/06/#bitcoin-core-36539
[news432 recoverhtlc]: /ja/newsletters/2026/11/20/#core-lightning-9730
[news434 anchors]: /ja/newsletters/2026/12/04/#lnd-11422
[news434 rebroadcast]: /ja/newsletters/2026/12/04/#linking-addresses-to-nodes-through-wallet-rebroadcast
[news434 witness]: /ja/newsletters/2026/12/04/#bitcoin-core-36895
[news435 index]: /ja/newsletters/2026/12/11/#bitcoin-core-36948
[news435 offers]: /ja/newsletters/2026/12/11/#lnd-11713
[LDK #5847]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5847
[LDK #5248]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5248
[news399 ipc]: /ja/newsletters/2026/04/03/#bitcoin-core-32297
[news337 bip375]: /ja/newsletters/2025/01/17/#bips-1687
[news429 ldk5314]: /ja/newsletters/2026/10/30/#ldk-5314
[news389 dummy]: /ja/newsletters/2026/01/23/#ldk-4152
[news427 dummy]: /ja/newsletters/2026/10/16/#ldk-5087
[news432 settle]: /ja/newsletters/2026/11/20/#lnd-11555
[news425 gossip]: /ja/newsletters/2026/10/02/#lnd-11173
