---
title: 'Bitcoin Optech Newsletter #434'
permalink: /ja/newsletters/2026/12/04/
name: 2026-12-04-newsletter-ja
slug: 2026-12-04-newsletter-ja
type: newsletter
layout: newsletter
lang: ja
---
今週のニュースレターは、Bitcoinの耐量子署名を優先するという9人の開発者による共同声明や、
UTXOセットのSTARK証明、鍵やスクリプトがすでにオンチェーンで公開されているアウトプットの調査のまとめ、
ウォレットの再ブロードキャストを介してアドレスとノードを紐付ける攻撃について掲載しています。
また、Bitcoinのコンセンサスルールの変更に関する提案と議論、新しいリリースとリリース候補の発表、
人気のBitcoin基盤ソフトウェアの注目すべき更新について解説する恒例のセクションも含まれています。

## ニュース

- **<!--joint-statement-on-post-quantum-signature-prioritization-->耐量子署名の優先順位付けに関する共同声明:**
  Pieter Wuilleは、9人の開発者が署名した声明をDelving Bitcoinに[投稿しました][pq statement]。
  この声明では、署名者らがBitcoinで[耐量子][topic quantum resistance]署名を利用可能にすることを最優先事項としていることを表明しています。
  署名者はAntoine Poinsot、Cory Fields、Greg Sanders、Jonas Nick、Matt Corallo、Michael Ford、
  Mark "Murch" Erhardt、Pieter Wuille、Tim Ruffingです。彼らは個人として署名しており、
  いかなる組織やプロジェクトを代表するものではないと記しています。

  署名者らは、ユーザーが楕円曲線暗号のみに依存することなくBitcoin上で安全に取引できるようにする一連の提案を、
  2027年1月末までに草案化することを目指しています。これらの提案には、耐量子署名スキーム、
  それをBitcoin Scriptに統合する方法、および少なくとも1つの新しいアウトプットタイプが含まれる予定です。
  声明では、これは耐量子署名の既存のBIPドラフトと、
  アップグレードパスに関する広範な議論（ニュースレター[#421][news421 shrincs]および[#425][news425 pqout]参照）
  の上に成り立つものだとしています。

  声明では、優先度の引き上げと時間軸の前倒しは、「米国政府が12月2日に言及した発見」を含む最近の出来事に起因すると述べられています。
  署名者らは、具体的な攻撃を認識しておらず、非公開の情報も持っていないと記しています。

- **<!--stark-proof-of-the-utxo-set-at-block-972-500-->ブロック972,500時点のUTXOセットのSTARK証明:**
  l-henriは、ブロック972,500時点のUTXOセットに対する1.6 MBのSTARK証明について
  Delving Bitcoinに[投稿しました][lh stark]。この証明は、ブラウザ上で約0.5秒で検証できます。STARKは、
  ある計算が正しく実行されたことを示す簡潔な証明です。l-henriによると、この証明は次の2点を示しています。
  1つめは、ジェネシスブロックからのヘッダーチェーンが記載どおりのchainwork（累積作業量）を持ち、
  Bitcoin Coreのヘッダールールに従っていることです。ただし、タイムスタンプが未来すぎるものを禁じるルールは対象外です。
  2つめは、Bitcoin Coreが高さ935,000に対してハードコードしている
  [assumeUTXO][topic assumeutxo]スナップショットを起点にして
  ブロック935,001〜972,500をリプレイした際に得られるUTXOセットの`hash_serialized`が、
  Bitcoin Coreが計算する値と一致することです。リプレイはこのスナップショットから始まるため、
  この結果はスナップショットを読み込むのと同じ信頼に依存しており、ジェネシスから完全に導出された証明ではありません。
  ZeroSyncは以前、ヘッダーチェーンのSTARK証明を実証しています（[ニュースレター #269][news269 zerosync]参照）。

  Bitcoin Coreの`assumevalid`設定と同様に、この証明はスクリプトや署名を検証しません。
  l-henriは後に、`assumevalid`とは異なり、[BIP68][]の相対タイムロックの強制や、
  P2SHおよびwitnessの署名操作のブロック制限への計上も行なっていないと[補足しました][lh stark fix]。
  Lean 4（形式検証言語）を用いて機械的に検証された証明により、制約がルールのLean仕様を強制していることを示しています。
  ただし、その仕様はBitcoin Coreのコードと等価であることが証明されているわけではなく、
  Bitcoin Coreのコードとの間で差分ファジングを行うことで検証されたものです。また、この証明は、
  再帰的に使用される場合も含め（[ニュースレター #425][news425 snark]参照）、
  基盤となる証明システムの健全性を前提としており、現時点では外部レビューを受けていません。

  l-henriは、Bitcoin Coreがこのような証明によって裏付けられたスナップショットを読み込み、
  バックグラウンド検証をスキップできるようにするパッチを試す予定です。しかし、それには異論が出ると予想しており、
  まず意見を求めました。Anthony Townsは、ソフトフォークは一般的に完全なブロックの検証ルールに変更を加えるものであるため、
  フルブロックの検証に関する証明よりも、UTXOセットの更新に関する証明の方が、
  より長く有用であり続けるだろうと[主張しました][towns stark]。Townsはまた、
  Bitcoin CoreがUTXOセットのマークル化したハッシュを出力すべきかどうかを[問いかけました][towns stark hash]。
  これに対しl-henriは、それによりコインごとの包含証明および非包含証明や、
  スナップショットをチャンク単位で検証することが可能になると[回答しました][lh stark hash]。

- **<!--census-of-exposed-outputs-->公開済みアウトプットの調査:** duncan0kは、
  ブロック975,019時点のUTXOセットの調査結果をDelving Bitcoinに[投稿しました][exposed del]。
  この調査は、公開鍵またはスクリプトがすでにオンチェーンで公開されているアウトプットに保持されている金額を集計したものです。
  この調査は、公開済みアウトプットを4つのレベルに分類するBIP362ドラフト（[BIPs #2294][]）の著者による提案に続くものです。
  4つのレベルとは、[BIP360][]で説明されている長期の公開を示す`EXPOSED_AT_REST`、
  同じくBIPで定義されている短期の公開を示す`EXPOSED_ON_SPEND`、
  すべての使用パスで有効な耐量子署名を必要とするアウトプットを示す`NOT_EXPOSED`、
  そしてスクリプトのセマンティクスを推定できなかったアウトプットを示す`UNDETERMINED`です。

  この調査では、ブロック高975,019までのすべてのUTXOが対象となりました。調査によると、
  UTXOセットの金額の35.6%、合計7,164,754.12 BTCが、公開鍵またはスクリプトがすでに公開されているアウトプットにあります。
  このうち1,937,232.46 BTCは、アウトプットに公開鍵がそのまま含まれるP2TR、
  P2PKおよびベアマルチシグのアウトプットにあり、残りは、
  鍵またはスクリプトがオンチェーンで公開されたことで集計対象となったP2PKH、P2WPKH、P2SHおよびP2WSHのアウトプットにあります。
  これらの数値は、UTXOセット内のさまざまなハッシュを取り出し、
  指定されたブロック高までにオンチェーンで公開されたすべてのスクリプトまたは鍵と比較することで得られました。
  採用された手法の詳細については、[リポジトリ][exposed repo]を参照してください。

  duncan0kは、この調査の集計値はBIP362で示されている`EXPOSED_AT_REST`の分類とは異なると指摘しました。
  また、集計されなかったアウトプットの一部は`UNDETERMINED`に分類されるため、
  集計されなかったアウトプットの数はドラフトの`EXPOSED_ON_SPEND`の分類と一致しないとも述べました。

- **<!--linking-addresses-to-nodes-through-wallet-rebroadcast-->ウォレットの再ブロードキャストによるアドレスとノードの紐付け:**
  Abubakar Sadiq Ismailは、Pol Espinasaと考案した攻撃についてDelving Bitcoinに[投稿しました][ismail rebroadcast]。
  この攻撃は、Bitcoin Coreのウォレットの再ブロードキャストを利用して、アドレスと、
  そのアドレスを追跡しているウォレットを持つノードのIPアドレスを紐付けるものです。通常、
  ノードは自身のmempoolにすでにあるトランザクションを新たに接続したピアにアナウンスしませんが、
  Bitcoin Coreのウォレットは、自身が送受信した未承認トランザクションを12〜36時間ごとに再アナウンスします。
  攻撃者は、すぐには承認されそうにない手数料率で対象アドレスに少額の支払いをします。すると、
  そのアドレスを追跡しているウォレットが後でその支払いを再ブロードキャストします。その後、攻撃者は、
  各候補ノードに新しいピアを接続し、どのノードがそのトランザクションをアナウンスするかを確認します。
  この漏洩の可能性は2014年から知られていました（[Bitcoin Core #3828][]および[ニュースレター #64][news64 rebroadcast]参照）。
  Ismailがregtestで行ったシミュレーションでは、30回の試行すべてで正しいノードが特定でき、
  コストはトランザクションあたり約300〜570 satと推定されています。

  Ismailは、この攻撃は、監視専用ウォレットや、Sparrow、Specter Desktop、Liana、JoinMarket、
  Eclairなどのソフトウェアが使用するウォレットを含む、あらゆるBitcoin Coreウォレットに対して機能すると指摘しました。
  また、再ブロードキャストは、最初に[プライベートブロードキャスト][topic transaction origin privacy]で
  送信されたトランザクションであっても、再ブロードキャストの際にはそれが適用されないこと、
  そして[Tor][topic anonymity networks]とクリアネットの両方のピアを持つノードは
  クリアネットのIPアドレスを露呈してしまうことも指摘しました。

  `-walletbroadcast=0`を設定すると再ブロードキャストは停止しますが、
  ウォレット自身のトランザクションの最初のブロードキャストも無効になります。
  現在、より限定的な変更を提案する3つのPRが公開されています。これらは相互に排他的ではありませんが、
  ウォレットが受信したトランザクションの再ブロードキャストを停止すべきかどうかについては
  開発者の間で意見が分かれています。Ava Chowによる[Bitcoin Core #36482][]は、
  ノードのmempoolにまだ存在しないトランザクションのみを再ブロードキャストするように変更することが提案されています。
  Martin Zumsandeは、攻撃者は依然として[置換][topic rbf]機能を利用して、
  mempoolから仕込まれたトランザクションを削除しつつ、ウォレット側では依然として有効なトランザクションとして残すことで、
  再ブロードキャストを誘発できる可能性があると[指摘しました][zumsande rebroadcast]。Zumsandeは、
  自身の[Bitcoin Core #36398][]と、Chowの[Bitcoin Core #36481][]を追加することを提案しました。
  前者は、自身のウォレットのインプットを使用しないトランザクションをウォレットが再ブロードキャストしたり、
  ノードのmempoolに再追加したりするのを停止するもので、後者は、受信者が手動で再ブロードキャストできるよう
  `rebroadcastwallettx`というRPCとGUI操作を追加するものです。Chowは以前、
  ZumsandeのPRに[異議を唱えていました][chow rebroadcast]。その理由は、
  受信したトランザクションを再ブロードキャストすることは、それらの承認を助けたり、
  [CPFP][topic cpfp]による手数料の引き上げに必要な親トランザクションをノードのmempoolに残しておけるという利点があるためです。Chowは代わりに、ノードがウォレットと無関係なトランザクションも
  再ブロードキャストすることを提案しました（[ニュースレター #148][news148 rebroadcast]参照）。

## コンセンサスの変更

_Bitcoinのコンセンサスルールの変更に関する提案と議論をまとめた月次セクションです。_

- **BIP54の議論の続き**: 先月の[コンセンサスクリーンアップ][topic consensus cleanup]
  ソフトフォーク（[BIP54][]）の[まとめ][news430 bip54]に続いて、LearnBitcoin.comは、
  BIP54が制限する[タイムワープ][topic time warp]のブロックタイムスタンプの継ぎ目に関する
  メインネットの測定結果を[公開しました][lb delving grace]。ブロック973,728までのすべての難易度調整において、
  期間の最初のブロックが前の期間の最後のブロックより早い時刻になっていたケースはわずか10件でした。
  最も大きな乖離は2012年10月のブロック203,616での1,127秒でした。2015年以降では、ブロック812,448での43秒です。
  7,200秒の許容範囲に近づくものはありません。継ぎ目のリストは[CSVファイル][time warp seams]として公開されています。
  Antoine Poinsotは、BIP54のタイムワープルールをすべてのブロックに適用するようパッチを当てたメインネットのヘッダー同期で、
  このワーストケースの数値を[再現しました][ap delving grace]。ワーストケースのブロック203,616もこのルール検証を通過しました。

  Antoine Riardは、libbitcoin-systemがBIP54の変更の完全なリストを実装したことを
  [指摘しました][ar delving libbitcoin]（[libbitcoin-system #2149][libbitcoin bip54]、11月3日にマージ）。
  Bitcoin Coreの実装と比較・レビューする作業を今後のタスクとして挙げています。Riardは、
  前のブロックより最大7,200秒早いことを許容する難易度調整ブロックのルールによって、
  直前のブロックのタイムスタンプを設定する者が、特定のマイナーが生成する次のブロックを無効にできるのではないか
  という[懸念を提示しました][ar delving mtp]。彼は、こうしたピニング攻撃を行うには過半数のハッシュレートが必要であり、
  セルフィッシュマイニングと組み合わせられる可能性があるものの、BIP54の妥当性が揺らぐことはないだろうと述べています。
  これに対しLearnBitcoin.comは、このルールはMTP（median time past）からではなく
  直前のブロックのタイムスタンプから測定されること、
  そしてノードはすでに2時間以上先のタイムスタンプを持つブロックを拒否する仕組み（同じマージン）を備えていると[返答しました][lb delving mtp]。
  2つのノードの時計が一致している限り、正直にタイムスタンプが付与された次のブロックは、
  そのノードが受け入れた任意の前のブロックに対してこのルールを通過します。また、
  Bitcoin Coreのブロックテンプレートはすでにより厳格で、難易度調整ブロックの最小時刻は
  前のブロックの時刻から600秒を引いた値（[BIP94][]の値）となっています。

- **Tapleaf 0xc2とGreat Script Restoration**: Julian MoikとRusty Russellは、
  [Taproot][topic taproot]の2つめのリーフバージョンとなるリーフ0xc2を規定する5つの文書の概要を
  Bitcoin-Devメーリングリストに[投稿しました][ju ml gsr]。この提案は、レガシースクリプト、Segwit v0、
  Tapleaf 0xc0のスクリプトには変更を加えません。これは、[ニュースレター #399][news399 gsr]で取り上げた
  [BIP440][]と[BIP441][]の取り組みを、5つの文書からなる構成に更新したものです。BIP440は、
  [BIP342][]の署名操作のバジェットを（ウェイトに基づく）トランザクション全体に対するバジェットに一般化しています。
  最新のドラフトでは、すでに独自の署名制限を持つインプットのウェイトは、このvaropsバジェットには寄与しないようになっています。
  また、実行されるすべてのopcodeとデータプッシュに固定のコストが課されます。
  [再利用可能なマクロ][gsr macros]を導入することで、スクリプト内で繰り返される命令シーケンスを一度だけ宣言できるようになります。
  各参照は実行前に展開されるため、スクリプトはそれらの命令が最初からインラインで書かれていたかのように実行されます。
  トランザクション全体のバジェットに対して、各操作に固定コストを課す仕組みが、マクロで圧縮されたスクリプトの安全性を担保します。
  つまり、マクロに含まれるすべての操作に対してコストが支払われることになり、その検証コストは、
  リーフ0xc0を含む既存のスクリプトで許容しているワーストケースの範囲内に収まります。

  BIP441では、Bitcoin 0.3.1で無効化された15個のopcodeを復元し、数値を任意の長さの符号なし整数として扱えるようにし、
  スタックの制限を引き上げます。`OP_TX`は、支払いを行うトランザクション、使用されるアウトプットおよび
  Taprootのコンテキストから選択したフィールドをスタックにプッシュします。これらの拡張プリミティブによって、
  新しい暗号技術が追加されるわけではありません。`OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）と
  `OP_TWEAKADD`は、[BIP348][]と[BIP449][]で定義された名前、値、セマンティクスを維持し、
  `OP_BYTEREV`はスタック要素のバイト順を反転させます。彼らは、このセットにより再帰的なものを含む
  一般的な[コベナンツ][topic covenants]を表現できるほか、
  耐量子計算機暗号へのフォールバックとして、ハッシュベースの署名をスクリプトで検証することも可能になります。
  ただし、その用途ではkeypathによる使用を無効にする必要があります。彼らは、
  5つの文書すべてを1つのソフトフォークとして一緒にアクティベートすることを提案しました。
  更新されたスクリプト復元の提案は、リーフ0xc0で[`OP_CHECKTEMPLATEVERIFY`][topic op_checktemplateverify]、
  [CSFS][topic op_checksigfromstack]、または`OP_TEMPLATEHASH`（[BIP446][]）が
  アクティベートされる環境とも互換性を保っています。仕様は[gsr-fullブランチ][gsr specs]にあり、
  それらを実装したフォークは[bitcoin-gsr][gsr fork]です。

  また、潜在的なリスクとしてMEV（Miner Extractable Value）を挙げました。オンチェーンの取引所や
  オークションのように、共有コントラクトの結果がトランザクションの順序に依存する場合、
  マイナーはその順序を選ぶことで利益を得られる可能性があり、これは大規模で高度なマイナーに有利に働きます。
  さらに、[BIP443][]と[BIP345][]で提案されているように、複数のインプットが主張する金額を検証時にチェックできるような
  opcodeを導入すべきかどうかも問いかけました。以前のバージョンでは、
  後続のopcodeが可変個のスタックアイテムを受け取れるようにする`OP_MULTI`が提案されていました。これにより、
  スクリプトはループ処理や`OP_VAULT`スタイルの遅延検証なしにインプットの合計を計算できます。今回の概要では、
  このopcodeは未解決の課題として残されています。

- **signetでのLN-Symmetryチャネル**: AaronZhangは、Bitcoin Inquisition 29.4で
  `OP_TEMPLATEHASH`が有効になったことを受けて、（アリス/ボブ/キャロルの3者間の）
  [LN-Symmetry][topic eltoo]チャネルの3回目の実験についてDelving Bitcoinに[投稿しました][az delving eltoo]。
  彼は、Greg Sandersの[BOLTドラフト][eltoo bolt]（[ニュースレター #390][news390 eltoo]参照）の
  スクリプトを[signet][topic signet]上で使用しました。使用したのは、`OP_TEMPLATEHASH`（[BIP446][]）、
  `OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）、`OP_INTERNALKEY`（[BIP349][]）です。
  アップデート用のリーフは10 byteで、アップデート用のウィットネスは143 byte固定です。
  彼は意図的に古い状態を公開し、より新しいアップデートがそれを置き換え、間の状態はスキップされました。
  `OP_TEMPLATEHASH`がトランザクションのテンプレートハッシュをスタックに置くため、
  ウィットネスがハッシュを提供しなくても、CSFSはそれに対する署名を検証できます。彼は、
  これは鍵が1つでHTLCもない、単なる実験目的のチャネルであると指摘しました。

- **<!--quantum-landmines-and-vulnerable-coin-auctions-->量子地雷と脆弱なコインのオークション**:
  Cory Fieldsは、レガシーアウトプットに対する[耐量子][topic quantum resistance]ルールについての思考実験を
  Bitcoin-Devメーリングリストに[投稿しました][cf ml landmines]。ソフトフォークの仕組みについては
  別の機会に詳述するとしています。Q-day（量子コンピューターが実用的な脅威となる日）以降、
  レガシーなアウトプットの使用には、それに見合う量子安全な担保を持ち込む必要があります。Q-day以前に、
  所有者は、少額の資金を保持する量子安全なアウトプットの中に、レガシー鍵の知識の証明を隠しておきます。
  レガシーアウトプットを使用する攻撃者は自身の担保を追加しなければならず、その証明を示せない場合、
  一定期間のタイムアウト（例として30日）を待つことになります。タイムアウト期間中に所有者が証明を明かせば、
  所有者はレガシーのコインと攻撃者の担保の両方を取得できるという仕組みです。
  彼は、この仕組みが罠（地雷）を仕掛けるインセンティブとなり、脆弱なコインの総数を外部から観測できなくすると指摘しました。
  また、タイムアウト後に攻撃者がレガシーコインを送金する際のオークションについても概略を示しました。これには、
  彼がNeha Narulaによるものとしたダラーオークションも含まれます。具体的な設計についてはまだ決定していません。

  これに対しConduitionは、地雷を仕掛けられる人はそもそもコインを移動させることもできたはずなので、
  罠を仕掛けることをインセンティブとするのは不適切であると[返答しました][cd ml landmines]。Phlebasは、
  所有者の同意のないオークションは実質的にコインの没収にあたると[指摘しました][ph ml landmines]。
  Phlebasは、Fieldsのアプローチは[Hourglass][news395 hourglass]よりも好ましいものの、
  不必要な複雑さを加え、レガシーコインの所有者に身元を明かすことを強いる可能性があると書きました。

- **<!--post-quantum-recovery-framework-->耐量子リカバリーフレームワーク**: Tadge Dryjaは、
  楕円曲線のセキュリティが破られた場合に既存のアウトプットに新たな使用条件を追加する
  コンセンサス変更のためのフレームワークをDelving Bitcoinに[投稿しました][td delving recovery]。
  彼が最も関心を持っていたのは、ユーザーがQ-day以前に何もしていなかった場合でも機能し、
  かつリカバリー方法がどの耐量子アウトプットタイプを選ぶかに依存しないようなスキームでした。
  ハッシュされてアウトプットに隠された鍵やスクリプト、[BIP32][]のxpub、
  あるいはTaprootの内部鍵といった偶発的な秘密（accidental secret）は、
  楕円曲線のセキュリティが保たれている間はコインの制御権を失うことなく公開できるデータですが、
  実際には公開されていないことが多いものです。シードなどの本質的な秘密（essential secret）は、
  それ単体で資金の制御権を付与するものです。
  BIP32は2012年のものなので、2009〜2011年のP2PKアウトプットにBIP32の導出を要求すると、
  それらのアウトプットは使用不可能になります。彼はジレンマがあると説明しました。
  本質的な秘密を要求すると一部のコインが破壊されてしまい、偶発的な秘密を受け入れると一部のコインが盗まれる可能性があります。
  いずれかの秘密を受け入れる（論理和）設計は盗難に対して脆弱となり、偶発的な秘密のみの場合と同じになり、
  両方を要求する（論理積）設計は破壊に対して脆弱となり、本質的な秘密のみの場合と同じになります。
  彼が提案した緩和策の1つは期間（era）を設ける手法です。
  これはQ-dayから2年後までは本質的な秘密の証明を、その後は偶発的な秘密を求めます。
  偶発的な秘密の下では、すべての署名者が暗号解読可能な量子コンピューターを持っている場合、
  2-of-3のP2WSHは1-of-3になります。

  duncan0kは、ブロック975,019の調査（上記の項目を参照）の切り口を変えた結果を[返信しました][d0k delving recovery]。
  この調査では全体の35.6%をP2TRが占めていたものの、それを除外して集計すると、
  オンチェーン上に鍵やスクリプトが既に公開されているアウトプットは47,351,492件あり、
  その合計額は6,942,209 BTC（未使用の20,109,207 BTCのうち34.5%）にのぼります。
  P2TRについては別途集計されており、アウトプット鍵はオンチェーンにありますが、
  内部鍵やスクリプトツリーはスクリプトパスで使用されるまでオンチェーンに現れません。

- **SHRINCSのセキュリティ分析**: Mikhail Kudinovは、
  SHRINCSドラフトを扱ったスレッド（[ニュースレター #421][news421 shrincs]参照）で、
  そのスキームの最初の[セキュリティ分析][shrincs analysis]をBitcoin-Devメーリングリストに[投稿しました][mk ml shrincs]。
  本論文では、署名を偽造できる者は、スキームの基盤となるハッシュ関数（論文ではSHA256）も破ることができると論じています。
  ステートフル署名とステートレスなフォールバックは単一の公開鍵と同じハッシュ関数を共有するため、
  両者を個別に検証してから合算することはできません。署名者がステートフルなツリーの形状を決定できる以上、
  この議論はあらゆるツリー形状をカバーする必要があります。提案されたパラメーターについて、
  古典コンピューターに対して証明されたセキュリティは121.4〜122.7 bitとされています。
  彼は、両方式で共有される1つのステップについて、より厳密な上界を示すと、
  一般的な上界と比較してステートレスパスの古典的な数値に34 bit分が加算されると書きました。
  量子コンピューターに対しては、約2^58.0〜2^59.2回のハッシュ計算で証明による保証は成立しなくなります。
  これらの数値は3つの未証明の仮定に基づいており、彼はドラフトが十分な外部レビューを受けていないと記しています。
  Kevは、機械検証可能な形式でこの証明を書き直す作業（[Security-Analysis #1][shrincs lean]）を進めています。

- **<!--post-quantum-signatures-on-the-stack-->スタック上の耐量子署名**: Conduitionは、
  520 byteのスタック要素の制限と耐量子署名についてDelving Bitcoinに[投稿しました][c delving stack]。
  現在利用可能なスキームのうち、同種写像（isogeny）以外に520 byteに収まるものはありません。
  彼が書き直し中だと述べた[BIPドラフト][shrincs stack bip]は、`CHECKSIG`系のopcodeを再定義し、
  スタック要素の制限を6 kBに引き上げる[Tapscript][topic tapscript]のバージョンを追加するものです。
  懸念はサービス拒否攻撃（DoS）のリスクです。スクリプト内で大きな要素を複製したりハッシュしたりすることで、
  520 byteの制限下では不可能だったレベルまで検証コストが増加する可能性があります。
  彼は考えられる選択肢として、署名を現在の制限内に収まるよう分割する、一部のopcodeでサイズ超過の要素を拒否するようにする、
  インタープリターを最適化する（例: [Bitcoin Core #36721][]）、[BIP440][]のvaropsバジェットを使用する、
  または署名を別のスタックに配置する、といった手法を挙げました。Anthony Townsは、
  Tapscriptの制限自体を引き上げれば回避策は不要であるため、署名の分割は不要な対応であると指摘しました。
  また、スクリプトが複雑なデータを扱う必要がある場合にはvaropsを用いるのが望ましいという見解を[示しました][aj delving stack]。
  Julian Moikは、完全な復元のデータサイズが大きすぎる場合、耐量子署名用のリーフは
  BIP440のみに依存する形をとってはどうかと[提案しました][ju delving stack]。つまり、リーフ0xc2を導入し、
  スタックの制限を引き上げた上で、opcodeの復元は後回しにするというものです。Pieter Wuilleは、
  コンセンサス、ウォレット、ワークフローの変更をできるだけ少なくすべき短期的なフェーズと、
  その後の移行とを[区別しました][pw delving stack]。短期フェーズにおいては、
  署名の分割は非効率であり、特定のopcodeをブラックリスト化するだけで十分であるとしました。
  現実的なポリシーでは署名を複製したり、ハッシュしたり、あるいは等価性チェックを行ったりする必要がないためです。

- **監視専用ウォレットとステルスアドレスのためのNAEST**: nazirkは、
  FAEST署名のAESステップを複数回実行する方法であるNAESTの紹介をDelving Bitcoinに[投稿しました][nz delving naest]。
  彼はこれを[SHRINCS][news421 shrincs]のステートレス署名の代替として提案しました。これは、
  そのスキームの公開鍵のフォーマット方法の変更も意味します。なお、
  この新しい鍵を使用するBitcoinスクリプトのエンコーディングについては定義されていません。
  彼が言及した[FAEST v3仕様][faest spec]では、署名者はAES鍵の知識を証明します。
  このスキームはステートレスで、1つの鍵でカウンターを追跡することなく繰り返し署名できます。
  監視専用ウォレットの場合、このスキームではAESを2回実行し、その中間結果を閲覧鍵として共有します。
  これにより、別のデバイスが受信した支払いを認識できる一方、使用には依然として元の秘密が必要です。彼は、
  その署名を約7,210 byteと見積もりました。これは、比較対象とした5,170 byteのFAEST署名より約39%大きくなります。
  閲覧鍵を知っている人は誰でも、そのウォレットのアドレスを認識できます。彼はこの1段階の構成を[BIP32][]と比較し、
  機能が限定的であると指摘しました。つまり、1つの閲覧鍵でそのルート配下のすべてのアドレスを閲覧でき、
  それ自体で閲覧や送金が可能なサブツリーは作成できないということです。さらにネストの階層を増やすことで、
  ブランチが独自の子を持てるような構成も考えられます。ステルス版では支払いごとに新しい鍵を使用します。
  これは[BIP352][]のサイレントペイメントに近い仕組みですが、支出者が各支払いにデータを含めることで、
  受信者がどの鍵が使われたかを特定できる点が異なります。このステルス版の署名は約8,570 byteです。
  このデータは、採用する鍵カプセル化メカニズム（KEM）によってサイズが決まる暗号文であり、
  署名の一部ではなく新しいアウトプットごとに付随します。

  これに対しConduitionは、誰かに閲覧鍵を渡すと、
  その人は通常のFAEST鍵を保持しているかのように署名できるようになると[指摘しました][c delving naest]。
  彼は、公開鍵のエンコーディングがAESステップの繰り返し回数を記録するのであれば、これは安全であると書きました。
  Jonas Nickは、NAESTは独立した提案にすべきだと[返答しました][jn delving naest]。
  なお、SHRINCSのステートレス署名は5,777 byteで、すでに証明のドラフトがあります。彼の計算では、
  NAESTの署名はそれぞれ25%および48%大きく、各ステルス支払いには受信者がそのアウトプットの鍵を復元できるよう
  暗号文（ML-KEM-768では1,088 byte）が追加されます。また、どちらの機能もSHRINCSの小さなステートフル署名とは併用できないため、
  ユーザーは548 byteの署名を諦めることになるとも記しました。彼はNAESTを、
  SHRINCS+と呼ぶ長期的な設計と比較しました。SHRINCS+は約3.3 kBで、
  SHRINCSのステートレス署名と比べて署名と検証のコストが約1.3倍になります。nazirkは、
  NAESTの監視専用とステルスの機能がSHRINCSのステートフル署名には引き継がれないことに[同意し][nz delving naest reply]、
  成熟したNAESTは独立した提案にする価値があるだろうと書きました。

## リリースとリリース候補

_人気のBitcoinインフラストラクチャプロジェクトの新しいリリースとリリース候補。
新しいリリースにアップグレードしたり、リリース候補のテストを支援することを検討してください。_

- [Eclair 0.14.7][]と[0.14.8][Eclair 0.14.8]は、このLNノード実装のセキュリティリリースです。
  バージョン0.14.7は、以下の注目すべきコードのセクションで説明する[スプライシング][topic splicing]関連のバグを修正しています。
  また、他のノードから不正なデータが送られた場合に、受信した[HTLC][topic htlc]が処理されないまま放置され、
  上流のピアがチャネルを強制閉鎖するまで待機状態が続く問題や、
  Eclair自身がチャネルを強制閉鎖せざるを得なくなるバグも修正しています。さらに、
  初期の`announcement_signatures`メッセージが使用するメモリを制限し、
  支払人が手数料が負の値となっている[ブラインドパス][topic rv routing]を利用することで、
  そのパスに支払いを行うEclairノードが受け取った金額以上を下流に送信してしまうのを防止する修正も含まれています。
  バージョン0.14.8は、Eclairが再起動後に実行するHTLCクリーンアップ処理のクラッシュと、
  20ホップを超えるパスの[帰属データ][topic attributable failures]を復号する際の例外を修正しています。
  また、Bitcoin Core 32.xが必須となり、Eclairよりも先にアップグレードする必要があります。
  これらのリリースでは、[責任ある開示][topic responsible disclosures]を行ったErick Cestari、Matt Corallo、tcp-rawへの謝辞が記されており、
  修正されたバグの一部は悪意あるノードに悪用される可能性があるため、アップグレードを強く推奨しています。
  詳細は[0.14.7][eclair 0.14.7 notes]および[0.14.8][eclair 0.14.8 notes]のリリースノートを参照してください。

- [Core Lightning 26.12rc3][]は、この人気のLNノード実装の次期メジャーバージョンの最新のリリース候補で、
  [ニュースレター #432][news432 cln rc1]で説明した候補に続くものです。このバージョンから、
  プロジェクトはLinuxディストリビューションごとに別々のバイナリを公開する代わりに、
  アーキテクチャごとに1つの静的で[再現可能なビルド][topic reproducible builds]のバイナリを提供します。
  また、以下の注目すべきコードのセクションで説明する2つのCore Lightningの変更も含まれています。

## 注目すべきコードとドキュメントの更新

_最近の[Bitcoin Core][bitcoin core repo]、[Core
Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、
[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[Hardware Wallet
Interface (HWI)][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay
Server][btcpay server repo]、[BDK][bdk repo]、[Bitcoin Improvement
Proposals（BIP）][bips repo]、[Lightning BOLTs][bolts repo]、[Lightning BLIPs][blips repo]、
[Bitcoin Inquisition][bitcoin inquisition repo]および[BINANAs][binana repo]の注目すべき変更点。_

- [Bitcoin Core #34193][]は、レガシーウォレットから[ディスクリプター][topic descriptors]ウォレットへの移行が失敗した際、
  ノードが停止し、ウォレットが中途半端に移行された状態で残る可能性があったバグを修正しました。これまでは、
  移行時に新しいSQLiteデータベースを書き込む前に元のBerkeley DB（BDB）ウォレットファイルを削除していました。
  書き込みが失敗するとアサーションが発生し、Bitcoin Coreが停止していました。その場合、
  ユーザーは移行時に自動的に作成されるバックアップから手動でウォレットを復元する必要がありました。
  現在、Bitcoin Coreは新しいデータベースを一時ディレクトリに書き込み、それが完全に完成してから元のファイルを置き換えます。
  書き込みが失敗した場合、元のファイルはそのまま残り、移行はノードを停止する代わりにエラーを返します。
  その後のステップが失敗した場合は、Bitcoin Coreが自動的にバックアップを復元します。以前の移行のバグでは、
  移行が失敗するとウォレットディレクトリが削除される可能性がありました（[ニュースレター #387][news387 migration]参照）。

- [Bitcoin Core #36895][]は、トランザクションのウィットネススタックを
  スタック要素ごとに個別のメモリ領域を割り当てるのではなく、シリアライズされた単一のメモリ領域にまとめて格納することで、
  トランザクションの[ウィットネス][topic segwit]が使用するメモリを削減しました。
  これまでは各要素に対して個別にメモリ割り当てのオーバーヘッドが発生していたため、
  多数の小さなウィットネス要素を含むトランザクションは、
  そのウェイトから想定されるよりもはるかに多くのメモリを占有する可能性がありました。
  通常のトランザクションはインプットあたりの要素数が少ないため、恩恵は小さくなります。開発者によると、
  メモリ内に保持されるトランザクションが使用するワーストケースのメモリは、
  ウェイトユニットあたり約28 byteから1.6 byteに減少します。これにより、mempoolは
  `-maxmempool`の制限内でより多くのトランザクションを保持できます。個々の要素にアクセスするには、
  ウィットネスを先頭からパースする必要があり、ワーストケースのブロックの検証に50〜70ミリ秒余計にかかります。

- [Core Lightning #9684][]は、[ピアストレージ][topic peer storage]ピアが3つ以上ある場合に、
  それらのピアに保存しているチャネルバックアップの更新を停止してしまうバグを修正しました。
  Core Lightningは、ピアが接続するたびに、全チャネルの暗号化されたバックアップをそのピアに送信します。
  チャネルの開設、閉鎖、コミットメントの失効の後には、ランダムに選択した2つのピアに更新されたコピーも送信します（[ニュースレター #355][news355 storage]参照）。
  これまでは、選択ループがすでに選択されたピアの数ではなく対象となるピアの数をテストしていたため、
  対象となるピアが3つ以上あるとピアが1つも選択されず、これらの更新が送信されない状態になっていました。そのため、各ピアに保存されているバックアップは、
  そのピアが最後に接続したときの状態のままで、それ以降に開設されたチャネルが含まれていませんでした。
  現在、Core Lightningは対象となるピアからランダムに2つを選択します。
  このバグは25.05以降のリリースに影響していました。

- [Core Lightning #9380][]は、経路探索プラグイン`askrene`（[ニュースレター #316][news316 askrene]参照）に
  チャネルの流動性に関する情報を与える2つのRPCを追加しました。`askrene-channel-observation`は、
  特定のチャネルを通じて行われた支払い試行が失敗したのか、受け入れられたのか、成功したのかを記録します。
  以前の`askrene-inform-channel`で記録されていた固定の境界値とは異なり、観測に基づいて学習された境界値は、
  新しい観測と矛盾する場合に緩和されます。2つめのRPCである`askrene-constrain-channel`は、
  緩和されることのない厳格な境界値を設定します。`xpay`は観測結果を自動的に報告するようになり、
  `askrene-inform-channel`は非推奨となりました。これは、
  [ニュースレター #418][news418 impressions]で説明した成功した支払いの活用を拡張するものです。

- [Eclair #3438][]と[#3444][eclair #3444]は、悪意のあるチャネルピアが悪用できる2つの
  [スプライシング][topic splicing]関連のバグを修正しました。1つめは、
  先にチャネルの[静止状態][topic channel commitment upgrades]を要求せずに送信された
  `splice_init`または`tx_init_rbf`メッセージの処理を修正するものです。これまでのEclairは
  `tx_abort`で応答していましたが、その後タイムアウトを待たずにチャネルを静止状態として扱っていたため、
  署名を停止し、ピアが中止を確認するまで新たに中継された[HTLC][topic htlc]が未署名のまま残ってしまうという事態が発生していました。
  ピアがその確認を遅らせることで、ピアはHTLCを上流の有効期限を過ぎても未署名のままにでき、
  その後、上流のHTLCがオンチェーンで返金された後にそのHTLCを履行できてしまう可能性がありました。現在、
  Eclairはそのようなピアとの接続を切断し、これによりHTLCを上流に失敗として返すことができます
  （関連するセキュリティ強化については[ニュースレター #421][news421 eclair]を参照）。2つめは、
  ピアがスプライシングを中止した後、同じスプライシングトランザクションを再交渉するケースを修正するものです。
  最初の試行中に署名されたコミットメントは後に失効されたとしても、そのトランザクションが承認されるとブロードキャスト可能な状態のままでしたが、
  Eclairは承認時にそのHTLCデータを削除していました。しかし、
  失効したコミットメントに[ペナルティを科す][topic ln-penalty]際にHTLCアウトプットを請求するためにそのデータが必要になります。
  現在、Eclairはスプライシングが使用するファンディングトランザクションより前のコミットメントのHTLCデータのみを削除するよう変更されました。

- [LDK #5741][]は、転送ノードが再起動時に`ChannelMonitor`よりも古い
  `ChannelManager`の状態を読み込んでしまうことで資金を失う可能性がある問題を修正しました
  （ニュースレター[#392][news392 ldk holding]および[#426][news426 ldk stale]参照）。これは、
  モニターが新しいチャネルの更新を保存した後、マネージャーが再度保存される前にノードが停止した場合に発生します。
  再起動時、LDKは影響を受けるチャネルを強制閉鎖するようにしました。これまでは、
  古いマネージャーがセル（下流のピアにまだ送信されていない更新のキュー）に保持していた
  すべての[HTLC][topic htlc]も上流にフェイルバックしていました。しかし、新しいモニターでは、
  それらのHTLCの一部がその後下流でコミットされたことを示している可能性がありました。その場合、
  LDKが上流のピアに返金した後で、下流のピアがそれらをオンチェーンで請求できてしまいます。
  ノード自身が送信した支払いについては、LDKが失敗を報告する可能性があり、
  その結果、再試行が促され二重に支払われる可能性がありました。現在、モニターが解決できるよう、
  モニターに認識されているHTLCを保持しています。

- [LDK #5745][]は、1ブロックの再編成によって、LDKが2種類のオンチェーントランザクションの
  再ブロードキャストと[手数料の引き上げ][topic rbf]を停止してしまう可能性があったバグを修正しました。
  LDKは、承認が必要な各トランザクションを追跡し、そのトランザクションが使用するアウトプットを含むブロックの高さをタグ付けします。
  再編成によってそのブロックが削除されると、アウトプットがもはや存在しない可能性があるため、
  LDKはそのトランザクションを破棄します。これまでは、2つのトランザクションは作成時点のチェーンの先端でタグ付けされていました。
  1つめは、チャネルを強制閉鎖する際にLDKがブロードキャストする、ファンディングアウトプットを使用するコミットメントトランザクションです。
  2つめは、コミットメントが承認された後に知った[プリイメージ][topic htlc]を使用するHTLCの請求で、
  コミットメントのアウトプットを使用します。そのため、先端のブロックのみの再編成によって、
  使用するアウトプットが承認されたままであるにもかかわらず、LDKがいずれかのトランザクションを破棄してしまう可能性がありました。
  現在、LDKは両方のトランザクションを、そのアウトプットが承認された高さでタグ付けします。

- [LDK #5731][]は、チャネルの開設者からの`update_fee`メッセージによって、
  コミットメントにすでに含まれている手数料更新の手数料率を忘れてしまう可能性があったバグを修正しました。
  [BOLT2][]では、開設者は以前の手数料更新が完全にコミットされる前に新しい手数料更新を送信することができます
  （関連するLNDの変更については[ニュースレター #418][news418 lnd fee]を参照）。これまで、
  LDKは保留中の手数料更新を1つしか保存していなかったため、LDKがコミット済みの更新の適用を完了する前に、
  新しい更新がそれを置き換えていました。その結果、LDKは両方の更新より前の手数料率を使い続け、
  正直なピアが拒否する署名を生成し、チャネルが失敗する可能性がありました。
  [アンカーアウトプット][topic anchor outputs]を使用しないチャネルでは、悪意のある開設者がこの不一致を利用して、
  LDKの[トリミング済みHTLC][topic trimmed htlc]へのエクスポージャーを、
  設定された上限を超えて押し上げる可能性がありました（[ニュースレター #162][news162 dust]参照）。
  現在、LDKはアナウンスされた手数料更新とコミットされた手数料更新を別々に追跡します。

- [LND #11422][]は、LNDが静的リモートキーコミットメント形式
  （[ニュースレター #67][news67 static remote key]参照）を使用する
  新しいチャネルの開設や受け入れを停止しました。チャネルタイプの自動ネゴシエーションでは、
  静的リモートキーにフォールバックする代わりに、
  両方のピアが[アンカーアウトプット][topic anchor outputs]をサポートすることを必須とし、
  サポートしていない場合は失敗するようになりました。既存の静的リモートキー形式のチャネルには影響しません。
  `protocol.no-anchors`設定オプションはもう効果がなく、これを設定していたノードはアンカーサポートをアナウンスするようになりました。
  リリースノートでは、アンカーネゴシエーションを無効にしている（LDK 0.2.8ではこれがデフォルト）
  LDKを使用しているアプリケーションは、この変更を含むLNDノードと新しいチャネルを開設できないと警告しています。
  LNDは以前から、新しいレガシーチャネルの開設を停止しており（[ニュースレター #425][news425 lnd legacy]参照）、
  Eclairも昨年、これらのサポートを削除しています（[ニュースレター #378][news378 eclair legacy]参照）。

- [LND #11632][]は、[BOLTs #1341][]によって[BOLT1][]に追加されたテキストルールを実装しました。
  このルールは、ノードエイリアスやインボイスの説明などのテキストフィールドで、制御文字、書式文字、
  その他いくつかのUnicodeカテゴリーを禁止するものです。これによりLNDは、
  改行文字や一部の絵文字で使用されるゼロ幅接合子（ZWJ）を含め、
  そのような文字を説明に含む[BOLT11][]インボイスを拒否するようになりました。あるレビュアーは、
  他の実装の中には依然として改行を含む説明を作成するものがあると指摘しました。
  LND自身も改行を含む説明のインボイスを作成しなくなり、設定されたノードエイリアスがルールに違反している場合は起動に失敗します。
  また、このPRでは、早期ゴシップメッセージのキャッシュをメッセージ数ではなくサイズで制限するよう変更しました。
  以前は、接続している任意のピアがこのキャッシュを数百MBで埋めることができてしまう可能性があったためです。

- [BTCPay Server #7874][]は、ライトニング経由のプルペイメントで二重に支払われる可能性があったバグを修正しました
  （ライトニングのプルペイメントについては[ニュースレター #207][news207 pull]を参照）。
  処理中のライトニング支払いを照合する際、BTCPay Serverは
  [支払いの証明][topic proof of payment]が記録されていない支払いをキャンセルしていました。
  BTCPay Serverが支払いを送信した後、その証明を保存する前にクラッシュした場合、
  支払い済みであるにもかかわらず支払いがキャンセルされる可能性がありました。支払いをキャンセルすると
  その金額がプルペイメントに戻され、受信者が再度請求できてしまいます。現在、
  BTCPay Serverはそのような支払いを進行中のままにして、マーチャントが解決できるようにしています。

{% include snippets/recap-ad.md when="2026-12-08 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481,36721,34193,36895,9684,9380,3438,3444,5741,5745,5731,11422,11632,1341,7874" %}
[pq statement]: https://delvingbitcoin.org/t/joint-statement-on-post-quantum-signature-prioritization/3166
[news425 pqout]: /ja/newsletters/2026/10/02/#pqc
[lh stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070
[news269 zerosync]: /ja/newsletters/2023/09/20/#stark
[lh stark fix]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/4
[news425 snark]: /ja/newsletters/2026/10/02/#snark
[towns stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/3
[towns stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/5
[lh stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/6
[exposed del]: https://delvingbitcoin.org/t/how-much-btc-sits-behind-keys-or-scripts-already-on-chain-block-975-019/3088
[exposed repo]: https://github.com/duncan0k/btc-exposure-index
[ismail rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123
[news64 rebroadcast]: /en/newsletters/2019/09/18/#bitcoin-core-rebroadcasting-logic
[zumsande rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123/2
[chow rebroadcast]: https://github.com/bitcoin/bitcoin/pull/36398#issuecomment-5936779475
[news148 rebroadcast]: /ja/newsletters/2021/05/12/#bitcoin-core-pr-review-club
[news430 bip54]: /ja/newsletters/2026/11/06/#bip54
[lb delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/95
[time warp seams]: https://www.learnbitcoin.com/downloads/time-warp-seams.csv
[ap delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/96
[ar delving libbitcoin]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/97
[libbitcoin bip54]: https://github.com/libbitcoin/libbitcoin-system/pull/2149
[ar delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101
[lb delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101/2
[ju ml gsr]: https://groups.google.com/g/bitcoindev/c/wTUXHpzpV60
[news399 gsr]: /ja/newsletters/2026/04/03/#varops-tapscript-0xc2-script-restoration-bip-440-441
[gsr specs]: https://github.com/jmoik/bips/tree/gsr-full
[gsr macros]: https://github.com/jmoik/bips/blob/gsr-full/bip-unknown-reusable-macros.md
[gsr fork]: https://github.com/bitcoin-gsr/bitcoin/tree/gsr
[az delving eltoo]: https://delvingbitcoin.org/t/eltoo-state-chain-on-signet-third-time-templatehash-csfs-internalkey/3012
[eltoo bolt]: https://github.com/instagibbs/bolts/tree/2026-01-eltoo_th
[news390 eltoo]: /ja/newsletters/2026/01/30/#ln-symmetry
[cf ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A
[cd ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/7z91TjbGAAAJ
[ph ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/Os3tLx8IBQAJ
[news395 hourglass]: /ja/newsletters/2026/03/06/#hourglass-v2
[td delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099
[d0k delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099/2
[mk ml shrincs]: https://groups.google.com/g/bitcoindev/c/HbVboXIFiG8
[news421 shrincs]: /ja/newsletters/2026/09/04/#shrincs-bip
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
[Eclair 0.14.7]: https://github.com/ACINQ/eclair/releases/tag/v0.14.7
[Eclair 0.14.8]: https://github.com/ACINQ/eclair/releases/tag/v0.14.8
[eclair 0.14.7 notes]: https://github.com/ACINQ/eclair/blob/v0.14.7/docs/release-notes/eclair-v0.14.7.md
[eclair 0.14.8 notes]: https://github.com/ACINQ/eclair/blob/v0.14.8/docs/release-notes/eclair-v0.14.8.md
[Core Lightning 26.12rc3]: https://github.com/ElementsProject/lightning/releases/tag/v26.12rc3
[LDK #5741]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5741
[news432 cln rc1]: /ja/newsletters/2026/11/20/#core-lightning-26-12rc1
[news387 migration]: /ja/newsletters/2026/01/09/#bitcoin-core
[news355 storage]: /ja/newsletters/2025/05/23/#core-lightning-8140
[news418 impressions]: /ja/newsletters/2026/08/14/#core-lightning-9150
[news421 eclair]: /ja/newsletters/2026/09/04/#eclair-3366
[news426 ldk stale]: /ja/newsletters/2026/10/09/#ldk-5046
[news316 askrene]: /ja/newsletters/2024/08/16/#core-lightning-7517
[news392 ldk holding]: /ja/newsletters/2026/02/13/#ldk-4303
[LDK #5745]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5745
[LDK #5731]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5731
[news418 lnd fee]: /ja/newsletters/2026/08/14/#lnd-11023
[news162 dust]: /ja/newsletters/2021/08/18/#rust-lightning-1009
[news67 static remote key]: /ja/newsletters/2019/10/09/#lnd-3365
[news425 lnd legacy]: /ja/newsletters/2026/10/02/#lnd-11212
[news378 eclair legacy]: /ja/newsletters/2025/10/31/#eclair-3173
[news207 pull]: /ja/newsletters/2022/07/06/#btcpay-server-3709
