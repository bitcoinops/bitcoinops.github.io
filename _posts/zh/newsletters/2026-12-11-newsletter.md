---
title: 'Bitcoin Optech 周报 #435'
permalink: /zh/newsletters/2026/12/11/
name: 2026-12-11-newsletter-zh
slug: 2026-12-11-newsletter-zh
type: newsletter
layout: newsletter
lang: zh
---
本周周报总结了一项比特币密码学升级设计方案，介绍了一份为输出脚本描述符定义规范形式的 BIP 草案，链接到一份规定钱包与硬件签名设备之间所交换消息的 BIP 草案，并转述了一项协议提案，让家庭矿工可以直接连接自己的 Bitcoin Core 节点挖矿。此外还包括我们的常规栏目：服务和客户端软件的近期变更、Bitcoin Stack Exchange 热门问答摘要、新版本和候选版本的公告，以及流行比特币基础设施软件的重大变更。

## 新闻

- **<!--design-for-a-bitcoin-cryptography-upgrade-->****比特币密码学升级设计：** Antoine Poinsot 在 Delving Bitcoin 上[发帖][ap crypto]，介绍了十位开发者为一种新输出类型拟定的总体设计。他们计划撰写 BIP 草案并提供代码。上周，一些开发者发表声明，将[后量子][topic quantum resistance]签名列为首要任务（见[周报 #434][news434 statement]）。这篇帖子紧随其后，但眼下引发担忧的并非量子计算机。Anthropic 和 OpenAI [声称][ai statement]，两家公司的研究人员在测试尚未发布的 AI 模型时，发现一些广泛使用的密码学方案所依赖的数学基础存在弱点。两家公司尚未公布细节，并表示这些弱点不会对公众构成迫在眉睫的威胁。Poinsot 写道，人们对 secp256k1 安全性的信心似乎正在减弱，这项设计与 [Google][chrome p256] 和 [Microsoft][edge p256] 的做法一致。两家公司都计划在 2027 年 3 月 15 日前停止信任使用另一条 256 位曲线 P-256 的证书颁发机构密钥。

  与 [BIP360][] 的支付到默克尔根（P2MR）一样，这种输出类型承诺一棵由类似 [tapscript][topic tapscript] 的脚本构成的默克尔树的根。它有两个叶子版本，设计者分别称之为后量子密码学（PQC）叶子和椭圆曲线密码学（ECC）叶子。PQC 叶子要求提供一个 SHRINCS 签名（见[周报 #421][news421 shrincs]），可以只用这个签名，也可以同时要求一个使用 NIST 曲线 P-521 的签名。SHRINCS 是一种基于哈希的签名方案，设计目标是仅依赖 SHA256 的安全性。ECC 叶子验证 P-521 签名，无需 SHRINCS。这样，只要椭圆曲线仍然安全，就能继续使用较小的签名和 [BIP32][topic bip32] 式的公钥派生。

  最初发布的设计完全没有使用 secp256k1。早期的几条回复对此表示反对，James O'Beirne [表示][jo secp]，如果不保留 secp256k1，很多用户会对迁移心存顾虑。作为回应，Poinsot 为两个叶子版本都[增加][ap crypto update]了一个选项，要求在 P-521 签名之外再提供一个 secp256k1 签名。设计中仍然没有仅依赖 secp256k1 的花费路径，因为这项设计的目标是提供几种摆脱对 secp256k1 依赖的迁移方式，而仅依赖它的路径会与这一目标相悖。Kevin Loaec 等人仍在[要求][kl alone]加入这样的路径。

  如果 ECC 叶子保护的资金面临迫在眉睫的失窃风险，后续软分叉可能会禁用这些叶子，因此钱包必须为每个输出提供一条使用 SHRINCS 的花费路径。tripwire 机制（见[周报 #412][news412 tripwire]）会将这一预期写入共识规则：一旦有人为 P-521 上的一个 NUMS（nothing-up-my-sleeve）点生成了签名，ECC 叶子就会被禁用。NUMS 点是一种以无人知晓对应私钥的方式生成的公钥。将叶子分成两个版本的做法源自 Pieter Wuille 前一天发布的[帖子][pw leaves]。他认为，相比逐个禁用操作码，按整个叶子禁用 ECC 更容易分析其影响。

  很多回复都反对强制采用 tripwire，Brandon Black [表示][bb tripwire]，仅这一点就足以让他放弃迁移。Wuille 在另一个讨论帖中[提出][pw tripwire]，设置 tripwire 是为了让大家预期到日后可能通过软分叉禁用 P-521，这样做也就不具有没收性质。Wuille 补充说，这让 SHA256 的安全性成为该设计唯一的长期密码学假设。如果由用户自行选择是否采用 tripwire，采用范围就不足以维持这一性质。Salvatore Ingala [建议][si optin]让用户自行选择，但钱包默认启用 tripwire，因为选择启用不会给用户带来额外开销。Shinobi [反对][sh consensus]说，共识规则从未用来阻止用户创建不安全的脚本。Wuille [回应][pw scale]说，这类脚本一旦大规模采用，就会威胁整个生态系统。

  其他回复质疑，在有人证明密码学方案已被攻破之前是否应该改变共识、为何选择 NIST 曲线，以及 P-521 的验证开销是否过高。Greg Sanders 根据非常初步的数据[估算][gs p521 cost]，按每字节计算，P-521 的验证开销是 secp256k1 的 3.6 倍。Ava Chow [怀疑][chow shrincs]从备份恢复的钱包能否安全使用 SHRINCS 的有状态签名。如果不能，自托管用户就只能使用大小约为其十倍的无状态签名。讨论者还提出了几种替代方案。Jesse Posner [建议][jp minimal]第一次软分叉只引入 P2MR 和 SHRINCS。benthecarman [建议][btc opcodes]为每种签名方案分别设置一个操作码，再加上一个可选择启用的 tripwire 操作码（Erick Cestari 后来[详述][ec opcodes]了这一方案）。Maxim Orlovsky 则[提议][mo simple]保留 secp256k1，增加用于 SHRINCS 和 decaf448 曲线的操作码，不引入 tripwire。截至撰稿时，讨论仍在继续。

- **<!--draft-bip-for-canonical-descriptors-->****描述符规范形式的 BIP 草案：** Craig Raw 在 Bitcoin-Dev 邮件列表上[发帖][raw canon ml]，公布了一份为[输出脚本描述符][topic descriptors]定义规范形式的 [BIP 草案][raw canon bip]。规范形式为描述符提供了一种确定性的写法，让只有写法不同的描述符副本生成相同的字符串和相同的 [BIP380][] 校验和。Raw 指出，用户经常需要比较描述符，以检查恢复的钱包是否与原钱包一致，或者多签的每位参与者持有的是否都是同一个钱包。目前，同一个描述符的两份有效副本，可能使用不同的硬化派生标记（`h` 或 `'`）、不同大小写的十六进制数（`deadbeef` 或 `DEADBEEF`），或者在 `sortedmulti()` 中采用不同的密钥顺序（这不影响生成的脚本）。

  规范化只改变文本，不派生任何密钥。规则包括用 `h` 表示硬化派生、用小写字母表示十六进制数，以及对顺序没有意义的元素（例如 `sortedmulti()` 和 `musig()` 中的密钥）按其规范化后的文本排序。解析器仍须接受任何有效形式的描述符。

- **<!--draft-bip-for-signing-device-messages-->****签名设备消息的 BIP 草案：** Pyth 在 Bitcoin-Dev 邮件列表上[发帖][pyth sme ml]，公布了一份基于早期二维码签名载荷提案（见[周报 #408][news408 qr]）的 [BIP 草案][pyth sme bip]。这份草案为钱包协调器与硬件签名设备在获取 xpub、注册[描述符][topic descriptors]、验证地址和签署 [PSBT][topic psbt] 时交换的消息定义了二进制编码。据 Pyth 称，现有格式并未涵盖 [miniscript][topic miniscript]、[BIP388][] 钱包策略、[MuSig2][topic musig] 或[静默支付][topic silent payments]。这种编码已不再局限于二维码，可以用于 USB 或 NFC 等任何传输方式。草案已获编号 BIP377，Pyth 正在征求反馈和审查。

- **<!--draft-bip-for-a-local-mining-protocol-->****本地挖矿协议的 BIP 草案：** mutatrum 在 Delving Bitcoin 上[发帖][loc stratum del]，提出了一种名为 Stratum Local 的本地挖矿协议，让矿工可以在局域网（LAN）内直接通过 Bitcoin Core 的挖矿 IPC 接口挖矿（见[周报 #310][news310 ipc]）。提案附有一份无需变更共识的 [BIP 草案][loc stratum draft git]、一个[参考实现][loc stratum ref git]，以及适用于 [Bitaxe][loc stratum bitaxe git] 和 [Avalon][loc stratum ava git] 矿机的客户端。后者仍处于实验阶段，尚未在硬件上测试。

  作者表示，现有挖矿协议各自解决了不同的问题，但如何在局域网中运行家用矿机仍是一个有待解决的问题。[Stratum v2][topic pooled mining] 的设计考虑了不可信的链路，因此要求通过 Noise 握手建立矿机与矿池之间的会话。作者认为，矿机连接自己的节点时无需这一步。

  按照提案，需要运行一个名为 `sl-server` 的小型二进制程序。它连接 Bitcoin Core 的挖矿 IPC 接口，并在 TCP 端口 3332（明文）或 4332（TLS）上监听矿机的连接。Stratum Local 服务器决定矿机可以在哪些范围内自行调整，而 Bitcoin Core 节点则指定必须遵循的参数，包括链尖、从交易池中选取的交易、区块奖励总额和为 coinbase 预留的重量。

## 服务和客户端软件的变更

*在这个每月栏目中，我们会重点介绍比特币钱包和服务的有趣更新。*

- **<!--ledger-bitcoin-app-2-6-0-adds-bip322-message-signing-->****Ledger Bitcoin 应用 2.6.0 增加 BIP322 消息签名支持：** Ledger Bitcoin 应用的 [2.6.0][ledger 2.6.0] 版本增加了对 [BIP322][topic generic signmessage] 通用消息签名的支持，可用于[储备证明][topic proof of reserves]等场景。这个版本还[改变][ingala nonces]了 [MuSig2][topic musig] 签名会话的处理方式（见[周报 #292][news292 musig2]），让签名者可以在交易内容尚未确定时就生成 nonce。

- **<!--passport-core-firmware-2-4-0-adds-miniscript-support-->****Passport Core 固件 2.4.0 增加 miniscript 支持：** Passport Core 硬件签名设备的 [2.4.0 版固件][passport 2.4.0]增加了对注册原生 segwit [miniscript][topic miniscript] 钱包策略的支持，包括 Liana 使用的策略。设备会用通俗的语言展示每条花费路径，供用户核对。这个版本还为 [taproot][topic taproot] 地址增加了 [BIP322][topic generic signmessage] 消息签名支持。

- **<!--sparrow-2-5-7-adds-testnet5-support-->****Sparrow 2.5.7 增加 testnet5 支持：** [Sparrow 2.5.7][sparrow 2.5.7] 增加了对 [testnet5][topic testnet] 的支持，并对包含[静默支付][topic silent payments]输出的 [PSBT][topic psbt] 增加了检查。例如，如果某个输入花费的是 segwit 版本 2 或更高版本的输出，Sparrow 就会拒绝这类 PSBT。另外，它始终对这类 PSBT 的输入使用 `SIGHASH_ALL`。

- **<!--floresta-0-10-0-adds-swiftsync-->****Floresta 0.10.0 增加 SwiftSync 支持：** [Floresta v0.10.0][floresta v0.10.0] 增加了在构建 [Utreexo][topic utreexo] 累加器时使用 [SwiftSync][topic swiftsync] 的支持（见[周报 #423][news423 swiftsync]），在有提示文件可用时，可以减少初始同步期间的数据下载量。这个版本还支持连接 onion 地址，默认启用 JSON-RPC 身份认证，并增加了多项验证检查，包括执行 BIP68 [相对时间锁][topic timelocks]规则。

- **<!--exnode-announced-->****Exnode 发布：** Bruno Garcia [发布][exnode delving]了 exnode，这是一个用 Elixir 编写、基于 Bitcoin Core v32.1 的 libbitcoinkernel 构建的实验性比特币全节点。Garcia 表示，代码大多由 AI 生成，还不适合用于生产环境，目的是试验和验证架构上的选择。

- **<!--roundtable-multisig-coordination-protocol-announced-->****RoundTable 多签协调协议发布：** [RoundTable][roundtable delving] 是一种通过 Nostr 中继建立多签钱包并协调签名的协议，无需协调服务器。签名前，每位成员的钱包都会根据自己看到的区块链状态重建每笔花费交易。[参考实现][roundtable repo]是一个仅供使用测试资金的研究预览版，支持 P2WSH、[MuSig2][topic musig] 和 [FROST][topic threshold signature] 钱包。使用 MuSig2 和 FROST 时，成员会提前公布 nonce，因此签名者无需同时在线。公告指出，这项机制还需要更多审查。

## Bitcoin Stack Exchange 精选问答

*[Bitcoin Stack Exchange][bitcoin.se] 是 Optech 贡献者们寻找问题答案时首先会去的地方之一。有闲暇时，他们也会在这里帮助好奇或困惑的用户。在这个每月栏目中，我们会重点介绍自上次更新以来发布的一些高票问题和答案。*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- **<!--should-a-miniscript-inheritance-policy-use-a-relative-or-absolute-timelock-->** [miniscript 继承策略应该使用相对时间锁还是绝对时间锁？]({{bse}}131127)
  LearnBitcoin 建议使用相对[时间锁][topic timelocks]，因为将一个 UTXO 花费回同一个[描述符][topic descriptors]就能让它的时间锁重新开始计时。要延长绝对时间锁，则需要将所有资金转移到一个新描述符，并将新描述符交给每位继承人。LearnBitcoin 指出，[BIP68][] 将基于高度的相对时间锁限制在 65,535 个区块以内，约合 455 天，并建议将所有者的密钥用作 [taproot][topic taproot] 内部密钥，这样日常花费就会使用密钥路径，不会暴露继承脚本。

- **<!--shamir-seed-backup-slip39-trezor-vs-splitting-a-bip39-seed-into-encrypted-shares-->** [用 Shamir 方案备份种子，应该使用 SLIP39（Trezor），还是将 BIP39 种子拆分成加密份额？]({{bse}}131155)
  LearnBitcoin 指出，[SLIP39][] 是一项已有多个独立实现的标准，每个份额都包含标识符、门限值、索引和校验和，因此在合并份额之前就能发现错误。自定义方案依赖于创建它的工具，而如果直接对 [BIP39][] 熵使用 Shamir 秘密分享，提供错误份额时就会得到另一个种子，且不会报错。

- **<!--is-it-possible-to-only-accept-incoming-connections-from-full-nodes-->** [能否只接受来自全节点的入站连接？]({{bse}}131062)
  LearnBitcoin 回答说，Bitcoin Core 没有根据服务位或用户代理拒绝入站对等节点的选项，这两项都由对等节点自行选择。LearnBitcoin 补充说，Bitcoin Core 默认会断开与任何向它发送[布隆过滤器][topic transaction bloom filtering]的对等节点的连接，因此使用 bitcoinj 或 Breadwallet 用户代理却一直保持连接的对等节点，很可能是网络爬虫。

## 版本和候选版本

_流行比特币基础设施项目的新版本和候选版本。请考虑升级到新版本，或帮助测试候选版本。_

- [LDK v0.2.9][] 是 LDK 0.2 分支的安全版本。这个库用于构建支持闪电网络的钱包和应用。这个版本修复了两个可能让恶意通道对等节点窃取资金的漏洞。两者都影响与不受信任的对等节点建立通道的节点，其中第二个只影响接受对等节点发起的拼接的节点。第一个漏洞中，对等节点广播一笔已撤销的承诺交易后，可以用支付原像花费 HTLC，无需走超时路径，就能让自己的一笔 [HTLC 超时交易][topic htlc]得到确认。LDK 必须提前将自己对该交易的签名交给对等节点，而这个签名也能满足脚本的原像路径。LDK 没有识别出这笔交易需要受到[惩罚][topic ln-penalty]，因此对等节点保住了自己发出的 HTLC 的金额。第二个是下文代码变更栏目介绍的[拼接][topic splicing]漏洞。对于使用 LDK 处于 alpha 阶段的异步签名功能的节点，这个版本还阻止了对等节点将通道资金消耗在手续费上。它还修复了几个 DoS 问题，包括下文介绍的重启失败问题。此外，下文介绍的绕过 HTLC 限制的问题也已修复。

- [Eclair v0.14.9][] 是这一闪电网络节点实现的安全版本。项目方强烈建议升级。这个版本修复了一个可能让恶意通道对等节点窃取待处理 [HTLC][topic htlc] 金额的[漏洞][eclair #3455]。如果对等节点在 Eclair 还有未签名的出站 HTLC 时发送 `shutdown` 消息，随后重新连接，Eclair 就可能向上游对等节点返回这些 HTLC 的失败响应，并在没有保存对等节点对上一笔承诺交易的撤销信息的情况下强制关闭通道。如果对等节点随后广播那笔已撤销的承诺交易，Eclair 就无法对其实施[惩罚][topic ln-penalty]，而对等节点可以凭原像兑现这些 HTLC。这个版本还包含下文代码变更栏目介绍的 [BOLT12][topic offers] 修复，并修复了几个可能让对等节点使节点停止运行、强制关闭通道或阻止节点重启的 bug。

- [BTCPay Server 2.5.0][] 是这一自托管支付处理器的新版本。它移除了对 [payjoin][topic payjoin] 的支持（见下文代码变更栏目）。现在，通过链上交易支付发票时，交易至少获得一次确认后，商店才能结算该发票，此前接受未确认支付的商店也不例外。这个版本移除了 Amazon S3、Azure Blob Storage 和 Google Cloud Storage 文件存储后端，使用这些后端的运营者必须将已有文件迁移到本地存储。早于 2.0.0 的服务器必须先升级到 2.0.x。这个版本还为 API 密钥增加了可选的过期日期和路径限制，并增加了用于安装和管理插件的 API 端点。发布说明称，自上一版本以来，已关闭 181 份安全问题报告。

- [LDK v0.3-rc5][] 是这个库下一个主版本的第五个候选版本，接续[周报 #431][news431 ldk rc]介绍的候选版本。它包含 LDK v0.2.9 的安全修复，还修复了两个导致部分节点从 LDK 0.2 升级后无法启动的问题。第一种情况下，节点有一笔[拼接][topic splicing]交易正在等待签名。第二种情况下，节点的通道监视器中还有一条由 LDK 0.2.7 或 0.2.8 写入、等待处理的 HTLC 失败记录。

- [Core Lightning 26.12rc4][] 是这一流行闪电网络节点实现下一个主版本的最新候选版本，接续[周报 #434][news434 cln rc3]介绍的候选版本。它修复了 Core Lightning 26.06.10 引入的一个回归问题。节点丢弃对等节点发来的一条过大的 gossip 消息后，就会停止读取该对等节点后续发来的消息，导致连接不断超时、重建。一位用户报告称，这种情况每小时发生约 13 次。26.06 系列尚无包含这项修复的维护版本。这个候选版本还修复了 `fetchbip353` 为某些域名查询 [BIP353][] 支付指令时的问题，这些域名的 DNSSEC 配置正在切换签名算法。

## 重大的代码和文档变更

_以下是来自 [Bitcoin Core][bitcoin core repo]、[Core Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[硬件钱包接口（HWI）][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay Server][btcpay server repo]、[BDK][bdk repo]、[比特币改进提案（BIPs）][bips repo]、[Lightning BOLTs][bolts repo]、[Lightning BLIPs][blips repo]、[Bitcoin Inquisition][bitcoin inquisition repo] 和 [BINANAs][binana repo] 的近期重大变更。_

- [Bitcoin Core #36506][] 和 [#36328][bitcoin core #36328] 修复了[一父一子（1p1c）交易包中继][topic package relay]可能中断 [CPFP][topic cpfp] 手续费追加交易传播的几种情况。此前，节点会将重试处理孤儿子交易的任务分配给通告过该交易的一个对等节点。如果这个对等节点先断开连接，子交易就再也不会得到重试。如果节点收到一笔交易池中已有的父交易的剥离见证版本，就会将父交易的 txid 标记为已拒绝。因此，如果父交易后来离开交易池，其子交易就会被丢弃。如果节点仍缺少父交易，收到其剥离见证版本又可能导致节点取消获取父交易的请求。如果交易包未通过费率检查，节点也会丢弃子交易，即使它与另一个对等节点提供的父交易版本组成交易包后仍有可能通过检查。对等节点可以故意引发其中一些情况。如果交易池已满，刚接纳的交易包可能立即被驱逐。第二个 PR 让节点可以在下一个区块到来前，换用费率更高的子交易，重新评估这个交易包。

- [Bitcoin Core #36948][] 修复了一个影响 Bitcoin Core 32.1 的 bug。使用 [assumeUTXO][topic assumeutxo] 且启用了 `-blockfilterindex` 或 `-coinstatsindex` 选项的修剪节点可能停止运行，之后只有执行完整的重新索引才能重建该索引。自 Bitcoin Core #34897（见[周报 #414][news414 index]）以来，索引保存的进度最多只能到 chainstate 上次刷盘的位置，每次刷盘都会报告实际写入磁盘的区块。因此，如果在连接区块的过程中刷盘，就会在索引尚未处理该区块时报告它。而索引中原有的一项检查发现所报告的区块尚不在索引所跟踪的链上时，就会跳过保存操作。后台验证快照期间，索引保存的进度停滞不前，修剪却按尚未保存的进度进行，删除了索引之后还会用到的区块。后台验证完成后，索引从已保存的进度重新开始，节点因致命错误而停止。此后，只要启用该索引，节点就拒绝启动。这项修复移除了原有的检查。

- [Bitcoin Core #35433][] 弃用了十个钱包和原始交易 RPC 的 `replaceable` 参数，包括 `createrawtransaction`、`createpsbt`、`send`、`sendtoaddress` 和 `bumpfee`。现在，除非启动节点时指定 `-deprecatedrpc=bip125`，否则传入该参数就会报错。这个参数用于设置 [BIP125][] 选择性加入 [RBF][topic rbf] 的信号。但自 Bitcoin Core 28.0 将完全 RBF 设为默认值以来，无论交易是否发出该信号，使用默认策略的节点都会中继替换交易。这延续了此前移除 BIP125 相关字段和选项的工作（见[周报 #407][news407 rbf]）。

- [Eclair #3452][] 修复了一个可能让付款者获得金额远低于要约价格的 [BOLT12][topic offers] 发票的 bug。要约可以允许付款者购买多件商品，由付款者在发票请求中指明数量。Eclair 将单价乘以该数量来计算发票金额，却没有检查是否溢出。如果付款者请求的数量极大，计算结果可能回绕成一个很小的数，使付款者拿到金额极低甚至为零的发票。商户如果按请求的数量交货，可能损失几乎全部货款。现在，Eclair 会拒绝这类发票请求，也会拒绝 BOLT12 已经禁止的数量为零的请求。只有 Eclair 插件创建的要约受影响，因为 Eclair 的 `createoffer` RPC 无法创建允许指定数量的要约。

- [LDK #5803][] 修复了一个可能让恶意[拼接][topic splicing]对等节点窃取待处理 [HTLC][topic htlc] 金额的漏洞。拼接期间，LDK 会先发送自己对新承诺交易的签名，然后才由 `ChannelMonitor` 记录该承诺交易。`ChannelMonitor` 负责监视区块链并对已撤销的承诺交易实施[惩罚][topic ln-penalty]。此前，如果对等节点随后中止拼接，LDK 就会丢弃这次协商的记录，但对等节点仍保留着签名。该承诺交易撤销后，对等节点可以重新协商同一笔拼接交易，让它得到确认，再广播已撤销的承诺交易。由于缺少该承诺交易的 HTLC 数据，LDK 无法领取其 HTLC 输出。现在，如果 LDK 在一次已放弃的协商中为某笔拼接交易签过名，就会拒绝重新协商该交易。只有接受对等节点发起的拼接的节点受影响，这项功能默认禁用。Eclair 上周修复了一个可被同一种攻击利用的 bug（见[周报 #434][news434 eclair]）。

- [LDK #5800][] 和 [#5801][ldk #5801] 修复了通道对等节点向 LDK 发送 [HTLC][topic htlc] 时可以绕过限制的两个问题。第一个 PR 修复了 LDK 对入站 HTLC 数量和总金额的限制。此前，这两项限制都没有计入 LDK 已移除、但对等节点尚未通过 `revoke_and_ack` 确认移除的 HTLC。对等节点只要迟迟不确认，就能添加超出这两项限制的 HTLC。第二个 PR 修复了检查通道开启者能否负担每个新增 HTLC 的逻辑。开启者通过 `update_fee` 消息提高费率，并按新费率签署承诺交易后，LDK 仍会按旧费率检查新增的 HTLC，直到开启者通过 `revoke_and_ack` 确认一笔更早的承诺交易。开启者可以延迟确认，添加更多 HTLC，使剩余余额不足以同时支付较高的手续费和维持通道储备。相关的手续费更新修复见[周报 #434][news434 ldk fee]。

- [LDK #5788][]、[#5787][ldk #5787]、[#5786][ldk #5786]、[#5784][ldk #5784] 和 [#5782][ldk #5782] 修复了通道对等节点可能导致 LDK 节点无法重启的几种情况。每种情况下，对等节点的操作都会使 LDK 保存有问题的状态，导致此后每次启动时都触发 panic 或加载失败，使节点无法监视通道或执行通道合约。其中一种情况下，对等节点在没有注资的情况下开启一个通道，所用 ID 与 LDK 已关闭并归档的某个通道相同。重启时，LDK 就会将新通道误认为已归档的通道（相关的通道 ID 冲突见[周报 #432][news432 ldk id]）。另一种情况下，对等节点将本应发送的 `commitment_signed` 消息拖到节点重启后才发送，LDK 随后继续进行[拼接][topic splicing]，保存了一个 HTLC 却没有记录其来源。其余三种情况中，两种只影响使用 LDK 尚处于 beta 阶段的异步持久化功能的节点，另一种则需要矿工确认一笔非标准交易。

- [LND #11713][] 让 LND 的正式发布版本可以接收通过 [BOLT12 要约][topic offers]发起的支付，完成了由 [#11532][lnd #11532]、[#11636][lnd #11636]、[#11683][lnd #11683]、[#11696][lnd #11696]、[#11700][lnd #11700] 和这个 PR 组成的一系列变更。此前，只有开发构建可以创建要约并回复发票请求，而且 LND 无法结算由此产生的支付（见[周报 #431][news431 lnd]）。现在，LND 回复发票请求时无需存储任何数据。支付所用的[盲化路径][topic rv routing]中包含经过认证的结算数据。支付完成后，LND 才将发票写入数据库。新要约默认启用盲化，接收节点隐藏在一条从其某个通道对等节点开始的路径之后。新增的 RPC 可以列出、禁用和重新启用要约。由于 LND 尚未对每个对等节点分别限制发票请求数量，接收功能默认禁用，且需要使用 LND 的 SQL 数据库后端。正式发布版本仍无法向要约付款。

- [BTCPay Server #7899][] 移除了使用 [BIP78][] 发送和接收 [payjoin][topic payjoin] 支付的支持，这项功能由 BTCPay Server 于 2020 年加入（见[周报 #94][news94 payjoin]）。收款时，BTCPay Server 会安排在稍后广播花费者的原始交易，以防 payjoin 交易始终没有广播。PR 作者解释说，这种后备机制可能导致重复支付。顾客以为支付失败，可能会再付一次，而原始交易稍后也会广播。作者认为，安全的修复方案过于复杂，难以维护，并指出一些钱包已转向 [BIP77][] 的异步 payjoin 协议，而 BTCPay Server 从未实现过该协议。升级后，原先启用了 payjoin 的商店将不再提供这项服务，仍在等待广播的后备交易也会被删除。[BIPs #2383][] 将 BTCPay Server 从 BIP78 的实现列表中移除。

- [BIPs #2070][] 加入了 [BIP445][]，规定了用于生成[门限签名][topic threshold signature]的 FROST 协议，所生成的签名是有效的 [BIP340][] schnorr 签名（见[周报 #315][news315 frost]）。在设置阶段，n 位参与者各自获得一个密钥份额，此后其中任意 t 位就可以共同签名。在链上，这样的花费与单个签名者的 taproot 密钥路径花费无法区分。这份 BIP 只涵盖签名。参与者必须先通过另一个协议（例如 ChillDKG，见[周报 #312][news312 chilldkg]）或可信的分发者创建共享密钥。与 MuSig2（[BIP327][]）的设计一样，它支持 [BIP32][] 和 taproot 的密钥调整，并让签名者可以相互验证局部签名，从而找出导致签名失败的参与者。每组最多有 128 位参与者。这份 BIP 包含参考实现和测试向量。

- [BIPs #2388][] 撤销了对 P2MR 提案 [BIP360][] 的一项改动。按照此前的改动，如果输出的脚本树只有一个叶子，任何揭示该叶子的人都能花费该输出（见[周报 #411][news411 p2mr]）。这条规则原本是为了防止钱包省略[后量子][topic quantum resistance]叶子或其他后备叶子。PR 作者指出，这样一来，复用 taproot 脚本树构建代码的钱包可能会无意间创建矿工可以取走的单叶输出。现在，与 tapscript 一样，叶子中的脚本会被执行。BIP 还指出，无需引入共识规则，钱包和中继策略仍然可以抑制单叶树的使用。另外两个 PR [BIPs #2232][] 和 [#2376][bips #2376] 加入了首批花费 P2MR 输出的测试向量，并修复了一个脚本无需签名即可花费的测试向量。

## 节日快乐！

这是 Bitcoin Optech 今年最后一期常规周报。我们将在 12 月 18 日（星期五）发布第九期年度回顾特刊，并于 1 月 1 日（星期五）恢复常规周报的发布。

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /zh/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[ai statement]: https://www.anthropic.com/news/joint-statement-cryptography
[chrome p256]: https://blog.google/security/keeping-https-connections-safe-in-chrome/
[edge p256]: https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/
[news421 shrincs]: /zh/newsletters/2026/09/04/#shrincs-draft-bip
[jo secp]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/6
[ap crypto update]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/65
[kl alone]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/73
[news412 tripwire]: /zh/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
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
[news408 qr]: /zh/newsletters/2026/06/05/#discussion-of-qr-signing-payloads-for-miniscript-wallets
[ledger 2.6.0]: https://github.com/LedgerHQ/app-bitcoin-new/blob/master/CHANGELOG.md
[ingala nonces]: https://delvingbitcoin.org/t/state-minimization-in-musig2-signing-sessions/626/11
[news292 musig2]: /zh/newsletters/2024/03/06/#psbts-for-multiple-concurrent-musig2-signing-sessions-musig2-psbt
[passport 2.4.0]: https://github.com/Foundation-Devices/passport2/releases/tag/v2.4.0
[sparrow 2.5.7]: https://github.com/sparrowwallet/sparrow/releases/tag/2.5.7
[floresta v0.10.0]: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0
[news423 swiftsync]: /zh/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[exnode delving]: https://delvingbitcoin.org/t/exnode-a-bitcoin-full-node-in-elixir-otp/3144
[roundtable delving]: https://delvingbitcoin.org/t/roundtable-a-protocol-for-multisig-coordination-over-public-nostr-relays/3451
[roundtable repo]: https://github.com/cofund-org/roundtable
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[loc stratum del]: https://delvingbitcoin.org/t/stratum-local-a-binary-local-mining-protocol-for-home-miners-and-lans/3146
[news310 ipc]: /zh/newsletters/2024/07/05/#bitcoin-core-30200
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
[news431 ldk rc]: /zh/newsletters/2026/11/13/#ldk-v0-3-rc4
[news434 cln rc3]: /zh/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /zh/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /zh/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /zh/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /zh/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /zh/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /zh/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /zh/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /zh/newsletters/2024/08/09/#proposed-bip-for-scriptless-threshold-signatures
[news312 chilldkg]: /zh/newsletters/2024/07/19/#distributed-key-generation-protocol-for-frost
[news411 p2mr]: /zh/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
