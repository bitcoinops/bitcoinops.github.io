---
title: 'Bitcoin Optech Newsletter #435'
permalink: /ja/newsletters/2026/12/11/
name: 2026-12-11-newsletter-ja
slug: 2026-12-11-newsletter-ja
type: newsletter
layout: newsletter
lang: ja
---
今週のニュースレターでは、Bitcoinの暗号技術のアップグレードに向けた設計案や、
アウトプットスクリプトディスクリプターの正規化を定義するBIPドラフト、
ウォレットとハードウェア署名デバイスの間でやり取りされるメッセージに関するBIPドラフト、
ホームマイナーが自身のBitcoin Coreノードに直接接続してマイニングできるようにするプロトコル提案を掲載しています。
また、サービスとクライアントソフトウェアの最近の更新、Bitcoin Stack Exchangeから選ばれた質問とその回答、
新しいリリースとリリース候補の発表、人気のBitcoin基盤ソフトウェアの注目すべき更新について解説する恒例のセクションも含まれています。

## ニュース

- **<!--design-for-a-bitcoin-cryptography-upgrade-->Bitcoinの暗号技術のアップグレードに向けた設計:**
  Antoine Poinsotは、10人の開発者グループによる新しいアウトプットタイプのハイレベルな設計を
  Delving Bitcoinに[投稿しました][ap crypto]。このグループは、コードを伴うBIPドラフトを作成する予定です。
  この投稿は、先週の[耐量子][topic quantum resistance]署名を優先事項とする
  開発者からの声明（[ニュースレター #434][news434 statement]参照）に続くものですが、
  当面の懸念は量子コンピューターではありません。AnthropicとOpenAIは、未公開のAIモデルをテストする中で、
  研究者らが広く使われている暗号技術の基盤となる数学に弱点を発見したと[発表しました][ai statement]。
  彼らは詳細を公開しておらず、その弱点は一般ユーザーに対する当面の脅威ではないとしています。
  Poinsotは、secp256k1のセキュリティに対する信頼が揺らぎつつあるように見えると書いており、
  今回の設計は、2027年3月15日までに別の256ビット曲線であるP-256を使用する認証局の鍵を信頼することを停止する計画を立てている
  [Google][chrome p256]や[Microsoft][edge p256]の対応と整合していると述べています。

  このアウトプットタイプは、[BIP360][]のP2MR（Pay-to-Merkle-Root）と同様に、
  [Tapscript][topic tapscript]に似たスクリプト群からなるマークルツリーのルートにコミットするもので、
  2種類のリーフバージョンを持ちます。設計ではこれらを耐量子暗号（PQC）リーフと楕円曲線暗号（ECC）リーフと呼んでいます。
  PQCリーフは、SHRINCS（[ニュースレター #421][news421 shrincs]参照）による署名を必要とします。
  これはSHA256のセキュリティのみに依存するよう設計されたハッシュベースのスキームで、
  単独で使用するか、NIST曲線のP-521の署名と併用します。
  ECCリーフはSHRINCSなしでP-521の署名を検証します。これにより楕円曲線が安全であり続ける限り、
  小さな署名と[BIP32][topic bip32]形式の公開鍵導出が維持されます。

  当初投稿された設計では、secp256k1は使われていませんでした。初期の返信ではこれに異論が出ており、
  James O'Beirneは多くのユーザーがsecp256k1なしでの移行には慎重になるだろうと[述べました][jo secp]。
  これを受けてPoinsotは、両方のリーフバージョンに、P-521の署名に加えてsecp256k1の署名を要求するオプションを[追加しました][ap crypto update]。
  この設計はsecp256k1から移行する方法を提供することを目指しており、
  secp256k1のみに依存するパスはその目標に反するため、今もなおsecp256k1のみでの使用パスは存在しません。
  Kevin Loaecらは、引き続き単独使用パスを[要求しています][kl alone]。

  ECCリーフが保護する資金が盗難の差し迫ったリスクにさらされた場合、
  ECCリーフは後のソフトフォークによって無効化される可能性があります。
  そのため、ウォレットはすべてのアウトプットにSHRINCSによる使用パスを提供する必要があります。
  トリップワイヤ（[ニュースレター #412][news412 tripwire]参照）は、
  誰かがP-521のNUMS（Nothing-up-My-Sleeve）ポイント（秘密鍵を誰も知らないように生成された公開鍵）に対する
  署名が提示された時点でECCリーフを無効化することで、ECCリーフを無効化するという想定をコンセンサスに組み込みます。
  リーフバージョンを分けるアプローチは、Pieter Wuilleが前日に[投稿した][pw leaves]、
  ECCの無効化は、個々のopcodeに適用するよりもリーフ全体に対して適用する方が、
  その影響や正しさをはるかに考察しやすくなるという主張に基づいています。

  多くの返信では強制的なトリップワイヤーに異論が出ており、Brandon Blackは
  これだけでも移行しない十分な理由になると[述べました][bb tripwire]。
  Wuilleは別のスレッドで、トリップワイヤーが存在する理由は、
  後にP-521を無効化するソフトフォークが想定されており、没収的なものではないためだと[主張しました][pw tripwire]。
  Wuilleはまた、これにより設計の唯一の長期的な暗号学的仮定がSHA256のみとなり、
  オプトイン方式のトリップワイヤーではその特性を保つに足るほど広く採用されないだろうと付け加えました。
  Salvatore Ingalaは、ウォレットがデフォルトでオプトインするトリップワイヤーを[提案しました][si optin]。
  オプトインしてもユーザーに追加コストは発生しないためです。Shinobiは、
  コンセンサスルールはこれまでユーザーが安全でないスクリプトを作成するのを防ぐために使われたことはないと[反対しました][sh consensus]。
  これに対しWuilleは、そのようなスクリプトが大規模に採用された場合、エコシステム全体を脅かすと[返答しました][pw scale]。

  他の返信では、破綻が実証される前にコンセンサスを変更すべきか、NIST曲線の選択、
  P-521の検証コストについて疑問が呈されました。
  P-521の検証コストについては、Greg Sandersが非常に初期の数値に基づいて、
  1 byteあたりsecp256k1の3.6倍と[見積もっています][gs p521 cost]。Ava Chowは、
  バックアップから復元したウォレットがSHRINCSのステートフル署名を安全に使用できるかについて[疑問を呈し][chow shrincs]、
  その場合、セルフカストディのユーザーは約10倍大きなステートレス署名を使うことになると述べました。
  提示された代替案の中で、Jesse PosnerはP2MRとSHRINCSのみを含む最初のソフトフォークを[提案し][jp minimal]、
  benthecarmanは各署名スキームに個別のopcodeとオプトインのトリップワイヤーopcodeを設けることを[提案しました][btc opcodes]
  （後にErick Cestariが[詳細化][ec opcodes]）。Maxim Orlovskyは、secp256k1を維持しつつ、
  トリップワイヤーなしでSHRINCSとdecaf448曲線用のopcodeを追加することを[提案しました][mo simple]。
  執筆時点で議論は継続中です。

- **<!--draft-bip-for-canonical-descriptors-->ディスクリプターの正規化に関するBIPドラフト:**
  Craig Rawは、[アウトプットスクリプトディスクリプター][topic descriptors]の正規化を定義する
  [BIPドラフト][raw canon bip]をBitcoin-Devメーリングリストに[投稿しました][raw canon ml]。
  この正規化は、ディスクリプターを決定論的に記述する方法であり、
  記述方法のみが異なるディスクリプターであっても、同じ文字列と同じ[BIP380][]チェックサムを生成します。
  Rawは、復元されたウォレットが元のウォレットと一致することや、
  マルチシグの各参加者が同じウォレットを保持していることを確認するために、
  ユーザーは日常的にディスクリプターの比較を求められていると指摘しています。
  現状、同じ有効なディスクリプターであっても、強化導出マーカー（`h`または`'`）、
  16進数の大小文字（`deadbeef`または`DEADBEEF`）、
  `sortedmulti()`内の鍵の順序（生成されるスクリプトには影響しない）で表記が異なる場合があります。

  正規化はテキスト表記のみを変更するもので、鍵の導出は行いません。
  そのルールには、強化導出を`h`で書くこと、16進数を小文字で表記すること、
  `sortedmulti()`や`musig()`の鍵のように順序に意味のない要素を正規化されたテキストでソートすることが含まれます。
  なお、パーサーは任意の有効な形式のディスクリプターを引き続き受け入れる必要があります。

- **<!--draft-bip-for-signing-device-messages-->署名デバイスのメッセージに関するBIPドラフト:**
  Pythは、QRコードを用いた署名ペイロードに関する以前の提案（[ニュースレター #408][news408 qr]参照）に基づいた
  [BIPドラフト][pyth sme bip]をBitcoin-Devメーリングリストに[投稿しました][pyth sme ml]。
  これは、ウォレットのコーディネーターとハードウェア署名デバイスの間でやりとりされるメッセージ（
  xpubの取得、[ディスクリプター][topic descriptors]の登録、アドレスの検証、
  [PSBT][topic psbt]の署名など）のバイナリエンコーディングを定義するものです。Pythによると、
  既存のフォーマットは[miniscript][topic miniscript]、[BIP388][]ウォレットポリシー、[MuSig2][topic musig]、
  [サイレントペイメント][topic silent payments]をカバーしていません。
  このエンコーディングはQRコードに限定されるものではなく、USBやNFCなど任意の通信経路で使用できます。
  このドラフトにはBIP377が割り当てられており、Pythはフィードバックとレビューを求めています。

- **<!--draft-bip-for-a-local-mining-protocol-->ローカルマイニングプロトコルのBIPドラフト:**
  mutatrumは、ローカルエリアネットワーク（LAN）上で
  Bitcoin CoreのマイニングIPCインターフェース（[ニュースレター #310][news310 ipc]参照）を通じて直接マイニングする
  Stratum Localと呼ばれるローカルマイニングプロトコルの提案をDelving Bitcoinに[投稿しました][loc stratum del]。
  この提案には、コンセンサス変更を必要としない[BIPドラフト][loc stratum draft git]、
  [リファレンス実装][loc stratum ref git]、そして[Bitaxe][loc stratum bitaxe git]と
  [Avalon][loc stratum ava git]マイナー用のクライアントが含まれています（後者は実験的でハードウェア上での検証は未実施）。

  著者によると、利用可能なマイニングプロトコルはそれぞれ異なる問題を解決している一方、
  LAN環境でホームマイナーを運用することは依然として未解決の課題です。
  [Stratum v2][topic pooled mining]は、信頼できない通信経路上で動作するように設計されているため、
  マイナーとプール間のセッションを確立するためにNoiseハンドシェイクを必要としますが、
  著者は、マイナーが自身のノードに接続する場合にはこれは不要であると主張しています。

  今回提案された構成では、Bitcoin CoreのマイニングIPCに接続し、
  TCPポート3332（平文）または4332（TLS）でマイナーからの接続を待ち受ける`sl-server`と呼ばれる小さなバイナリを実行します。
  Stratum Localサーバーはマイナーが動作可能な範囲（境界）を決定します。
  一方、Bitcoin Coreノードは従うべきパラメーター（チェーンの先端、
  mempoolのトランザクション選択、ブロック報酬の合計、予約されたコインベースのウェイト）を設定します。

## サービスとクライアントソフトウェアの変更

*この月次セクションでは、Bitcoinウォレットとサービスの興味深い更新を取り上げます。*

- **Ledger Bitcoinアプリ 2.6.0 がBIP322のメッセージ署名に対応:** Ledger Bitcoinアプリの
  [バージョン 2.6.0][ledger 2.6.0]では、[Proof of Reserve][topic proof of reserves]を含む、
  [BIP322][topic generic signmessage]汎用署名メッセージをサポートしました。
  また、トランザクションの内容が確定する前にnonceを生成できるように、
  [MuSig2][topic musig]署名セッション（[ニュースレター #292][news292 musig2]参照）を[変更しました][ingala nonces]。

- **Passport Core ファームウェア 2.4.0 がminiscriptに対応:**
  Passport Coreハードウェア署名デバイスのファームウェアの[バージョン 2.4.0][passport 2.4.0]は、
  Lianaが使用しているものを含むネイティブSegwit [miniscript][topic miniscript]ウォレットポリシーの登録をサポートし、
  各使用パスはユーザーが確認しやすいよう平易な言葉で表示されます。また、
  [Taproot][topic taproot]アドレス向けに[BIP322][topic generic signmessage]メッセージ署名もサポートされました。

- **Sparrow 2.5.7 がtestnet5に対応:** [Sparrow 2.5.7][sparrow 2.5.7]は、
  [testnet5][topic testnet]のサポートと、[サイレントペイメント][topic silent payments]アウトプットを持つ
  [PSBT][topic psbt]に対する追加チェックを加えました。具体的には、
  インプットがSegwitバージョン2以上のアウトプットを使用する場合には拒否し、
  常にインプットに`SIGHASH_ALL`を適用します。

- **Floresta 0.10.0 がSwiftSyncを導入:** [Floresta v0.10.0][floresta v0.10.0]は、
  [Utreexo][topic utreexo]アキュムレーター構築を利用した[SwiftSync][topic swiftsync]を導入しました
  （[ニュースレター #423][news423 swiftsync]参照）。
  これにより、ヒントファイルが利用可能な場合に初期同期中のダウンロードデータを削減します。
  このリリースではまた、Onionアドレスへの接続のサポート、JSON-RPC認証のデフォルトでの有効化、
  BIP68の[相対タイムロック][topic timelocks]の強制を含む検証チェックが追加されました。

- **Exnodeの発表:** Bruno Garciaは、ElixirとBitcoin Core v32.1のlibbitcoinkernelに対して構築された
  実験的なBitcoinフルノードexnodeを[発表しました][exnode delving]。
  Garciaはこれを、アーキテクチャの意思決定を実験・検証することを目的として、
  その大部分はAIによって生成されており、本番環境での利用は適していないと説明しました。

- **マルチシグ調整プロトコルRoundTableの発表:**
  [RoundTable][roundtable delving]は、コーディネーターサーバーを介さず、
  Nostrリレーを通じてマルチシグウォレットのセットアップや署名を行うためのプロトコルです。各参加者のウォレットは、
  署名前に自身が把握しているチェーンの状態に基づいて、各支払いトランザクションを再構築します。
  テスト資金を対象とした研究用プレビュー版である[リファレンス実装][roundtable repo]は、P2WSH、
  [MuSig2][topic musig]、[FROST][topic threshold signature]の各ウォレットをサポートしています。
  MuSig2とFROSTでは、署名者が同時にオンラインである必要がないように、メンバーがあらかじめnonceを公開します。
  この発表によれば、この仕組みはさらなるレビューを必要とします。

## Bitcoin Stack Exchangeから選ばれたQ&A

*[Bitcoin Stack Exchange][bitcoin.se]はOptech Contributor達が疑問に対して答えを探しに（もしくは他のユーザーの質問に答える時間がある場合に）アクセスする、
数少ない情報ソースです。この月刊セクションでは、前回アップデート以降にされた、最も票を集めた質問・回答を紹介しています。*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [miniscriptの相続ポリシーには相対タイムロックと絶対タイムロックのどちらを使うべきですか？]({{bse}}131127)
  LearnBitcoinは、相対[タイムロック][topic timelocks]を推奨しています。
  なぜなら、UTXOを同じ[ディスクリプター][topic descriptors]に送金し直すことでタイムロックがリセットされるのに対し、
  絶対タイムロックを延長するには全ての資金を新しいディスクリプターに移動し、それを各相続人に渡す必要があるからです。
  また、[BIP68][]は高さベースの相対タイムロックを65,535ブロック（約455日）に制限している点にも触れています。
  さらに、所有者の鍵を[Taproot][topic taproot]の内部鍵として使用することを提案しています。これにより、
  通常の送金はkeypath経由で行われるため、相続スクリプトが外部に露呈することはありません。

- [Shamirシードバックアップ: SLIP39（Trezor）とBIP39シードを分割して暗号化シェアにする方法のどちらを使うべきですか？]({{bse}}131155)
  LearnBitcoinは、[SLIP39][]は独立した実装を持つ標準であり、各シェアには識別子、しきい値、インデックス、
  チェックサムが含まれているため、シェアを結合する前にエラーが検出されると指摘しています。カスタムスキームは、
  それを作成したツールに依存しており、[BIP39][]エントロピーの単純なShamirの秘密分散は、
  誤ったシェアが与えられたときにエラーなしに異なるシードを返します。

- [<!--is-it-possible-to-only-accept-incoming-connections-from-full-nodes-->フルノードからのインバウンド接続のみを受け入れることは可能ですか？]({{bse}}131062)
  LearnBitcoinは、Bitcoin Coreには接続元が提示するサービスビットやユーザーエージェントで
  インバウンドピアを拒否するオプションはないと答えています（これらはピア側が任意に設定できる情報であるため）。
  なお、Bitcoin Coreはデフォルトで[ブルームフィルター][topic transaction bloom filtering]を送信してくるピアを切断するため、
  bitcoinjやBreadwalletといったユーザーエージェントを名乗りつつ接続を維持しているピアは、
  おそらくネットワーククローラーだろうと付け加えています。

## リリースとリリース候補

_人気のBitcoinインフラストラクチャプロジェクトの新しいリリースとリリース候補。
新しいリリースにアップグレードしたり、リリース候補のテストを支援することを検討してください。_

- [LDK v0.2.9][]は、LN対応のウォレットとアプリケーションを構築するためのこのライブラリの0.2ブランチのセキュリティリリースです。
  本リリースでは、悪意のあるチャネルピアが資金を盗む可能性のある2つの脆弱性を修正しています。
  いずれも信頼できないチャネルピアを持つノードに影響し、2つめはピアから開始されたスプライシングを受け入れるノードにのみ影響します。1つめは、
  失効したコミットメントトランザクションをブロードキャストしたピアが、HTLCのタイムアウトパスを経由する代わりに
  支払いのプリイメージを使ってHTLCを使用することで、[HTLCタイムアウトトランザクション][topic htlc]を承認できてしまうというものです。
  LDKがそのトランザクションに対してピアに事前に提供する必要があった署名は、スクリプトのプリイメージパスも満たしてしまいます。
  LDKはその結果を[ペナルティ][topic ln-penalty]を科す必要があるトランザクションとして認識しなかったため、
  ピアは自身が提供したHTLCの金額を保持してしまいました。2つめは、
  以下の注目すべきコードのセクションで説明する[スプライシング][topic splicing]に関する脆弱性です。
  このリリースはまた、LDKのアルファ版の非同期署名機能を使用しているノードにおいて、
  ピアがチャネルの金額を手数料として消費してしまうのを防止し、
  以下で説明する再起動の失敗を含むいくつかのDoSバグを修正しています。
  また、以下で説明するHTLC制限の回避も修正しています。

- [Eclair v0.14.9][]は、このLNノード実装のセキュリティリリースです。プロジェクトは本リリースへのアップグレードを強く推奨しています。
  悪意のあるチャネルピアが保留中の[HTLC][topic htlc]の金額を盗む可能性のある[脆弱性][eclair #3455]を修正しています。
  具体的には、Eclairに未署名の送信HTLCがある状態でピアが`shutdown`メッセージを送信し、
  その後再接続した場合、EclairはそれらのHTLCを上流のピアに失敗として返して強制閉鎖する一方、
  ピアの以前のコミットメントに対する失効情報を保存しないまま処理していました。
  その後、ピアがその失効したコミットメントをブロードキャストすると、
  Eclairは[ペナルティを科す][topic ln-penalty]ことができず、ピアはプリイメージでHTLCを請求できてしまいました。
  このリリースには、以下の注目すべきコードのセクションで説明する[BOLT12][topic offers]の修正も含まれており、
  また、ピアがノードを停止させたり、チャネルを強制閉鎖させたり、ノードの再起動を妨げたりできる複数のバグも修正しています。

- [BTCPay Server 2.5.0][]は、このセルフホスト型のペイメントプロセッサーの新しいリリースです。
  [Payjoin][topic payjoin]のサポートを削除し（以下の注目すべきコードのセクション参照）、
  以前は未承認の支払いを受け入れていたストアを含め、オンチェーンで支払われたインボイスの決済前に
  少なくとも1つの承認を必要とするようになりました。また、Amazon S3、Azure Blob Storage、Google Cloud Storageの
  ファイルバックエンドを削除したため、これらを使用していた運用者は既存のファイルをローカルストレージへ移動する必要があり、
  2.0.0より古いバージョンのサーバーはまず2.0.xへのアップグレードが必要です。
  また、APIキーのオプションの有効期限とパス制限、
  プラグインのインストールと管理のためのAPIエンドポイントを追加しました。
  リリースノートによると、前回のリリース以降、181件のセキュリティアドバイザリーレポートが解決されたと報告されています。

- [LDK v0.3-rc5][]は、[ニュースレター #431][news431 ldk rc]で説明したリリース候補に続く、
  このライブラリの次期メジャーバージョンの5つめのリリース候補です。本リリースには、
  LDK v0.2.9のセキュリティ修正が含まれています。
  また、LDK 0.2からアップグレードされた一部のノードが起動しない原因となっていた2つの問題を修正しています。
  1つは署名待ちの[スプライシング][topic splicing]処理が存在するノードに影響する問題で、
  もう1つはLDK 0.2.7または0.2.8によって書き込まれたHTLC失敗がチャネルモニター内にキューとして残っているノードに影響する問題です。

- [Core Lightning 26.12rc4][]は、[ニュースレター #434][news434 cln rc3]で説明したリリース候補に続く、
  この人気のLNノード実装の次期メジャーバージョンの最新のリリース候補です。
  Core Lightning 26.06.10のリグレッションを修正しています。
  具体的には、ピアから送信された超過サイズのゴシップメッセージを破棄した後、
  ノードがそのピアからの以降のメッセージの読み取りを停止するというものでした。
  その後、接続のタイムアウトと再確立が繰り返されるループ状態に陥り、
  あるユーザーは1時間あたり約13回もこの現象が発生したと報告しています。
  なお、26.06系のメンテナンスリリースには、現時点でこの修正は含まれていません。
  このリリース候補はまた、DNSSECの署名アルゴリズムを変更している最中のドメインに対する
  [BIP353][]の支払い指示の`fetchbip353`ルックアップも修正しています。

## 注目すべきコードとドキュメントの更新

_最近の[Bitcoin Core][bitcoin core repo]、[Core
Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、
[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[Hardware Wallet
Interface (HWI)][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay
Server][btcpay server repo]、[BDK][bdk repo]、[Bitcoin Improvement
Proposals (BIPs)][bips repo]、[Lightning BOLTs][bolts repo]、
[Lightning BLIPs][blips repo]、[Bitcoin Inquisition][bitcoin inquisition
repo]および[BINANAs][binana repo]の注目すべき変更点。_

- [Bitcoin Core #36506][]と[#36328][bitcoin core #36328]は、
  [1P1C（one-parent-one-child）リレー][topic package relay]が
  [CPFP][topic cpfp]の手数料引き上げの伝播を停止してしまう可能性のある複数のケースを修正しました。
  これまでは、オーファンになった子トランザクションの再試行は、
  それをアナウンスしたピアの1つに割り当てられていましたが、そのピアが先に切断されると、
  子トランザクションの再試行が行われないという問題がありました。また、すでにmempoolにある親トランザクションの
  ウィットネスを取り除いたコピーを受信すると、その親トランザクションのtxidが拒否済みとしてマークされてしまい、
  結果として親トランザクションがmempoolから排除された際に、その子トランザクションも一緒に削除されてしまうことがありました。
  親トランザクションがまだ見つかっていない場合でも、そのウィットネスを取り除いたコピーを受信すると、
  ノードが親トランザクションを取得しようとするリクエストをキャンセルしてしまう可能性もありました。
  さらに、パッケージが手数料率チェックに失敗した場合、たとえ別のピアから提供されたバージョンの親トランザクションであれば成功したとしても、
  子トランザクションが破棄されてしまうという問題もありました。これらのケースの一部は、
  悪意あるピアによって意図的に引き起こされる可能性がありました。2つめのPRは、
  受け入れられたものの、mempoolがいっぱいになったため排除されたパッケージについて、
  次のブロックまでに、より高い手数料率の子トランザクションで再検討できるようにします。

- [Bitcoin Core #36948][]は、Bitcoin Core 32.1に影響するバグを修正しました。
  このバグは、`-blockfilterindex`または`-coinstatsindex`オプションが有効な状態で
  [assumeUTXO][topic assumeutxo]を使用するプルーニングノードを停止させる可能性があり、
  その後インデックスは完全な再インデックスを行わない限り再構築できないというものでした。
  Bitcoin Core #34897（[ニュースレター #414][news414 index]参照）以降、
  インデックスの進捗状況はチェーンステートの最後のフラッシュまでしか保存されず、
  各フラッシュ時には実際にフラッシュしたブロックを報告するようになっていました。そのため、
  ブロックの接続中に行われるフラッシュは、インデックスがそれを処理する前にそのブロックがフラッシュされたと報告していました。
  インデックス内の古いチェック処理では、報告されたブロックがまだインデックスのチェーン上にない場合、
  進捗状況の保存をスキップしていました。バックグラウンドでスナップショットの検証が行われている間、
  インデックスの保存済み進行状況は停止しますが、プルーニング処理は保存されていない最新の進行状況に従って進むため、
  後で再び必要になるブロックまで削除されてしまうという問題が発生していました。
  バックグラウンド検証が完了すると、インデックスは保存された古い進行状況から再開しようとしますが、
  必要なブロックが削除されているため、ノードは致命的なエラーで停止していました。その後、
  ノードはインデックスが有効な状態での起動を拒否していました。
  この修正では古いチェックを削除します。

- [Bitcoin Core #35433][]は、`createrawtransaction`、`createpsbt`、`send`、`sendtoaddress`、
  `bumpfee`を含む10個のウォレットおよび素のトランザクション関連のRPCの`replaceable`引数を非推奨にしました。
  現在、これを渡すと、ノードが`-deprecatedrpc=bip125`で起動されていない限りエラーを返すようになりました。
  この引数は[BIP125][]のオプトイン[RBF][topic rbf]シグナルを設定するものですが、
  Bitcoin Core 28.0でフルRBFがデフォルトになって以降、ノードはトランザクションがシグナルしているかどうかにかかわらず、
  デフォルトのポリシーで置換をリレーしています。これはBIP125関連のフィールドとオプションの削除の続きです
  （[ニュースレター #407][news407 rbf]参照）。

- [Eclair #3452][]は、支払者がオファーの価格よりもはるかに安い金額で
  [BOLT12][topic offers]インボイスを取得できてしまう可能性のあるバグを修正しました。
  オファーは支払者が複数の単位のアイテムを購入できるようにでき、支払者のインボイスリクエストには数量が記載されます。
  Eclairはインボイス金額を単位価格とその数量の積で計算していましたが、オーバーフローのチェックを行っていませんでした。
  非常に大きな数量を要求する支払者は結果を小さな数字にオーバーフローさせ、
  わずかな金額またはゼロのインボイスを発行されてしまう可能性がありました。
  もしマーチャントが要求された数量の商品を提供してしまった場合、その価値のほとんどを失うことになりかねません。
  Eclairは現在、そのようなインボイスリクエストを拒否します。また、BOLT12ですでに禁止されている数量ゼロも拒否します。
  Eclairの`createoffer` RPCは数量を許可するオファーを作成できないため、
  影響を受けるのはEclairプラグインによって作成されたオファーのみです。

- [LDK #5803][]は、悪意のある[スプライシング][topic splicing]を行うピアが、
  保留中の[HTLC][topic htlc]の金額を盗むことができる脆弱性を修正しました。
  スプライシング中、LDKは新しいコミットメントトランザクションに対する署名を送信しますが、
  この時点では、チェーンを監視し失効したコミットメントに[ペナルティを科す][topic ln-penalty]役割を持つ
  `ChannelMonitor`には、そのコミットメントがまだ記録されていません。これまでは、
  ピアがその後スプライシングを中止した場合、LDKはそのネゴシエーションを破棄していましたが、
  ピア側は署名を保持していました。そのコミットメントが失効した後、
  ピアは同じスプライシングトランザクションを再度ネゴシエートし、
  それを確定させた上で、失効したコミットメントをブロードキャストすることができました。
  LDKにはそのコミットメントに関するHTLCデータがないため、自身のHTLCアウトプットを請求することができなくなります。
  LDKは現在、放棄されたネゴシエーションで署名したスプライシングトランザクションの再ネゴシエーションを拒否します。
  この影響を受けるのは、ピアから開始されたスプライシングを受け入れる設定になっているノードのみで、
  これはデフォルトで無効になっています。Eclairでも先週、同じ攻撃で悪用可能なバグが修正されています（[ニュースレター #434][news434 eclair]参照）。

- [LDK #5800][]と[#5801][ldk #5801]は、チャネルピアがLDKに送信する[HTLC][topic htlc]の制限を回避できる2つの問題を修正しました。
  1つめは、LDKの受信HTLCの数と合計金額の制限を修正します。これまでは、LDKが削除済みであっても、
  その削除をピアがまだ`revoke_and_ack`で承認していないHTLCをカウントしていませんでした。
  そのため、ピアはその承認を差し控えることで、制限を超えてHTLCを追加することができました。
  2つめは、チャネルの開設者が新しいHTLCを追加する際、その支払い能力があるかどうかのチェックを修正します。
  開設者が`update_fee`メッセージで手数料率を引き上げ、新しい手数料率でコミットメントに署名した場合でも、
  LDKは開設者が`revoke_and_ack`で以前のコミットメントを送信するまで、
  新しいHTLCを古い手数料率でチェックし続けていました。その承認を遅らせることで、
  開設者はより高い手数料を支払い、かつチャネルリザーブを維持するために必要な残高が不足するような状況であっても、
  HTLCを追加できてしまう可能性がありました。
  関連する手数料更新の修正については[ニュースレター #434][news434 ldk fee]を参照してください。

- [LDK #5788][]、[#5787][ldk #5787]、[#5786][ldk #5786]、[#5784][ldk #5784]、
  [#5782][ldk #5782]は、チャネルピアの振る舞いによってLDKノードを再起動できない状態にする問題を修正しました。
  いずれの場合も、ピアの操作によって保存された状態に問題が生じ、
  その後の起動のたびにLDKがパニックまたは読み込みに失敗するため、
  ノードがチャネルを監視したり強制執行ができなくなっていました。
  あるケースでは、ピアがLDKが閉鎖しアーカイブしたチャネルと同じIDのチャネルを、何も資金を出さずに開設しようとしました。
  再起動時、LDKは新しいチャネルをアーカイブ済みのものと誤認していました
  （関連するチャネルIDの衝突については[ニュースレター #432][news432 ldk id]参照）。別のケースでは、
  ピアが本来送信すべき`commitment_signed`メッセージをノードの再起動まで保留していました。
  その後、再起動後にLDKが[スプライシング][topic splicing]処理を進めた際、
  どこから来たHTLCなのかを記録せずにHTLCを保存するという問題が発生しました。
  他の2つのケースは、まだベータ版のLDKの非同期永続化を使用するノードにのみ影響し、
  3つめはマイナーが非標準のトランザクションを承認する必要があります。

- [LND #11713][]は、LNDのリリースビルドが[BOLT12オファー][topic offers]の支払いを受け取れるようにし、
  [#11532][lnd #11532]、[#11636][lnd #11636]、[#11683][lnd #11683]、[#11696][lnd #11696]、
  [#11700][lnd #11700]を含む一連の作業を完了させました。
  これまででは、オファーの作成とインボイスリクエストへの応答は開発ビルドでのみ可能でしたが、
  LND自体ではその支払いを決済できませんでした（[ニュースレター #431][news431 lnd]参照）。
  LNDは現在、情報を一切保存することなくインボイスリクエストに応答します。支払いの決済に必要なデータは、
  支払いが使用する[ブラインドパス][topic rv routing]内で認証された状態で伝送され、
  支払いが完了するとインボイスがデータベースに書き込まれます。新しいオファーはデフォルトでブラインドされており、
  受信ノードをそのチャネルピアの1つから始まるパスの背後に隠蔽します。
  またオファーをリスト、無効化、再有効化するための新しいRPCが追加されました。
  LNDにはインボイスリクエストに対するピアごとの制限がなく、LNDのSQLデータベースバックエンドが必要なため、
  デフォルトでは受信は無効になっています。リリースビルドでは、依然としてオファーに対する支払いはできません。

- [BTCPay Server #7899][]は、BTCPay Serverが2020年に追加した[BIP78][]による
  [Payjoin][topic payjoin]支払いの送受信サポートを削除しました（[ニュースレター #94][news94 payjoin]参照）。
  受信時、BTCPay Serverは、Payjoinトランザクションがブロードキャストされない場合に備えて、
  支払者の元のトランザクションをブロードキャストするようスケジューリングしていました。
  PRの作者は、このフォールバックが重複支払いにつながる可能性があることを説明しています。
  つまり、支払いが失敗したと思い込んだ顧客が再度支払いを行い、
  その後元のトランザクションがブロードキャストされてしまうという事態です。
  作者は、安全な修正を行うには保守が困難なほど複雑になりすぎると判断しました。
  また、一部のウォレットがBTCPay Serverが実装していなかった
  [BIP77][]の非同期Payjoinプロトコルに移行していることを指摘しました。
  アップグレード後、Payjoinを有効化していたストアはその提供を停止し、
  まだブロードキャストを待っているフォールバック用のトランザクションは削除されます。
  [BIPs #2383][]は、BIP78の実装リストからBTCPay Serverを削除します。

- [BIPs #2070][]は、有効な[BIP340][]のSchnorr署名となる[しきい値署名][topic threshold signature]を
  作成するためのFROSTプロトコルを規定した[BIP445][]を追加しました
  （[ニュースレター #315][news315 frost]参照）。n人の参加者がそれぞれ鍵のシェアを受け取るセットアップの後、
  そのうちの任意のt人が共同で署名できます。結果はオンチェーン上では単一署名者のTaproot keypath使用と区別がつきません。
  このBIPは署名のみを対象としており、参加者はまずChillDKG（[ニュースレター #312][news312 chilldkg]参照）のような別のプロトコル、
  または信頼できるディーラーによって共有鍵を作成する必要があります。MuSig2（[BIP327][]）の設計に従って、
  [BIP32][]とTaprootの鍵tweakをサポートし、署名者が互いの部分署名を検証して署名の失敗を引き起こした参加者を特定できるようにします。
  グループは最大128人の参加者に制限されます。このBIPにはリファレンス実装とテストベクトルが含まれています。

- [BIPs #2388][]は、単一リーフのスクリプトツリーを持つアウトプットを、
  そのリーフを公開する者なら誰でも使用できるようにしていた
  [BIP360][]（P2MR提案）の変更を取り消しました（[ニュースレター #411][news411 p2mr]参照）。
  このルールは、ウォレットが[耐量子][topic quantum resistance]または他のフォールバックリーフを省略することを抑止する意図でしたが、
  PRの著者は、Taprootのツリー構築を再利用したウォレットコードが、
  マイナーが取得できる単一リーフのアウトプットを誤って作成してしまう可能性があると指摘しました。
  現在ではリーフのスクリプトはTapscriptと同様に実行されるようになり、
  BIPには、コンセンサスルールなしでもウォレットやリレーポリシーによって単一リーフツリーを引き続き抑止できることが明記されています。
  他の2つのPR、[BIPs #2232][]と[#2376][bips #2376]は、
  P2MRアウトプットの使用に関する最初のテストベクトルを追加し、
  署名なしで使用できてしまうスクリプトを持つテストベクトルを修正しました。

## ハッピーホリデー！

これは今年のBitcoin Optechの最後の通常のニュースレターです。
12月18日（金曜日）には9回目となる年間を振り返るニュースレターを公開する予定です。
通常の発行は1月1日（金曜日）から再開されます。

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /ja/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[ai statement]: https://www.anthropic.com/news/joint-statement-cryptography
[chrome p256]: https://blog.google/security/keeping-https-connections-safe-in-chrome/
[edge p256]: https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/
[news421 shrincs]: /ja/newsletters/2026/09/04/#shrincs-bip
[jo secp]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/6
[ap crypto update]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/65
[kl alone]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/73
[news412 tripwire]: /ja/newsletters/2026/07/03/#nums-ec
[pw leaves]: https://delvingbitcoin.org/t/separate-leaf-types-for-ecc-and-pqc-scripts/3288
[bb tripwire]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/62
[pw tripwire]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485
[si optin]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/2
[sh consensus]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/5
[pw scale]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/9
[gs p521 cost]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/98
[chow shrincs]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/113
[jp minimal]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/104
[btc opcodes]: https://x.com/benthecarman/status/2130578719576351058
[ec opcodes]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/122
[mo simple]: https://delvingbitcoin.org/t/simply-modernized-bitcoin-cryptography/3459
[raw canon ml]: https://groups.google.com/g/bitcoindev/c/RAgajcn-gp4
[raw canon bip]: https://github.com/craigraw/bips/blob/canonical-descriptor/bip-canonical-descriptor.md
[pyth sme ml]: https://groups.google.com/g/bitcoindev/c/gmHOr6JRJyU
[pyth sme bip]: https://github.com/bitcoin/bips/pull/2353
[news408 qr]: /ja/newsletters/2026/06/05/#miniscript-qr
[ledger 2.6.0]: https://github.com/LedgerHQ/app-bitcoin-new/blob/master/CHANGELOG.md
[ingala nonces]: https://delvingbitcoin.org/t/state-minimization-in-musig2-signing-sessions/626/11
[news292 musig2]: /ja/newsletters/2024/03/06/#musig2-psbt
[passport 2.4.0]: https://github.com/Foundation-Devices/passport2/releases/tag/v2.4.0
[sparrow 2.5.7]: https://github.com/sparrowwallet/sparrow/releases/tag/2.5.7
[floresta v0.10.0]: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0
[news423 swiftsync]: /ja/newsletters/2026/09/18/#utreexo
[exnode delving]: https://delvingbitcoin.org/t/exnode-a-bitcoin-full-node-in-elixir-otp/3144
[roundtable delving]: https://delvingbitcoin.org/t/roundtable-a-protocol-for-multisig-coordination-over-public-nostr-relays/3451
[roundtable repo]: https://github.com/cofund-org/roundtable
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[loc stratum del]: https://delvingbitcoin.org/t/stratum-local-a-binary-local-mining-protocol-for-home-miners-and-lans/3146
[news310 ipc]: /ja/newsletters/2024/07/05/#bitcoin-core-30200
[loc stratum draft git]: https://git.mutatrum.com/mutatrum/stratum-local/src/branch/master/spec/bip-stratum-local.md
[loc stratum ref git]: https://git.mutatrum.com/mutatrum/stratum-local
[loc stratum bitaxe git]: https://github.com/mutatrum/ESP-Miner/tree/stratum-local
[loc stratum ava git]: https://github.com/mutatrum/canaan_sdk_for_linux/tree/stratum-local
[LDK v0.2.9]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.9
[LDK v0.3-rc5]: https://github.com/lightningdevkit/rust-lightning/tree/v0.3-rc5
[Core Lightning 26.12rc4]: https://github.com/ElementsProject/lightning/releases/tag/v26.12rc4
[LDK #5803]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5803
[LDK #5800]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5800
[ldk #5801]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5801
[LDK #5788]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5788
[ldk #5787]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5787
[ldk #5786]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5786
[ldk #5784]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5784
[ldk #5782]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5782
[news431 ldk rc]: /ja/newsletters/2026/11/13/#ldk-v0-3-rc4
[news434 cln rc3]: /ja/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /ja/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /ja/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /ja/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /ja/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /ja/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /ja/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /en/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /ja/newsletters/2024/08/09/#bip
[news312 chilldkg]: /ja/newsletters/2024/07/19/#frost
[news411 p2mr]: /ja/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
