---
title: 'Bitcoin Optech 周报 #436：2026 年度回顾特刊'
permalink: /zh/newsletters/2026/12/18/
name: 2026-12-18-newsletter-zh
slug: 2026-12-18-newsletter-zh
type: newsletter
layout: newsletter
lang: zh

excerpt: >
  第九期 Bitcoin Optech 年度回顾特刊总结了 2026 年比特币领域值得关注的进展。
---

{{page.excerpt}} 此前的年度回顾见 [2018][yirs 2018]、[2019][yirs 2019]、[2020][yirs 2020]、[2021][yirs 2021]、[2022][yirs 2022]、[2023][yirs 2023]、[2024][yirs 2024] 和 [2025][yirs 2025] 年的特刊。

## 目录

* 一月
  * [BIP3 和 BIP 编辑](#bipprocess)
  * [P2P 功能协商](#featurenegotiation)
  * [共同签名者参与的保险柜和签名策略](#cosigners)
  * [支付通道网络理论](#pcntheory)
  * [私密交易广播](#privatebroadcast)
* 二月
  * [Hornet Node](#hornet)
  * [OP_RETURN 统计数据](#opreturnstats)
  * [粉尘攻击的缓解措施](#dustdisposal)
  * [描述符扩展](#descriptors)
* 三月
  * [nVersion 的 nonce 空间](#nversion)
  * [拼接、taproot 通道和零手续费承诺交易](#lnspecs)
  * [Argo、BLISK、PIPEs v2 和 Binohash](#nosoftfork)
* 四月
  * [Payjoin](#payjoinadoption)
  * [onion 消息阻塞和通道阻塞](#lnjamming)
  * [族群交易池](#clustermempool)
  * [闪电网络节点的嵌套 MuSig2](#kofnln)
  * [Bitcoin Kernel C API](#kernelapi)
* 五月
  * [致密区块过滤器](#filters)
  * [节点指纹识别](#fingerprinting)
  * [通过 P2P 网络共享 UTXO 集](#utxosetsharing)
  * [BIP322 通用签名消息](#bip322)
  * [TCP 打洞](#holepunching)
* 六月
  * [Testnet5](#bip95)
* 七月
  * [形式化验证](#formalverification)
  * [跨输入签名聚合](#cisa)
  * [BOLT12 要约](#offers)
* 八月
  * [陈旧链顶端中继](#staletiprelay)
  * [Bitcoin Core 静态二进制文件](#staticbinaries)
  * [选择性加入式重放保护](#replayprotection)
  * [HWI 进入维护模式](#hwi)
* 九月
  * [Babilonia 和 Shielded Bitcoin](#privacyprotocols)
  * [Utreexo 和 SwiftSync](#utreexo)
* 十月
  * [链下合约](#lngap)
  * [钱包备份和元数据](#walletbackups)
* 十一月
  * [防外泄签名](#antiexfil)
  * [致密区块重建](#compactblocks)
  * [矿池奖励支付](#miningpayouts)
  * [Stratum v2 和挖矿 IPC](#stratumv2)
* 十二月
  * [密码学升级设计](#cryptoupgrade)
* 专题回顾
  * [漏洞披露](#vulns)
  * [静默支付](#silentpayments)
  * [量子计算](#quantum)
  * [软分叉提案](#softforks)
  * [Ark](#ark)
  * [流行基础设施项目的主要版本](#releases)
  * [Bitcoin Optech](#optech)

---

## 一月

{:#bipprocess}

- **<!--bip3-and-bip-editors-->****BIP3 和 BIP 编辑：** [2025 年][yir25 bip3]，人们讨论了如何修订 BIP 流程。今年 1 月，[BIP3][] 正式[启用][news388 bip3]，取代了 BIP2。新流程将一个 BIP 的状态从九种精简到四种（草案、完成、已部署和已关闭）；增设 “变更日志” 章节，以记录 BIP 的重大改动；还取消了评论系统。8 月，Luke Dashjr 的名字从 BIP 编辑名单中[移除][news418 dashjr removal]。11 月，Mark “Murch” Erhardt 以大量投稿积压、等待编辑审核为由，[再次提出][news433 bip editors]调整 BIP 编辑团队的建议。Erhardt 倾向于由三位经常参与工作的编辑组成团队，还表示志愿者可以只任职一段时间。在同一次讨论中，有几个人自荐担任编辑，BIP 编辑 Olaoluwa Osuntokun 则表示打算在年底卸任。

{:#featurenegotiation}

- **<!--p2p-feature-negotiation-->****P2P 功能协商：** Anthony Towns [提议][news386 feature]在 `version` 和 `verack` 之间发送一条 `feature` P2P 消息，用这一条消息通告并协商可选功能。这样，各个实现就可以扩展 P2P 协议，无需协调升级版本号。这项提案已作为 [BIP434][] 发布，Bitcoin Core 32.1 也已[实现][news410 bip434]，但尚未通告任何功能。“[陈旧链顶端中继](#staletiprelay)” 和 Towns 起草的 [BIP333][] 都依赖这一机制。后者[让][news426 aliases]每个对等节点都能为 [v2 P2P 传输协议][topic v2 p2p transport]自行选择单字节的消息类型 ID。

{:#cosigners}

- **<!--co-signer-vaults-and-policies-->****共同签名者参与的保险柜和签名策略：** Johan T. Halseth [发布][news386 vault]了一种类似[保险柜][topic vaults]（vault）的方案原型。共同签名者使用盲化版的 [MuSig2][topic musig]，以便尽可能少地了解自己所签的内容。在为取款交易签名前，共同签名者要求对方提供零知识证明，证明这笔盲化交易设有保险柜规定的相对时间锁。Sigbash [宣布][news393 sigbash]推出新版共同签名服务，利用 MuSig2 和零知识证明，在看不到所签交易的情况下执行用户的策略。去年提出的[链码委托][yir25 ccdelegation]方案也已[发布][news392 bip89]为 [BIP89][]。10 月，Luke Carriere [发布][news430 policies]了一份草案，提议将共同签名者执行的策略标准化，让设计各异的钱包与共同签名者能够互操作。

{:#pcntheory}

- **<!--payment-channel-network-theory-->****支付通道网络理论：** René Pickhardt [发表][news389 channel theory]了一篇全面研究闪电网络的论文《支付通道网络的数学理论》。Pickhardt 提出了一个几何框架，用来分析闪电网络中可观察到的多种现象（如通道流动性耗尽、资金利用率低）及其相互关系。根据研究结论，Pickhardt 发起了一场讨论，探讨能否将 [Ark 协议][topic ark]更多地用作[通道工厂][topic channel factories]（而非用作面向最终用户的支付方案）来提高闪电网络的效率（见[周报 #387][news387 channel factories]）。随后在 8 月，8144225309 发布了 ZmnSCPxj 设计的通道工厂 SuperScalar 的实现（见[周报 #419][news419 superscalar]）。

{:#privatebroadcast}

- **<!--private-transaction-broadcast-->****私密交易广播：** 同样在 1 月，Bitcoin Core [新增][news388 private]了 `privatebroadcast` 选项。启用后，节点会为通过 `sendrawtransaction` 提交的每笔交易单独建立短暂的 Tor 或 I2P 连接来发送交易，目的是[隐藏][topic transaction origin privacy]发起人的 IP 地址，让人无法把不同的交易关联起来。该选项随 [Bitcoin Core 31.0][news402 core31] 发布，[31.1][news413 private] 修复了重试连接时可能绕过 Tor 的问题。后续修复解决了[断开][news425 private]行为不当的对等节点以及[取消][news426 private]广播尝试时泄露信息的问题，开发者也将这项功能标为实验性功能。11 月，Abubakar Sadiq Ismail [发帖][news434 rebroadcast]介绍了一种通过 Bitcoin Core 钱包重新广播交易来将地址关联到节点的攻击。钱包重新广播时不会使用私密广播，已有几个 PR 提议限制钱包重新广播的交易范围。

## 二月

{:#hornet}

- **<!--hornet-node-->****Hornet Node：** Toby Sharp [宣布][news391 hornet]为 Hornet Node 开发了一个高度并行的 UTXO 数据库。Hornet Node 是 Sharp 围绕比特币共识规则的一份可执行规范而构建的实验性客户端。Sharp 在一台配备 32 核处理器和 128 GB 内存的机器上进行了初步基准测试，Hornet Node 用了 15 分钟重新验证主网区块链，Bitcoin Core 30.0 则用了 167 分钟。两者都跳过了脚本和签名检查。4 月，Sharp [完成][news402 hornet]了除脚本执行以外的区块验证规则规范，脚本执行留待日后处理。当时规范共有 34 条规则，每条都用英语表述，并由一个独立的 C++ 函数检查。2 月尚未公开的代码现已[公布][hornet gh]。Sharp 希望有了完整的规范，最终就能通过[形式化验证](#formalverification)来确认比特币客户端遵守该规范。

{:#opreturnstats}

- **<!--op-return-statistics-->****OP_RETURN 统计数据：** Bitcoin Core 30.0 [放宽][yir25 opreturn]了对 OP_RETURN 输出的默认中继限制。2 月，Anthony Towns [公布][news393 opreturn]了该版本发布前后约 20,000 个区块中这类输出的使用情况。在含有这类输出的 2,440 万笔交易中，有 396 笔超出了原来的 83 字节上限，所含数据占 OP_RETURN 数据总量的 0.44%，有 61 笔包含多个此类输出。[软分叉提案专题](#softforks)介绍了两项关于嵌入数据的共识提案 BIP110 和 SegData。

{:#dustdisposal}

- **<!--dust-attack-mitigations-->****粉尘攻击的缓解措施：** Bubb1es [提出][news391 dust disposal]了一种处置[粉尘攻击][topic output linking]中收到的 UTXO 的办法。钱包通常会给粉尘输出打上标签或将其锁定，但用密钥恢复钱包时，这些标记可能丢失。Bubb1es 建议创建一笔带有 OP_RETURN 输出的交易，花掉该 UTXO 的全部金额（也就无法再意外地花费它）。随后在 5 月，专门为此起草的规范 [BIP451][] 获得合并，为钱包正确处置这类输出规定了标准做法（见[周报 #404][news404 bip451]）。这份 BIP 草案要求，花费粉尘 UTXO 的交易只能有一个金额为零的 OP_RETURN 输出，全部输入金额都用作交易手续费。

{:#descriptors}

- **<!--descriptor-extensions-->****描述符扩展：** 今年有多项扩展[输出描述符][topic descriptors]的提案。Craig Raw [提出][news387 sp desc]了用于[静默支付][topic silent payments]的新顶层描述符表达式 `sp()`，规范见 [BIP392][]。他还在 [BIP393][] 中[提议][news394 annot desc]以注解的形式为描述符添加有用的元数据。Jean Pablo [提议][news419 rawtr]用 `rawtr()` 直接以输出密钥表示 P2TR 输出，规范见 [BIP394][]。NTL [提出][news423 unspend]了一份让 [taproot][topic taproot] 密钥路径无法花费的规范，João Dias 则[提议][news428 hash preim]为 [miniscript][topic miniscript] 中的哈希片段添加一种携带原像的格式。最后，Raw 又[提出][news435 canon]了一份 BIP，定义了一种规范形式，让描述符有确定的写法。

<div markdown="1" class="callout" id="vulns">

## 2026 年度总结：漏洞披露
{:#summary-2026-vulnerability-disclosures}

2026 年，Optech 汇总了超过 24 起漏洞披露事件，多个项目也改变了发布修复版本和披露漏洞的方式。大型语言模型（LLM）也帮忙发现了其中一些漏洞。

_注：只有当我们认为漏洞发现者已尽合理努力降低用户遭受损失的风险时，Optech 才会公布他们的姓名。我们感谢本节提到的所有人，感谢他们的洞察力和对用户安全的关切。_

10 月，Bitcoin Core 针对归类为容易发现的漏洞（例如只需给 LLM 一条简单的提示就能发现的漏洞），[修订][news429 policy]了安全政策。现在，开发者会将修复移植到所有仍在维护的版本，并在发布补丁版本的同时发布安全公告，不会等到禁发期结束。Core Lightning 在 8 月采取了另一种做法，先以二进制文件的形式[发布][news420 cln embargo] 26.06.7 版，14 天后再公开源代码，供用户事后通过[可复现构建][topic reproducible builds]验证。其[后续][news424 cln]发布的安全更新都同时公开了源代码，只暂缓公布部分测试。

AI 辅助审查也产生了大量报告。BTCPay Server 2.4.7 [修复][news430 btcpay]了 Anthropic 的 OSS Scanner 项目发现的 85 个问题。Spiral 的 Project Loupe 在 [LDK][news430 loupe] 和 [Bitcoin Core][news433 orphan] 中发现了漏洞，其扫描器还用于[审计][news415 coinswap] Coinswap。安全更新也日益频繁。8 月至 12 月，Eclair 发布了八个包含安全修复的补丁版本（[0.14.2][yir eclair 0.14.2]、[0.14.3][yir eclair 0.14.3]、[0.14.4 和 0.14.5][yir eclair 0.14.4]、[0.14.6][yir eclair 0.14.6]、[0.14.7 和 0.14.8][yir eclair 0.14.7] 以及 [0.14.9][news435 eclair]），BTCPay Server 发布了六个（[2.4.2][news418 btcpay]、[2.4.3][yir btcpay 2.4.3]、[2.4.4][yir btcpay 2.4.4]、[2.4.5][yir btcpay 2.4.5]、[2.4.6][yir btcpay 2.4.6] 和 [2.4.7][news430 btcpay]），Core Lightning 发布了五个（[26.06.7][yir cln 26.06.7]、[26.06.8][news424 cln]、[26.06.9][yir cln 26.06.9]、[26.06.10][yir cln 26.06.10] 和 [26.06.11][yir cln 26.06.11]），LDK 也发布了五个（[0.2.5][yir ldk 0.2.5]、[0.2.6][yir ldk 0.2.6]、[0.2.7][yir ldk 0.2.7]、[0.2.8][yir ldk 0.2.8] 和 [0.2.9][news435 ldk release]）。BTCPay Server 2.5.0 的发布说明[提到][news435 btcpay release]，自上一版本以来，已关闭 181 份安全问题报告。

1 月，Bitcoin Core [警告][news387 migration]说，在 30.0 和 30.1 版中迁移未命名的传统钱包时，如果迁移失败，可能会删除钱包目录，导致资金损失。30.2 版[修复][news388 core]了这个漏洞。

5 月，Niklas Gögge [披露][news405 uaf]了 CVE-2024-52911。Bitcoin Core 在并行验证脚本时可能访问已释放的内存（use-after-free）。这个漏洞由 Cory Fields 发现，已在 29.0 版中修复。矿工可以用特制的无效区块使节点崩溃，但要付出完成工作量证明的代价。同月，Chandra Pratap [披露][news407 cln]，注资交易 txid 全为零的通道开启消息会使 Core Lightning 崩溃。6 月，Nishant Bansal [披露][news411 lnd]，时间戳为零的 [gossip][topic channel announcements] 消息会使 LND 崩溃。这两个闪电网络漏洞都是通过模糊测试发现的。

7 月底，攻击者从一些钱包中窃取了资金，这些钱包的种子都[由 COLDCARD 硬件签名设备生成][news416 coldcard]。Galaxy Research 后来将至少 1,778 BTC 失窃[归因于][galaxy coldcard]这个漏洞。2021 年的一次固件改动无意中将生成种子所用的硬件随机数生成器换成了可预测的软件随机数生成器。因此，在运行 4.0.1 至 4.1.9 版固件的 Mk2 和 Mk3 设备上，如果没有额外掷骰子来增加随机性，生成的种子就只有约 40 比特的熵，远低于预期的 128 比特。7 月 31 日修复版固件发布前，Mk4、Mk5 和 Q 设备生成的种子更难攻击，但安全性仍远低于预期。几位开发者在 AI 模型的帮助下很快就复现了攻击。更新固件无法修复已有的种子，因此受影响的用户需要将资金转移到新钱包。

同样在 7 月，Pratap [披露][news416 cln]了 Core Lightning 在处理 gossip 时会耗尽内存的两个漏洞。8 月，BTCPay Server 2.4.2 [修复][news418 btcpay]了一个严重漏洞。该漏洞使未经身份验证的远程攻击者得以访问 LND 凭据文件，已有攻击者借此窃取资金。当月晚些时候，Bastien Teinturier [披露][news419 lnd]，0.21.0 之前的 LND 版本在合作关闭交易获得一次确认后就会忘记该通道。如果随后的区块重组移除了关闭交易，对等节点就可以让已撤销的承诺交易得到确认，取走通道中的全部资金而不受惩罚。披露公告和我们最初的报道都说 0.20.0 版已包含修复，但移植到旧版本的修复在 0.20.1 发布前被[撤回][lnd 10523]，最先包含修复的是 0.21.0 版。使用 0.20 系列版本的用户应当升级。

从 8 月底到 11 月，陆续有人披露了对等节点使闪电网络节点崩溃的多种方式，其中许多甚至无需建立通道。

- *Core Lightning：* Erick Cestari [介绍][news421 cln]了大量发送 `ping` 消息却从不读取回复的攻击。Bansal [报告][news429 cln]说，如果一条通道公告将同一个节点列为通道的两个端点，就会导致节点崩溃。随后，Bansal 又[报告][news433 cln]了另一个会导致节点崩溃的漏洞，起因是两条通道共用同一个 `channel_id`。Eugene Siegel 发现了这个 ID 冲突漏洞的一种变体，节点会在关闭通道时崩溃。

- *Eclair：* Matt Morehouse [披露][news425 eclair]了两个漏洞。他用自己编写的模糊测试工具 smite 发现了第一个，又让 LLM 在代码库中查找类似问题，发现了第二个。Cestari 还[披露][news427 eclair]了开启通道时的两个漏洞，其中第一个由 Morehouse 用 smite 发现。rorp 则[披露][news432 eclair]了通过 `start_batch` 消息耗尽内存的问题。

另一些闪电网络修复针对的是恶意对等节点或付款人盗取资金的问题。10 月，LDK [修复][news426 ldk]了一个漏洞：对等节点重新连接时可以谎称漏收了一笔承诺交易，进而窃取一笔转发的 [HTLC][topic htlc] 中的资金。Eclair 修复了一个[蹦床支付][topic trampoline payments]漏洞，该漏洞[可能使][news428 trampoline]出站 HTLC 晚于入站 HTLC 到期。Eclair 还修复了一个[拼接][topic splicing]漏洞，节点会依据对等节点提供的未经验证的数据，为无效交易[签名][news428 splice]。同月，攻击者利用了 LNP2PBot 的一个漏洞，随后 [BOLT11][] [更新][news428 bolt11]了规范，要求每张发票有且仅有一个支付哈希；这是从 LNP2PBot 遭到爆破中获得的教训：LNP2PBot 的发票解析器和闪电网络节点从同一张发票中选取了不同的哈希，导致机器人把已完成的付款当成尚未支付，让攻击者收到了两笔款项。

12 月，[Eclair][news434 eclair] 和 [LDK][news435 ldk] 先后修复了同一种拼接攻击。对等节点可以中止一次拼接，重新协商同一笔交易，之后再广播第一次尝试中已撤销的承诺交易，此时节点已无法领取其中 HTLC 锁定的资金。[Eclair 0.14.9][news435 eclair] 和 [LDK 0.2.9][news435 ldk release] 还各自修复了另一个漏洞，通道对手方可能借此利用已撤销的承诺交易窃取 HTLC 中的资金。

Bitcoin Core 在 10 月和 11 月共发布了七份安全公告。[前三份][news429 core]适用新政策，涉及的漏洞均由 Project Loupe 发现，包括两个耗尽内存的漏洞，以及一个在实践中被认为难以利用的撤销文件（undo file）溢出漏洞。Antoine Poinsot 随后又[发布][news431 core]了三份公告，涉及在 29.2 和 30.0 版中修复的漏洞。其中一个高危漏洞可能导致矿工在区块重组后无法创建区块模板，另一个会让某些节点赋予所有入站 [Tor][topic anonymity networks] 对等节点白名单权限，还有一个会让对等节点拖延[致密区块][topic compact block relay]的处理。最后，Greg Sanders [披露][news433 orphan]了一个由 Project Loupe 和 stutxo 各自独立报告的漏洞，对等节点可借此让节点暂时停止处理区块和交易。

10 月底，LND 通过默认禁用多路径 TCP 监听器，[缓解][news430 lnd]了一个 Linux 内核漏洞的影响。已证实的远程攻击需要用到这种监听器。节点运营者仍需使用已打补丁的内核。

</div>

## 三月

{:#nversion}

- **<!--nversion-nonce-space-->****nVersion 的 nonce 空间：** Matt Corallo [提议][news395 nversion]将区块头 `nVersion` 字段中预留给矿工作为额外 nonce 空间的位数从 16 位增加到 24 位。这样，挖矿硬件在需要控制器分配新任务之前，可以尝试的区块头数量就能达到原来的 256 倍。有些设备已经开始借用 `nTime` 中的位来扩大 nonce 空间，这可能使区块时间戳失真。该提案已作为 [BIP323][] 发布，拟取代 [BIP320][]，并留下 5 位用于[软分叉信号][topic soft fork activation]。Bitcoin Core 现在发出未知软分叉警告时会[排除][news409 bip323]这些预留位。

{:#lnspecs}

- **<!--splicing-taproot-channels-and-zero-fee-commitments-->****拼接、taproot 通道和零手续费承诺交易：** [拼接][topic splicing]让对等节点无需关闭通道就能增减通道资金数量（通道容量）。继去年[各实现取得进展][yir25 lnsplicing]后，拼接于今年 3 月[并入][news398 splicing]闪电网络规范。5 月，规范又加入了 “[简单 taproot 通道][news404 taproot]” 和 “[零手续费承诺交易][news404 0fc]”。前者用 MuSig2 缩小合作关闭交易的体积并改善隐私，但在 [gossip 升级][news429 gossip]之前[无法作为公开通道][topic unannounced channels]。后者把支付手续费的任务留给子交易，双方无需再就费率达成一致。Core Lightning 26.04 默认[启用][news402 cln]了拼接，LND 0.21.0-beta [加入][news409 lnd]了可用于生产环境的简单 taproot 通道，Eclair 0.14.0 则对三者均提供了[支持][news407 eclair]，其中零手续费承诺交易仍为实验性功能。

{:#nosoftfork}

- **<!--argo-blisk-pipes-v2-and-binohash-->****Argo、BLISK、PIPEs v2 和 Binohash：** 年初的四项提案介绍了如何在现有共识规则下强制执行更丰富的花费条件。继去年的 “[混淆锁][yir25 garbled]” 之后，Liam Eagen 和 Ying Tong Lai [发表][news390 argo]了基于算术电路的混淆技术 “Argo”。两人称，借助这项技术，[BitVM][topic acc] 类合约所用的混淆 SNARK 验证器的效率能达到原来的 1,000 倍以上，不过如何构造这些验证器还留待日后研究。Oleksandr Kurbatov [介绍][news392 blisk]了 “BLISK”，它将包含 “与（AND）” 和 “或（OR）” 的授权策略编译成一个公钥，用 [MuSig2][topic musig] 实现与门，用 Diffie-Hellman 密钥交换实现或门。花费时只需一个 [schnorr 签名][topic schnorr signatures]，且只有签名者能看到策略。Misha Komarov [介绍][news393 pipes]了 “PIPEs v2”，它利用见证加密，仅在满足某个条件（如存在有效的零知识证明）时才释放私钥。私钥由分布式设置过程生成，设计目标是只要有一名参与者诚实，私钥就不会泄露。Komarov 称之为 “二元[限制条款][topic covenants]”，因为它能控制输出能否花费，却不能控制如何花费。他[估计][pipes cost]，每次使用需要租用约 100 至 200 美元的计算资源。Robin Linus [介绍][news396 binohash]了 “Binohash”，一种用于比特币脚本、具有约 84 比特抗碰撞强度的哈希函数。它把基于工作量证明的签名研磨与传统 `OP_CHECKMULTISIG` 的 `FindAndDelete` 行为结合起来。据论文称，这让脚本具备了有限的交易内省能力。

<div markdown="1" class="callout" id="silentpayments">

## 2026 年度总结：静默支付
{:#summary-2026-silent-payments}

[静默支付][topic silent payments]由 [BIP352][] 规定，收款人可以公布一个可重复使用的地址，外人却无法在链上把付给该地址的各笔款项关联起来。此前已有几款钱包能向这类地址付款。2026 年，新规范、一个 libsecp256k1 模块和速度更快的扫描服务器着手解决更棘手的收款问题。为了找出付给自己的款项，收款人必须检查每一笔符合条件的交易。

BIP352 本身有一处协议变更。2 月，Sebastian Falbesoner [介绍][news392 kmax]说，如果一个区块中满是付给同一收款人的输出，该收款人可能要花几分钟才能扫完。现在，这份 BIP 将一笔交易中每个收款人组的输出数量[限制][news395 kmax]为 2,323 个，也就是一笔标准交易能容纳的 taproot 输出的最大数量。这样一来，即使在最坏的情况下，扫描也只需几十秒。这项限制在理论上与早期版本不兼容，但预计不会影响任何现有钱包。BIP 现在还[提醒][news400 filter]，即便发现了决定忽略的输出（如粉尘），钱包实现也要继续扫描，否则可能漏掉同一笔交易中靠后的输出。

三份新 BIP 涉及钱包备份和花费。Craig Raw 的 [BIP392][news396 descriptor] 定义了 `sp()` [描述符][topic descriptors]，他的 [BIP393][news400 annotations] 则让任何描述符都能携带恢复提示，例如应从哪个区块高度开始扫描。nymius 的 [BIP376][news401 psbt] 增加了花费静默支付输出所需的 [PSBT][topic psbt] 字段，与 [BIP375][] 中用于创建这类输出的字段相配合。

7 月，Bitcoin Core 的 `libbitcoinkernel` 库[开始提供][news414 kernel]外部程序扫描静默支付所需的输入数据，省去了这些程序自行解析原始交易的麻烦。当月晚些时候，libsecp256k1 [合并][news415 libsecp]了一个用于发送静默支付和供全节点扫描静默支付的模块，随 0.8.0 版[发布][news417 libsecp]。随后，Bitcoin Core 开始[利用][news425 core]该模块实现 BIP352，并很快[修复][news426 core]了一个可能导致漏收款项的漏洞。用户尚不能用 Bitcoin Core 收发静默支付，截至 12 月中旬，[发送][core sp send]和[接收][core sp receive]功能的 PR 仍未合并。

这一年里，支持静默支付的钱包越来越多。

- *<!--sending-->发送：* [Nunchuk][news393 nunchuk]、一个 [Electrum 插件][news419 electrum]和 [Breez SDK][news432 breez] 新增了向静默支付地址付款的功能。

- *<!--receiving-->接收：* Sparrow 在年初[加入][news397 sparrow] BIP375 支持后，又[增加][news410 sparrow]了能够接收静默支付的钱包，也支持与外界物理隔离的硬件签名设备。[Ibis Wallet][news428 ibis sp] 也增加了收款功能，Bull Bitcoin Mobile 则[新增][news432 bull sp]了实验性的收发功能。

- *<!--scanning-->扫描：* 我们在 1 月[介绍过][news389 frigate]的 Frigate 服务器可代钱包扫描，后来又[增加][news401 frigate]了对更多型号 GPU 的支持。Sparrow 的收款钱包依赖该服务器。钱包必须将扫描密钥交给服务器，因此服务器运营者可以看到收到的款项，但无法花费。另一个扫描器 [spscand][news432 spscand] 也让 Electrum 插件能够收款，并能使用用户自己的节点扫描。

研究人员还在继续探索更难处理的情形。Rob Segers [测算][news422 light]了轻客户端自行扫描时必须下载的数据量。按 BlindBit 服务器目前的设计，下载量是使用仅涵盖 taproot 输出的[致密区块过滤器][topic compact block filters]时的两倍多。好处是不会误报，也不必每次发现匹配项都下载整个区块。average_gary [提议][news421 coinbase]直接在 coinbase 交易中向矿工的静默支付地址付款。Oleksandr Kurbatov [介绍][news429 multiparty]了使用 [MuSig2][topic musig] 或 [FROST][topic threshold signature] 的签名者如何共同发送一笔静默支付。由于缺少安全性证明，BIP352 并不推荐这种做法。一篇包含证明的论文正在接受内部审阅。

</div>

## 四月

{:#payjoinadoption}

- **<!--payjoin-->****Payjoin：** Armin Sabouri [分析][news399 payjoin]了花费者和收款人的钱包实现之间的差异如何能让观察者区分一笔 [payjoin][topic payjoin] 交易的输入和输出的归属，甚至可能推算出支付金额。Payjoin 协议的异步版本 [BIP77][] 已[更新][news409 bip77]，规定了收款人应如何回复仅支持原版 [BIP78][] 的花费者。Payjoin Dev Kit [发布][news419 pdk]了首个稳定版，同时支持两种协议。Bull Bitcoin 则将 payjoin [设为][news432 bull]通过其移动钱包下达交易所订单时的默认支付方式。BTCPay Server 以可能重复付款以及钱包正转向 BIP77 为由，[移除][news435 btcpay]了对 BIP78 的支持。

{:#lnjamming}

- **<!--onion-message-and-channel-jamming-->****onion 消息阻塞和通道阻塞：** 4 月，Erick Cestari [介绍][news402 jamming]了攻击者如何阻塞节点免费中继的 [onion 消息][topic onion messages]。攻击者向网络灌入大量消息，直到对等节点达到速率上限，开始丢弃正常消息。Cestari 考察了四种缓解办法，从预付手续费到沿垃圾消息的传播路径向源头追溯并限速。闪电网络规范后来[新增][news416 bit]了一个公示特性比特，让节点可以通告自己只接收通道对手方发来的 onion 消息。针对[通道阻塞][topic channel jamming attacks]，LND [实现][news428 lnd]了去年做过[模拟][yir25 channeljamming]的声誉方案的实验版本，目前只记录日志。Antoine Riard 则[提出][news418 cmtc]了一种按支付滞留时长收取手续费的合约。

{:#clustermempool}

- **<!--cluster-mempool-->****族群交易池：** 4 月，Bitcoin Core 31.0 也正式[发布][news402 core31]，采用了[族群交易池][topic cluster mempool]设计，其实现已于[去年][yir25 clustermempool]完成。该版本取消了祖先和后代数量等限制，改为对每个由相互关联的交易组成的族群施加限制，默认上限为 64 笔交易和 101,000 虚拟字节。它还移除了 [CPFP 例外规则][topic cpfp carve out]，只接受能改善交易池费率图的替换交易，并将一父一子交易包中继对费率低于最低中继费率的父交易的支持[扩展][news386 1p1c]到了非 [TRUC][topic v3 transaction relay] 交易。每个族群都用 Pieter Wuille 的[生成森林线性化][news386 sfl]算法排序，并用[开销模型][news395 cost]限制占用的 CPU 时间。在 Bitcoin Core 32.1 中，Anthony Towns 用全局限制[取代][news418 ratelimit]了按对等节点分别施加的交易通告速率限制，积压的通告按族群交易池的规则排序。Abubakar Sadiq Ismail 则[新增][news420 estimator]了一个基于交易池的手续费估算器，它使用分块（chunk）费率，默认只能下调已有的估算值。

{:#kofnln}

- **<!--nested-musig2-for-ln-nodes-->****闪电网络节点的嵌套 MuSig2：** ZmnSCPxj [提议][news401 musigln]利用嵌套的 [MuSig2][topic musig] 构建 k-of-n 多重签名闪电网络节点。提案将修改 BOLTs 规范，让节点无需使用不适合 k-of-n 多重签名方案的 shachain 也能创建撤销密钥。ZmnSCPxj 指出，代价是该节点的通道对手方需要逐个存储撤销密钥，无法再使用紧凑的 shachain 表示法，因此存储通道历史所需的磁盘空间会增至原来的三倍。由于嵌套 MuSig2 是 n-of-n 协议，ZmnSCPxj 补充说，可以用 12 月由 [BIP445][news435 FROST] 规定的 FROST 来实现 k-of-n 门限，其签名协议与 MuSig2 类似。

{:#kernelapi}

- **<!--bitcoin-kernel-c-api-->****Bitcoin Kernel C API：** 自 [2025 年][yir2025 c api]引入 `bitcoinkernel` API 以来，该库又增添了多项功能。一个 PR [加入][news390 header api]了操作和验证区块头的方法，后续 PR 又[扩展][news401 header ser]了 API，支持区块头序列化。开发者[新增][news398 timelock api]了访问[时间锁][topic timelocks]字段的接口，以及对[区块][news400 cont free blocks]和[交易][news404 cont free trans]进行无上下文检查的接口。扩展后的 API 还支持[按区块高度获取祖先区块][news403 ancestor]，并提供每个交易输入的[见证栈和 `scriptSig`][news414 witness]。值得一提的是，[Floresta 0.9.0][news401 floresta] 用 Bitcoin Kernel 取代了 libbitcoinconsensus，脚本验证速度达到了原来的约 15 倍。

## 五月

{:#filters}

- **<!--compact-block-filters-->****致密区块过滤器：** Csaba Purszki [提议][news403 fuse]用查询耗时恒定的二进制 fuse 过滤器，取代 [BIP158][] 为[致密区块过滤器][topic compact block filters]规定的 Golomb-Rice 编码集合。用主网区块进行的初步基准测试表明，查询速度可达原来的 6 至 80 倍，代价是带宽用量略有增加。Optout 随后就区块范围过滤器[征求反馈][news420 range]。每个过滤器由一段连续区块中的脚本构建，客户端只需为匹配的区间获取各个区块的过滤器。初步模拟显示，对于涉及交易较少的脚本，以 256 个区块为一个区间可以将总下载量减少约 70% 至 80%。

{:#fingerprinting}

- **<!--node-fingerprinting-->****节点指纹识别：** Naiyoma 针对一种[攻击][yir25 fingerprinting][发布][news404 fingerprinting]了几个候选修复方案。攻击者通过比较 `addr` 消息中的时间戳，可以认出不同网络（如 IPv4 和 [Tor][topic anonymity networks]）上的同一个节点。Bitcoin Core 会停止分享时间戳距今超过 30 天的地址，所以把时间戳调新可能让已离线节点的地址继续流传，调旧又可能过早丢弃地址。Daniela Brozzoni [建议][fingerprinting reply]为与请求者处在同一网络的地址保留真实时间戳，随机调旧其余地址的时间戳。Naiyoma 赞同这一做法。Bitcoin Core 后来还[修复][news432 port]了另一处信息泄露问题，恶意 Tor 或 I2P 对等节点可能借此得知节点在明网上的监听端口。

{:#utxosetsharing}

- **<!--p2p-utxo-set-sharing-->****通过 P2P 网络共享 UTXO 集：** 5 月，Fabian Jahr [提出][news405 utxoshare]了一份 BIP 草案，让使用 [assumeUTXO][topic assumeutxo] 的新节点可以从对等节点下载 UTXO 集快照，无需借助外部来源。快照被切分成块，节点用已知的默克尔根核对各块的哈希，因此可以从多个对等节点获取各块，随到随验。草案现在使用 [BIP434](#featurenegotiation) 协商这些消息。另外，l-henri [发布][news434 stark]了一份简洁的 STARK 证明，意在证明从 Bitcoin Core 硬编码了哈希的快照出发，重放区块就能得到较新的快照，期间不检查脚本或签名。

{:#bip322}

- **<!--bip322-generic-signed-messages-->****BIP322 通用签名消息：** Oliver Gugger [提议][news406 bip322]修改 [BIP322][topic generic signmessage]。这份 2018 年的草案让钱包能为自己可以花费的任意脚本签署消息。已[合并][news405 bip322]的更新包含不向后兼容的变更，在每个签名前加上标明其变体的前缀，并在[资金证明][topic proof of reserves]中加入 UTXO 信息，以便离线验证见证。更新还规定了如何使用 PSBT 签名，其中一个字段可供签名设备显示消息。该 BIP 的状态已改为“完成”，[Ledger Bitcoin 应用][news435 ledger]和 [Passport Core][news435 passport] 随后也加入了支持。

{:#holepunching}

- **<!--tcp-hole-punching-->****TCP 打洞：** 0xB10C [建议][news406 holepunch]采用 TCP 打洞。两个位于家庭路由器后方的节点同时向对方发起连接，让两台路由器都放行对方的流量。此前的数据显示，Bitcoin Core 30.0 默认[启用][news365 natpmp]自动端口转发后，可从外部连接的家庭节点并未增加多少。如果有更多的诚实节点可供连接，攻击者就更难对节点发动[日蚀攻击][topic eclipse attacks]。0xB10C 随后又[探讨][news430 holepunch]了一种无需第三方协调器的设计。

<div markdown="1" class="callout" id="quantum">

## 2026 年度总结：量子计算
{:#summary-2026-quantum}

只有在没人能从公钥算出私钥的前提下，比特币的签名才是安全的。足够强大的量子计算机有可能做到这一点，届时，凡是公钥已知的钱币都可能被盗。今年，围绕[抗量子能力][topic quantum resistance]的研究[继续][yir25 quantum]探讨比特币可以使用哪些后量子签名方案、用哪些输出类型承载这些签名，以及如何处理尚未迁移的钱币。12 月，九位开发者担心，即使没有量子计算机，密码分析的进展也可能削弱比特币现有签名的安全性。因此，他们将后量子签名列为首要任务。他们表示，自己不知道有任何具体攻击。

- *<!--signature-schemes-->签名方案：* 许多工作都集中在基于哈希的签名上，其安全性仅依赖于 SHA256 这样的哈希函数。Mikhail Kudinov 和 Jonas Nick 于去年底发表的[评估报告][news386 hash]找到了缩小这类签名的办法，但没有找到从父公钥高效派生子公钥的办法，也没有找到实用的多重签名或门限签名方案。体积最小的几种基于哈希的签名都是有状态的。如果签名者丢失了状态（例如从备份恢复时），就可能重复使用一次性密钥，让观察者有机会伪造签名。Nick 的 [SHRINCS][news391 shrincs] 在正常情况下采用有状态签名，当状态可能丢失时则退回到体积较大的无状态签名。其 [BIP 草案][news421 shrincs]（后来编号为 BIP363）规定，有状态签名最小为 548 字节，备用的无状态签名为 5,777 字节，相比之下，schnorr 签名仅为 64 字节。SHRINCS 也有了一个[代码库][news419 libshrincs]，其中的一次性签名组件附有经过机器检查的证明。此外，还有了首份[安全性分析][news434 shrincs]。[SHRIMPS][news399 shrimps] 是一种相关设计，用于在多台设备上使用同一把密钥的情形。

  Conduition [报告][news391 slhdsa]说，基于哈希的 SLH-DSA 签名验证经过优化后，在负载测试中的性能与单线程 schnorr 签名验证大致相当。开发者们将基于哈希的方案与 [Falcon][news391 falcon] 等签名更小的基于格的方案做了[比较][news412 lattice]。Conduition [撰文][news399 isogeny]指出，基于同源映射的方案签名更小，还可能保留 BIP32 式的密钥派生。Pieter Wuille [介绍][news412 bop2]的 BoP-2 将 schnorr 与一种后量子方案结合起来，使得即便有人攻破其中一种，也无法篡改组合签名。比特币脚本（Script）将栈元素的大小限制在 520 字节以内，连最小的 SHRINCS 签名也超过了这一上限。Conduition [列出][news434 stack]了处理超限签名的几种办法。为了抵消签名体积增大的影响，remix7531 对将多次签名验证聚合为一份 STARK 证明的做法进行了[基准测试][news412 stark]，Conduition 则[概述][news425 snark]了如何将一个区块中的后量子签名压缩为一份 SNARK。Conduition 还[设计][news403 hd]了类似 BIP32 的钱包，在派生 secp256k1 密钥的同时派生备用的 SPHINCS 密钥。

- *<!--output-types-->输出类型：* 已[发布][news393 p2mr]的 [BIP360][] 规定了支付到默克尔根（P2MR）这种输出类型，类似于去掉密钥路径花费的 taproot。P2MR 输出只承诺脚本树的默克尔根，不承诺公钥，因此输出本身不会泄露公钥。要保护花费时公开的密钥，仍需要后量子签名方案。Ethan Heilman [提议][news395 agility]在 P2MR 脚本中加入一种开销较大的备用签名算法，以防主算法被攻破。Wuille [回应][news395 limits]说，比特币整体的安全性依赖于每一种大规模采用的签名方案，所以要迁移到新方案，最终就需要禁用旧方案。Antoine Poinsot [主张][news403 pqout]引入一种简单的后量子输出类型，让用户无需等到就是否禁用易受量子攻击的花费作出决定，就能开始迁移。

  Wuille [认为][news412 trigger]，如果一种输出类型保留了开销较低的椭圆曲线花费，除非用户确信这些花费将被禁用，否则很难说它有多强的抗量子能力。他提议通过 tripwire 将这一预期写入共识规则。具体做法是特意生成一把无人知晓对应私钥的公钥。一旦有人花费了这把公钥锁定的钱币，tripwire 就会禁用该输出类型的椭圆曲线花费。Wuille 写道，预计 tripwire 不会触发，但由于用户必须随时为禁用做好准备，日后通过软分叉禁用这些花费也就谈不上没收资金。另一种机制则允许掌握多数算力的矿工禁用这些花费。

  Wuille [比较][news417 pqout]了候选输出类型，倾向于部署其中两种。P2TRv2 类似于 taproot，带有上述触发机制，可以维持现有的交易开销，方便用户在足够强大的量子计算机问世前迁移。更长远的方案则基于 P2MR，采用[新的见证格式][news417 pqwit]，可以分别为椭圆曲线花费和后量子花费定价。Conduition [认为][news421 pqout]，将 P2TRv2 与[跨输入签名聚合](#cisa)结合，能让用户在迁移后节省手续费，从而鼓励用户迁移，但几位开发者[倾向于][news425 pqout]将两者分开。

- *<!--unmigrated-coins-->尚未迁移的钱币：* duncan0k 的一项普查[发现][news434 census]，公钥或脚本已在链上公开的输出占 UTXO 集总金额的 35.6%。Tadge Dryja [介绍][news434 framework]了在所有者未事先准备的情况下恢复钱币的两难处境。如果要求所有者证明自己掌握一项足以单独控制钱币的秘密（例如 BIP32 种子），那么并非从这类秘密派生的钱币就会被销毁，包括 BIP32 问世前的所有输出。如果接受的凭据仅仅是尚未公开的信息（例如哈希地址背后的公钥），那么任何从所有者手中得到过这项信息的人都可以盗走钱币。

  Jameson Lopp [分析][news408 game]了一旦攻击者突然获得大量比特币，市场参与者会面临怎样的激励。更新后的 [Hourglass][news395 hourglass] 提案试图限制这种影响，每个区块只允许一笔 P2PK 花费，且最多只能从所花费的输出中转走一个比特币。[BIP361][] 也已[发布][news402 bip361]，概述了两个阶段。第一阶段禁止向易受量子攻击的地址发送资金，第二阶段要求 ECDSA 和 schnorr 花费同时满足一套抗量子救援协议。Olaoluwa Osuntokun [实现][news403 recovery]了一种讨论已久的救援机制，即用 zk-STARK 证明某把密钥是从 BIP32 种子派生的。只算出私钥的攻击者无法提供这份证明。

  由于没有一种恢复办法能涵盖所有密钥生成方式，Shinobi [提议][news417 layered]允许哈希地址的用户从多种恢复办法中任选其一。Conduition 的 [DropKick][news421 dropkick] 要求用户在公开所有权证明前先承诺一把后量子密钥。按照 James Tagg 的 [QSAVE][news430 qsave] 方案，花费尚未迁移的钱币时如果未提供第二重验证要素，钱币就会转到恢复输出，避免被销毁。其他想法还包括 bitKingAE 的[衰减证明][news430 decay]，让已暴露且尚未转移的输出金额逐渐减少，以及 Cory Fields 的[思想实验][news434 landmines]，要求任何花费传统输出的人都提供一笔抵押金，事先做了准备的所有者可以领取这笔抵押金。

- *<!--other-protocols-->其他协议：* Osuntokun [概述][news408 bip324]了升级 [BIP324][] 加密传输以支持后量子密码学的几种方案，这项升级无需改变共识。他还逐层[分析][news408 ln]了闪电网络，得出的结论是闪电网络很可能不得不放弃每个节点只用一把密钥的做法。Ahmet Kurt [提出][news424 pqln]的 PQLN 方案升级了闪电网络的链下各层，链上部分则留待共识变更来解决。

12 月，九位开发者[表示][news434 statement]，让比特币支持后量子签名是他们的首要任务。声明将加快进度归因于近期的一些事件，其中包括一些新发现。AI 实验室称，这些发现揭示了一些广泛使用的密码学方案所依赖的数学基础存在弱点，政府机构也援引这些发现，敦促加快向后量子密码学迁移。签署者写道，他们不知道有任何具体攻击，也没有掌握非公开信息。他们计划在 2027 年 1 月底前起草关于签名方案、如何将其整合进比特币脚本以及至少一种新输出类型的提案。

声明发表四天后，签署者和另一位开发者发布了一份总体设计（见[密码学升级设计](#cryptoupgrade)）。促使他们提出这份设计的直接原因是上述报道削弱了人们对 secp256k1 的信心，与量子计算机无直接关系。最初公布的设计采用类似 P2MR 的输出类型，以 SHRINCS 作为长期签名方案，椭圆曲线花费则使用更大的 P-521 曲线，并设有 tripwire。tripwire 仅适用于新输出类型。作者们写道，对于是否冻结或销毁易受攻击的钱币，他们这个小组不持立场。在收到许多反对意见后，小组在 12 月 17 日发布的[修订版][waystone]中去掉了 tripwire。截至撰稿时，围绕这份设计和多种替代方案的讨论仍很热烈。

</div>

## 六月

{:#bip95}

- **<!--testnet5-->****Testnet5：** 6 月，Pol Espinasa 和 Fabian Jahr [提议][news409 testnet5]用 testnet5 取代 [testnet4][topic testnet]。testnet4 有一条例外规则，出块间隔过长时允许挖出最低难度的区块。这条规则不断遭到利用，导致频繁发生小规模区块重组。由此产生的 [BIP95][] 取消了该例外，将最低难度提高到原来的约一百万倍，并从区块 1 起执行 BIP54 提议的[共识清理][topic consensus cleanup]规则，方便矿工测试软件是否符合这些规则。Anthony Towns [搭建][news431 testnet5]了一个公共矿池来挖创世区块。该区块承诺了一个主网区块的哈希，以免有人提前挖矿。创世区块于 11 月[挖出][news432 testnet5]，[Rust Bitcoin][news433 rust] 和 [Sparrow][news435 sparrow] 随后也加入了支持。

<div markdown="1" class="callout" id="softforks">

## 2026 年度总结：软分叉提案
{:#summary-2026-soft-fork-proposals}

本节回顾今年的共识变更提案。后量子提案见[量子计算专题](#quantum)，跨输入签名聚合则有[专文介绍](#cisa)。

- *<!--consensus-cleanup-->共识清理：* [共识清理][topic consensus cleanup]提案（[BIP54][]）已在 Bitcoin Inquisition 中[实现][news392 inquisition]，[testnet5](#bip95) 也从区块 1 开始执行这一系列规则。Antoine Poinsot 在 [signet][topic signet] 上[演示][news403 slow]了它能防范的那类验证起来十分耗时的区块。Bitcoin Core 的区块模板现在[遵守][news422 template]该提案的两条时间戳规则，libbitcoin 则[实现][news434 bip54]了全套规则。

  围绕两条规则的讨论仍在[继续][news391 bip54]。一条规定 coinbase 交易的 `nLockTime` 必须设为区块高度减一，有人担心这会占用矿工潜在的 nonce 空间。另一条规定剥离见证后大小恰好为 64 字节的交易无效。Jeremy Rubin [介绍][news408 64byte]了这类交易可能的用途，并[提议][news412 merkle]改为采用另一条规则。如果区块默克尔树中某个内部节点的原像可以解析成这样一笔交易，该区块就无效。几位回复者更赞成 BIP54 较简单的规则，BIP54 也[更新][news414 rationale]了设计理由，介绍这一替代方案。Josh Doman [询问][news386 relax]是否应放宽 BIP54 的时间戳规则，以便通过软分叉解决区块时间戳在 2106 年溢出的问题。

- *<!--transaction-templates-->交易模板：* `OP_TEMPLATEHASH` 已作为 [BIP446][] 草案[发布][news397 bip448]，一同发布的还有 [BIP448][]，将它与 `OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）和 `OP_INTERNALKEY` 捆绑在一起。Antoine Poinsot [介绍][news395 tooling]了让 [miniscript][topic miniscript] 和 [PSBT][topic psbt] 支持这组操作码的初步工作，Bitcoin Inquisition 则在 signet 上[激活][news415 inquisition]了 `OP_TEMPLATEHASH`。Greg Sanders 把 [LN-Symmetry][topic eltoo] 的概念验证[迁移][news390 symmetry]到了这组操作码上。AaronZhang 在 signet 上[运行][news434 symmetry]了一条用于演示的 LN-Symmetry 通道，用较新的状态替换了故意发布的旧状态。Steven Roose [演示][news419 ark]了一种使用该操作码的 [Ark](#ark) 实现。

  Ademan [发布][news408 vault]了一个只用 `OP_CHECKTEMPLATEVERIFY`（[CTV][topic op_checktemplateverify]）构建的[保险柜][topic vaults]，Lillian Wang 则[比较][news425 vaults]了几种限制条款提案下构建保险柜的方式。John Law [介绍][news425 depots]了资金库（depot）方案，让许多用户的闪电网络通道共用一个输出，并把每笔小额索取权换成一次获得大额款项的机会。资金库需要同时使用 CTV 和 CSFS。

- *<!--other-opcode-proposals-->其他操作码提案：* 已发布 BIP 草案的操作码还有 [`OP_TXHASH`][news390 txhash]（BIP346）、[`OP_PAIRCOMMIT`][news395 paircommit]（BIP442）和 [`OP_TWEAKADD`][news407 tweakadd]（BIP449）。billymcbip [提议][news386 cc]用 `OP_CHECKCONSOLIDATION` 降低合并具有相同 `scriptPubKey` 的输出的开销。

- *<!--script-restoration-->脚本恢复：* 限制脚本验证开销的 varops 预算，以及重新启用 2010 年禁用的操作码的 [tapscript][topic tapscript] 版本，已分别[发布][news400 gsr]为 [BIP440][] 和 [BIP441][] 草案。11 月，Julian Moik 和 Rusty Russell [发帖][news434 gsr]概述了目前规定这一 tapscript 版本的五份文档，其中还加入了内省操作码 `OP_TX`、CSFS、`OP_TWEAKADD` 和可复用的宏。两人提议通过一次软分叉同时激活这五份文档中的变更。

- *<!--embedded-data-->嵌入数据：* [BIP110][] [发布][news392 bip110]时提议对某些在交易中携带数据的技术施加为期一年的限制。8 月，执行这项提案的节点分叉到另一条链上，这条链随后停止了出块。此后，该提案被[标记][news418 bip110]为“已关闭”。MrHash [起草][news417 segdata]了隔离数据（Segregated Data）方案，在区块中划出一块可修剪的区域，用来存放任意数据。

- *<!--other-proposals-->其他提案：* Asher Haim [敦促][news386 2106]开发者做好准备，在区块时间戳于 2106 年溢出前将其从 32 位迁移到 64 位。Josh Doman [提议][news417 expiry]，如果父交易确认得太晚，就让花费它的交易过期，这样可以避免早期交易过期提案中的[免费中继][topic free relay]问题。Ori Newman [认为][news430 bip300]，在 “[drivechain][topic sidechains]” 提案（BIP300）下，掌握 26% 算力的矿工可以无限期地审查一笔取款。

</div>

## 七月

{:#formalverification}

- **<!--formal-verification-->****形式化验证：** remix7531 用 Rocq [证明][news401 secp]，取自 libsecp256k1 的一段 C 代码能正确计算以曲线的阶为模的标量乘法。这份证明经过了机器检查。随后，remix7531 与 Jonas Nick 一同[发布][news419 libshrincs]了 libshrincs，这是[后量子][topic quantum resistance]提案 SHRINCS 所用一次性签名方案的 C 语言实现，附有经过机器检查的功能正确性证明和不可伪造性界限的证明。Keagan McClelland [发布][news414 btcverified]了用 Lean 形式化描述比特币协议部分内容的 btc-verified，并证明在其模型下，除非发生 SHA256 碰撞，否则通过 Bitcoin Core 默克尔根变异检查的两个不同交易列表不可能有相同的根。Pieter Wuille [发布][news425 bounds]了一份 Lean 证明，表明在经过的时间和总工作量给定的情况下，[共识清理][topic consensus cleanup]提案中的两条时间戳规则为链的长度设定了上限。Hyunhum Cho [介绍][news391 bithoven]了 Bithoven，一种能编译成比特币脚本的命令式语言，它有形式化定义的语义和安全性质的证明。

{:#cisa}

- **<!--cross-input-signature-aggregation-->****跨输入签名聚合：** 7 月，Fabian Jahr [发布][news415 dahlias]了一份关于 [DahLIAS][yir25 dahlias] 的 BIP 草案。这种交互式协议可以为多个密钥和多条消息生成一个 64 字节的签名。Jahr 随后[提出][news417 cisa]了 BIP460，提议通过软分叉引入[跨输入签名聚合][topic cisa]（CISA），缩小多输入交易的体积。使用新见证版本的输出通过密钥路径花费时，可以共用一个 DahLIAS 签名，也可以通过非交互式半聚合将签名数据量大致减半，还可以不参与聚合。脚本路径花费不参与聚合。11 月，BIP460 及其使用的两种聚合方案均作为 BIP 草案[发布][news430 cisa]。

{:#offers}

- **<!--bolt12-offers-->****BOLT12 要约：** 7 月，[付款人证明][topic proof of payment]正式[加入][news416 proofs] BOLT12 [要约][topic offers]规范，该规范于 2024 年[合并][yir24 offers]。支付原像可以证明一张发票已经支付，却不能证明是谁付的款。付款人证明还能证明是花费者请求了这张发票，并且可以有选择地省略一些发票字段。此前，BLIP42 [规定][news406 contacts]了如何在发票请求中携带联系人密钥和花费者自己的要约，让收款人可以认出已知联系人并向对方回款。LND [开始][news410 lnd]实现要约，到 12 月已[合并][news435 lnd]接收要约付款的功能，默认禁用，尚未合并通过要约付款的功能。

## 八月

{:#staletiprelay}

- **<!--stale-tip-relay-->****陈旧链顶端中继：** Ram 和 w0xlt [提议][news417 staletip]引入一条可选择启用的 `staletip` P2P 消息，通过 [BIP434](#featurenegotiation) 协商，用于通告近期的陈旧链顶端。陈旧区块率能[反映][yir25 stalerates]区块的传播情况，但很难测量，因为一旦竞争区块胜出，节点就会停止中继落败的区块。每条通告都携带陈旧分支的区块头，并指明发送方是否愿意提供区块数据。该提案已[发布][news423 staletip]为 [BIP332][] 草案。Antoine Poinsot [建议][news432 staletip]起初只中继区块头，因为中继区块数据可能改变挖矿激励。Poinsot 和这份 BIP 的共同作者 Anthony Towns 都预计影响很小。

{:#staticbinaries}

- **<!--static-bitcoin-core-binaries-->****Bitcoin Core 静态二进制文件：** 8 月，Michael Ford（fanquake）[宣布][news418 static bin]提供 Bitcoin Core 在 Linux 上的静态发布版二进制文件供测试。这些文件使用现有的 [Guix 基础设施][topic reproducible builds]构建，消除了最后几项运行时依赖。Bitcoin Core 目前的 Linux 发布版二进制文件会从用户的操作系统动态加载 C 库（glibc），因此只能在装有兼容版本的系统上运行。这样还会执行一些二进制文件之外的代码，超出了用户通过可复现构建能够验证的范围。Ford 发布了 `bitcoind` 和其他命令行工具的测试版二进制文件。这项工作始于 2022 年，需要对外部依赖做几处改动，涉及 GCC 编译器和 glibc 本身等。

{:#replayprotection}

- **<!--opt-in-replay-protection-->****选择性加入式重放保护：** [BIP110](#softforks) 尝试激活未果后，Moonsettler [提出][news420 replay]了一种可选择启用的重放保护机制，让交易只在链分裂后的一条分支上有效。交易在 [taproot annex][topic annex] 中承诺先前某个区块的哈希，只有包含该区块的链才会接受这笔交易。Sjors Provoost 随后为一个使用新见证版本的变体[开发了原型][news430 replay]。该变体的 annex 用高度指明区块，签名对区块哈希作出承诺，但无需包含哈希本身。Anthony Towns 回复说，采用 [BIP118][] 式的公钥编码就不必引入新见证版本，但 Provoost 认为这不适用于密钥路径花费。

{:#hwi}

- **<!--hwi-maintenance-mode-->****HWI 进入维护模式：** 同样在 8 月，Ava Chow [宣布][news420 hwi]，硬件钱包接口（[HWI][topic hwi]）除了完成从 [HWI 3.2.0][news392 hwi] 开始开发的 [MuSig2][topic musig] 支持外，将不再接受新功能或新增设备支持。HWI 让 Bitcoin Core 等软件能与硬件签名设备通信。支持 MuSig2 的版本很可能是最后一个版本，替代品准备就绪后，代码库就会归档。Chow 表示，HWI 使用 Python 编写，无法进行[可复现构建][topic reproducible builds]并随 Bitcoin Core 一同发布。她认为，正在开发的 Rust 实现 [BHWI][bhwi] 有望接替 HWI。

<div markdown="1" class="callout" id="ark">

## 2026 年度总结：Ark
{:#summary-2026-ark}

[Ark][topic ark] 协议让许多用户通过服务器协调的预签名交易树共享链上输出。每个用户的份额称为 “虚拟 UTXO（VTXO）”，既可以在服务器的配合下链下转移，也可以不经服务器配合直接在链上取回。

1 月，Second 的 Bark 实现[转向][news393 hark]了哈希锁 Ark（hArk）。在某一轮次中离线的用户可以委托一组共同签名者为自己的新 VTXO 签名，前提是相信他们不会全体串通。继另一个实现 Arkade 于去年[上线][news381 arkade]后，Second 于 6 月在主网上[开放][news410 bark]了一台公共 Bark 服务器。7 月，Lightning Labs 在测试网络上[发布][news415 wavelength]了支付工具包 Wavelength 的 alpha 版，它使用类似 Ark 的结算层。10 月，Lightning Labs 在主网上向所有人[开放][news432 wavelength]了该工具包。新钱包 [Arké][news410 arke] 和 [Noah][news410 noah] 都基于 Bark 构建，[Ibis Wallet][news428 ibis] 也借助 Bark 增加了对 Ark 的支持，Alby Hub 则[推出][news410 alby]了实验性 Ark 后端。由于各个实现构造 VTXO 的方式不同，Jgmcalpine [提出][news395 vpack]了通用格式和验证器 V-PACK，希望让硬件签名设备能够检查 VTXO 的单方面退出路径。

René Pickhardt [提出疑问][news387 channel factories]，Ark 的最佳用途会不会是充当闪电网络[通道工厂][topic channel factories]，在交易树中批量处理通道开启、关闭和[拼接][topic splicing]，以占用额外流动性为代价来降低链上开销。Greg Sanders 回复说，hArk 可以用来将通道状态从一棵树移到下一棵树。

Second [撰文][hark explained]指出，采用大多数[限制条款][topic covenants]提案后，Ark 就能在无需预签名交易的情况下强制执行其交易树结构。这样，在轮次期间离线的用户也就不需要共同签名者了。Steven Roose 在 signet 上[演示][news419 ark]了使用 `OP_TEMPLATEHASH` 的 Bark（见[软分叉提案专题](#softforks)）。Ademan [介绍][news421 bond]了一种保证金，只要能证明 Ark 服务器将同一个预分配的 VTXO 指派给了多条[即时通道][topic jit channels]，就可以罚没这笔保证金。这种设计需要 `OP_CHECKSIGFROMSTACK` 和 `OP_TEMPLATEHASH` 这样的模板操作码。在关于[矿池奖励支付](#miningpayouts)的讨论中，Roose [写道][news432 payouts]，有了限制条款，coinbase 交易输出就可以承诺一棵 Ark 交易树，向使用同一个 Ark 服务器的所有矿工付款。

</div>

## 九月

{:#privacyprotocols}

- **<!--babilonia-and-shielded-bitcoin-->****Babilonia 和 Shielded Bitcoin：** Adam Gibson [提出][news422 babilonia]了概率型 [coinjoin][topic coinjoin] 方案 Babilonia，两名用户通过类似 [payjoin][topic payjoin] 的交易进行公平对赌，交易在外观上尽量接近普通支付。Gibson 后来[报告][babilonia fingerprint]说，由于赢家拿到的金额是其投入金额的整数倍，外人能够识别出这些赌局。为此，他发布了一个将每场赌局拆成赔率不等的若干小赌局的版本。另外，Misha Komarov、Clara Shikhelman 和 Aleksei Moskvin [介绍][news426 shielded]了元协议 Shielded Bitcoin，目标是在无需改变共识或信任运营者的前提下隐藏转账金额和交易对手。用户在比特币交易中发布 Zcash 风格的加密票据和零知识证明，任何人都能运行索引器来验证它们。参考证明系统需要一次可信设置，基于 [PIPEs](#nosoftfork) 的转入和转出则留待配套论文介绍。

{:#utreexo}

- **<!--utreexo-and-swiftsync-->****Utreexo 和 SwiftSync：** 9 月，Davidson Souza [介绍][news423 utreexo]了 [Utreexo][topic utreexo] 节点如何在无需包含证明的情况下完成初始区块下载（IBD）。这些节点只存储承诺 UTXO 集的默克尔森林中各棵树的根。据 Souza 估计，即便使用缓存，包含证明仍会让下载量增加约 200 GB。[SwiftSync][topic swiftsync] 提示文件标明同步期间会被花费的输出，节点在同步结束时验证该文件。这样，每个此类输出在加入森林的同时就可以视作已删除。IBD 完成后仍需要包含证明。Utreexod 0.5 已于 4 月[引入][news401 utreexod]基于 SwiftSync 的 IBD，Floresta 0.10.0 随后也[加入][news435 floresta]了这项功能。

<div markdown="1" class="callout" id="releases">

## 2026 年度总结：流行基础设施项目的主要版本
{:#summary-2026-major-releases-of-popular-infrastructure-projects}

- [BTCPay Server 2.3.0][] 在用户界面和 API 中加入了订阅功能，并改进了支付请求。

- [Bitcoin Inquisition 29.2][] 实现了提议中的[共识清理][topic consensus cleanup]软分叉（BIP54），供用户在 [signet][topic signet] 上测试，并禁用了 [testnet4][topic testnet]。

- [Rust Bitcoin 0.33.0-beta][] 引入了 `bitcoin-consensus-encoding` crate，增加了用于编码 P2P 网络消息的 trait，并开始在解码时拒绝含有重复输入或输出总额超过 `MAX_MONEY` 的交易。

- [BDK wallet 3.0.0][] 新增了重启后仍有效的 UTXO 锁定功能、结构化钱包事件，以及 Caravan 钱包格式的导入和导出功能。

- [Bitcoin Core 31.0][] 实现了[族群交易池](#clustermempool)设计，新增用于[私密交易广播](#privatebroadcast)的 `-privatebroadcast` 选项，并内置了 `asmap` 数据，用户可以启用它来防范[日蚀攻击][topic eclipse attacks]。在内存至少为 4096 MiB 的系统上，`-dbcache` 的默认值提高到了 1024 MiB。

- [Core Lightning 26.04][] 默认启用了[拼接][topic splicing]，新增 `splicein` 和 `spliceout` 命令，在 `askrene` 中加入了并行寻路功能，并移除了对旧版 onion 格式的支持。

- [Eclair v0.14.0][] 按照 BOLTs 的[规定](#lnspecs)加入了拼接和简单 taproot 通道，新增实验性的零手续费承诺交易和对等节点评分功能，并移除了对没有[锚点输出][topic anchor outputs]的通道的支持。

- [Core Lightning 26.06][] 开始弃用 `pay`，改用 `xpay`，新增了几个 RPC，并为 [BOLT12][topic offers] 支付证明提供了实验性支持。

- [LND 0.21.0-beta][] 新增了基本的 [onion 消息][topic onion messages]转发功能、可用于生产环境的简单 taproot 通道（支持用 [RBF][topic rbf] 为合作关闭交易提高手续费），以及关闭通道时的区块重组保护，还加快了使用 Neutrino 后端的节点的初始同步速度。

- [BTCPay Server 2.4.0][] 新增了全局搜索、通行密钥身份验证、多重签名钱包设置向导，以及更细致的钱包权限控制。

- [Bitcoin Inquisition 29.4][] 在 signet 上激活了提议中的 `OP_TEMPLATEHASH` 操作码（[BIP446][]），该操作码将花费交易的哈希压入栈中。

- [Libsecp256k1 0.8.0][] 新增了[静默支付][topic silent payments]模块，允许应用程序自行提供针对硬件优化的 SHA256 压缩函数实现，并在部分构建中将签名验证速度最多提高了约 11%。

- [Bitcoin Core 32.1][] 发布之前，32.0 版已打上标签，却一直没有正式发布。32.1 版新增了基于交易池的[手续费估算][topic fee estimation]，将第 2 版 [PSBT][topic psbt] 设为默认版本，支持导出仅观察钱包，并加快了区块验证速度。

- [BTCPay Server 2.5.0][] 移除了对 [payjoin][topic payjoin] 的支持，开始要求用链上交易支付发票时，交易至少获得一次确认后才能结算发票，移除了云存储后端，并允许为 API 密钥设置到期日期和路径限制。

</div>

## 十月

{:#lngap}

- **<!--offchain-contracts-->****链下合约：** 10 月，Adam Gibson [提出][news427 lngap]了 LN-GAP，一种可在闪电网络通道内执行双方合约（例如一局国际象棋）的协议，发生争议时只需固定数量的链上交易就能解决。对于棋手签名的每一步棋，委员会负责证明这一步是否按时公布，这样就可以惩罚拖延的棋手，但如果多数委员与其中一方串通，就能窃取资金。Gibson 的 [Lichen][news428 lichen] 用链上 [BitVMX][topic acc] 争议解决机制取代了委员会。借助这一机制，二层网络的用户可以将单一发行人发行的代币兑回比特币，无需信任发行人，兑换上限是用户与发行人签订的合约中锁定的金额。Gibson 后来[报告][lichen update]说，他把争议解决机制换成了使用混淆电路的 BABE，所需交易从 20 多笔减到约 5 笔。

{:#walletbackups}

- **<!--wallet-backups-and-metadata-->****钱包备份和元数据：** 有几项提案涉及仅靠种子备份无法恢复的钱包数据。Pyth [提出][news399 metadata]了一种 JSON 格式，随后作为 [BIP139][] 草案[发布][news429 bip139]，用于将钱包的[描述符][topic descriptors]、交易、[标签][topic wallet labels]和 PSBT 导出到另一个钱包。同样由 Pyth 起草的 [BIP138][] [规定][news424 bip138]了如何加密描述符备份和 BIP139 导出的数据，只需描述符中的任意一个 xpub 就能解密，让共同签名者仅凭自己的种子就能恢复多重签名描述符。Liana [采用][news432 liana]了这一方案。[BIP128][] 现已[定义][news395 bip128]存储预签名时间锁恢复交易的格式。Jakub [提议][news425 labels]，共享同一描述符的钱包可以通过不受信任的存储服务同步 [BIP329][] 标签。

## 十一月

{:#antiexfil}

- **<!--anti-exfil-signing-->****防外泄签名：** 遭到入侵的硬件签名设备可以通过为签名选取的 nonce 泄露种子，而签名本身依然有效。11 月，Connor Avila [发布][news431 antiexfil]了两份 BIP 草案，提议将已有部分设备支持的[防外泄签名][topic exfiltration-resistant signing]标准化。第一份草案为 [schnorr][topic schnorr signatures] 和 ECDSA 规定了一种两轮协议，由主机软件为每个 nonce 提供一部分随机性，并检查设备是否确实使用了它。第二份草案新增了执行该协议所需的 [PSBT][topic psbt] 字段。9 月合并的 [BIP461][news424 bip461] 采用另一种思路，规定了确定性 ECDSA 签名。这样，给两个独立的签名者相同的密钥和消息，如果签名不同，就能发现有一方偏离了规范。

{:#compactblocks}

- **<!--compact-block-reconstruction-->****致密区块重建：** 0xB10C [继续][yir25 compactblockstats]测量[致密区块中继][topic compact block relay]的表现。他[报告][news431 compact]说，从 7 月中旬起，受监测的节点在不额外请求交易的情况下只能重建 1% 至 5% 的区块。调查人员追查后发现，缺失的交易来自一串串低费率的代币铸造交易。这些交易未经通告就被推送给节点，每笔都花费前一笔交易的[支付到锚点][topic ephemeral anchors]输出。另一些交易从链条中途花费了这类任何人都能花费的输出，在接受这些交易的节点上替换掉后续的整段交易链。0xB10C 怀疑，这两种行为叠加造成了交易池之间的大部分差异。10 月中旬，这些交易链停止出现，当天区块重建的表现就有了改善。今年早些时候，Localhost Research [重新启动][news397 fibre]了 FIBRE 区块中继网络。

{:#miningpayouts}

- **<!--mining-pool-payouts-->****矿池奖励支付：** 7d5x9 [分析][news432 payouts]了去中心化[矿池][topic pooled mining]如何直接通过 coinbase 交易向矿工付款。帖子指出，当矿池中的矿工人数多于 coinbase 交易的输出数量时，只要按工作量给矿工排序，不管采用什么规则，大矿工都可以将算力分散到多个身份上，挤掉算力最小的矿工。矿工会改动 coinbase 交易来获得额外的 nonce 空间，因此矿工无法预先签署从共享输出中单方面退出的交易。7d5x9 认为，如果不进行 [BIP448](#softforks) 这样的软分叉，就只能用一把密钥或一组达到门限的密钥来控制这个输出。此前，average_gary [提议][news421 spc]通过 coinbase 交易向[静默支付][topic silent payments]地址付款，概念验证钱包 Landfall 则[演示][news428 landfall]了如何通过闪电网络接收 OCEAN 矿池的付款。

{:#stratumv2}

- **<!--stratum-v2-and-mining-ipc-->****Stratum v2 和挖矿 IPC：** MARA Foundation [宣布][news432 sv2]，MARA 已使用 [Stratum v2][topic pooled mining] 挖出首个区块。Foundry 也表示，已开始在矿池中测试这一协议。今年早些时候，Bitcoin Core 的进程间通信（[IPC][yir25 stratumv2]）挖矿接口新增了[提交][news408 ipc]完整区块和[查找][news413 ipc]交易池中交易的方法，在矿工提出自己的区块模板时都很有用。Stratum v2 参考实现随后开始使用这一提交方法。Eric Price [分析][news423 vardiff]了这样一种情况。有些矿池软件只在收到份额时才调整矿工的份额难度，这可能导致矿工算力下降后，份额难度仍长时间维持在过高的水平。12 月，mutatrum [发布][news435 local]了 Stratum Local 的 BIP 草案，这项协议让矿工能在可信的局域网内通过上述接口直接连接自己的节点挖矿。

<div markdown="1" class="callout" id="optech">

## 2026 年度总结：Bitcoin Optech
{:#summary-2026-bitcoin-optech}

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

在 Optech 成立的第九年，我们发布了 50 期[周报][newsletters]和这期年度回顾特刊。今年 Optech 围绕比特币软件研发发表了超过 105,000 个英文单词的内容，大致相当于一本 300 页的书。

每期周报都有中文、法文和日文译本，还有一些周报被译成了其他语言。2026 年全年共有 170 多篇译文。

此外，今年每期周报都配有一期[播客][podcast]，音频总时长超过 70 小时，文字稿超过 550,000 个英文单词。许多比特币领域的杰出贡献者都做客过我们的节目，有些还不止一次。2026 年共有以下 83 位嘉宾参与节目。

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

## 十二月

{:#cryptoupgrade}

- **<!--cryptography-upgrade-design-->****密码学升级设计：** 12 月，九位开发者将后量子签名列为[首要任务](#quantum)。四天后，Antoine Poinsot [发布][news435 design]了这九位开发者和另一位开发者共同拟定的总体设计，提出一种让用户可以从 secp256k1 迁出的输出类型。与 [BIP360][] 的 P2MR 一样，它承诺一棵由脚本构成的默克尔树。在最初公布的设计中，一个版本的叶子要求提供基于哈希的 SHRINCS 签名，可以只用这个签名，也可以同时要求一个使用更大的椭圆曲线 P-521 的签名。另一版本的叶子接受不带 SHRINCS 的 P-521 签名，这样只要椭圆曲线仍然安全，就能继续使用较小的签名和 BIP32 式的公钥派生。由于后一种叶子将来可能被禁用，按约定，钱包应为每个输出提供一条 SHRINCS 花费路径，但共识规则并不强制要求。设计中还有一项 tripwire 机制，先特意生成一把无人知晓对应私钥的 P-521 公钥，一旦有人为这把公钥生成了有效签名，就会禁用后一种叶子。

  有人反对设计中完全不用 secp256k1，于是两个版本的叶子都增加了在 P-521 签名之外再要求一个 secp256k1 签名的选项，但没有任何路径单独依赖 secp256k1。许多回复都反对强制采用 tripwire。Pieter Wuille 认为，如果 tripwire 由用户自行选择启用，采用率就不足以避免长期依赖 P-521。Salvatore Ingala 则建议由钱包默认启用，因为选择启用不会给用户带来额外开销。在众多替代方案中，Jesse Posner 建议第一次软分叉只引入 P2MR 和 SHRINCS。12 月 17 日，小组[发布][waystone]了名为 Waystone 的修订版提案，去掉了 tripwire，也不再期望每个输出都有一条 SHRINCS 花费路径。截至撰稿时，讨论仍在继续，预计开发者们将在 2027 年 1 月底前拿出提案草案。

*感谢上文提到的所有比特币贡献者，也感谢许多未能一一提及、工作同样重要的贡献者。多亏了大家，比特币开发又度过了精彩的一年。Optech 周报将从 1 月 1 日起恢复每周五发布。*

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

## 还想了解更多？

想听我们进一步讨论本期周报的话题，欢迎在 UTC 时间 12 月 22 日 17:30 到 [X/Twitter Spaces][recap space] 参加 Bitcoin Optech Recap。我们也会录下这场讨论，稍后可在[播客][podcast]页面收听。

</div>
{% endif %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[yirs 2018]: /zh/newsletters/2018/12/28/
[yirs 2019]: /zh/newsletters/2019/12/28/
[yirs 2020]: /zh/newsletters/2020/12/23/
[yirs 2021]: /zh/newsletters/2021/12/22/
[yirs 2022]: /zh/newsletters/2022/12/21/
[yirs 2023]: /zh/newsletters/2023/12/20/
[yirs 2024]: /zh/newsletters/2024/12/20/
[yirs 2025]: /zh/newsletters/2025/12/19/
[yir25 bip3]: /zh/newsletters/2025/12/19/#bip3
[news388 bip3]: /zh/newsletters/2026/01/16/#bip-process-updated
[news433 bip editors]: /zh/newsletters/2026/11/27/#discussion-on-refreshing-bip-editors
[news418 dashjr removal]: /zh/newsletters/2026/08/14/#bips-2248
[news386 feature]: /zh/newsletters/2026/01/02/#peer-feature-negotiation
[news410 bip434]: /zh/newsletters/2026/06/19/#bitcoin-core-35221
[news426 aliases]: /zh/newsletters/2026/10/09/#dynamic-one-byte-message-type-ids-for-bip324
[news386 vault]: /zh/newsletters/2026/01/02/#building-a-vault-using-blinded-co-signers
[news393 sigbash]: /zh/newsletters/2026/02/20/#sigbash-v2-announced-sigbash-v2
[yir25 ccdelegation]: /zh/newsletters/2025/12/19/#ccdelegation
[news392 bip89]: /zh/newsletters/2026/02/13/#bips-2004
[news430 policies]: /zh/newsletters/2026/11/06/#bip-draft-for-standardized-co-signer-spending-policies
[news389 channel theory]: /zh/newsletters/2026/01/23/#a-mathematical-theory-of-payment-channel-networks
[news387 channel factories]: /zh/newsletters/2026/01/09/#using-ark-as-a-channel-factory
[news419 superscalar]: /zh/newsletters/2026/08/21/#superscalar-implementation-announced
[news388 private]: /zh/newsletters/2026/01/16/#bitcoin-core-29415
[news402 core31]: /zh/newsletters/2026/04/24/#bitcoin-core-31-0
[news413 private]: /zh/newsletters/2026/07/10/#bitcoin-core-31-1
[news425 private]: /zh/newsletters/2026/10/02/#bitcoin-core-36312
[news426 private]: /zh/newsletters/2026/10/09/#bitcoin-core-36277
[news434 rebroadcast]: /zh/newsletters/2026/12/04/#linking-addresses-to-nodes-through-wallet-rebroadcast
[yir25 opreturn]: /zh/newsletters/2025/12/19/#opreturn
[news393 opreturn]: /zh/newsletters/2026/02/20/#recent-op-return-output-statistics-op-return
[news391 dust disposal]: /zh/newsletters/2026/02/06/#discussion-of-dust-attack-mitigations
[news404 bip451]: /zh/newsletters/2026/05/08/#bips-2150
[news387 sp desc]: /zh/newsletters/2026/01/09/#draft-bip-for-silent-payment-descriptors
[news394 annot desc]: /zh/newsletters/2026/02/27/#draft-bip-for-output-script-descriptor-annotations-bip
[news419 rawtr]: /zh/newsletters/2026/08/21/#draft-bip-for-rawtr-output-script-descriptor
[news423 unspend]: /zh/newsletters/2026/09/18/#new-bip-draft-for-unspendable-internal-keys
[news428 hash preim]: /zh/newsletters/2026/10/23/#descriptor-syntax-for-hash-preimages
[news435 canon]: /zh/newsletters/2026/12/11/#draft-bip-for-canonical-descriptors
[news395 nversion]: /zh/newsletters/2026/03/06/#draft-bip-for-expanded-nversion-nonce-space-for-miners
[news409 bip323]: /zh/newsletters/2026/06/12/#bitcoin-core-34779
[news398 splicing]: /zh/newsletters/2026/03/27/#bolts-1160
[yir25 lnsplicing]: /zh/newsletters/2025/12/19/#lnsplicing
[news404 taproot]: /zh/newsletters/2026/05/08/#bolts-995
[news429 gossip]: /zh/newsletters/2026/10/30/#lnd-11164
[news404 0fc]: /zh/newsletters/2026/05/08/#bolts-1228
[news402 cln]: /zh/newsletters/2026/04/24/#core-lightning-26-04
[news409 lnd]: /zh/newsletters/2026/06/12/#lnd-0-21-0-beta
[news407 eclair]: /zh/newsletters/2026/05/29/#eclair-v0-14-0
[yir25 garbled]: /zh/newsletters/2025/12/19/#garbledlocks
[news390 argo]: /zh/newsletters/2026/01/30/#argo-a-garbled-circuits-scheme-with-more-efficient-off-chain-computation-argo
[news392 blisk]: /zh/newsletters/2026/02/13/#blisk-boolean-circuit-logic-integrated-into-the-single-key
[news393 pipes]: /zh/newsletters/2026/02/20/#bitcoin-pipes-v2-bitcoin-pipes-v2
[pipes cost]: https://delvingbitcoin.org/t/bitcoin-pipes-v2/2249
[news396 binohash]: /zh/newsletters/2026/03/13/#collision-resistant-hash-function-for-bitcoin-script
[news399 payjoin]: /zh/newsletters/2026/04/03/#wallet-fingerprinting-risks-for-payjoin-privacy
[news409 bip77]: /zh/newsletters/2026/06/12/#bips-2186
[news419 pdk]: /zh/newsletters/2026/08/21/#payjoin-dev-kit-rust-payjoin-1-0-0-released
[news432 bull]: /zh/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news435 btcpay]: /zh/newsletters/2026/12/11/#btcpay-server-7899
[news402 jamming]: /zh/newsletters/2026/04/24/#onion-message-jamming-in-the-lightning-network
[news416 bit]: /zh/newsletters/2026/07/31/#bolts-1343
[news428 lnd]: /zh/newsletters/2026/10/23/#lnd-10919
[yir25 channeljamming]: /zh/newsletters/2025/12/19/#channeljamming
[news418 cmtc]: /zh/newsletters/2026/08/14/#conditional-message-transfer-contract-to-solve-jamming
[yir25 clustermempool]: /zh/newsletters/2025/12/19/#clustermempool
[news386 1p1c]: /zh/newsletters/2026/01/02/#bitcoin-core-33892
[news386 sfl]: /zh/newsletters/2026/01/02/#bitcoin-core-32545
[news395 cost]: /zh/newsletters/2026/03/06/#bitcoin-core-34616
[news418 ratelimit]: /zh/newsletters/2026/08/14/#replacing-per-peer-transaction-rate-limiting-with-global-rate-limits
[news420 estimator]: /zh/newsletters/2026/08/28/#bitcoin-core-34075
[news401 musigln]: /zh/newsletters/2026/04/17/#discussion-of-using-nested-musig2-in-the-lightning-network
[news435 FROST]: /zh/newsletters/2026/12/11/#bips-2070
[yir2025 c api]: /zh/newsletters/2025/12/19/#bitcoin-kernel-c-api-introduced
[news390 header api]: /zh/newsletters/2026/01/30/#bitcoin-core-33822
[news401 header ser]: /zh/newsletters/2026/04/17/#bitcoin-core-34401
[news398 timelock api]: /zh/newsletters/2026/03/27/#bitcoin-core-34846
[news400 cont free blocks]: /zh/newsletters/2026/04/10/#bitcoin-core-33908
[news404 cont free trans]: /zh/newsletters/2026/05/08/#bitcoin-core-33796
[news403 ancestor]: /zh/newsletters/2026/05/01/#bitcoin-core-34885
[news414 witness]: /zh/newsletters/2026/07/17/#bitcoin-core-35380
[news401 floresta]: /zh/newsletters/2026/04/17/#floresta-0-9-0-released
[news403 fuse]: /zh/newsletters/2026/05/01/#binary-fuse-filters-as-an-alternative-to-bip158s-gcs
[news420 range]: /zh/newsletters/2026/08/28/#request-for-comments-on-using-block-range-filters
[news404 fingerprinting]: /zh/newsletters/2026/05/08/#possible-solutions-to-node-fingerprinting
[yir25 fingerprinting]: /zh/newsletters/2025/12/19/#fingerprinting
[fingerprinting reply]: https://delvingbitcoin.org/t/fingerprinting-nodes-possible-solutions/2466/2
[news432 port]: /zh/newsletters/2026/11/20/#bitcoin-core-36757
[news405 utxoshare]: /zh/newsletters/2026/05/15/#bip-proposal-for-utxo-set-sharing-over-p2p-network
[news434 stark]: /zh/newsletters/2026/12/04/#stark-proof-of-the-utxo-set-at-block-972-500
[news406 bip322]: /zh/newsletters/2026/05/22/#significant-updates-to-bip322-generic-signed-message-format
[news405 bip322]: /zh/newsletters/2026/05/15/#bips-2141
[news435 ledger]: /zh/newsletters/2026/12/11/#ledger-bitcoin-app-2-6-0-adds-bip322-message-signing
[news435 passport]: /zh/newsletters/2026/12/11/#passport-core-firmware-2-4-0-adds-miniscript-support
[news406 holepunch]: /zh/newsletters/2026/05/22/#tcp-hole-punching-for-bitcoin-nodes-behind-nats
[news365 natpmp]: /zh/newsletters/2025/08/01/#bitcoin-core-33004
[news430 holepunch]: /zh/newsletters/2026/11/06/#continued-discussion-of-tcp-hole-punching-for-home-nodes
[yir25 quantum]: /zh/newsletters/2025/12/19/#quantum
[news386 hash]: /zh/newsletters/2026/01/02/#hash-based-signatures-for-bitcoins-post-quantum-future
[news391 shrincs]: /zh/newsletters/2026/02/06/#shrincs-324-byte-stateful-post-quantum-signatures-with-static-backups
[news421 shrincs]: /zh/newsletters/2026/09/04/#shrincs-draft-bip
[news434 shrincs]: /zh/newsletters/2026/12/04/#shrincs-security-analysis
[news399 shrimps]: /zh/newsletters/2026/04/03/#shrimps-2-5-kb-post-quantum-signatures-across-multiple-stateful-devices
[news391 slhdsa]: /zh/newsletters/2026/02/06/#slh-dsa-verification-can-compete-with-ecc
[news412 lattice]: /zh/newsletters/2026/07/03/#lattice-based-signatures
[news391 falcon]: /zh/newsletters/2026/02/06/#falcon-post-quantum-signature-scheme-proposal
[news399 isogeny]: /zh/newsletters/2026/04/03/#compact-isogeny-pqc-can-replace-hd-wallets-key-tweaking-silent-payments
[news412 bop2]: /zh/newsletters/2026/07/03/#bird-of-prey-2-bop-2-non-malleable-schnorr-and-pq-signatures
[news434 stack]: /zh/newsletters/2026/12/04/#post-quantum-signatures-on-the-stack
[news412 stark]: /zh/newsletters/2026/07/03/#benchmarking-slh-dsa-stark-aggregation
[news425 snark]: /zh/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
[news403 hd]: /zh/newsletters/2026/05/01/#postquantum-hd-wallets-with-fallback-sphincs-keys
[news393 p2mr]: /zh/newsletters/2026/02/20/#bips-1670
[news395 agility]: /zh/newsletters/2026/03/06/#algorithm-agility-for-bitcoin
[news395 limits]: /zh/newsletters/2026/03/06/#the-limitations-of-cryptographic-agility-in-bitcoin
[news403 pqout]: /zh/newsletters/2026/05/01/#discussion-of-a-postquantum-output-type
[news412 trigger]: /zh/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
[news417 pqout]: /zh/newsletters/2026/08/07/#pqc-output-type-discussion
[news417 pqwit]: /zh/newsletters/2026/08/07/#segwit-commitment-to-post-quantum-witness-data
[news421 pqout]: /zh/newsletters/2026/09/04/#continued-discussion-of-pqc-output-types
[news425 pqout]: /zh/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types
[news434 census]: /zh/newsletters/2026/12/04/#census-of-exposed-outputs
[news434 framework]: /zh/newsletters/2026/12/04/#post-quantum-recovery-framework
[news408 game]: /zh/newsletters/2026/06/05/#quantum-attack-game-theory
[news395 hourglass]: /zh/newsletters/2026/03/06/#hourglass-v2-update
[news402 bip361]: /zh/newsletters/2026/04/24/#bips-1895
[news403 recovery]: /zh/newsletters/2026/05/01/#postquantum-bip86-recovery-using-zkstark-proofs-of-bip32-seeds
[news417 layered]: /zh/newsletters/2026/08/07/#layered-quantum-recovery-of-hashed-addresses
[news421 dropkick]: /zh/newsletters/2026/09/04/#dropkick-commit-reveal-pqc-rescue
[news430 qsave]: /zh/newsletters/2026/11/06/#qsave-for-unmigrated-coins
[news430 decay]: /zh/newsletters/2026/11/06/#proof-of-decay-for-unmigrated-outputs
[news434 landmines]: /zh/newsletters/2026/12/04/#quantum-landmines-and-vulnerable-coin-auctions
[news408 bip324]: /zh/newsletters/2026/06/05/#a-postquantum-path-for-bip324
[news408 ln]: /zh/newsletters/2026/06/05/#postquantum-lightning-discussion
[news424 pqln]: /zh/newsletters/2026/09/25/#proposal-for-a-post-quantum-lightning-network
[news434 statement]: /zh/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
[waystone]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789
[news409 testnet5]: /zh/newsletters/2026/06/12/#draft-bip-for-testnet5
[news431 testnet5]: /zh/newsletters/2026/11/13/#testnet5-genesis-block-to-be-mined
[news432 testnet5]: /zh/newsletters/2026/11/20/#bips-2356
[news433 rust]: /zh/newsletters/2026/11/27/#rust-bitcoin-7160
[news435 sparrow]: /zh/newsletters/2026/12/11/#sparrow-2-5-7-adds-testnet5-support
[news392 inquisition]: /zh/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[news403 slow]: /zh/newsletters/2026/05/01/#bip54-demonstration-of-slow-blocks-on-signet
[news422 template]: /zh/newsletters/2026/09/11/#bitcoin-core-35949
[news434 bip54]: /zh/newsletters/2026/12/04/#continued-discussion-of-bip54
[news391 bip54]: /zh/newsletters/2026/02/06/#addressing-remaining-points-on-bip54
[news408 64byte]: /zh/newsletters/2026/06/05/#bip54-64-byte-transactions-and-potential-legitimate-uses
[news412 merkle]: /zh/newsletters/2026/07/03/#prohibit-merkle-internal-node-preimages-that-encode-minimal-64-byte-transactions
[news414 rationale]: /zh/newsletters/2026/07/17/#bips-2208
[news386 relax]: /zh/newsletters/2026/01/02/#relax-bip54-timestamp-restriction-for-2106-soft-fork-2106-bip54
[news397 bip448]: /zh/newsletters/2026/03/20/#bips-1974
[news395 tooling]: /zh/newsletters/2026/03/06/#extensions-to-standard-tooling-for-templatehash-csfs-ik-support
[news415 inquisition]: /zh/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[news390 symmetry]: /zh/newsletters/2026/01/30/#ln-symmetry-update-ln-symmetry
[news434 symmetry]: /zh/newsletters/2026/12/04/#ln-symmetry-channel-on-signet
[news419 ark]: /zh/newsletters/2026/08/21/#op-templatehash-ark-demonstration
[news408 vault]: /zh/newsletters/2026/06/05/#ctv-only-vault-proof-of-concept
[news425 vaults]: /zh/newsletters/2026/10/02/#comparing-covenant-proposals-for-vaults
[news425 depots]: /zh/newsletters/2026/10/02/#depots-for-probabilistic-lightning-channels
[news390 txhash]: /zh/newsletters/2026/01/30/#bips-1500
[news395 paircommit]: /zh/newsletters/2026/03/06/#bips-1699
[news407 tweakadd]: /zh/newsletters/2026/05/29/#bips-1944
[news386 cc]: /zh/newsletters/2026/01/02/#op-checkconsolidation-to-enable-cheaper-consolidations-op-checkconsolidation
[news400 gsr]: /zh/newsletters/2026/04/10/#bips-2118
[news434 gsr]: /zh/newsletters/2026/12/04/#tapleaf-0xc2-and-the-great-script-restoration
[news392 bip110]: /zh/newsletters/2026/02/13/#bips-2017
[news418 bip110]: /zh/newsletters/2026/08/14/#bips-2225
[news417 segdata]: /zh/newsletters/2026/08/07/#segregated-data-segdata-bip-draft
[news386 2106]: /zh/newsletters/2026/01/02/#year-2106-timestamp-overflow-uint64-migration-2106-uint64
[news417 expiry]: /zh/newsletters/2026/08/07/#input-triggered-transaction-expiry
[news430 bip300]: /zh/newsletters/2026/11/06/#bip300-bundle-censorship
[news401 secp]: /zh/newsletters/2026/04/17/#formal-verification-of-secp256k1-modular-scalar-multiplication
[news419 libshrincs]: /zh/newsletters/2026/08/21/#libshrincs-formally-verified-hash-based-signatures
[news414 btcverified]: /zh/newsletters/2026/07/17/#formal-verification-of-the-bitcoin-protocol
[news425 bounds]: /zh/newsletters/2026/10/02/#bounds-on-chain-length-with-bip54-time-warp-fixes
[news391 bithoven]: /zh/newsletters/2026/02/06/#bithoven-a-formally-verified-imperative-language-for-bitcoin-script
[news415 dahlias]: /zh/newsletters/2026/07/24/#draft-bip-for-full-aggregation-of-bip340-signatures
[yir25 dahlias]: /zh/newsletters/2025/12/19/#dahlias
[news417 cisa]: /zh/newsletters/2026/08/07/#cisa-for-taproot-keypath-spends-bip460
[news430 cisa]: /zh/newsletters/2026/11/06/#bips-2205
[news416 proofs]: /zh/newsletters/2026/07/31/#bolts-1346
[yir24 offers]: /zh/newsletters/2024/12/20/#offers
[news406 contacts]: /zh/newsletters/2026/05/22/#blips-42
[news410 lnd]: /zh/newsletters/2026/06/19/#lnd-10789
[news435 lnd]: /zh/newsletters/2026/12/11/#lnd-11713
[news417 staletip]: /zh/newsletters/2026/08/07/#draft-bip-for-stale-tip-relay
[yir25 stalerates]: /zh/newsletters/2025/12/19/#stalerates
[news423 staletip]: /zh/newsletters/2026/09/18/#bips-2241
[news432 staletip]: /zh/newsletters/2026/11/20/#continued-discussion-of-stale-tip-relay
[news418 static bin]: /zh/newsletters/2026/08/14/#static-bitcoin-core-binaries-available-for-testing
[news420 replay]: /zh/newsletters/2026/08/28/#discussion-on-universal-opt-in-replay-protection
[news430 replay]: /zh/newsletters/2026/11/06/#opt-in-replay-protection-prototype
[news420 hwi]: /zh/newsletters/2026/08/28/#hwi-repository-to-enter-maintenance-mode
[bhwi]: https://github.com/wizardsardine/bhwi
[news392 hwi]: /zh/newsletters/2026/02/13/#hwi-3-2-0
[news393 hark]: /zh/newsletters/2026/02/20/#second-releases-hark-based-ark-software-second-hark-ark
[news410 bark]: /zh/newsletters/2026/06/19/#bark-live-on-bitcoin-mainnet
[news381 arkade]: /zh/newsletters/2025/11/21/#arkade-launches
[news415 wavelength]: /zh/newsletters/2026/07/24/#wavelength-alpha-released
[news432 wavelength]: /zh/newsletters/2026/11/20/#wavelength-released-on-mainnet
[news410 arke]: /zh/newsletters/2026/06/19/#arke-ark-wallet-announced
[news410 noah]: /zh/newsletters/2026/06/19/#noah-ark-wallet-announced
[news428 ibis]: /zh/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news410 alby]: /zh/newsletters/2026/06/19/#alby-hub-v1-23-0-released
[news395 vpack]: /zh/newsletters/2026/03/06/#a-standard-for-stateless-vtxo-verification
[hark explained]: https://second.tech/blog/hark-explained/
[news421 bond]: /zh/newsletters/2026/09/04/#bip448-and-csfs-ctv-demos-and-applications
[news432 payouts]: /zh/newsletters/2026/11/20/#framework-for-decentralized-mining-pool-payouts
[news422 babilonia]: /zh/newsletters/2026/09/11/#a-protocol-for-probabilistic-coinjoin-and-covert-betting
[babilonia fingerprint]: https://delvingbitcoin.org/t/babilonia-probabilistic-coinjoin-and-covert-betting/2704/6
[news426 shielded]: /zh/newsletters/2026/10/09/#proposal-for-onchain-private-bitcoin-transfers-with-no-consensus-changes
[news423 utreexo]: /zh/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[news401 utreexod]: /zh/newsletters/2026/04/17/#utreexod-0-5-released
[news435 floresta]: /zh/newsletters/2026/12/11/#floresta-0-10-0-adds-swiftsync
[BTCPay Server 2.3.0]: /zh/newsletters/2026/01/02/#btcpay-server-2-3-0
[Bitcoin Inquisition 29.2]: /zh/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[Rust Bitcoin 0.33.0-beta]: /zh/newsletters/2026/02/27/#rust-bitcoin-0-33-0-beta
[BDK wallet 3.0.0]: /zh/newsletters/2026/03/13/#bdk-wallet-3-0-0-rc-1
[Bitcoin Core 31.0]: /zh/newsletters/2026/04/24/#bitcoin-core-31-0
[Core Lightning 26.04]: /zh/newsletters/2026/04/24/#core-lightning-26-04
[Eclair v0.14.0]: /zh/newsletters/2026/05/29/#eclair-v0-14-0
[Core Lightning 26.06]: /zh/newsletters/2026/06/05/#core-lightning-26-06
[LND 0.21.0-beta]: /zh/newsletters/2026/06/12/#lnd-0-21-0-beta
[BTCPay Server 2.4.0]: /zh/newsletters/2026/06/26/#btcpay-server-2-4-0
[Bitcoin Inquisition 29.4]: /zh/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[Libsecp256k1 0.8.0]: /zh/newsletters/2026/08/07/#libsecp256k1-0-8-0
[Bitcoin Core 32.1]: /zh/newsletters/2026/10/30/#bitcoin-core-32-1
[BTCPay Server 2.5.0]: /zh/newsletters/2026/12/11/#btcpay-server-2-5-0
[news427 lngap]: /zh/newsletters/2026/10/16/#offchain-contracts-in-lightning-channels
[news428 lichen]: /zh/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2
[lichen update]: https://gnusha.org/pi/bitcoindev/eed59d04-8620-4b04-b97e-48d2432e74fbn@googlegroups.com/
[news399 metadata]: /zh/newsletters/2026/04/03/#draft-bip-for-a-wallet-backup-metadata-format
[news429 bip139]: /zh/newsletters/2026/10/30/#bips-2130
[news424 bip138]: /zh/newsletters/2026/09/25/#bips-1951
[news432 liana]: /zh/newsletters/2026/11/20/#liana-v16-0-released
[news395 bip128]: /zh/newsletters/2026/03/06/#bips-2068
[news425 labels]: /zh/newsletters/2026/10/02/#proposal-for-wallet-label-synchronization
[news431 antiexfil]: /zh/newsletters/2026/11/13/#draft-bips-for-anti-exfil-signing
[news424 bip461]: /zh/newsletters/2026/09/25/#bips-2224
[yir25 compactblockstats]: /zh/newsletters/2025/12/19/#compactblockstats
[news431 compact]: /zh/newsletters/2026/11/13/#continued-discussion-of-compact-block-reconstruction-stats
[news397 fibre]: /zh/newsletters/2026/03/20/#fibre-network-relaunched
[news421 spc]: /zh/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news428 landfall]: /zh/newsletters/2026/10/23/#landfall-wallet-for-lightning-mining-payouts
[news432 sv2]: /zh/newsletters/2026/11/20/#stratum-v2-releases-and-pool-adoption
[yir25 stratumv2]: /zh/newsletters/2025/12/19/#stratumv2
[news408 ipc]: /zh/newsletters/2026/06/05/#bitcoin-core-34644
[news413 ipc]: /zh/newsletters/2026/07/10/#bitcoin-core-34020
[news423 vardiff]: /zh/newsletters/2026/09/18/#vardiff-controllers-that-strand-slowing-miners
[news435 local]: /zh/newsletters/2026/12/11/#draft-bip-for-a-local-mining-protocol
[news435 design]: /zh/newsletters/2026/12/11/#design-for-a-bitcoin-cryptography-upgrade
[newsletters]: /zh/newsletters/
[news429 policy]: /zh/newsletters/2026/10/30/#bitcoin-core-security-policy-update
[news420 cln embargo]: /zh/newsletters/2026/08/28/#prepare-for-an-upcoming-core-lightning-security-release
[news424 cln]: /zh/newsletters/2026/09/25/#core-lightning-26-06-8
[news430 btcpay]: /zh/newsletters/2026/11/06/#btcpay-server-2-4-7
[news435 btcpay release]: /zh/newsletters/2026/12/11/#btcpay-server-2-5-0
[news430 loupe]: /zh/newsletters/2026/11/06/#ldk-5089
[news433 orphan]: /zh/newsletters/2026/11/27/#disclosure-of-a-medium-severity-vulnerability-in-bitcoin-core
[news415 coinswap]: /zh/newsletters/2026/07/24/#coinswap-v0-2-2-released
[news435 eclair]: /zh/newsletters/2026/12/11/#eclair-v0-14-9
[news387 migration]: /zh/newsletters/2026/01/09/#bitcoin-core-wallet-migration-bug
[news388 core]: /zh/newsletters/2026/01/16/#bitcoin-core-30-2
[news405 uaf]: /zh/newsletters/2026/05/15/#bitcoin-core-script-interpreter-remote-crash-disclosure
[news407 cln]: /zh/newsletters/2026/05/29/#core-lightning-assertion-dos-disclosure
[news411 lnd]: /zh/newsletters/2026/06/26/#lnd-zero-timestamp-gossip-dos-disclosure
[news416 coldcard]: /zh/newsletters/2026/07/31/#wallets-generated-by-coldcard-at-risk-of-theft
[news416 cln]: /zh/newsletters/2026/07/31/#disclosure-of-two-dos-vulnerabilities-in-core-lightning
[news418 btcpay]: /zh/newsletters/2026/08/14/#btcpay-server-2-4-2
[news419 lnd]: /zh/newsletters/2026/08/21/#reorg-vulnerability-in-lnd-channel-closes
[news421 cln]: /zh/newsletters/2026/09/04/#responsible-disclosure-of-a-denial-of-service-vulnerability-in-cln
[news425 eclair]: /zh/newsletters/2026/10/02/#disclosure-of-two-dos-vulnerabilities-in-eclair
[news426 ldk]: /zh/newsletters/2026/10/09/#ldk-5057
[news427 eclair]: /zh/newsletters/2026/10/16/#disclosure-of-two-dos-vulnerabilities-fixed-in-eclair-v0-14-1
[news428 trampoline]: /zh/newsletters/2026/10/23/#eclair-3409
[news428 splice]: /zh/newsletters/2026/10/23/#eclair-3411
[news429 cln]: /zh/newsletters/2026/10/30/#cln-self-referential-channel-announcement-dos-disclosure
[news429 core]: /zh/newsletters/2026/10/30/#bitcoin-core-36665
[news430 lnd]: /zh/newsletters/2026/11/06/#lnd-v0-21-6-beta
[news431 core]: /zh/newsletters/2026/11/13/#disclosure-of-three-vulnerabilities-in-bitcoin-core
[news432 eclair]: /zh/newsletters/2026/11/20/#disclosure-of-a-dos-vulnerability-in-eclair
[news433 cln]: /zh/newsletters/2026/11/27/#disclosure-of-a-dos-vulnerability-in-cln
[news434 eclair]: /zh/newsletters/2026/12/04/#eclair-3438
[news435 ldk]: /zh/newsletters/2026/12/11/#ldk-5803
[news435 ldk release]: /zh/newsletters/2026/12/11/#ldk-v0-2-9
[galaxy coldcard]: https://www.galaxy.com/insights/research/coldcard-exploit-abates-as-total-losses-climb-to-at-least-1700-btc
[news428 bolt11]: /zh/newsletters/2026/10/23/#bolts-1357
[lnd 10523]: https://github.com/lightningnetwork/lnd/pull/10523
[yir eclair 0.14.2]: /zh/newsletters/2026/08/28/#eclair-0-14-2
[yir eclair 0.14.3]: /zh/newsletters/2026/09/18/#eclair-0-14-3
[yir eclair 0.14.4]: /zh/newsletters/2026/10/23/#eclair-0-14-4
[yir eclair 0.14.6]: /zh/newsletters/2026/10/30/#eclair-0-14-6
[yir eclair 0.14.7]: /zh/newsletters/2026/12/04/#eclair-0-14-7
[yir btcpay 2.4.3]: /zh/newsletters/2026/08/28/#btcpay-server-2-4-3
[yir btcpay 2.4.4]: /zh/newsletters/2026/09/11/#btcpay-server-2-4-4
[yir btcpay 2.4.5]: /zh/newsletters/2026/10/09/#btcpay-server-2-4-5
[yir btcpay 2.4.6]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.6
[yir cln 26.06.7]: /zh/newsletters/2026/09/04/#core-lightning-26-06-7
[yir cln 26.06.9]: /zh/newsletters/2026/10/09/#core-lightning-26-06-9
[yir cln 26.06.10]: /zh/newsletters/2026/11/06/#core-lightning-26-06-10
[yir cln 26.06.11]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.11
[yir ldk 0.2.5]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.5
[yir ldk 0.2.6]: /zh/newsletters/2026/09/11/#ldk-v0-2-6
[yir ldk 0.2.7]: /zh/newsletters/2026/10/09/#ldk-v0-2-7
[yir ldk 0.2.8]: /zh/newsletters/2026/11/13/#ldk-v0-2-8
[news389 frigate]: /zh/newsletters/2026/01/23/#electrum-server-for-testing-silent-payments-electrum
[news392 kmax]: /zh/newsletters/2026/02/13/#proposal-to-limit-the-number-of-per-group-silent-payment-recipients
[news393 nunchuk]: /zh/newsletters/2026/02/20/#nunchuk-adds-silent-payment-support-nunchuk
[news395 kmax]: /zh/newsletters/2026/03/06/#bips-2106
[news396 descriptor]: /zh/newsletters/2026/03/13/#bips-2047
[news397 sparrow]: /zh/newsletters/2026/03/20/#sparrow-2-4-0-and-2-4-2-released
[news400 annotations]: /zh/newsletters/2026/04/10/#bips-2099
[news400 filter]: /zh/newsletters/2026/04/10/#bips-2134
[news401 frigate]: /zh/newsletters/2026/04/17/#frigate-1-4-0-released
[news401 psbt]: /zh/newsletters/2026/04/17/#bips-2089
[news410 sparrow]: /zh/newsletters/2026/06/19/#sparrow-wallet-2-5-0-adds-silent-payments-receiving
[news414 kernel]: /zh/newsletters/2026/07/17/#bitcoin-core-35380
[news415 libsecp]: /zh/newsletters/2026/07/24/#libsecp256k1-1765
[news417 libsecp]: /zh/newsletters/2026/08/07/#libsecp256k1-0-8-0
[news419 electrum]: /zh/newsletters/2026/08/21/#silent-payments-sender-plugin-for-electrum
[news421 coinbase]: /zh/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news422 light]: /zh/newsletters/2026/09/11/#update-on-silent-payments-light-clients
[news425 core]: /zh/newsletters/2026/10/02/#bitcoin-core-35301
[news426 core]: /zh/newsletters/2026/10/09/#bitcoin-core-36338
[news428 ibis sp]: /zh/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news429 multiparty]: /zh/newsletters/2026/10/30/#silent-payments-for-multiparty-wallets
[news432 breez]: /zh/newsletters/2026/11/20/#breez-sdk-adds-silent-payment-sending
[news432 bull sp]: /zh/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news432 spscand]: /zh/newsletters/2026/11/20/#silent-payments-scanner-for-electrum-plugin
[core sp send]: https://github.com/bitcoin/bitcoin/pull/35302
[core sp receive]: https://github.com/bitcoin/bitcoin/pull/32966
[news391 hornet]: /zh/newsletters/2026/02/06/#a-constant-time-parallelized-utxo-database
[news402 hornet]: /zh/newsletters/2026/04/24/#hornet-nodes-declarative-executable-specification-of-bitcoin-consensus-rules
[hornet gh]: https://github.com/tobysharp/hornet
[recap space]: https://x.com/i/spaces/1brXeKNLoyoaWR
