---
title: 'Bitcoin Optech Newsletter #436: 2026年振り返り特別号'
permalink: /ja/newsletters/2026/12/18/
name: 2026-12-18-newsletter-ja
slug: 2026-12-18-newsletter-ja
type: newsletter
layout: newsletter
lang: ja

excerpt: >
  第9回となるBitcoin Optech年間振り返り特別号では、2026年のBitcoinの注目すべき進展についてまとめています。
---

{{page.excerpt}} これは[2018年][yirs 2018]、[2019年][yirs 2019]、[2020年][yirs 2020]、
[2021年][yirs 2021]、[2022年][yirs 2022]、[2023年][yirs 2023]、[2024年][yirs 2024]、
[2025年][yirs 2025]のまとめの続編です。

## 内容

* 1月
  * [BIP3とBIPエディター](#bipprocess)
  * [P2P機能のネゴシエーション](#featurenegotiation)
  * [Co-signerのVaultとポリシー](#cosigners)
  * [ペイメントチャネルネットワーク理論](#pcntheory)
  * [プライベートトランザクションブロードキャスト](#privatebroadcast)
* 2月
  * [Hornet Node](#hornet)
  * [OP_RETURN統計](#opreturnstats)
  * [ダスト攻撃の緩和](#dustdisposal)
  * [ディスクリプターの拡張](#descriptors)
* 3月
  * [nVersionのnonce空間](#nversion)
  * [スプライシング、Taprootチャネル、ゼロ手数料コミットメント](#lnspecs)
  * [Argo、BLISK、PIPEs v2、Binohash](#nosoftfork)
* 4月
  * [Payjoin](#payjoinadoption)
  * [Onionメッセージとチャネルジャミング](#lnjamming)
  * [クラスターmempool](#clustermempool)
  * [LNノード向けのネストされたMuSig2](#kofnln)
  * [Bitcoin Kernel C API](#kernelapi)
* 5月
  * [コンパクトブロックフィルター](#filters)
  * [ノードフィンガープリンティング](#fingerprinting)
  * [P2P UTXOセット共有](#utxosetsharing)
  * [BIP322汎用署名メッセージ](#bip322)
  * [TCPホールパンチング](#holepunching)
* 6月
  * [Testnet5](#bip95)
* 7月
  * [形式検証](#formalverification)
  * [インプット間署名の集約](#cisa)
  * [BOLT12オファー](#offers)
* 8月
  * [ステイルチップリレー](#staletiprelay)
  * [Bitcoin Coreの静的バイナリ](#staticbinaries)
  * [オプトイン型リプレイ保護](#replayprotection)
  * [HWIメンテナンスモードに移行](#hwi)
* 9月
  * [BabiloniaとShielded Bitcoin](#privacyprotocols)
  * [UtreexoとSwiftSync](#utreexo)
* 10月
  * [オフチェーンコントラクト](#lngap)
  * [ウォレットバックアップとメタデータ](#walletbackups)
* 11月
  * [漏洩防止署名](#antiexfil)
  * [コンパクトブロックの再構築](#compactblocks)
  * [マイニングプールの支払い](#miningpayouts)
  * [Stratum v2とMining IPC](#stratumv2)
* 12月
  * [暗号技術のアップグレード設計](#cryptoupgrade)
* 注目のまとめ
  * [脆弱性の開示](#vulns)
  * [サイレントペイメント](#silentpayments)
  * [量子](#quantum)
  * [ソフトフォークの提案](#softforks)
  * [Ark](#ark)
  * [人気の基盤プロジェクトのメジャーリリース](#releases)
  * [Bitcoin Optech](#optech)

---

## 1月

{:#bipprocess}

- **BIP3とBIPエディター:** [2025年に続いた][yir25 bip3]BIPプロセス更新に関する議論の後、
  [BIP3][]は今年1月にBIP2を置き換える形で[デプロイされました][news388 bip3]。
  その他の変更の中でも、BIPのステータス数を9個から4個（Draft、Complete、Deployed、Closed）に減らし、
  BIPの重要な変更を追跡するためのチェンジログセクションを導入し、コメントシステムを廃止しました。
  8月には、Luke DashjrがBIPエディターのリストから[外されました][news418 dashjr removal]。
  11月には、Mark "Murch" Erhardtが、エディターレビューを待つ提出物のバックログを理由に挙げて、
  BIPエディターチームを刷新する提案を[再提起しました][news433 bip editors]。Erhardtは、
  全員が定期的に貢献する3名のエディターチームを希望し、ボランティアは期限付きでも貢献できると付け加えました。
  同じ議論の中で、何人かがボランティアに名乗りを上げ、BIPエディターのOlaoluwa Osuntokunは年末に
  役割から退く計画を示しました。

{:#featurenegotiation}

- **P2P機能のネゴシエーション:** Anthony Townsは、オプション機能のアナウンスとネゴシエーションのために、
  `version`と`verack`の間に送信される単一の`feature` P2Pメッセージを[提案しました][news386 feature]。
  これは、バージョンバンプの調整なしに実装がP2Pプロトコルを拡張できるよう設計されています。
  この提案は[BIP434][]として公開され、Bitcoin Core 32.1に[実装されました][news410 bip434]が、
  まだどの機能もアドバタイズしていません。[ステイルチップリレー](#staletiprelay)はこれに依存しており、
  Townsのドラフト[BIP333][]も同様で、各ピアが[v2 P2Pトランスポート][topic v2 p2p transport]向けに
  自身の1 byteメッセージタイプIDを選択することを[可能にします][news426 aliases]。

{:#cosigners}

- **Co-signerのVaultとポリシー:** Johan T. Halsethは、co-signer（共同署名者）が
  署名するものについてできるだけ少ない情報しか学習できないよう、[MuSig2][topic musig]の
  ブラインド化バージョンを使用するプロトタイプの[Vault][topic vaults]的スキームを
  [投稿しました][news386 vault]。引き出しに署名する前に、co-signerはブラインドトランザクションが
  Vaultの相対タイムロックを持つことのゼロ知識証明を要求します。Sigbashは、
  MuSig2とゼロ知識証明を使用して、署名するトランザクションを見ることなくユーザーのポリシーを強制する
  co-signingサービスのバージョンを[発表しました][news393 sigbash]。また、昨年の
  [チェーンコード委任][yir25 ccdelegation]提案は[BIP89][]として[公開されました][news392 bip89]。
  10月には、Luke Carriereが、異なる設計のウォレットとco-signerが相互運用できるよう
  co-signerが強制するポリシーを標準化するドラフトを[投稿しました][news430 policies]。

{:#pcntheory}

- **<!--payment-channel-network-theory-->ペイメントチャネルネットワーク理論:** René Pickhardtは、「ペイメントチャネルネットワークの数学的理論」
  と題するライトニングネットワークに関する包括的な研究を[発表しました][news389 channel theory]。
  この研究の中で、Pickhardtは、チャネルの枯渇や資本の非効率性など、ライトニングで観察されるいくつかの現象と、
  それらがどのように相互に関連しているかを分析するための幾何学的フレームワークを提供しています。
  研究で得られた結論に基づき、Pickhardtは、[Arkプロトコル][topic ark]が
  エンドユーザーの支払いソリューションとしてよりも、ライトニングの効率を改善するための
  [チャネルファクトリー][topic channel factories]としてより活用できるかどうかに関する
  議論を始めました（[ニュースレター #387][news387 channel factories]参照）。
  その後、8月には、8144225309がZmnSCPxjのチャネルファクトリー設計である
  SuperScalarの実装を公開しました（[ニュースレター #419][news419 superscalar]参照）。

{:#privatebroadcast}

- **<!--private-transaction-broadcast-->プライベートトランザクションブロードキャスト:** また1月には、Bitcoin Coreが、
  `sendrawtransaction`で送信された各トランザクションを独自の短寿命のTorまたはI2P接続経由で送信する
  `privatebroadcast`オプションを[追加しました][news388 private]。これは、送信者のIPアドレスを
  [秘匿し][topic transaction origin privacy]、個別のトランザクションがリンクできないようにするよう設計されています。
  このオプションは[Bitcoin Core 31.0][news402 core31]でリリースされ、
  [31.1][news413 private]ではTorを回避する可能性のある接続再試行が修正されました。
  その後の修正では、不正な動作をするピアの[切断][news425 private]や
  [キャンセルされた][news426 private]ブロードキャスト試行からのリークに対処し、
  機能は実験的とマークされました。11月には、Abubakar Sadiq Ismailが、
  プライベートブロードキャストを使用しないBitcoin Coreのウォレット再ブロードキャストを通じて
  アドレスをノードにリンクさせる攻撃について[投稿し][news434 rebroadcast]、
  いくつかのPRでウォレットの再ブロードキャスト対象を制限することが提案されています。

## 2月

{:#hornet}

- **Hornet Node:** Toby Sharpは、Bitcoinのコンセンサスルールの実行可能な仕様を中心に構築された
  Sharpの実験的クライアントであるHornet Node向けの、高度に並列化されたUTXOデータベースを
  [発表しました][news391 hornet]。32コアのマシンに128 GBのRAMを搭載したSharpの初期ベンチマークでは、
  Hornet Nodeはメインネットチェーンを15分で再検証したのに対し、Bitcoin Core 30.0は167分かかりました。
  両方ともスクリプトと署名のチェックはスキップされました。4月には、Sharpは今後の課題として残されている
  スクリプト実行以外のブロック検証ルールの[仕様策定を完了しました][news402 hornet]。
  その時点で34のルールがあり、それぞれ英語で記述され、独自のC++関数によってチェックされます。
  2月時点では非公開だったコードは、現在[公開されています][hornet gh]。
  Sharpは、完全な仕様によって、最終的にBitcoinクライアントがそれに準拠していることの
  [形式検証](#formalverification)が可能になると期待しています。

{:#opreturnstats}

- **OP_RETURN統計:** Bitcoin Core 30.0がOP_RETURNアウトプットのデフォルトのリレー制限を
  [緩和した][yir25 opreturn]後、Anthony Townsは、リリースをまたぐ約20,000ブロックにわたる
  それらの使用状況の統計を2月に[投稿しました][news393 opreturn]。
  そのようなアウトプットを含む2,440万件のトランザクションのうち、
  396件が以前の83 byte制限を超えており、OP_RETURNデータの0.44%を占め、
  61件は複数のOP_RETURNアウトプットを持っていました。埋め込みデータに関する2つのコンセンサス提案、BIP110とSegDataは、
  [ソフトフォークのまとめ](#softforks)で取り上げています。

{:#dustdisposal}

- **<!--dust-attack-mitigations-->ダスト攻撃の緩和:** Bubb1esは、[ダスト攻撃][topic output linking]中に送信されたUTXOを
  処分する方法を[提案しました][news391 dust disposal]。ウォレットは通常、
  ダストアウトプットにラベルを付けたりロックしたりして対処しますが、
  その印はウォレットを鍵から復元すると失われる可能性があります。Bubb1esは代わりに、
  全額を使用するトランザクションを作成してOP_RETURNアウトプットを持たせることで、
  そのUTXOを使用不可能にすることを提案しました。その後5月に、
  ウォレットがそれらのアウトプットを正しく処分する標準化された方法を定義する専用の仕様
  [BIP451][]がマージされました（[ニュースレター #404][news404 bip451]参照）。
  BIPドラフトでは、ダストUTXOを単一の金額ゼロのOP_RETURNアウトプットに送り、
  インプットの全額をトランザクション手数料として支払うことを要求しています。

{:#descriptors}

- **<!--descriptor-extensions-->ディスクリプターの拡張:** 今年、[アウトプットディスクリプター][topic descriptors]の
  いくつかの拡張が提案されました。Craig Rawは、[サイレントペイメント][topic silent payments]向けの
  新しいトップレベルディスクリプター式`sp()`を[提案し][news387 sp desc]、[BIP392][]として仕様化しました。
  彼はまた、[BIP393][]でディスクリプターに注釈の形で有用なメタデータを追加する仕様も
  [提案しました][news394 annot desc]。Jean Pabloは、P2TRアウトプットをアウトプット鍵で直接表現する
  `rawtr()`を[提案し][news419 rawtr]、[BIP394][]として仕様化されました。NTLは、
  [Taproot][topic taproot]のキーパスを使用不可能にする仕様を[提案し][news423 unspend]、
  João Diasは、[miniscript][topic miniscript]にハッシュフラグメント向けのプライベート形式を
  追加することを[提案しました][news428 hash preim]。最後にRawは、決定論的な方法で
  ディスクリプターを記述する正規形を定義する別のBIPを[提案しました][news435 canon]。

<div markdown="1" class="callout" id="vulns">

## 2026年のまとめ: 脆弱性の開示

2026年、Optechは24件以上の脆弱性開示をまとめました。また、いくつかのプロジェクトが修正の提供と
開示の方法を変更しました。大規模言語モデル（LLM）は、いくつかのバグの発見にも役立ちました。

_注: Optechは、ユーザーへの被害リスクを最小限に抑えるために合理的な努力をしたと考えられる場合にのみ、
脆弱性の発見者の名前を公開します。このセクションで言及されたすべての個人の洞察と、
ユーザーの安全への明確な配慮に感謝します。_

10月、Bitcoin Coreは、単純なLLMプロンプトで発見されるような、容易に発見可能と分類される
バグに対するセキュリティポリシーを[改訂しました][news429 policy]。現在は、
猶予期間を待つのではなく、修正を保守されているすべてのリリースにバックポートし、
ポイントリリースと併せてアドバイザリを公開します。Core Lightningは8月に別のアプローチを取りました。
[26.06.7をバイナリとしてリリースし][news420 cln embargo]、ソースコードの公開を14日間保留して、
後の検証のため[再現可能ビルド][topic reproducible builds]に依存しました。
[その後の][news424 cln]セキュリティリリースではソースはすぐに公開されましたが、
一部のテストの公開は一時的に保留されました。

AIが支援したレビューも多くの報告を生み出しました。BTCPay Server 2.4.7は、AnthropicのOSS Scannerプログラムからの
85件の指摘を[修正しました][news430 btcpay]。SpiralのProject Loupeは、[LDK][news430 loupe]と
[Bitcoin Core][news433 orphan]のバグを発見し、そのスキャナーはCoinswapの[監査][news415 coinswap]にも
使用されました。セキュリティリリースも頻繁になりました。8月から12月にかけて、Eclairは
セキュリティ修正を含む8つのポイントリリース（[0.14.2][yir eclair 0.14.2]、[0.14.3][yir eclair 0.14.3]、
[0.14.4と0.14.5][yir eclair 0.14.4]、[0.14.6][yir eclair 0.14.6]、[0.14.7と0.14.8][yir eclair 0.14.7]、
[0.14.9][news435 eclair]）をリリースし、BTCPay Serverは6つ（[2.4.2][news418 btcpay]、
[2.4.3][yir btcpay 2.4.3]、[2.4.4][yir btcpay 2.4.4]、[2.4.5][yir btcpay 2.4.5]、
[2.4.6][yir btcpay 2.4.6]、[2.4.7][news430 btcpay]）、Core Lightningは5つ（[26.06.7][yir cln 26.06.7]、
[26.06.8][news424 cln]、[26.06.9][yir cln 26.06.9]、[26.06.10][yir cln 26.06.10]、
[26.06.11][yir cln 26.06.11]）、LDKは5つ（[0.2.5][yir ldk 0.2.5]、[0.2.6][yir ldk 0.2.6]、
[0.2.7][yir ldk 0.2.7]、[0.2.8][yir ldk 0.2.8]、[0.2.9][news435 ldk release]）をリリースしました。
BTCPay Server 2.5.0では、前回のリリース以降181件のセキュリティアドバイザリレポートが解決されたと
[報告されています][news435 btcpay release]。

1月には、Bitcoin Coreが、バージョン30.0と30.1で特定のレガシーウォレットの移行に失敗すると、
ウォレットディレクトリが削除され、資金を失う可能性があると[警告しました][news387 migration]。
バージョン30.2でこのバグは[修正されました][news388 core]。

5月には、Niklas Göggeが、Cory Fieldsによって発見され29.0で修正された、Bitcoin Coreの並列スクリプト検証における
use-after-freeバグであるCVE-2024-52911を[開示しました][news405 uaf]。マイナーは、
Proof of Workのコストと引き換えに、特別に細工された無効なブロックでノードをクラッシュさせることができました。
また、5月にはChandra Pratapが、オールゼロのファンディングtxidを持つチャネル開設メッセージが
Core Lightningをクラッシュさせることを[開示しました][news407 cln]。6月には、
Nishant Bansalが、タイムスタンプがゼロの[ゴシップ][topic channel announcements]メッセージが
LNDをクラッシュさせることを[開示しました][news411 lnd]。両LNバグはファジングで発見されました。

7月末、[COLDCARD][news416 coldcard]ハードウェア署名デバイスで生成されたシードを持つウォレットから
攻撃者が資金を盗みました。Galaxy Researchは後に、少なくとも1,778 BTCの盗難をこのバグに
[起因するものとしました][galaxy coldcard]。2021年のファームウェアの変更により、
意図せずシード生成がハードウェア乱数生成器から予測可能なソフトウェアのものに切り替わっており、
ファームウェア4.0.1から4.1.9を実行しているMk2とMk3デバイスで補助的なダイスロールなしに生成されたシードは、
意図した128 bitではなく、約40 bitのエントロピーしか持っていませんでした。
7月31日にリリースされた修正済みファームウェア以前のMk4、Mk5、Qデバイスで生成されたシードは、
攻撃がより困難でしたが、意図したセキュリティレベルを大きく下回っていました。
数人の開発者が、AIモデルの助けを借りてすばやく攻撃を再現しました。ファームウェアの更新では
既存のシードは修復されないため、影響を受けるユーザーは資金を新しいウォレットに移動する必要があります。

同じく7月、PratapはCore Lightningのゴシップの処理方法における2つのメモリ枯渇バグを
[開示しました][news416 cln]。8月、BTCPay Server 2.4.2では、認証されていないリモート攻撃者に
LNDの認証情報ファイルを公開する重大な脆弱性が[修正されました][news418 btcpay]。
攻撃者はそれを使って資金を盗みました。その月の後半、Bastien Teinturierは、
バージョン0.21.0より前のLNDが1回の承認後に協調閉鎖されたチャネルを忘れてしまうことを
[開示しました][news419 lnd]。その後ブロックの再編成によって閉鎖トランザクションが削除されると、
ピアはペナルティを受けることなく失効したコミットメントトランザクションを承認してチャネルを空にできました。
開示および元の記事では0.20.0に修正が含まれていたとしましたが、バックポートは0.20.1の前に
[取り消され][lnd 10523]、修正は0.21.0で最初に提供されました。
0.20リリースのユーザーはアップグレードする必要があります。

8月後半から11月にかけて、いくつかの開示で、ピアがLNノードをクラッシュさせる方法が説明されており、
その多くはチャネルを必要としませんでした:

- *Core Lightning:* Erick Cestariは、応答が決して読み取られない`ping`メッセージの大量送信について
  [説明しました][news421 cln]。Bansalは、両端で同じノードを指定するチャネルアナウンスメントからの
  クラッシュを[報告し][news429 cln]、後に`channel_id`を共有する2つのチャネルからの
  [別のクラッシュ][news433 cln]も報告しました。そのうちの1つはEugene Siegelが発見しました。

- *Eclair:* Matt Morehouseは2つのバグを[開示しました][news425 eclair]。
  1つめは彼のsmiteファザー（fuzzer）で発見し、2つめはLLMにコードベースから
  類似の問題を検索させて発見しました。
  Cestariは、チャネル開設におけるさらに2つのバグを[開示し][news427 eclair]、
  1つめはMorehouseがsmiteを使って発見しました。rorpは、`start_batch`メッセージを通じた
  メモリ枯渇を[開示しました][news432 eclair]。

その他のLNの修正は、悪意のあるピアまたは支払人による窃取に対処したものです。10月、LDKは、
再接続するピアがコミットメントを見逃したと偽って主張し、転送中の[HTLC][topic htlc]を
盗むことができるバグを[修正しました][news426 ldk]。Eclairは、送信HTLCが受信HTLCの後に
期限切れになることを[許していた][news428 trampoline][トランポリンペイメント][topic trampoline payments]の
バグと、ピアからの検証されていないデータに基づいて無効なトランザクションに
[署名してしまう][news428 splice][スプライシング][topic splicing]のバグを修正しました。
また10月には、攻撃者がLNP2PBotを悪用した後、インボイスごとに1つのペイメントハッシュを厳密に要求するよう
[BOLT11][]が[更新されました][news428 bolt11]。LNP2PBotのインボイスパーサーとLNノードは、
同じインボイスから異なるハッシュを選んでいました。ボットは完了した支払いを未払いとして扱っていたため、
攻撃者は二重に支払いを受けることが可能でした。

12月には、まず[Eclair][news434 eclair]、次に[LDK][news435 ldk]が同じスプライシング攻撃を修正しました。
ピアはスプライシングを中止し、同じトランザクションを再度ネゴシエートし、
後に最初の試行の失効したコミットメントをブロードキャストすることができ、そのHTLCは
ノードが請求できなくなっていました。[Eclair 0.14.9][news435 eclair]と
[LDK 0.2.9][news435 ldk release]は、それぞれチャネルピアが失効したコミットメントを使用して
HTLCの金額を盗むことができる別のバグも修正しました。

Bitcoin Coreは10月と11月に7件のアドバイザリを公開しました。[最初の3件][news429 core]は
新しいポリシーを使用したもので、すべてProject Loupeによって発見され、
2つのメモリ枯渇バグと悪用が非現実的と考えられたundoファイルのオーバーフローをカバーしていました。
その後、Antoine Poinsotは29.2と30.0で修正された3件のバグに対する追加のアドバイザリを
[発表しました][news431 core]: 再編成後にマイナーがブロックテンプレートを作成できなくなる可能性がある
重大度「高」のバグ、一部のノードですべてのインバウンドな[Tor][topic anonymity networks]ピアに
ホワイトリスト権限を付与するもの、ピアが[コンパクトブロック][topic compact block relay]の処理を停止させることができるものです。
最後に、Greg Sandersが、Project Loupeとstutxoによって独立に報告された、
ピアがノードによるブロックとトランザクションの処理を一時的に停止させることができるバグを
[開示しました][news433 orphan]。

10月末、LNDは、デフォルトでMultipath TCPリスナーを無効化することで、
Linuxカーネルの脆弱性を[緩和しました][news430 lnd]。実証されたリモートエクスプロイトでは
これが必要でした。運用者は依然としてパッチ適用済みカーネルが必要です。

</div>

## 3月

{:#nversion}

- **nVersionのnonce空間:** Matt Coralloは、ブロックヘッダーの`nVersion`フィールドの24 bitを
  マイナー向けの追加のnonce空間として確保することを[提案しました][news395 nversion]。
  以前の16 bitから拡張したものです。これにより、マイニングハードウェアは、
  コントローラーから新しい作業を必要とする前に256倍のヘッダーを試行できます。
  一部のデバイスはすでに同じ目的で`nTime`のbitを使用し始めており、
  これはブロックタイムスタンプを歪める可能性があります。この提案は[BIP323][]として公開され、
  [BIP320][]を置き換えることになり、[ソフトフォークシグナリング][topic soft fork activation]用に5 bitが残されます。
  Bitcoin Coreは現在、未知のソフトフォークに関する警告からこの予約bitを[除外しています][news409 bip323]。

{:#lnspecs}

- **スプライシング、Taprootチャネル、ゼロ手数料コミットメント:**
  昨年の[実装の進捗][yir25 lnsplicing]に続き、チャネルを閉じることなくピアがチャネル資金を追加または
  削除できる[スプライシング][topic splicing]が、3月にLN仕様に[マージされました][news398 splicing]。
  5月には、MuSig2を使用して協調閉鎖をより小さくプライベートにするものの、
  [ゴシップアップグレード][news429 gossip]を待つ間[非公開][topic unannounced channels]にする必要がある
  [Simple Taproot Channel][news404 taproot]、および
  手数料の支払いを子トランザクションに任せ、ピアが手数料率に合意する必要がなくなる
  [ゼロ手数料コミットメント][news404 0fc]が仕様に追加されました。Core Lightning 26.04では、
  スプライシングがデフォルトで[有効になり][news402 cln]、LND 0.21.0-betaでは
  本番環境向けのSimple Taproot Channelが[追加され][news409 lnd]、
  Eclair 0.14.0ではゼロ手数料コミットメントを実験的機能として、
  3つすべてを[サポートしました][news407 eclair]。

{:#nosoftfork}

- **Argo、BLISK、PIPEs v2、Binohash:** 年初に発表された4つの提案は、
  既存のコンセンサスルールの下でよりリッチな使用条件を強制する方法を説明しています。
  昨年の[Garbled Lock][yir25 garbled]に続き、Liam EagenとYing Tong Laiは、
  算術回路上のガーブリング技術であるArgoを[公開しました][news390 argo]。
  彼らはこれが[BitVM][topic acc]スタイルのコントラクトに対して1,000倍以上効率的な
  ガーブルSNARK検証器を可能にすると主張していますが、それらの検証器の構築は後の研究に残されています。
  Oleksandr Kurbatovは、AND/OR認可ポリシーを1つの公開鍵にコンパイルするBLISKを
  [紹介しました][news392 blisk]。これはANDゲートに[MuSig2][topic musig]を、
  ORゲートにディフィー・ヘルマン鍵交換を使用します。支出には単一の[Schnorr署名][topic Schnorr signatures]のみが必要で、
  署名者のみがポリシーを見ることができます。Misha Komarovは、有効なゼロ知識証明の存在などの
  条件が満たされた場合にのみ秘密鍵を公開するウィットネス暗号化を使用するPIPEs v2を
  [説明しました][news393 pipes]。鍵は、いずれかの参加者が誠実であれば秘密を保つよう設計された
  分散セットアップで作られます。Komarovはその結果をバイナリ[コベナンツ][topic covenants]と呼びました。
  これはアウトプットが使用できるかどうかを制御するが、どのように使用するかは制御しないためで、
  使用ごとに約100〜200ドルの計算をレンタルする必要があると[見積もりました][pipes cost]。
  Robin Linusは、約84 bitの衝突耐性を持つBitcoin Script用のハッシュ関数であるBinohashを
  [紹介しました][news396 binohash]。これはProof of Workによる署名のグラインディングと
  レガシーな`OP_CHECKMULTISIG`の`FindAndDelete`動作を組み合わせたもので、
  論文によれば、限定的なトランザクションのイントロスペクションを可能にします。

<div markdown="1" class="callout" id="silentpayments">

## 2026年のまとめ: サイレントペイメント

[BIP352][]で定義された[サイレントペイメント][topic silent payments]は、
受取人がオンチェーンで支払いをリンクされることなく、1つの再利用可能なアドレスを公開できるようにします。
いくつかのウォレットはすでにこれらのアドレスに送信できました。2026年には、新しい仕様、
libsecp256k1モジュール、そしてより高速なスキャンサーバーが、より困難な部分、
つまり支払いのためにすべての対象トランザクションをチェックする必要がある受信に対処しました。

BIP352自体は1つのプロトコル変更を受けました。2月、Sebastian Falbesonerは、
単一の受取人へのアウトプットで満たされたブロックが、その受取人がスキャンするのに
数分かかる可能性があることを[説明しました][news392 kmax]。BIPは現在、
トランザクションを受取人グループあたり2,323アウトプット（標準トランザクションに収まるTaprootアウトプットの最大数）に
[制限しており][news395 kmax]、ワーストケースを数十秒に削減します。この制限は理論的には
以前のバージョンと互換性がありませんが、既存のウォレットは影響を受けないと予想されていました。
BIPはまた、ウォレットがダストなど無視することを選んだアウトプットを見つけた後も
スキャンを続けるよう[警告しています][news400 filter]。そうしないと、同じトランザクション内の
後のアウトプットを見逃す可能性があるためです。

ウォレットのバックアップと支払いをカバーする3つの新しいBIPがあります。Craig Rawの
[BIP392][news396 descriptor]は`sp()`[ディスクリプター][topic descriptors]を定義し、
彼の[BIP393][news400 annotations]は、任意のディスクリプターにスキャンを開始するブロックの高さなど、
復元ヒントを運べるようにします。nymiusによる[BIP376][news401 psbt]は、
サイレントペイメントアウトプットを使用するために必要な[PSBT][topic psbt]フィールドを追加し、
[BIP375][]の作成フィールドを補完します。

7月、Bitcoin Coreの`libbitcoinkernel`ライブラリは、外部プログラムがサイレントペイメントを
スキャンするために必要なインプットデータを[公開し始め][news414 kernel]、
素のトランザクションを自分で解析することから解放されました。その月の後半、libsecp256k1は、
フルノードによる送信とスキャン用のサイレントペイメントモジュールを[マージし][news415 libsecp]、
バージョン0.8.0で[リリースされました][news417 libsecp]。その後Bitcoin Coreは
それを[使用して][news425 core]独自のBIP352実装を開始し、その後すぐに支払いを見逃す可能性のある
バグを[修正しました][news426 core]。ユーザーはまだBitcoin Coreでサイレントペイメントを
送受信することはできません。[送信][core sp send]と[受信][core sp receive]のPRは
12月中旬時点でまだオープンでした。

ウォレットのサポートも年間を通じて拡大しました:

- *<!--sending-->送信:* [Nunchuk][news393 nunchuk]、[Electrumプラグイン][news419 electrum]、
  [Breez SDK][news432 breez]がサイレントペイメントアドレスへの支払いのサポートを追加しました。

- *<!--receiving-->受信:* Sparrowは、年の初めに[BIP375のサポートを追加した][news397 sparrow]後、
  エアギャップのハードウェア署名デバイス向けを含む受信ウォレットを[追加しました][news410 sparrow]。
  [Ibis Wallet][news428 ibis sp]も受信を追加し、Bull Bitcoin Mobileは
  実験的な送受信を[追加しました][news432 bull sp]。

- *<!--scanning-->スキャン:* 1月に[取り上げた][news389 frigate]Frigateサーバーは、
  ウォレットに代わってスキャンを行い、より多くのタイプのGPUに
  [対応しました][news401 frigate]。Sparrowの受信ウォレットはこれに依存しています。
  サーバーにはウォレットのスキャン鍵を提供する必要があるため、その運用者は受信支払いを見ることができますが、
  使用することはできません。別のスキャナー、[spscand][news432 spscand]は、
  Electrumプラグインも支払いを受信できるようにし、ユーザー自身のノードを使用してスキャンできます。

より難しいケースに関する研究も続きました。Rob Segersは、ライトクライアントがスキャンするために
ダウンロードしなければならないデータ量を[測定しました][news422 light]。BlindBitサーバーの現在の設計では、
Taprootアウトプットのみをカバーする[コンパクトブロックフィルター][topic compact block filters]を
使用した場合の2倍以上をダウンロードします。引き換えに、誤一致はなく、
一致を見つけるたびに完全なブロックをダウンロードする必要もありません。
average_garyは、コインベーストランザクションからマイナーのサイレントペイメントアドレスに直接支払う方法を
[提案しました][news421 coinbase]。Oleksandr Kurbatovは、[MuSig2][topic musig]または
[FROST][topic threshold signature]を使用する署名者が、共同でサイレントペイメントを送信する方法を
[説明しました][news429 multiparty]。BIP352はセキュリティ証明がないため推奨していません。
証明を伴う論文は内部レビュー中です。

</div>

## 4月

{:#payjoinadoption}

- **Payjoin:** Armin Sabouriは、支払人と受取人のウォレット間の違いによって、
  観察者が[Payjoin][topic payjoin]トランザクションのインプットとアウトプットを所有者別に分割し、
  支払い金額を復元できる可能性があることを[分析しました][news399 payjoin]。
  プロトコルの非同期バージョンである[BIP77][]は、受取人が元の[BIP78][]のみをサポートする
  支払人にどう応答するかを指定するよう[更新されました][news409 bip77]。Payjoin Dev Kitは、
  両方のプロトコルを含む最初の安定バージョンを[リリースし][news419 pdk]、Bull Bitcoinは
  モバイルウォレットからの取引所の注文でPayjoinを[デフォルトにしました][news432 bull]。
  BTCPay Serverは、重複支払いのリスクとウォレットのBIP77への移行を理由に、
  BIP78のサポートを[削除しました][news435 btcpay]。

{:#lnjamming}

- **Onionメッセージとチャネルジャミング:** 4月、Erick Cestariは、攻撃者がネットワークを
  フラッディングしてピアがレート制限に達して正当なメッセージをドロップするまで、ノードが無料でリレーする
  [Onionメッセージ][topic onion messages]をどのようにジャミングできるかを[説明しました][news402 jamming]。
  Cestariは、前払い手数料からスパムをその発生源に向かって追跡するレート制限まで、
  4つの緩和策を調査しました。LN仕様はその後、チャネルピアからのみOnionメッセージを受け入れるノード向けの
  機能bitを[追加しました][news416 bit]。[チャネルジャミング][topic channel jamming attacks]については、
  LNDは昨年[シミュレーションされた][yir25 channeljamming]レピュテーションスキームの実験的なログのみのバージョンを
  [実装し][news428 lnd]、Antoine Riardは、支払いが保留される期間に基づいて手数料を請求するコントラクトを
  [提案しました][news418 cmtc]。

{:#clustermempool}

- **クラスターmempool:** 4月には、[昨年][yir25 clustermempool]実装が完了した
  [クラスターmempool][topic cluster mempool]設計を搭載したBitcoin Core 31.0も
  [リリースされました][news402 core31]。このリリースでは、祖先と子孫の制限を、
  接続されたトランザクションのクラスターあたりデフォルト64トランザクションと101,000 vbyteの制限に置き換え、
  [CPFPカーブアウト][topic cpfp carve out]を削除し、mempoolの手数料率ダイアグラムを改善する場合にのみ
  置換を受け入れ、最小リレー手数料率を下回る親の1P1Cパッケージリレーを非[TRUC][topic v3 transaction relay]
  トランザクションに[拡張しました][news386 1p1c]。各クラスターは、Pieter Wuilleの
  [スパニングフォレストリニアライゼーション][news386 sfl]アルゴリズムによって順序付けされ、使用するCPU時間を制限するために
  [コストモデル][news395 cost]が使用されます。Bitcoin Core 32.1では、Anthony Townsが、
  トランザクションアナウンスメントのピアごとのレート制限を、クラスターmempoolルールによって
  バックログが順序付けされるグローバル制限に[置き換え][news418 ratelimit]、Abubakar Sadiq Ismailは、
  チャンク手数料率を使用し、デフォルトでは既存の見積もりを下げることしかできない
  mempoolベースの手数料見積もりを[追加しました][news420 estimator]。

{:#kofnln}

- **LNノード向けのネストされたMuSig2:** ZmnSCPxjは、k-of-nマルチシグのライトニングノードを
  作成するために、ネストされた[MuSig2][topic musig]を活用することを[提案しました][news401 musigln]。
  この提案は、k-of-nマルチシグスキームに適していないshachainを使用せずにノードが失効鍵を作成できるよう、
  BOLTs仕様を変更するものです。ZmnSCPxjは、ノードのチャネルピアがコンパクトなshachain表現の代わりに
  個別の失効鍵を保存する必要があり、チャネル履歴に必要なディスク容量が3倍になるというトレードオフを指摘しました。
  ネストされたMuSig2はn-of-nプロトコルであるため、ZmnSCPxjは、12月に[BIP445][news435 FROST]で
  仕様化されたFROST（その署名プロトコルはMuSig2と類似している）からk-of-nのしきい値を
  取得できると付け加えました。

{:#kernelapi}

- **Bitcoin Kernel C API:** [2025年][yir2025 c api]の`bitcoinkernel` APIの導入に続き、
  ライブラリにいくつかの追加が行われました。あるPRは、ブロックヘッダーの操作と検証のための
  メソッドを[追加し][news390 header api]、後続のPRではヘッダーのシリアライズ用に
  APIが[拡張されました][news401 header ser]。開発者は、
  [タイムロック][topic timelocks]フィールドへのアクセス用と、
  [ブロック][news400 cont free blocks]および
  [トランザクション][news404 cont free trans]のコンテキストフリーなチェック用のインターフェースを
  [追加しました][news398 timelock api]。APIは、[ブロック高による祖先の取得][news403 ancestor]と
  各トランザクションインプットの[ウィットネススタックと`scriptSig`][news414 witness]を
  公開するためにも拡張されました。特に、[Floresta 0.9.0][news401 floresta]は
  libbitcoinconsensusをBitcoin Kernelに置き換えることで、約15倍高速なスクリプト検証を実現しました。

## 5月

{:#filters}

- **<!--compact-block-filters-->コンパクトブロックフィルター:** Csaba Purszkiは、[BIP158][]が
  [コンパクトブロックフィルター][topic compact block filters]に指定するGolomb-Riceエンコードされたセットの代替として、
  各クエリに定数時間で答えるバイナリフューズフィルターを[提案しました][news403 fuse]。
  メインネットブロックでの初期ベンチマークでは、わずかに多い帯域幅と引き換えに、
  クエリが6〜80倍高速であることが示されました。Optoutは後に、各ブロック範囲のスクリプトから
  構築されるブロック範囲フィルターに関する[フィードバックを求めました][news420 range]。
  これにより、クライアントは一致する範囲に対してのみ個別のブロックフィルターを取得します。
  初期シミュレーションでは、256ブロック範囲により、トランザクションの少ないスクリプトの合計ダウンロードサイズが
  約70%〜80%削減されました。

{:#fingerprinting}

- **<!--node-fingerprinting-->ノードのフィンガープリンティング:** Naiyomaは、`addr`メッセージ内のタイムスタンプを比較することで、
  IPv4や[Tor][topic anonymity networks]などの複数のネットワーク上の同じノードを識別する
  [攻撃][yir25 fingerprinting]の修正案を[投稿しました][news404 fingerprinting]。
  Bitcoin Coreは30日以上古いタイムスタンプを持つアドレスの共有を停止するため、
  タイムスタンプを新しくすると離脱したノードのアドレスが循環し続け、古くすると
  アドレスが早すぎる段階でドロップされる可能性があります。Daniela Brozzoniは、
  要求側のネットワーク上のアドレスについては実際のタイムスタンプを保持し、
  それ以外はランダムに古くすることを[提案し][fingerprinting reply]、Naiyomaはこれを支持しました。
  Bitcoin Coreは後に、悪意のあるTorまたはI2Pピアにノードのクリアネットリスニングポートを
  明かす可能性のある別のリークを[修正しました][news432 port]。

{:#utxosetsharing}

- **P2P UTXOセット共有:** 5月、Fabian Jahrは、[assumeUTXO][topic assumeutxo]を使用する
  新しいノードが外部ソースではなくピアからUTXOセットスナップショットをダウンロードできるようにする
  BIPドラフトを[提案しました][news405 utxoshare]。スナップショットはチャンクに分割され、
  ノードはそれらのハッシュを知っているマークルルートと照合するため、チャンクを複数のピアから取得して
  到着時に検証することができます。ドラフトは現在、[BIP434](#featurenegotiation)を使用して
  メッセージをネゴシエートします。別途、l-henriは、Bitcoin Coreがハードコードするハッシュを持つスナップショットの上に
  ブロックをリプレイすることで新しいスナップショットが生成されることを、スクリプトや署名のチェックなしに
  示すことを目的とした簡潔なSTARK証明を[投稿しました][news434 stark]。

- **BIP322汎用署名メッセージ:** Oliver Guggerは、ウォレットが使用可能な任意のスクリプトに対して
  メッセージを署名できるようにする、2018年のドラフト[BIP322][topic generic signmessage]への変更を
  [提案しました][news406 bip322]。[マージされた更新][news405 bip322]では、各署名に種別を前置し、
  ウィットネスをオフラインで検証できるよう[Proof of Reserve][topic proof of reserves]にUTXO情報を含めるなど、
  互換性のない変更を加えています。また、署名デバイスがメッセージを表示できるようにするフィールドを持つ
  PSBTベースの署名も指定しています。BIPはCompleteに進められ、その後[Ledger Bitcoinアプリ][news435 ledger]と
  [Passport Core][news435 passport]がサポートを追加しました。

{:#holepunching}

- **TCPホールパンチング:** 0xB10Cは、家庭用ルーターの背後にある2つのノードが
  同時に相互に接続を開くことで、各ルーターが相手のトラフィックを通すTCPホールパンチングを
  [提案しました][news406 holepunch]。これはBitcoin Core 30.0でデフォルトで自動ポート転送を
  [有効にしても][news365 natpmp]、多くの家庭用ノードが到達可能になっていないことを示すデータに続くものでした。
  到達可能な誠実なノードが増えれば、攻撃者がノードを[エクリプス攻撃][topic eclipse attacks]することが
  より困難になります。0xB10Cは後に、サードパーティのコーディネーターを必要としない設計も
  [検討しました][news430 holepunch]。

<div markdown="1" class="callout" id="quantum">

## 2026年のまとめ: 量子

Bitcoinの署名は、誰も公開鍵から秘密鍵を計算できない間だけ安全です。十分に強力な量子コンピューターが
あればそれが可能になり、公開鍵が知られているコインの盗難が可能になります。今年の
[耐量子][topic quantum resistance]に関する研究は、[昨年に引き続き][yir25 quantum]、Bitcoinがどのポスト量子署名スキームを使用できるか、
どのアウトプットタイプでそれらを利用可能にするか、移行されなかったコインがどうなるべきかに取り組みました。
12月、暗号解析の進歩が量子コンピューターなしでBitcoinの現在の署名を弱める可能性があるという懸念から、
9人の開発者（彼らは具体的な攻撃を認識していないとしています）がポスト量子署名を最優先事項としました。

- *<!--signature-schemes-->署名スキーム:* 研究の多くは、SHA256などのハッシュ関数のみにセキュリティが依存するハッシュベースの
  署名に集中しました。昨年末に公開されたMikhail KudinovとJonas Nickの[評価][news386 hash]では、
  それらを縮小する方法が見つかりましたが、親公開鍵から子公開鍵を効率的に導出する方法も、
  実用的なマルチシグまたはしきい値スキームも見つかりませんでした。
  最小のハッシュベース署名はステートフルで、バックアップからの復元などで状態を失った署名者は、
  ワンタイム鍵を再利用して観察者が署名を偽造できるようにしてしまう可能性があります。Nickの
  [SHRINCS][news391 shrincs]は、通常動作ではステートフルに署名し、状態が失われた可能性がある場合は
  より大きなステートレス署名にフォールバックします。その[BIPドラフト][news421 shrincs]
  （その後BIP363が割り当てられた）は、Schnorrの64 byteと比較して、548 byteから始まるステートフル署名と
  5,777 byteのステートレスフォールバックを指定しています。SHRINCSはまた、そのワンタイム署名コンポーネントの
  機械検証された証明を持つ[ライブラリ][news419 libshrincs]と最初の[セキュリティ分析][news434 shrincs]を
  受けました。[SHRIMPS][news399 shrimps]は、複数のデバイスから使用される鍵の関連設計です。

  Conduitionは、最適化されたSLH-DSAハッシュベース署名の検証が、負荷下でシングルスレッドのSchnorr検証と
  ほぼ同等に実行されたことを[報告しました][news391 slhdsa]。開発者は、ハッシュベースのスキームと、
  [Falcon][news391 falcon]のようなより小さい格子ベースのスキームを[比較し][news412 lattice]、
  Conduitionは、同種写像ベースのスキームはさらに小さく、BIP32スタイルの導出を保持できる可能性があると
  [書きました][news399 isogeny]。Pieter Wuilleは、BoP-2を[説明しました][news412 bop2]。
  これはSchnorrとポスト量子スキームを組み合わせて、どちらかを破った者が組み合わされた署名を
  変更できないようにします。Conduitionは、Scriptの520 byteのスタック要素制限を超える署名
  （最小のSHRINCS署名でさえこの制限を超えます）のためのオプションを[列挙しました][news434 stack]。署名サイズを相殺するために、
  remix7531は、多くの署名検証を1つのSTARK証明に集約することを[ベンチマークし][news412 stark]、
  Conduitionは、ブロックのポスト量子署名を1つのSNARKに圧縮することを[スケッチしました][news425 snark]。
  Conduitionはまた、secp256k1鍵とともにフォールバックSPHINCS鍵を導出するBIP32風のウォレットも
  [設計しました][news403 hd]。

- *<!--output-types-->アウトプットタイプ:* [BIP360][]は、キーパス支払いのないTaproot風のアウトプットタイプである
  P2MR（Pay-to-Merkle-Root）を[規定しました][news393 p2mr]。そのアウトプットは、
  公開鍵ではなくスクリプトツリーのマークルルートにコミットするため、アウトプット自体は公開鍵を明かしません。
  支払いの際に公開される鍵の保護には、依然としてポスト量子署名スキームが必要です。Ethan Heilmanは、
  P2MRスクリプトに、主要なものが破られた場合のよりコストの高いフォールバック署名アルゴリズムを含めることを
  [提案しました][news395 agility]。Wuilleは、Bitcoin全体が大規模に採用されたすべての署名スキームに依存するため、
  新しいスキームへの移行には最終的に古いものを無効にする必要があると[返信しました][news395 limits]。
  Antoine Poinsotは、量子脆弱な支払いを無効化するかどうかの決定を待たずにユーザーが移行できるよう、
  単純なポスト量子アウトプットタイプを[主張しました][news403 pqout]。

  Wuilleは、安価な楕円曲線を用いた支払いを保持するアウトプットタイプの量子耐性は、それらの支払いが無効化されることを
  ユーザーが確信しない限り不明確であると指摘し、トリップワイヤーでその無効化をコンセンサスに組み込むことを
  [提案しました][news412 trigger]。トリップワイヤーは、誰も秘密鍵を知らないように生成された公開鍵で
  誰かが支払いをした時点で、そのタイプの楕円曲線を用いた支払いを無効化します。Wuilleは、
  このトリップワイヤーが実際にトリガーされることは想定していないと述べました。ただし、
  トリップワイヤーの存在によって、ユーザーは常に無効化への備えを求められるため、
  将来それらの支払いを無効化するソフトフォークが行われたとしても、没収的な措置とは見なされないと書きました。
  2つめの無効化メカニズムとして、ハッシュレートの多数派が無効化をトリガーできるようにする仕組みも提案されました。

  Wuilleのアウトプットタイプ候補の[比較][news417 pqout]では、2つのタイプの採用が支持されました。
  これらのトリガーを備えたTaproot風のタイプであるP2TRv2は、十分に強力な量子コンピューターが存在する前に
  移行を容易にするために、現在のトランザクションコストを維持します。より長期的な
  [新しいウィットネススタイル][news417 pqwit]を持つP2MRベースのタイプは、楕円曲線とポスト量子支払いを
  個別に価格設定できるようにします。Conduitionは、P2TRv2と[インプット間の署名集約](#cisa)をペアにすることで、
  ユーザーに移行する手数料インセンティブを与えると[主張しました][news421 pqout]が、
  複数の開発者は2つをバンドルしないことを[選好しました][news425 pqout]。

- *<!--unmigrated-coins-->移行されないコイン:* duncan0kによる調査では、UTXOセットの金額の35.6%が、
  公開鍵またはスクリプトがすでにオンチェーンにあるアウトプットに含まれていることが[判明しました][news434 census]。
  Tadge Dryjaは、事前の準備をしていない所有者のコインを復元する際に生じるジレンマを[説明しました][news434 framework]。
  BIP32シードのように、コインを単独で制御できる秘密の証明を要求すると、BIP32以前のすべてのアウトプットを含む、
  そこから導出されなかったコインが失われてしまいます。ハッシュされたアドレスの背後の公開鍵など、
  単にまだ公開されていなかった情報を証明として受け入れると、所有者がその情報を共有した相手なら誰でも盗めることになります。

  Jameson Loppは、攻撃者が突然大量のビットコインを獲得した場合の市場参加者のインセンティブを
  [分析しました][news408 game]。更新された[Hourglass][news395 hourglass]提案は、
  ブロックあたり1つのP2PK形式の支払いを許可し、その対象アウトプットから最大1ビットコインまでしか引き出せないようにすることで、
  影響を制限することを目指しています。また[BIP361][]は、量子脆弱なアドレスへの送金を禁止する第1フェーズと、
  ECDSAとSchnorr署名による送金に対して量子安全な救済プロトコルへの準拠を求める第2フェーズを
  [示しました][news402 bip361]。Olaoluwa Osuntokunは、そのような救済のために以前から議論されていた手法を実装しました。
  これは、鍵がBIP32シードから導出されたことをzk-STARK証明を用いて[証明するもの][news403 recovery]で、
  秘密鍵のみを計算した攻撃者はこれを生成できません。

  Shinobiは、ハッシュされたアドレスの複数の復元方法のいずれかを受け入れることを[提案しました][news417 layered]。
  これは、鍵の生成方法が多岐にわたるため、単一の方法ではすべてを網羅することができないためです。
  Conduitionの[DropKick][news421 dropkick]では、
  所有権の証明を公開する前にユーザーが量子耐性のある鍵に予めコミットしておく必要があります。
  James Taggの[QSAVE][news430 qsave]は、第2要素なしで未移行のコインが送金された場合、
  そのコインを破棄するのではなく、回収用アウトプットに送金する仕組みを提案しています。
  その他のアイデアには、bitKingAEの[Proof-of-Decay][news430 decay]があります。
  これは、公開されているにも関わらず移動されていないアウトプットの価値を徐々に減らすものです。
  さらにCory Fieldsは、レガシーアウトプットを使用する際に担保の提供を義務付け、
  準備をしていた所有者がその担保を請求できるようにするという[思考実験][news434 landmines]を提示しました。

- *<!--other-protocols-->その他のプロトコル:* Osuntokunは、コンセンサス変更を必要としない[BIP324][]暗号化トランスポートの
  ポスト量子アップグレードのオプションを[概説し][news408 bip324]、LNをレイヤーごとに
  [分析しました][news408 ln]。彼は、おそらく単一のノード鍵を諦める必要があると結論付けました。
  一方、Ahmet Kurtは、LNのオフチェーンレイヤーをアップグレードし、
  オンチェーン部分についてはコンセンサスの変更に委ねるPQLNを[提案しました][news424 pqln]。

12月には、9人の開発者がポスト量子署名をBitcoinで利用可能にすることが最優先事項であると
[声明を発表しました][news434 statement]。この声明は、取り組みを加速させる背景として、
最近の出来事が挙げられています。具体的には、AI研究機関が広く使用されている暗号技術の基礎となる数学の弱点と説明した指摘や、
政府機関がポスト量子暗号技術へのより速い移行を求めていることなどが含まれます。
署名者は、具体的な攻撃を認識しておらず、非公開の情報を持っていないと明記しました。
彼らは2027年1月末までに、署名スキーム、そのScriptへの統合、
少なくとも1つの新しいアウトプットタイプの提案を策定する予定です。

声明の4日後、その署名者たちと他の1人の開発者が概要設計（[暗号技術のアップグレード設計](#cryptoupgrade)参照）を投稿しました。
その当面の懸念は量子コンピューターではなく、報告後のsecp256k1への信頼が揺らいでいるという現状です。
この設計では、P2MR風のアウトプットタイプ、長期的な署名スキームとしてSHRINCS、
そして楕円曲線を用いた支払い（より大きなP-521曲線を使用）にはトリップワイヤーを設けていました。
このトリップワイヤーは新しいアウトプットタイプにのみ適用される予定で、著者らはグループとして、
脆弱なコインの凍結や焼却についての立場を取らないと書きました。多くの反対を受けて、
グループは12月17日に投稿された[改訂版][waystone]でトリップワイヤーを削除しました。
設計および多くの代替提案は、執筆時点で引き続き活発に議論されています。

</div>

## 6月

{:#bip95}

- **Testnet5:** 6月、Pol EspinasaとFabian Jahrは、[testnet4][topic testnet]を置き換えるtestnet5を
  [提案しました][news409 testnet5]。testnet4では、長い間隔の後に最低難易度ブロックを許可する
  例外の継続的な悪用により、頻繁な小さな再編成が発生しました。これを受けて策定された[BIP95][]は、
  この例外を削除し、最低難易度を約100万倍に引き上げ、マイナーがソフトウェアをテストできるように、
  BIP54で提案された[コンセンサスクリーンアップ][topic consensus cleanup]ルールをブロック1から強制します。
  Anthony Townsは、ジェネシスブロックのマイニング用の公開プールを[セットアップしました][news431 testnet5]。
  これはメインネットのブロックハッシュにコミットするため、誰も事前にブロックをマイニングすることはできません。
  ブロックは11月に[マイニングされ][news432 testnet5]、その後[Rust Bitcoin][news433 rust]と
  [Sparrow][news435 sparrow]がサポートを追加しました。

<div markdown="1" class="callout" id="softforks">

## 2026年のまとめ: ソフトフォークの提案

このまとめでは、[量子のまとめ](#quantum)にあるポスト量子提案と、
[別項目](#cisa)にあるインプット間の署名の集約を除く、今年のコンセンサス変更の提案を取り上げています。

- *<!--consensus-cleanup-->コンセンサスクリーンアップ:* [コンセンサスクリーンアップ][topic consensus cleanup]提案（[BIP54][]）は、
  Bitcoin Inquisitionに[実装され][news392 inquisition]、[testnet5](#bip95)のブロック1から強制されています。
  Antoine Poinsotは、この提案によって防ぐことができる検証が遅いブロックの例を[signet][topic signet]上で
  [実証しました][news403 slow]。Bitcoin Coreのブロックテンプレートは現在、
  BIP54が定める両方のタイムスタンプルールに[従い][news422 template]、
  libbitcoinはすべてのルールを[実装しました][news434 bip54]。

  BIP54の2つのルールに関する[議論が続きました][news391 bip54]。1つはコインベーストランザクションの`nLockTime`を修正するルールで、
  一部の人々はマイナーから潜在的なnonce空間を奪うのではないかと懸念しています。
  もう1つはウィットネスを除いたサイズが64 byteのトランザクションを無効にするルールです。
  Jeremy Rubinは、そのようなトランザクションの利用可能性について[説明し][news408 64 byte]、代わりに、
  内部ノードのプリイメージがそのようなトランザクションとしてパースできるマークルツリーを持つブロックを
  無効化することを[提案しました][news412 merkle]。いくつかの返信ではBIP54のよりシンプルなルールを選好し、
  BIP53の根拠にはこの代替案に関する記述が[追加されました][news414 rationale]。Josh Domanは、
  2106年のブロックタイムスタンプのオーバーフローをソフトフォークで修正できるようにするために、
  BIP54のタイムスタンプルールを緩和すべきかどうか[問いかけました][news386 relax]。

- *<!--transaction-templates-->トランザクションテンプレート:* `OP_TEMPLATEHASH`は、ドラフト[BIP446][]として[公開され][news397 bip448]、
  `OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）と`OP_INTERNALKEY`をバンドルする
  [BIP448][]も併せて公開されました。Antoine Poinsotは、このバンドルを[miniscript][topic miniscript]と
  [PSBT][topic psbt]に追加する予備的な取り組みについて[説明し][news395 tooling]、
  Bitcoin Inquisitionはsignetで`OP_TEMPLATEHASH`を[有効にしました][news415 inquisition]。Greg Sandersは、
  [LN-Symmetry][topic eltoo]の概念実証をこのバンドルを使用する形に[移行しました][news390 symmetry]。
  AaronZhangは、新しい状態が意図的に公開された古い状態を置き換える実験用のLN-Symmetryチャネルをsignetで
  [実行しました][news434 symmetry]。Steven Rooseは、このopcodeを使用した[Ark](#ark)実装を
  [実証しました][news419 ark]。

  Ademanは、`OP_CHECKTEMPLATEVERIFY`（[CTV][topic op_checktemplateverify]）だけで構築された
  [Vault][topic vaults]を[リリースしました][news408 vault]。Lillian Wangは、
  いくつかのコベナンツ提案の下でのVaultの構成を[比較しました][news425 vaults]。John Lawは、
  多くのユーザーのLNチャネルが1つのアウトプットを共有し、各小さな請求が大きなものへのチャンスに
  置き換えられるDepotsを[説明しました][news425 depots]。DepotsはCTVとCSFSの両方を必要とします。

- *その他のopcode提案:* [`OP_TXHASH`][news390 txhash]（BIP346）、[`OP_PAIRCOMMIT`][news395 paircommit]（BIP442）、
  [`OP_TWEAKADD`][news407 tweakadd]（BIP449）のBIPドラフトが公開されました。billymcbipは、
  `scriptPubKey`を共有するアウトプットの統合をより安価にする`OP_CHECKCONSOLIDATION`を[提案しました][news386 cc]。

- *Script Restoration:* スクリプトの検証コストを制限するvaropsバジェットや、
  2010年に無効化されたopcodeを復元する[Tapscript][topic tapscript]バージョンが、
  [BIP440][]および[BIP441][]のドラフトとして[公開されました][news400 gsr]。
  11月、Julian MoikとRusty Russellは、
  このTapscriptのバージョンを規定する5つのドキュメントの概要を[投稿しました][news434 gsr]。
  これらはまた、`OP_TX`イントロスペクションopcode、CSFS、`OP_TWEAKADD`、および再利用可能なマクロを追加します。
  彼らは、5つすべてを1つのソフトフォークとして一緒にアクティベートすることを提案しました。

- *<!--embedded-data-->埋め込みデータ:* [BIP110][]は、トランザクション内の一部のデータキャリー技術に対して提案された1年間の制限で、
  [公開され][news392 bip110]、その後、このルールを適用したノードが8月にチェーンを分割して停止した後、
  [クローズされました][news418 bip110]。MrHashは、任意のデータを格納するための
  プルーニング可能なブロック領域であるSegregated Dataを[提案しました][news417 segdata]。

- *<!--other-proposals-->その他の提案:* Asher Haimは、2106年にオーバーフローする前に、
  ブロックタイムスタンプを32 bitから64 bitに移行する準備をするよう開発者に[促しました][news386 2106]。
  Josh Domanは、親トランザクションの承認が遅れた場合に支払いを期限切れにすることを[提案しました][news417 expiry]。
  これは以前のトランザクション期限切れ提案の[フリーリレー][topic free relay]問題を回避するものです。
  Ori Newmanは、ハッシュレートの26%を持つマイナーが、
  [ドライブチェーン][topic sidechains]提案（BIP300）の下で引き出しを無期限に検閲できると[主張しました][news430 bip300]。

</div>

## 7月

{:#formalverification}

- **<!--formal-verification-->形式検証:** remix7531による機械検証されたRocq証明は、libsecp256k1に含まれるC言語コードが、
  曲線の位数を法としてスカラーを正しく乗算することを[示しました][news401 secp]。
  その後、remix7531はJonas Nickと共に、libshrincsを[公開しました][news419 libshrincs]。
  これは、[ポスト量子][topic quantum resistance]暗号の提案であるSHRINCSで使用される
  ワンタイム署名スキームのC実装であり、機能的な正しさと偽造困難性に関する機械検証された証明が付随しています。
  Keagan McClellandは、Lean言語を用いてBitcoinプロトコルの一部を定義したbtc-verifiedを[発表し][news414 btcverified]、
  そのモデルでは、Bitcoin Coreのマークルルートのミューテーションチェックを通過する2つのトランザクションリストが、
  SHA256衝突なしにルートを共有できないことを証明しました。Pieter Wuilleは、
  [コンセンサスクリーンアップ][topic consensus cleanup]提案に含まれる2つのタイムスタンプルールが、
  与えられた経過時間と合計作業量に対してチェーンの長さを制限することのLean証明を[投稿しました][news425 bounds]。
  Hyunhum Choは、形式的に定義されたセマンティクスと安全特性の証明を持つ、
  Bitcoin Scriptにコンパイル可能な命令型言語であるBithovenを[紹介しました][news391 bithoven]。

{:#cisa}

- **<!--cross-input-signature-aggregation-->インプット間の署名の集約:** 7月、Fabian Jahrは、複数の鍵とメッセージに対する単一の64 byte署名を生成する
  対話型プロトコルである[DahLIAS][yir25 dahlias]のBIPドラフトを[投稿しました][news415 dahlias]。
  Jahrは後に、複数のインプットを持つトランザクションのサイズを削減するために
  [インプット間の署名の集約][topic cisa]（CISA）を追加するソフトフォークであるBIP460を[提案しました][news417 cisa]。
  新しいウィットネスバージョンを使用するアウトプットのキーパス支払いは、1つのDahLIAS署名を共有するか、
  対話なしの半集約を使用して署名データをほぼ半分にするか、オプトアウトすることができます。
  スクリプトパス支払いは集約されません。BIP460とそれが使用する2つの集約スキームは、11月にBIPドラフトとして[公開されました][news430 cisa]。

{:#offers}

- **BOLT12オファー:** 7月、2024年に[マージされた][yir24 offers][オファー][topic offers]の
  BOLT12仕様に[支払人の証明][topic proof of payment]が[追加されました][news416 proofs]。
  支払いのプリイメージはインボイスが支払われたことを証明しますが、誰によって支払われたかは証明しません。
  支払人の証明は、支払人がインボイスを要求したことも証明し、選択されたインボイスフィールドを省略できます。
  以前、BLIP42では、インボイスリクエストが支払人のオファーを運ぶ方法を[仕様化し][news406 contacts]、
  受取人が既知の連絡先を認識して返金などができるようにしました。LNDは、オファーの実装を[開始し][news410 lnd]、
  12月までに、デフォルトで無効ですが、オファー支払いの受信のサポートを[マージしました][news435 lnd]。
  ただし、オファーへの支払いはまだできません。

## 8月

{:#staletiprelay}

- **<!--stale-tip-relay-->ステイルチップリレー:** Ramとw0xltは、最近発生したステイルチェーンチップをアナウンスするための、
  [BIP434](#featurenegotiation)を使用してネゴシエートされるオプトインの`staletip` P2Pメッセージを
  [提案しました][news417 staletip]。ステイルブロックの発生率は、ブロックがどれだけうまく伝播するかを
  [示します][yir25 stalerates]が、競合するブロックが勝つとブロックのリレーが停止するため、
  測定が困難です。各アナウンスメントは、ステイルブランチのヘッダーを運び、送信者がブロックデータを
  提供するかどうかを示します。この提案は、[BIP332][]ドラフトとして[公開されました][news423 staletip]。
  Antoine Poinsotは、ブロックデータまでリレーするとマイニングインセンティブを変える可能性があるため、
  最初はヘッダーのみをリレーすることを[提案しました][news432 staletip]。PoinsotとBIP共著者のAnthony Townsは、
  その影響は小さいと予想しています。

{:#staticbinaries}

- **Bitcoin Coreの静的バイナリ:** 8月、Michael Ford（fanquake）は、
  既存の[Guixインフラストラクチャ][topic reproducible builds]を使用し、最後まで残っていたランタイム依存関係を削除した、
  Linux上のBitcoin Coreの静的リリースバイナリ用のテストビルドを[発表しました][news418 static bin]。
  現在のLinuxリリースバイナリは、ユーザーのオペレーティングシステムからCライブラリ（glibc）を読み込むため、
  互換性のあるバージョンを持つOSでのみ動作し、再現可能ビルドによるユーザー検証が可能な範囲外で一部のコードを実行します。
  Fordは、`bitcoind`とその他のコマンドラインユーティリティのテストバイナリをリリースしました。
  2022年に始まったこの作業では、GCCコンパイラーやglibc自体など、外部依存関係にいくつかの変更が必要でした。

{:#replayprotection}

- **<!--opt-in-replay-protection-->オプトイン型リプレイ保護:** [BIP110](#softforks)のアクティベーションの試みが失敗した後、
  Moonsettlerは、トランザクションをチェーン分岐の片側のみで有効にする方法である
  オプトイン型リプレイ保護を[提案しました][news420 replay]。トランザクションは、
  [Taproot annex][topic annex]内で以前のブロックのハッシュにコミットし、
  そのブロックを含むチェーン上でのみ有効です。
  Sjors Provoostは後に、新しいウィットネスバージョンを使用する別方式を[プロトタイプしました][news430 replay]。
  その手法では、annexでブロック高を指定し、署名はそのブロックのハッシュにコミットします。
  Anthony Townsは、[BIP118][]スタイルの公開鍵エンコーディングを使えば新しいウィットネスバージョンを
  避けられると返信しましたが、Provoostはキーパス支払いでは機能しないと考えていました。

- **HWIメンテナンスモードに移行:** 8月にはまた、Bitcoin Coreと他のソフトウェアがハードウェア署名デバイスと
  通信することを可能にする[HWI][topic hwi]（Hardware Wallet Interface）が、
  [HWI 3.2.0][news392 hwi]で開始された[MuSig2][topic musig]サポートの完了を超えて、
  新機能やデバイスを受け入れないことをAva Chowが[発表しました][news420 hwi]。
  MuSig2を含むリリースがおそらく最後となり、代替が準備できたらリポジトリはアーカイブされます。
  Chowは、HWIのPythonコードベースは[再現可能なビルド][topic reproducible builds]ができず、
  Bitcoin Coreとの同梱を妨げると述べ、開発中のRust実装である[BHWI][bhwi]を有望な後継者として挙げています。

<div markdown="1" class="callout" id="ark">

## 2026年のまとめ: Ark
{:#ark-heading}

[Ark][topic ark]は、サーバーによって調整された事前署名トランザクションのツリーを通じて
多くのユーザーがオンチェーンのアウトプットを共有するプロトコルです。各ユーザーの持ち分は、仮想UTXO（VTXO）と呼ばれ、
サーバーの協力を得てオフチェーンで転送したり、サーバーなしでオンチェーンで引き出したりすることができます。

1月、SecondのBark実装は、ラウンド中にオフラインのユーザーが新しいVTXOの署名を共同署名者のグループに委任できる
hashlock Ark（hArk）に[移行しました][news393 hark]。ただし、これは共同署名者が全員で結託しないことを信頼します。
Secondは、別の実装である昨年の[Arkade][news381 arkade]の[ローンチ][news381 arkade]に続き、
6月にメインネットで公開Barkサーバーを[立ち上げました][news410 bark]。Lightning Labsは、
7月にテストネットワークでArk風の決済レイヤーを使用する支払いツールキットであるWavelengthのアルファ版を
[リリースし][news415 wavelength]、10月にメインネットで[誰でも利用できるようにしました][news432 wavelength]。
新しいウォレット[Arké][news410 arke]と[Noah][news410 noah]がBark上に構築され、
[Ibis Wallet][news428 ibis]はそれを使用してArkをサポートし、Alby Hubは
実験的なArkバックエンドを[提供しました][news410 alby]。実装によってVTXOの構築方法が異なるため、
Jgmcalpineは、ハードウェア署名者がVTXOの一方的な退出パスをチェックできるようにすることを目的とした
共通フォーマットと検証機能であるV-PACKを[提案しました][news395 vpack]。

René Pickhardtは、Arkの最良の用途はLN[チャネルファクトリー][topic channel factories]
としての利用なのではないかと[問いかけました][news387 channel factories]。これは、
チャネルの開設、閉鎖、[スプライシング][topic splicing]をトランザクションツリーにまとめることで、
追加の流動性と引き換えにオンチェーンコストを削減するものです。
Greg Sandersは、hArkがチャネルの状態をあるツリーから次のツリーに移動するために使用できると返信しました。

Secondは、ほとんどの[コベナンツ][topic covenants]提案が実現すれば、事前署名トランザクションなしで
Arkのツリー構造を強制できるようになり、ラウンド中にオフラインのユーザーは共同署名者を必要としないと
[書きました][hark explained]。Steven Rooseは、signetで`OP_TEMPLATEHASH`を使用したBarkを
[実証しました][news419 ark]（[ソフトフォークのまとめ](#softforks)参照）。Ademanは、
Arkサーバーが同じ事前割り当てされたVTXOを複数の[JITチャネル][topic jit channels]に
割り当てた場合、その証明を提示することでサーバーの保証金を没収できる仕組みを[提案しました][news421 bond]。
この設計には`OP_CHECKSIGFROMSTACK`と`OP_TEMPLATEHASH`のようなテンプレートopcodeが必要です。
[マイニングプールの支払い](#miningpayouts)の議論の中で、Rooseは、
コベナンツによってコインベーストランザクションアウトプットが、同じArkサーバーを使用するすべてのマイナーに支払う
Arkトランザクションツリーにコミットできるようになると[書きました][news432 payouts]。

</div>

## 9月

{:#privacyprotocols}

- **BabiloniaとShielded Bitcoin:** Adam Gibsonは、通常の支払いのように見える[Payjoin][topic payjoin]風の
  トランザクションを使って2人のユーザーが公平な賭けをする確率的[Coinjoin][topic coinjoin]の一種である
  Babiloniaを[提案しました][news422 babilonia]。Gibsonは後に、勝者の支払いが貢献額の整数倍であったため
  賭けが識別可能であったと[報告し][babilonia fingerprint]、各賭けを不均等なオッズを持つ複数のサブベットに分割する
  バージョンを公開しました。また、Misha Komarov、Clara Shikhelman、Aleksei Moskvinは、
  コンセンサス変更や信頼される運用者なしに送金額と当事者を隠すことを目的としたメタプロトコルである
  Shielded Bitcoinについて[論じました][news426 shielded]。
  ユーザーはZcashスタイルの暗号化されたノートとゼロ知識証明をBitcoinトランザクションに含めて公開し、
  誰もがインデクサーを実行してそれらを検証できます。これらの証明システムには一度だけTrusted Setupが必要になります。
  なお、[PIPEs](#nosoftfork)ベースのペグインとペグアウトは関連論文に委ねられています。

{:#utreexo}

- **UtreexoとSwiftSync:** 9月、Davidson Souzaは、
  UTXOセットにコミットするマークルフォレストのルートのみを保存する[Utreexo][topic utreexo]ノードが、
  包含証明なしで初期ブロックダウンロード（IBD）を完了する方法を[説明しました][news423 utreexo]。
  Souzaの見積もりでは、それらの包含証明はキャッシュありでもダウンロードに約200
  GBを追加するものです。[SwiftSync][topic swiftsync]ヒントファイルは、
  同期終了時にノードによって検証され、同期中に使用されたアウトプットを識別することができるため、
  それらをフォレストに追加する際に削除済みとして扱うことができます。
  なお、IBD完了後も証明は引き続き必要です。Utreexod 0.5は4月にSwiftSyncベースのIBDを[導入し][news401 utreexod]、
  Floresta 0.10.0でもこの機能が[追加されました][news435 floresta]。

<div markdown="1" class="callout" id="releases">

## 2026年のまとめ: 人気の基盤プロジェクトのメジャーリリース

- [BTCPay Server 2.3.0][]は、サブスクリプション機能をユーザーインターフェースとAPIに追加し、
  ペイメントリクエスト機能を改善しました。

- [Bitcoin Inquisition 29.2][]は、[コンセンサスクリーンアップ][topic consensus cleanup]ソフトフォーク（BIP54）を実装し、[signet][topic signet]でのテストが可能になりました。
  また、[testnet4][topic testnet]は無効化されました。

- [Rust Bitcoin 0.33.0-beta][]は、`bitcoin-consensus-encoding`クレートを導入し、
  P2Pネットワークメッセージ用のエンコーディングトレイトを追加し、デコード中にインプットが重複しているトランザクションや
  アウトプットの合計が`MAX_MONEY`を超えるトランザクションを拒否するようになりました。

- [BDK wallet 3.0.0][]は、再起動後も保持されるUTXOロック機能、構造化されたウォレットイベント、
  Caravanウォレットフォーマットのインポートとエクスポートを追加しました。

- [Bitcoin Core 31.0][]は、[クラスターmempool](#clustermempool)設計が実装されました。
  また、[プライベートトランザクションブロードキャスト](#privatebroadcast)用の`-privatebroadcast`オプションが追加されたほか、
  [エクリプス攻撃][topic eclipse attacks]からの保護のためにユーザーが有効にできる埋め込み`asmap`データが同梱されました。
  さらに、少なくとも4096 MiBのRAMを持つシステムでデフォルトの`-dbcache`を1024 MiBに引き上げました。

- [Core Lightning 26.04][]は、[スプライシング][topic splicing]をデフォルトで有効にし、
  `splicein`および`spliceout`コマンドが追加されました。また、`askrene`での並列経路探索機能を導入し、
  レガシーなOnionフォーマットのサポートを終了しました。

- [Eclair v0.14.0][]は、BOLTで[規定された](#lnspecs)スプライシングとSimple Taproot Channelを追加しました。
  さらに、実験的なゼロ手数料コミットメントとピアスコアリングを追加し、
  [アンカーアウトプット][topic anchor outputs]のないチャネルのサポートを終了しました。

- [Core Lightning 26.06][]は、`pay`を`xpay`に置き換えて非推奨化を開始し、
  いくつかの新しいRPCと[BOLT12][topic offers]支払い証明の実験的サポートを追加しました。

- [LND 0.21.0-beta][]は、基本的な[Onionメッセージ][topic onion messages]転送を追加しました。
  また、実運用可能なSimple Taproot Channel（協調閉鎖の際に[RBF][topic rbf]による手数料の引き上げが可能）、
  チャネル閉鎖の再編成保護、Neutrinoを利用するノード向けの高速な初期同期を追加しました。

- [BTCPay Server 2.4.0][]は、グローバル検索、パスキー認証、ガイド付きマルチシグウォレットセットアップ、
  より詳細に設定可能なウォレット権限を追加しました。

- [Bitcoin Inquisition 29.4][]は、支払いトランザクションのハッシュをスタックにプッシュする
  提案中の`OP_TEMPLATEHASH` opcode（[BIP446][]）をsignetで有効化しました。

- [Libsecp256k1 0.8.0][]は、[サイレントペイメント][topic silent payments]モジュールを追加しました。
  また、アプリケーション側でハードウェア最適化されたSHA256圧縮実装を提供できるようにし、
  一部のビルドで最大約11%署名検証を高速化しました。

- [Bitcoin Core 32.1][]（32.0がタグ付けされたものの完全にはリリースされなかったため、それに続くリリース）は、
  mempoolベースの[手数料見積もり][topic fee estimation]を追加し、バージョン2の[PSBT][topic psbt]がデフォルトになりました。
  また、監視専用ウォレットのエクスポートを追加し、ブロック検証の処理も高速化されました。

- [BTCPay Server 2.5.0][]は、[Payjoin][topic payjoin]サポートが削除されました。
  また、オンチェーンで支払われたインボイスを決済する前に承認を必要とするようになったほか、
  クラウドストレージのバックエンド機能を削除し、APIキー用のオプションの有効期限とパス制限を設けるオプションを追加しました。

</div>

## 10月

{:#lngap}

- **<!--offchain-contracts-->オフチェーンコントラクト:** 10月、Adam Gibsonは、チェスゲームなどの2者間コントラクトをLNチャネル内で実行し、
  オンチェーンで一定数のトランザクションで紛争を解決するプロトコルであるLN-GAPを[提案しました][news427 lngap]。
  委員会は、署名された各手が時間通りに公開されたかどうかを証明するため、
  遅延するプレーヤーにペナルティを科すことができますが、委員会の過半数のメンバーと1人のプレーヤーが結託すると
  資金を盗むことも可能です。Gibsonの[Lichen][news428 lichen]は、この委員会をオンチェーンの
  [BitVMX][topic acc]の紛争に置き換えます。これは、レイヤー2のユーザーが、発行者を信頼することなく、
  そのコントラクトでロックされた金額まで、単一発行者のトークンをビットコインに交換できるようにします。
  Gibsonは後に、紛争解決を、ガーブル回路を使用し20以上ではなく約5つのトランザクションで済むBABEに
  切り替えたと[報告しました][lichen update]。

{:#walletbackups}

- **<!--wallet-backups-and-metadata-->ウォレットバックアップとメタデータ:** シードバックアップだけでは復元できないウォレットデータに
  対処するいくつかの提案がありました。Pythは、ウォレットの[ディスクリプター][topic descriptors]、
  トランザクション、[ラベル][topic wallet labels]、PSBTを別のウォレットにエクスポートするためのJSON形式を
  [提案し][news399 metadata]、その後[BIP139][]ドラフトとして[公開されました][news429 bip139]。
  同じくPythによる[BIP138][]は、ディスクリプターのバックアップとBIP139エクスポートを、
  ディスクリプターのxpubの1つで復号できるよう暗号化することを[規定し][news424 bip138]、
  共同署名者が自分のシードからマルチシグディスクリプターを復元できるようにします。Lianaは、
  このスキームを[採用しました][news432 liana]。[BIP128][]は現在、事前署名されたタイムロックリカバリー
  トランザクションを保存するためのフォーマットを[定義しています][news395 bip128]。Jakubは、
  ディスクリプターを共有するウォレット間で信頼できないストアを通じて[BIP329][]ラベルを同期させることを
  [提案しました][news425 labels]。

## 11月

{:#antiexfil}

- **<!--anti-exfil-signing-->漏洩防止署名:** 侵害されたハードウェア署名デバイスは、一見有効な署名用に使用する
  nonceを通じてシードをリークする可能性があります。11月、Connor Avilaは、
  一部のデバイスがすでにサポートしている[データ漏洩防止署名][topic exfiltration-resistant signing]を
  標準化するための2つのBIPドラフトを[投稿しました][news431 antiexfil]。最初のものは、
  ホストソフトウェアが各nonceにランダム性を提供し、デバイスがそれを使用したことをチェックする
  [Schnorr][topic Schnorr signatures]とECDSA用の2ラウンドプロトコルを規定します。
  2つめは、それを実行するための[PSBT][topic psbt]フィールドを追加します。9月にマージされた
  [BIP461][news424 bip461]は、代わりに決定論的なECDSA署名を規定しているため、
  同じ鍵とメッセージを与えられた2つの独立した署名者間で不一致があれば、逸脱が明らかになります。

{:#compactblocks}

- **<!--compact-block-reconstruction-->コンパクトブロックの再構築:** [コンパクトブロックリレー][topic compact block relay]の
  [継続的な][yir25 compactblockstats]測定において、0xB10Cは、7月中旬から監視対象のノードが、
  トランザクションをリクエストせずに再構築できたのはブロックの1%〜5%のみだったと[報告しました][news431 compact]。
  調査の結果、欠落しているトランザクションが、アナウンスなしにノードにプッシュされた低手数料率のトークンミントのトランザクションチェーンであることが判明しました。
  それぞれ前のトランザクションの[Pay-to-Anchor][topic ephemeral anchors]アウトプットを使用していました。
  他のトランザクションは、チェーンの途中でその誰でも使用可能（anyone-can-spend）なアウトプットを使用し、
  それらを受け入れたノード上でチェーンの残りを置き換えていました。0xB10Cは、この組み合わせがmempool間の差異の多くを
  引き起こしたと疑っています。10月中旬にトランザクションチェーンが停止した日以降、再構築は改善されました。
  今年の初めには、Localhost ResearchがFIBREブロックリレーネットワークを[再開しました][news397 fibre]。

{:#miningpayouts}

- **<!--mining-pool-payouts-->マイニングプールの支払い:** 7d5x9は、分散型[マイニングプール][topic pooled mining]がコインベーストランザクションから
  マイナーに直接支払いできる方法を[分析しました][news432 payouts]。
  プールのマイナー数がコインベースアウトプットよりも多い場合、
  作業量によってマイナーを順位付けするルールは、大規模なマイナーが自分のハッシュレートを複数のIDに分割して
  小規模なマイナーを排除することを可能にすると主張しました。マイナーは追加のnonce空間のために
  コインベーストランザクションを変化させるため、すべてのマイナーで共有されるアウトプットからの
  一方的な退出は事前署名できません。7d5x9は、[BIP448](#softforks)のようなソフトフォークなしでは、
  鍵または一定数の鍵によって制御されるアウトプットが残ると考えています。以前には、
  average_garyが[サイレントペイメント][topic silent payments]アドレスへのコインベース支払いを[提案し][news421 spc]、
  概念実証版のLandfallウォレットは、LNを介したOCEANプールの支払いの受け取り方法を[実証しました][news428 landfall]。

{:#stratumv2}

- **Stratum v2とMining IPC:** MARA Foundationは、[Stratum v2][topic pooled mining]を使用して
  マイニングされたMARAの最初のブロックについて[発表しました][news432 sv2]。Foundryは、
  プールでのプロトコルのテストを開始したと述べました。今年の初めに、Bitcoin Coreのプロセス間通信
  （[IPC][yir25 stratumv2]）マイニングインターフェースは、フルブロックを[送信する][news408 ipc]ための
  メソッドと、mempoolトランザクションを[検索する][news413 ipc]メソッドを追加しました。
  両方とも、マイナーが独自のブロックテンプレートを提案するときに役立ちます。Stratum v2リファレンス実装は
  その後、送信メソッドの使用を開始しました。Eric Priceは、シェアが到着した時にのみマイナーのシェア難易度を
  調整するプールソフトウェアが、マイニング速度が遅くなっているマイナーの難易度が
  不当に高く維持されてしまう可能性があることを[分析しました][news423 vardiff]。
  12月、mutatrumは、そのインターフェースを介して、
  信頼できるローカルネットワークを通して自身のノードに対してマイニングするためのプロトコルである
  Stratum LocalのBIPドラフトを[投稿しました][news435 local]。

<div markdown="1" class="callout" id="optech">

## 2026年のまとめ: Bitcoin Optech

{% comment %}<!-- Numbers as of 2026-12-17: newsletters through #435, podcast
episodes through the #435 recap.  Words count the 50 weekly newsletters only,
not this file, as in 2025.

wc -w of _posts/en/newsletters/2026-* without this file (1 book page = 350
words, rounded to the nearest 25 pages)
ls _posts/{cs,fr,ja,pt,zh}/newsletters/2026-* | wc -l
podcast hours: sum itunes:duration for 2026 items in
  https://anchor.fm/s/d9918154/podcast/rss
transcript words: wc -w of the Transcription sections in
  _posts/en/podcast/2026-*
guests: the "joined by" line of each _posts/en/podcast/2026-* page
-->{% endcomment %}

Optechは9年目を迎え、私たちは50本の週刊[ニュースレター][newsletters]と、この年間振り返り特別号を公開しました。
Optechは今年Bitcoinのソフトウェアの研究開発に関する105,000語以上の英語のテキストを公開しました。
これはおおよそ300ページの書籍に相当します。

各ニュースレターは中国語、フランス語、日本語に翻訳されたほか、他の言語にも翻訳があり、
2026年の総翻訳数は170を超えました。

さらに、今年公開されたすべてのニュースレターには[ポッドキャスト][podcast]エピソードが付属し、
音声形式で70時間以上、書き起こしの総語数は55万語以上に相当します。
Bitcoinのトップコントリビューターの多くがゲストとなり、一部の方は複数のエピソードに出演しました。
2026年のゲスト総数は83名に達しました:

- 0xB10C (x2)
- Abubakar Sadiq Ismail (x2)
- Adam Gibson (x3)
- Ahmet Kurt
- Andrew Toth
- Anthony Towns
- Antoine Poinsot (x4)
- arbedout
- Armin Sabouri
- average_gary
- Bastien Teinturier
- Brandon Black
- Bruno Garcia
- Chandra Pratap (x2)
- Chris Hyunhum Cho
- Clara Shikhelman
- Conduition (x4)
- Craig Raw (x3)
- Daniel Roberts
- Daniela Brozzoni
- Davidson Souza
- Dusty Daemon
- Elias Rohrer (x2)
- Eric Price
- Erick Cestari (x2)
- Erik De Smedt
- Ethan Heilman
- Fabian Jahr (x4)
- fabohax
- Greg Sanders (x3)
- Henri Lieutaud
- Jan B
- Jarol Rodriguez
- Jeremy Rubin
- João Dias
- Jon McAlpine
- Jonas Nick (x2)
- Jonathan Harvey-Buschel
- Julian Moik
- jungly
- Kamilla Nazirkhanova
- Keagan McClelland
- Kruw
- Liam Eagen
- Luis Schwab
- Luke Carriere
- Martin Zumsande
- Matt Corallo
- Matt Morehouse
- Matthew Zipkin
- Michael Ford
- Mike Casey
- Mikhail Kudinov
- Misha Komarov
- Mojo
- Moonsettler
- mutatrum
- Naiyoma
- Níckolas Goline
- Nishant Bansal (x3)
- Olaoluwa Osuntokun
- Oleksandr Kurbatov (x2)
- Oliver Gugger
- Optout
- PortlandHODL (x2)
- Pyth (x2)
- Ram
- Remix7531
- René Pickhardt (x2)
- rkrux
- Rob Hamilton
- Rob Segers
- Roland Bewick
- Salvatore Ingala
- Sebastian Falbesoner
- Sebastian van Staa
- Sjors Provoost (x2)
- spacebear
- Steven Roose
- Thomas Voegtlin
- Toby Sharp (x2)
- Vasil Dimov
- Vincenzo Palazzo

</div>

## 12月

{:#cryptoupgrade}

- **<!--cryptography-upgrade-design-->暗号技術のアップグレード設計:** 12月、9人の開発者がポスト量子署名を[最優先事項](#quantum)とした4日後、
  Antoine Poinsotは、ユーザーがsecp256k1から移行できるようにするアウトプットタイプの、
  9人に別の1人の開発者を加えたグループによる概要設計を[投稿しました][news435 design]。
  [BIP360][]のP2MRと同様に、これはスクリプトのマークルツリーにコミットします。当初の案では、一方の種類のリーフは、
  ハッシュベースのSHRINCSスキームの署名（単独あるいはより大きな楕円曲線P-521との組み合わせ）が求められていました。
  もう一方のリーフはSHRINCSなしのP-521署名を受け入れ、楕円曲線が安全である間は小さな署名と
  BIP32スタイルの公開鍵導出を利用できるようにしていました。これらのリーフは後に無効化される可能性があったため、
  ウォレットは、コンセンサスルールではなく慣習として、すべてのアウトプットに
  SHRINCSパスを提供することが期待されていました。また、
  秘密鍵を誰も知らないように生成されたP-521公開鍵に対して署名が行われた場合、
  トリップワイヤーが作動し、それらのリーフが無効化されるという設計でした。

  この設計がsecp256k1を使用していないことへの批判の後、両方のリーフバージョンに、
  P-521署名に加えてsecp256k1署名を要求するオプションが追加されました。ただし、secp256k1単独に依存するパスはありません。
  また、トリップワイヤーを必須にすることに対しては多くの反対意見が寄せられました。Pieter Wuilleは、
  オプトイン型のトリップワイヤーはP-521への長期的な依存を回避できるほど広く採用されないだろうと主張しました。
  これに対しSalvatore Ingalaは、オプトインしてもユーザーに追加コストは発生しないため、
  ウォレットがデフォルトでオプトインするトリップワイヤーを提案しました。提示された代替案の中で、
  Jesse PosnerはP2MRとSHRINCSのみを含む最初のソフトフォークを提案しました。12月17日、
  グループはWaystoneという名前の改訂版提案を[投稿しました][waystone]。この改訂版では、
  トリップワイヤーの仕組みと、すべてのアウトプットにSHRINCSパスを持たせるという期待の両方が削除されています。
  本稿執筆時点で議論は進行中で、開発者のドラフトは2027年1月末までに提示される見込みです。

*上記で名前が挙げられたすべてのBitcoin貢献者と、同様に重要な多くの他の貢献者の皆様に、
今年もBitcoin開発の素晴らしい1年をもたらしてくださったことに感謝申し上げます。Optechニュースレターは、1月1日から
通常の金曜日の公開スケジュールに戻ります。*

<style>
#optech ul {
  max-width: 800px;
  display: flex;
  flex-wrap: wrap;
  list-style: none;
  padding: 0;
  margin: 0;
  justify-content: center;
}

#optech li {
  flex: 1 0 220px;
  max-width: 220px;
  box-sizing: border-box;
  padding: 5px;
  margin: 5px;
}

@media (max-width: 720px) {
  #optech li {
    flex-basis: calc(50% - 10px);
  }
}

@media (max-width: 360px) {
  #optech li {
    flex-basis: calc(100% - 10px);
  }
}
</style>

{% assign current_epoch_time = site.time | date: "%s" %}
{% assign recap_epoch_time = "2026-12-22 17:30" | date: "%s" %}
{% if recap_epoch_time > current_epoch_time %}
<div markdown="1" class="callout">

## もっと読みたい？

このニュースレターで言及されたトピックについての議論は、12月22日17:30 UTCに
[X/Twitter Spaces][recap space]で開催されるBitcoin Optech Recapにご参加ください。
議論は録音され、[ポッドキャスト][podcast]ページから視聴可能です。

</div>
{% endif %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[yirs 2018]: /en/newsletters/2018/12/28/
[yirs 2019]: /ja/newsletters/2019/12/28/
[yirs 2020]: /en/newsletters/2020/12/23/
[yirs 2021]: /ja/newsletters/2021/12/22/
[yirs 2022]: /ja/newsletters/2022/12/21/
[yirs 2023]: /ja/newsletters/2023/12/20/
[yirs 2024]: /ja/newsletters/2024/12/20/
[yirs 2025]: /ja/newsletters/2025/12/19/
[yir25 bip3]: /ja/newsletters/2025/12/19/#bip3
[news388 bip3]: /ja/newsletters/2026/01/16/#bip
[news433 bip editors]: /ja/newsletters/2026/11/27/#discussion-on-refreshing-bip-editors-bip
[news418 dashjr removal]: /ja/newsletters/2026/08/14/#bips-2248
[news386 feature]: /ja/newsletters/2026/01/02/#peer-feature-negotiation
[news410 bip434]: /ja/newsletters/2026/06/19/#bitcoin-core-35221
[news426 aliases]: /ja/newsletters/2026/10/09/#bip324-1-byte-id
[news386 vault]: /ja/newsletters/2026/01/02/#vault
[news393 sigbash]: /ja/newsletters/2026/02/20/#sigbash-v2
[yir25 ccdelegation]: /ja/newsletters/2025/12/19/#ccdelegation
[news392 bip89]: /ja/newsletters/2026/02/13/#bips-2004
[news430 policies]: /ja/newsletters/2026/11/06/#bip
[news389 channel theory]: /ja/newsletters/2026/01/23/#a-mathematical-theory-of-payment-channel-networks
[news387 channel factories]: /ja/newsletters/2026/01/09/#ark
[news419 superscalar]: /ja/newsletters/2026/08/21/#superscalar
[news388 private]: /ja/newsletters/2026/01/16/#bitcoin-core-29415
[news402 core31]: /ja/newsletters/2026/04/24/#bitcoin-core-31-0
[news413 private]: /ja/newsletters/2026/07/10/#bitcoin-core-31-1
[news425 private]: /ja/newsletters/2026/10/02/#bitcoin-core-36312
[news426 private]: /ja/newsletters/2026/10/09/#bitcoin-core-36277
[news434 rebroadcast]: /ja/newsletters/2026/12/04/#linking-addresses-to-nodes-through-wallet-rebroadcast
[yir25 opreturn]: /ja/newsletters/2025/12/19/#opreturn
[news393 opreturn]: /ja/newsletters/2026/02/20/#op-return
[news391 dust disposal]: /ja/newsletters/2026/02/06/#discussion-of-dust-attack-mitigations
[news404 bip451]: /ja/newsletters/2026/05/08/#bips-2150
[news387 sp desc]: /ja/newsletters/2026/01/09/#bip
[news394 annot desc]: /ja/newsletters/2026/02/27/#bip
[news419 rawtr]: /ja/newsletters/2026/08/21/#rawtr-bip
[news423 unspend]: /ja/newsletters/2026/09/18/#bip
[news428 hash preim]: /ja/newsletters/2026/10/23/#descriptor-syntax-for-hash-preimages
[news435 canon]: /ja/newsletters/2026/12/11/#draft-bip-for-canonical-descriptors-bip
[news395 nversion]: /ja/newsletters/2026/03/06/#nversion-bip
[news409 bip323]: /ja/newsletters/2026/06/12/#bitcoin-core-34779
[news398 splicing]: /ja/newsletters/2026/03/27/#bolts-1160
[yir25 lnsplicing]: /ja/newsletters/2025/12/19/#lnsplicing
[news404 taproot]: /ja/newsletters/2026/05/08/#bolts-995
[news429 gossip]: /ja/newsletters/2026/10/30/#lnd-11164
[news404 0fc]: /ja/newsletters/2026/05/08/#bolts-1228
[news402 cln]: /ja/newsletters/2026/04/24/#core-lightning-26-04
[news409 lnd]: /ja/newsletters/2026/06/12/#lnd-0-21-0-beta
[news407 eclair]: /ja/newsletters/2026/05/29/#eclair-v0-14-0
[yir25 garbled]: /ja/newsletters/2025/12/19/#garbledlocks
[news390 argo]: /ja/newsletters/2026/01/30/#argo-garbled-circuit
[news392 blisk]: /ja/newsletters/2026/02/13/#blisk-boolean-circuit-logic-integrated-into-the-single-key
[news393 pipes]: /ja/newsletters/2026/02/20/#bitcoin-pipes-v2
[pipes cost]: https://delvingbitcoin.org/t/bitcoin-pipes-v2/2249
[news396 binohash]: /ja/newsletters/2026/03/13/#bitcoin
[news399 payjoin]: /ja/newsletters/2026/04/03/#payjoin
[news409 bip77]: /ja/newsletters/2026/06/12/#bips-2186
[news419 pdk]: /ja/newsletters/2026/08/21/#payjoin-dev-kit-rust-payjoin-1-0-0
[news432 bull]: /ja/newsletters/2026/11/20/#bull-bitcoin-payjoin
[news435 btcpay]: /ja/newsletters/2026/12/11/#btcpay-server-7899
[news402 jamming]: /ja/newsletters/2026/04/24/#onion
[news416 bit]: /ja/newsletters/2026/07/31/#bolts-1343
[news428 lnd]: /ja/newsletters/2026/10/23/#lnd-10919
[yir25 channeljamming]: /ja/newsletters/2025/12/19/#channeljamming
[news418 cmtc]: /ja/newsletters/2026/08/14/#conditional-message-transfer-contract-to-solve-jamming
[yir25 clustermempool]: /ja/newsletters/2025/12/19/#clustermempool
[news386 1p1c]: /ja/newsletters/2026/01/02/#bitcoin-core-33892
[news386 sfl]: /ja/newsletters/2026/01/02/#bitcoin-core-32545
[news395 cost]: /ja/newsletters/2026/03/06/#bitcoin-core-34616
[news418 ratelimit]: /ja/newsletters/2026/08/14/#replacing-per-peer-transaction-rate-limiting-with-global-rate-limits
[news420 estimator]: /ja/newsletters/2026/08/28/#bitcoin-core-34075
[news401 musigln]: /ja/newsletters/2026/04/17/#musig2
[news435 FROST]: /ja/newsletters/2026/12/11/#bips-2070
[yir2025 c api]: /ja/newsletters/2025/12/19/#bitcoin-kernel-c-api
[news390 header api]: /ja/newsletters/2026/01/30/#bitcoin-core-33822
[news401 header ser]: /ja/newsletters/2026/04/17/#bitcoin-core-34401
[news398 timelock api]: /ja/newsletters/2026/03/27/#bitcoin-core-34846
[news400 cont free blocks]: /ja/newsletters/2026/04/10/#bitcoin-core-33908
[news404 cont free trans]: /ja/newsletters/2026/05/08/#bitcoin-core-33796
[news403 ancestor]: /ja/newsletters/2026/05/01/#bitcoin-core-34885
[news414 witness]: /ja/newsletters/2026/07/17/#bitcoin-core-35380
[news401 floresta]: /ja/newsletters/2026/04/17/#floresta-0-9-0
[news403 fuse]: /ja/newsletters/2026/05/01/#bip158-gcs
[news420 range]: /ja/newsletters/2026/08/28/#block-range
[news404 fingerprinting]: /ja/newsletters/2026/05/08/#possible-solutions-to-node-fingerprinting
[yir25 fingerprinting]: /ja/newsletters/2025/12/19/#fingerprinting
[fingerprinting reply]: https://delvingbitcoin.org/t/fingerprinting-nodes-possible-solutions/2466/2
[news432 port]: /ja/newsletters/2026/11/20/#bitcoin-core-36757
[news405 utxoshare]: /ja/newsletters/2026/05/15/#p2p-utxo-bip
[news434 stark]: /ja/newsletters/2026/12/04/#stark-proof-of-the-utxo-set-at-block-972-500-972-500-utxo-stark
[news406 bip322]: /ja/newsletters/2026/05/22/#bip322-generic-signed-message-format
[news405 bip322]: /ja/newsletters/2026/05/15/#bips-2141
[news435 ledger]: /ja/newsletters/2026/12/11/#ledger-bitcoin-2-6-0-bip322
[news435 passport]: /ja/newsletters/2026/12/11/#passport-core-2-4-0-miniscript
[news406 holepunch]: /ja/newsletters/2026/05/22/#nat-bitcoin-tcp
[news365 natpmp]: /ja/newsletters/2025/08/01/#bitcoin-core-33004
[news430 holepunch]: /ja/newsletters/2026/11/06/#tcp
[yir25 quantum]: /ja/newsletters/2025/12/19/#quantum
[news386 hash]: /ja/newsletters/2026/01/02/#bitcoin
[news391 shrincs]: /ja/newsletters/2026/02/06/#shrincs-324-byte
[news421 shrincs]: /ja/newsletters/2026/09/04/#shrincs-bip
[news434 shrincs]: /ja/newsletters/2026/12/04/#shrincs
[news399 shrimps]: /ja/newsletters/2026/04/03/#shrimps-2-5kb
[news391 slhdsa]: /ja/newsletters/2026/02/06/#slh-dsa-ecc
[news412 lattice]: /ja/newsletters/2026/07/03/#lattice-based-signatures
[news391 falcon]: /ja/newsletters/2026/02/06/#falcon
[news399 isogeny]: /ja/newsletters/2026/04/03/#pqc-hd
[news412 bop2]: /ja/newsletters/2026/07/03/#bird-of-prey-2-bop-2-schnorr-pq
[news434 stack]: /ja/newsletters/2026/12/04/#post-quantum-signatures-on-the-stack
[news412 stark]: /ja/newsletters/2026/07/03/#slh-dsa-stark
[news425 snark]: /ja/newsletters/2026/10/02/#snark
[news403 hd]: /ja/newsletters/2026/05/01/#sphincs-hd
[news393 p2mr]: /ja/newsletters/2026/02/20/#bips-1670
[news395 agility]: /ja/newsletters/2026/03/06/#bitcoin
[news395 limits]: /ja/newsletters/2026/03/06/#the-limitations-of-cryptographic-agility-in-bitcoin-bitcoin
[news403 pqout]: /ja/newsletters/2026/05/01/#discussion-of-a-post-quantum-output-type
[news412 trigger]: /ja/newsletters/2026/07/03/#nums-ec
[news417 pqout]: /ja/newsletters/2026/08/07/#pqc
[news417 pqwit]: /ja/newsletters/2026/08/07/#segwit
[news421 pqout]: /ja/newsletters/2026/09/04/#pqc
[news425 pqout]: /ja/newsletters/2026/10/02/#pqc
[news434 census]: /ja/newsletters/2026/12/04/#census-of-exposed-outputs
[news434 framework]: /ja/newsletters/2026/12/04/#post-quantum-recovery-framework
[news408 game]: /ja/newsletters/2026/06/05/#quantum-attack-game-theory
[news395 hourglass]: /ja/newsletters/2026/03/06/#hourglass-v2
[news402 bip361]: /ja/newsletters/2026/04/24/#bips-1895
[news403 recovery]: /ja/newsletters/2026/05/01/#bip32-zk-stark-bip86
[news417 layered]: /ja/newsletters/2026/08/07/#layered-quantum-recovery-of-hashed-addresses
[news421 dropkick]: /ja/newsletters/2026/09/04/#dropkick-commit-reveal-pqc
[news430 qsave]: /ja/newsletters/2026/11/06/#qsave
[news430 decay]: /ja/newsletters/2026/11/06/#proof-of-decay
[news434 landmines]: /ja/newsletters/2026/12/04/#quantum-landmines-and-vulnerable-coin-auctions
[news408 bip324]: /ja/newsletters/2026/06/05/#bip324
[news408 ln]: /ja/newsletters/2026/06/05/#post-quantum-lightning-discussion
[news424 pqln]: /ja/newsletters/2026/09/25/#proposal-for-a-post-quantum-lightning-network
[news434 statement]: /ja/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[waystone]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789
[news409 testnet5]: /ja/newsletters/2026/06/12/#testnet5-bip
[news431 testnet5]: /ja/newsletters/2026/11/13/#testnet5
[news432 testnet5]: /ja/newsletters/2026/11/20/#bips-2356
[news433 rust]: /ja/newsletters/2026/11/27/#rust-bitcoin-7160
[news435 sparrow]: /ja/newsletters/2026/12/11/#sparrow-2-5-7-testnet5
[news392 inquisition]: /ja/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[news403 slow]: /ja/newsletters/2026/05/01/#signet-bip54
[news422 template]: /ja/newsletters/2026/09/11/#bitcoin-core-35949
[news434 bip54]: /ja/newsletters/2026/12/04/#bip54
[news391 bip54]: /ja/newsletters/2026/02/06/#bip54
[news408 64 byte]: /ja/newsletters/2026/06/05/#bip54-64-byte
[news412 merkle]: /ja/newsletters/2026/07/03/#prohibit-merkle-internal-node-preimages-that-encode-minimal-64-byte-transactions-64-byte
[news414 rationale]: /ja/newsletters/2026/07/17/#bips-2208
[news386 relax]: /ja/newsletters/2026/01/02/#year-2106-timestamp-overflow-uint64-migration-2106-bip54
[news397 bip448]: /ja/newsletters/2026/03/20/#bips-1974
[news395 tooling]: /ja/newsletters/2026/03/06/#templatehash-csfs-ik
[news415 inquisition]: /ja/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[news390 symmetry]: /ja/newsletters/2026/01/30/#ln-symmetry
[news434 symmetry]: /ja/newsletters/2026/12/04/#signet-ln-symmetry
[news419 ark]: /ja/newsletters/2026/08/21/#op-templatehash-ark
[news408 vault]: /ja/newsletters/2026/06/05/#ctv-vault
[news425 vaults]: /ja/newsletters/2026/10/02/#vault
[news425 depots]: /ja/newsletters/2026/10/02/#depot
[news390 txhash]: /ja/newsletters/2026/01/30/#bips-1500
[news395 paircommit]: /ja/newsletters/2026/03/06/#bips-1699
[news407 tweakadd]: /ja/newsletters/2026/05/29/#bips-1944
[news386 cc]: /ja/newsletters/2026/01/02/#op-checkconsolidation
[news400 gsr]: /ja/newsletters/2026/04/10/#bips-2118
[news434 gsr]: /ja/newsletters/2026/12/04/#tapleaf-0xc2-great-script-restoration
[news392 bip110]: /ja/newsletters/2026/02/13/#bips-2017
[news418 bip110]: /ja/newsletters/2026/08/14/#bips-2225
[news417 segdata]: /ja/newsletters/2026/08/07/#segregated-data-segdata-bip
[news386 2106]: /ja/newsletters/2026/01/02/#year-2106-timestamp-overflow-uint64-migration-2106-uint64
[news417 expiry]: /ja/newsletters/2026/08/07/#input-triggered-transaction-expiry
[news430 bip300]: /ja/newsletters/2026/11/06/#bip300
[news401 secp]: /ja/newsletters/2026/04/17/#secp256k1
[news419 libshrincs]: /ja/newsletters/2026/08/21/#libshrincs
[news414 btcverified]: /ja/newsletters/2026/07/17/#bitcoin
[news425 bounds]: /ja/newsletters/2026/10/02/#bip54
[news391 bithoven]: /ja/newsletters/2026/02/06/#bithoven-bitcoin
[news415 dahlias]: /ja/newsletters/2026/07/24/#bip340-bip
[yir25 dahlias]: /ja/newsletters/2025/12/19/#dahlias
[news417 cisa]: /ja/newsletters/2026/08/07/#taproot-cisa-bip460
[news430 cisa]: /ja/newsletters/2026/11/06/#bips-2205
[news416 proofs]: /ja/newsletters/2026/07/31/#bolts-1346
[yir24 offers]: /ja/newsletters/2024/12/20/#offers
[news406 contacts]: /ja/newsletters/2026/05/22/#blips-42
[news410 lnd]: /ja/newsletters/2026/06/19/#lnd-10789
[news435 lnd]: /ja/newsletters/2026/12/11/#lnd-11713
[news417 staletip]: /ja/newsletters/2026/08/07/#stale-tip-bip
[yir25 stalerates]: /ja/newsletters/2025/12/19/#stalerates
[news423 staletip]: /ja/newsletters/2026/09/18/#bips-2241
[news432 staletip]: /ja/newsletters/2026/11/20/#continued-discussion-of-stale-tip-relay
[news418 static bin]: /ja/newsletters/2026/08/14/#bitcoin-core
[news420 replay]: /ja/newsletters/2026/08/28/#discussion-on-universal-opt-in-replay-protection
[news430 replay]: /ja/newsletters/2026/11/06/#opt-in-replay-protection-prototype
[news420 hwi]: /ja/newsletters/2026/08/28/#hwi
[bhwi]: https://github.com/wizardsardine/bhwi
[news392 hwi]: /ja/newsletters/2026/02/13/#hwi-3-2-0
[news393 hark]: /ja/newsletters/2026/02/20/#second-hark-ark
[news410 bark]: /ja/newsletters/2026/06/19/#bark-bitcoin-mainnet
[news381 arkade]: /ja/newsletters/2025/11/21/#arkade
[news415 wavelength]: /ja/newsletters/2026/07/24/#wavelength
[news432 wavelength]: /ja/newsletters/2026/11/20/#wavelength
[news410 arke]: /ja/newsletters/2026/06/19/#arke-ark
[news410 noah]: /ja/newsletters/2026/06/19/#noah-ark
[news428 ibis]: /ja/newsletters/2026/10/23/#ibis-wallet-v5-0-beta
[news410 alby]: /ja/newsletters/2026/06/19/#alby-hub-v1-23-0
[news395 vpack]: /ja/newsletters/2026/03/06/#vtxo
[hark explained]: https://second.tech/blog/hark-explained/
[news421 bond]: /ja/newsletters/2026/09/04/#bip448-csfs-ctv
[news432 payouts]: /ja/newsletters/2026/11/20/#framework-for-decentralized-mining-pool-payouts
[news422 babilonia]: /ja/newsletters/2026/09/11/#coinjoin
[babilonia fingerprint]: https://delvingbitcoin.org/t/babilonia-probabilistic-coinjoin-and-covert-betting/2704/6
[news426 shielded]: /ja/newsletters/2026/10/09/#bitcoin
[news423 utreexo]: /ja/newsletters/2026/09/18/#utreexo
[news401 utreexod]: /ja/newsletters/2026/04/17/#utreexod-0-5
[news435 floresta]: /ja/newsletters/2026/12/11/#floresta-0-10-0-swiftsync
[BTCPay Server 2.3.0]: /ja/newsletters/2026/01/02/#btcpay-server-2-3-0
[Bitcoin Inquisition 29.2]: /ja/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[Rust Bitcoin 0.33.0-beta]: /ja/newsletters/2026/02/27/#rust-bitcoin-0-33-0-beta
[BDK wallet 3.0.0]: /ja/newsletters/2026/03/13/#bdk-wallet-3-0-0-rc-1
[Bitcoin Core 31.0]: /ja/newsletters/2026/04/24/#bitcoin-core-31-0
[Core Lightning 26.04]: /ja/newsletters/2026/04/24/#core-lightning-26-04
[Eclair v0.14.0]: /ja/newsletters/2026/05/29/#eclair-v0-14-0
[Core Lightning 26.06]: /ja/newsletters/2026/06/05/#core-lightning-26-06
[LND 0.21.0-beta]: /ja/newsletters/2026/06/12/#lnd-0-21-0-beta
[BTCPay Server 2.4.0]: /ja/newsletters/2026/06/26/#btcpay-server-2-4-0
[Bitcoin Inquisition 29.4]: /ja/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[Libsecp256k1 0.8.0]: /ja/newsletters/2026/08/07/#libsecp256k1-0-8-0
[Bitcoin Core 32.1]: /ja/newsletters/2026/10/30/#bitcoin-core-32-1
[BTCPay Server 2.5.0]: /ja/newsletters/2026/12/11/#btcpay-server-2-5-0
[news427 lngap]: /ja/newsletters/2026/10/16/#offchain-contracts-in-lightning-channels
[news428 lichen]: /ja/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2-2
[lichen update]: https://gnusha.org/pi/bitcoindev/eed59d04-8620-4b04-b97e-48d2432e74fbn@googlegroups.com/
[news399 metadata]: /ja/newsletters/2026/04/03/#bip
[news429 bip139]: /ja/newsletters/2026/10/30/#bips-2130
[news424 bip138]: /ja/newsletters/2026/09/25/#bips-1951
[news432 liana]: /ja/newsletters/2026/11/20/#liana-v16-0
[news395 bip128]: /ja/newsletters/2026/03/06/#bips-2068
[news425 labels]: /ja/newsletters/2026/10/02/#proposal-for-wallet-label-synchronization
[news431 antiexfil]: /ja/newsletters/2026/11/13/#bip
[news424 bip461]: /ja/newsletters/2026/09/25/#bips-2224
[yir25 compactblockstats]: /ja/newsletters/2025/12/19/#compactblockstats
[news431 compact]: /ja/newsletters/2026/11/13/#continued-discussion-of-compact-block-reconstruction-stats
[news397 fibre]: /ja/newsletters/2026/03/20/#fibre
[news421 spc]: /ja/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news428 landfall]: /ja/newsletters/2026/10/23/#landfall
[news432 sv2]: /ja/newsletters/2026/11/20/#stratum-v2
[yir25 stratumv2]: /ja/newsletters/2025/12/19/#stratumv2
[news408 ipc]: /ja/newsletters/2026/06/05/#bitcoin-core-34644
[news413 ipc]: /ja/newsletters/2026/07/10/#bitcoin-core-34020
[news423 vardiff]: /ja/newsletters/2026/09/18/#vardiff
[news435 local]: /ja/newsletters/2026/12/11/#draft-bip-for-a-local-mining-protocol-bip
[news435 design]: /ja/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade-bitcoin
[newsletters]: /ja/newsletters/
[news429 policy]: /ja/newsletters/2026/10/30/#bitcoin-core
[news420 cln embargo]: /ja/newsletters/2026/08/28/#core-lightning
[news424 cln]: /ja/newsletters/2026/09/25/#core-lightning-26-06-8
[news430 btcpay]: /ja/newsletters/2026/11/06/#btcpay-server-2-4-7
[news435 btcpay release]: /ja/newsletters/2026/12/11/#btcpay-server-2-5-0
[news430 loupe]: /ja/newsletters/2026/11/06/#ldk-5089
[news433 orphan]: /ja/newsletters/2026/11/27/#bitcoin-core
[news415 coinswap]: /ja/newsletters/2026/07/24/#coinswap-v0-2-2
[news435 eclair]: /ja/newsletters/2026/12/11/#eclair-v0-14-9
[news387 migration]: /ja/newsletters/2026/01/09/#bitcoin-core
[news388 core]: /ja/newsletters/2026/01/16/#bitcoin-core-30-2
[news405 uaf]: /ja/newsletters/2026/05/15/#bitcoin-core
[news407 cln]: /ja/newsletters/2026/05/29/#core-lightning-dos
[news411 lnd]: /ja/newsletters/2026/06/26/#lnd-dos
[news416 coldcard]: /ja/newsletters/2026/07/31/#wallets-generated-by-coldcard-at-risk-of-theft-coldcard
[news416 cln]: /ja/newsletters/2026/07/31/#core-lightning-2-dos
[news418 btcpay]: /ja/newsletters/2026/08/14/#btcpay-server-2-4-2
[news419 lnd]: /ja/newsletters/2026/08/21/#lnd
[news421 cln]: /ja/newsletters/2026/09/04/#cln-dos
[news425 eclair]: /ja/newsletters/2026/10/02/#eclair-2-dos
[news426 ldk]: /ja/newsletters/2026/10/09/#ldk-5057
[news427 eclair]: /ja/newsletters/2026/10/16/#eclair-v0-14-1-2-dos
[news428 trampoline]: /ja/newsletters/2026/10/23/#eclair-3409
[news428 splice]: /ja/newsletters/2026/10/23/#eclair-3411
[news429 cln]: /ja/newsletters/2026/10/30/#cln-dos
[news429 core]: /ja/newsletters/2026/10/30/#bitcoin-core-36665
[news430 lnd]: /ja/newsletters/2026/11/06/#lnd-v0-21-6-beta
[news431 core]: /ja/newsletters/2026/11/13/#bitcoin-core-3
[news432 eclair]: /ja/newsletters/2026/11/20/#eclair-dos
[news433 cln]: /ja/newsletters/2026/11/27/#cln-dos
[news434 eclair]: /ja/newsletters/2026/12/04/#eclair-3438
[news435 ldk]: /ja/newsletters/2026/12/11/#ldk-5803
[news435 ldk release]: /ja/newsletters/2026/12/11/#ldk-v0-2-9
[galaxy coldcard]: https://www.galaxy.com/insights/research/coldcard-exploit-abates-as-total-losses-climb-to-at-least-1700-btc
[news428 bolt11]: /ja/newsletters/2026/10/23/#bolts-1357
[lnd 10523]: https://github.com/lightningnetwork/lnd/pull/10523
[yir eclair 0.14.2]: /ja/newsletters/2026/08/28/#eclair-0-14-2
[yir eclair 0.14.3]: /ja/newsletters/2026/09/18/#eclair-0-14-3
[yir eclair 0.14.4]: /ja/newsletters/2026/10/23/#eclair-0-14-4
[yir eclair 0.14.6]: /ja/newsletters/2026/10/30/#eclair-0-14-6
[yir eclair 0.14.7]: /ja/newsletters/2026/12/04/#eclair-0-14-7
[yir btcpay 2.4.3]: /ja/newsletters/2026/08/28/#btcpay-server-2-4-3
[yir btcpay 2.4.4]: /ja/newsletters/2026/09/11/#btcpay-server-2-4-4
[yir btcpay 2.4.5]: /ja/newsletters/2026/10/09/#btcpay-server-2-4-5
[yir btcpay 2.4.6]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.6
[yir cln 26.06.7]: /ja/newsletters/2026/09/04/#core-lightning-26-06-7
[yir cln 26.06.9]: /ja/newsletters/2026/10/09/#core-lightning-26-06-9
[yir cln 26.06.10]: /ja/newsletters/2026/11/06/#core-lightning-26-06-10
[yir cln 26.06.11]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.11
[yir ldk 0.2.5]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.5
[yir ldk 0.2.6]: /ja/newsletters/2026/09/11/#ldk-v0-2-6
[yir ldk 0.2.7]: /ja/newsletters/2026/10/09/#ldk-v0-2-7
[yir ldk 0.2.8]: /ja/newsletters/2026/11/13/#ldk-v0-2-8
[news389 frigate]: /ja/newsletters/2026/01/23/#electrum
[news392 kmax]: /ja/newsletters/2026/02/13/#proposal-to-limit-the-number-of-per-group-silent-payment-recipients
[news393 nunchuk]: /ja/newsletters/2026/02/20/#nunchuk
[news395 kmax]: /ja/newsletters/2026/03/06/#bips-2106
[news396 descriptor]: /ja/newsletters/2026/03/13/#bips-2047
[news397 sparrow]: /ja/newsletters/2026/03/20/#sparrow-2-4-0-2-4-2
[news400 annotations]: /ja/newsletters/2026/04/10/#bips-2099
[news400 filter]: /ja/newsletters/2026/04/10/#bips-2134
[news401 frigate]: /ja/newsletters/2026/04/17/#frigate-1-4-0
[news401 psbt]: /ja/newsletters/2026/04/17/#bips-2089
[news410 sparrow]: /ja/newsletters/2026/06/19/#sparrow-wallet-2-5-0
[news414 kernel]: /ja/newsletters/2026/07/17/#bitcoin-core-35380
[news415 libsecp]: /ja/newsletters/2026/07/24/#libsecp256k1-1765
[news417 libsecp]: /ja/newsletters/2026/08/07/#libsecp256k1-0-8-0
[news419 electrum]: /ja/newsletters/2026/08/21/#electrum
[news421 coinbase]: /ja/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news422 light]: /ja/newsletters/2026/09/11/#update-on-silent-payments-light-clients
[news425 core]: /ja/newsletters/2026/10/02/#bitcoin-core-35301
[news426 core]: /ja/newsletters/2026/10/09/#bitcoin-core-36338
[news428 ibis sp]: /ja/newsletters/2026/10/23/#ibis-wallet-v5-0-beta
[news429 multiparty]: /ja/newsletters/2026/10/30/#silent-payments-for-multiparty-wallets
[news432 breez]: /ja/newsletters/2026/11/20/#breez-sdk
[news432 bull sp]: /ja/newsletters/2026/11/20/#bull-bitcoin-payjoin
[news432 spscand]: /ja/newsletters/2026/11/20/#electrum
[core sp send]: https://github.com/bitcoin/bitcoin/pull/35302
[core sp receive]: https://github.com/bitcoin/bitcoin/pull/32966
[news391 hornet]: /ja/newsletters/2026/02/06/#utxo
[news402 hornet]: /ja/newsletters/2026/04/24/#hornet-bitcoin
[hornet gh]: https://github.com/tobysharp/hornet
[recap space]: https://x.com/i/spaces/1brXeKNLoyoaWR
