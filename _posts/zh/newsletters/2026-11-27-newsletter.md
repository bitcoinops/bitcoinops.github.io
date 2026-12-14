---
title: 'Bitcoin Optech 周报 #433'
permalink: /zh/newsletters/2026/11/27/
name: 2026-11-27-newsletter-zh
slug: 2026-11-27-newsletter-zh
type: newsletter
layout: newsletter
lang: zh
---
本周周报介绍了一个影响旧版 Bitcoin Core 的漏洞，总结了 Core Lightning 一个拒绝服务漏洞的披露，并转述了关于调整 BIP 编辑团队的讨论。此外还包括我们的常规栏目：Bitcoin Stack Exchange 精选问答、新版本和候选版本的公告，以及流行比特币基础设施软件的重大变更。

## 新闻

- **<!--disclosure-of-a-medium-severity-vulnerability-in-bitcoin-core-->****Bitcoin Core 一个中危漏洞的披露：** Greg Sanders 在 Bitcoin-Dev 邮件列表上[发帖][sanders adv ml]，公布了一份 Bitcoin Core [安全公告][core orphan inv stall]。这个漏洞让对等节点可以暂时阻止一个节点处理区块和交易，影响所有 29.x 版本、早于 [30.5][core 30.5] 的 30.x 版本，以及早于 [31.3][core 31.3] 的 31.x 版本。32.1 版本已包含修复。29.x 系列已经结束生命周期，不会获得修复，因此用户应升级到仍在维护的版本。

  Bitcoin Core 会存储尚未见到其父交易的交易，称为孤儿交易。从 29.0 起，每当对等节点通告一笔已存储的孤儿交易的 wtxid，节点都会对照交易池和记录近期所见交易的过滤器，检查该孤儿交易的每一笔父交易。一条 `inv` 消息最多可以包含 50,000 条通告，而重复通告不会被跳过。攻击者可以发送一笔缺失数千笔父交易的孤儿交易，然后发送将其 wtxid 重复 50,000 次的 `inv` 消息。据公告称，每条这样的消息都会让节点停滞十几秒以上，期间节点不处理其他对等节点发来的任何消息，包括区块。现在，[Bitcoin Core #35878][] 确保对于每条 `inv` 消息，每笔被通告的交易只处理一次。

  Project Loupe 于 7 月发现了这个漏洞，Sanders 按[负责任披露][topic responsible disclosures]流程报告了它，stutxo 则于 8 月独立报告了同一问题。由于该漏洞被归类为容易发现（见[周报 #429][news429 policy]），安全公告与 30.5 和 31.3 版本同时发布。

- **<!--disclosure-of-a-dos-vulnerability-in-cln-->****CLN 一个 DoS 漏洞的披露：** Nishant Bansal 在 Delving Bitcoin 上[发帖][cln vuln del]，按[负责任披露][topic responsible disclosures]流程公布了 Core Lightning（CLN）的一个拒绝服务（DoS）漏洞。这个漏洞影响 [0.12.0][cln 0.12.0]（2022 年 8 月）至 [26.06.7][cln 26.06.7]（2026 年 8 月）版本，让攻击者可以反复使受害者节点崩溃。攻击者无法利用这个 bug 直接取得资金，但持续让节点崩溃可能危及其通道资金。建议用户立即升级至最新版本。这个漏洞已在 CLN 26.06.8 中修复（见[周报 #424][news424 cln rel]）。

  这个漏洞与多个 v1 通道共用同一个 `channel_id` 有关。恶意对等节点可以提供另一个通道的注资输出点来开启通道。根据 [BOLT2][]，`channel_id` 由该输出点派生，因此两个通道会具有相同的 ID。CLN 为每个通道运行一个 `channeld` 子守护进程，`connectd` 则根据消息的 `channel_id` 将其路由至正确的子守护进程。由于 CLN 假定 `channel_id` 唯一，ID 冲突会导致节点崩溃。

  恶意对等节点有两种方式可以让节点崩溃：一种发生在重连时，借助面向闪电网络实现的快照模糊测试框架 [smite][gh smite] 发现；另一种发生在通道关闭时，由开发者 Eugene Siegel 发现：

  - 对等节点重连时，主守护进程 `lightningd` 会启动 `channeld` 子守护进程，并将其交给 `connectd`。第一次查询 `channel_id` 时一切正常，但第二次请求会使检查连接尚未处于活动状态的 `assert` 断言失败，导致 `connectd` 终止，进而导致节点崩溃。由于重启后两个通道仍保存在数据库中，再次尝试重连就会让节点再次崩溃。

  - CLN 在内存中用一个以 `channel_id` 为键的哈希表保存此前已关闭的通道。
    如果攻击者关闭的通道与某个已关闭通道具有相同的 `channel_id`，就会使检查映射中是否存在重复条目的断言失败。与第一种情况不同，此后无需攻击者进一步操作，节点每次重启都会崩溃，直到升级。这个特定攻击途径只影响 [25.05][cln 25.05] 及更高版本。

- **<!--discussion-on-refreshing-bip-editors-->****关于调整 BIP 编辑团队的讨论：** Mark “Murch” Erhardt 在 Bitcoin-Dev 邮件列表上[发帖][erhardt bip editors]，重新提出了他在 4 月提出的调整 BIP 编辑团队的建议（此前对编辑团队的介绍见周报 [#299][news299 bip editors] 和 [#418][news418 bip editors]），指出 [BIPs 仓库][bips repo]中积压了等待编辑审查的提交。他提出两种选择：增加活跃编辑，或降低标准，让编辑只检查新提交的格式。他强烈倾向于将团队调整为三名均能定期参与工作的编辑。他还表示，担心任期没有明确期限的志愿者可以提出只任职一段固定时间，例如 12 至 24 个月。发帖之后，有几人自荐参与，现任编辑 Olaoluwa Osuntokun 则表示计划在年底卸任。截至撰稿时，讨论仍在继续。

## Bitcoin Stack Exchange 精选问答

*[Bitcoin Stack Exchange][bitcoin.se] 是 Optech 贡献者们寻找问题答案时首先会去的地方之一；有闲暇时，他们也会在这里帮助好奇或困惑的用户。在这个每月栏目中，我们会重点介绍自上次更新以来发布的一些高票问题和答案。*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- **<!--why-does-a-policy-that-is-valid-with-rust-miniscript-throw-a-compile-error-on-the-sipa-site-->** [为什么 rust-miniscript 接受的有效策略，在 sipa 网站上会出现编译错误？]({{bse}}131089)
  Pieter Wuille 解释说，他的 [miniscript][topic miniscript] 策略编译器网站只允许为密钥使用符号名称，不允许为哈希原像使用符号名称，而且不接受具有熔融性的脚本（见[周报 #230][news230 malleable]）。提问者策略中的一个分支，只需在 144 个区块后揭示原像就能满足；由于不涉及签名，这个分支本身就具有熔融性。

- **<!--how-can-i-repair-corrupted-undo-data-rev-dat-checksum-mismatch-without-a-full-reindex-->** [如何在不完全重新索引的情况下，修复损坏的撤销数据（rev*.dat 校验和不匹配）？]({{bse}}131107)
  P22 介绍了如何在启用 `-txindex` 的节点上重建损坏的撤销记录。一个区块的撤销数据（undo data），就是该区块中各输入所花费的输出列表，因此可以逐字节重建每条记录，并写回原位置。`-reindex-chainstate` 无法解决这个问题，因为 Bitcoin Core 只会为尚未记录撤销数据存储位置的区块写入撤销数据。

- **<!--why-does-no-bitcoin-opcode-push-data-about-the-spending-transaction-onto-the-stack-->** [为什么没有比特币操作码将花费交易的数据压入栈？]({{bse}}131130)
  LearnBitcoin 回答说，通过软分叉重新定义一个 `OP_NOP` 操作码，只能增加使脚本失败的条件，因为如果在栈上留下一个值，新旧节点就会对脚本是否有效产生分歧。这就是拟议中的 [OP_CHECKTEMPLATEVERIFY][topic op_checktemplateverify] 只执行验证的原因。[Tapscript][topic tapscript] 加入了 `OP_SUCCESSx` 操作码，可以用来定义向栈中写入数据的操作（见[周报 #416][news416 success]）；[限制条款][topic covenants]提案 `OP_TXHASH` 和 `OP_TEMPLATEHASH` 就是在这些操作码上定义的。

## 版本和候选版本

_流行比特币基础设施项目的新版本和候选版本。请考虑升级到新版本，或帮助测试候选版本。_

- [Bitcoin Core 31.3][] 和 [30.5][Bitcoin Core 30.5] 是这一主流全节点实现的维护版本，两者都修复了上文介绍的 DoS 漏洞。

## 重大的代码和文档变更

_以下是来自 [Bitcoin Core][bitcoin core repo]、[Core Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[硬件钱包接口（HWI）][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay Server][btcpay server repo]、[BDK][bdk repo]、[比特币改进提案（BIPs）][bips repo]、[Lightning BOLTs][bolts repo]、[Lightning BLIPs][blips repo]、[Bitcoin Inquisition][bitcoin inquisition repo] 和 [BINANAs][binana repo] 的近期重大变更。_

- [Bitcoin Core #36387][] 弃用了 `encryptwallet` RPC，这个 RPC 用于加密已有的未加密钱包。现在，使用它需要在启动 Bitcoin Core 时加上 `-deprecatedrpc=encryptwallet` 标志，且计划在未来的某个主版本中将其移除。加密已有钱包无法保证从磁盘中移除未加密的私钥材料，还可能生成新的[种子][topic bip32]，因此较早的备份可能无法恢复发送到新生成地址的资金。想要加密钱包的用户应改为向 `createwallet` 提供 `passphrase` 参数，直接创建加密钱包（见[周报 #47][news47 createwallet]）。已有的加密钱包仍然受支持。

- [BIPs #2301][] 加入了 [BIP333][] 草案，让使用 [v2 P2P 传输][topic v2 p2p transport]的对等节点可以为发出的消息自行选择单字节消息类型 ID（见[周报 #426][news426 aliases]）。[BIP324][] 目前通过固定表分配单字节 ID，增加新条目需要协调。拟议的 `set324alias` 消息让每个对等节点可以在另一方通过 [BIP434][] 通告支持后，通告自己的别名。

- [Core Lightning #9718][] 修复了一个 bug：失败的 Bitcoin Core `gettxout` RPC 调用可能被误认为输出已花费或不存在。当 Bitcoin Core 无法连接或仍在启动时，可能出现这种情况。在使用外部资金开启通道时（见[周报 #51][news51 external funding]），`fundchannel_cancel` RPC 可能遗忘一个注资交易已经广播的通道。现在，`bcli` 插件会在连接或启动暂时失败时重试，并将不成功的调用报告为错误。只有成功响应明确表示所请求的输出点没有未花费输出时，才会将其视为输出不可用的证据。

- [LDK #5663][] 修复了异步保存通道恢复状态时，可能损失转发资金的问题。入站通道的对等节点强制关闭通道后，一次更新可能已将 [HTLC][topic htlc] 原像记录在内存中，却在尝试更改已关闭通道的承诺状态时返回错误。LDK 还会广播一笔兑现入站 HTLC 的交易。此前，LDK 会开始将这些信息持久化到磁盘，但由于上述错误，没有将这次写入作为待完成操作加以跟踪。另一笔记录通道关闭的写入可能先完成，导致 LDK 错误地认为原像已经安全保存，并允许出站通道丢弃其保存的原像副本。如果节点在原像保存前崩溃，而且兑现交易未能在到期前确认，节点就可能在支付出站 HTLC 后，损失对应的入站支付。现在，LDK 会持久化并跟踪这些更新，直到写入完成。

- [LDK #5678][] 修复了对等节点广播已撤销承诺交易时，[惩罚交易][topic ln-penalty]使用的[手续费目标][topic fee estimation]。此前，LDK 只会在最新承诺交易包含待处理 [HTLC][topic htlc] 时选择紧急目标（见[周报 #319][news319 targets]），没有另外检查链上承诺交易是否已撤销。在手续费持续高企时，即使[追加手续费][topic rbf]，惩罚交易也可能一直未确认，直到对等节点的[时间锁][topic timelocks]到期，让对等节点得以花费已撤销状态中的资金。现在，只要识别出链上的对手方承诺交易已撤销，LDK 就会使用用于紧急链上扫出的手续费目标。

- [LND #11607][] 修复了[惩罚交易][topic ln-penalty]的重量估算，这类交易用于花费已撤销对手方承诺交易中的 [HTLC][topic htlc] 输出。此前，LND 能正确构造惩罚见证，但估算其大小时，却按花费自身承诺交易中的 HTLC 来计算。惩罚交易实际花费的是对等节点承诺交易中的输出，其 HTLC 脚本可能更大，导致重量被低估。当目标费率为[最低中继费率][topic default minimum transaction relay feerates]时，这可能使手续费不足，交易被交易池拒绝。现在，LND 会根据实际花费的脚本进行估算，包括[锚点通道][topic anchor outputs]使用的额外脚本字节。

- [LND #11247][] 修复了历史区块链扫描可能漏掉交易确认或输出花费的问题，这可能让通道卡在开启或关闭过程中。LND 会让监视同一笔交易或同一个输出的请求共用扫描。此前，如果第一个请求的扫描起点过晚，之后指定更早起始区块高度的请求可能复用该扫描，却不检查此前漏扫的区块。缓存的起始高度可能让这种遗漏在重启后仍然存在。现在，LND 会扫描缺失的区间，并将这些区间的起始高度与缓存的进度一并记录。这补充了[周报 #431][news431 hints]介绍的缓存键修复。如果升级后通道仍然卡住，可能需要使用 `--height-hint-cache-query-disable` 选项重启 LND 一次，并在恢复后移除该选项。

- [LND #11268][] 修复了一个持久化 bug，它可能导致节点在断开连接后发生不必要的强制关闭。当作为通道发起方的本地节点在尚未撤销过承诺交易的通道上发送手续费更新，并收到对等节点的确认，却未将变更保存到磁盘时，可能出现这个问题。如果连接随后中断，而 LND 尚未收到对等节点的下一个承诺签名，它就可能使用旧手续费重建承诺交易，并拒绝原本有效的签名。这项修复移除了数据库更新过程中的一处提前返回，避免跳过保存已获确认的本地更新。

- [Rust Bitcoin #7160][] 加入了 [testnet5][topic testnet]（[BIP95][]）支持，包括 `TestnetVersion::V5` 值、创世区块、链标识符、工作量证明参数和网络消息标识符（magic）。它还更新了网络解析和地址处理，使其能够识别 testnet5。创世参数此前已在[周报 #432][news432 testnet5]中介绍。

- [BTCPay Server #7846][] 增加了通过 Core Lightning 24.11 及更高版本内置的 `clnrest` 服务进行连接的支持（见[周报 #262][news262 clnrest]），使用 runes 作为凭证来限制允许执行的命令。这样，连接可以创建和监视发票，却没有发送支付的权限。原有的直接连接 Core Lightning RPC 接口的方式仍然受支持。这次依赖更新还改变了证书处理方式：连接字符串中的 `allowinsecure`、`certthumbprint` 和 `certfilepath` 选项现在会被忽略。对于使用自签名证书的外部闪电网络节点，运营者必须在运行 BTCPay Server 的环境中配置信任。

- [BTCPay Server #7850][] 和 [#7851][btcpay server #7851] 修复了错误的闪电网络付款状态。第一个 PR 更新了 LNDhub 适配器，保留 HTTP 200 响应中返回的支付错误。此前，这些错误可能被丢弃，导致失败的付款被报告为已支付。现在，如果已知错误能够证明本次调用没有发送任何资金，就会报告失败；结果不明确的仍保持未知状态。第二个 PR 则在发送操作返回错误后，如果支付查询确认已成功，就将付款标记为完成，并保留[支付证明][topic proof of payment]。

{% include snippets/recap-ad.md when="2026-12-01 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="35878,36387,2301,9718,5663,5678,11607,11247,11268,7160,7846,7850,7851" %}
[sanders adv ml]: https://groups.google.com/g/bitcoindev/c/lFzWO5W9pBE
[core orphan inv stall]: https://bitcoincore.org/en/2026/11/20/disclose-orphan-inv-stall/
[core 31.3]: https://bitcoincore.org/en/2026/11/20/release-31.3/
[core 30.5]: https://bitcoincore.org/en/2026/11/20/release-30.5/
[news429 policy]: /zh/newsletters/2026/10/30/#bitcoin-core-security-policy-update
[cln vuln del]: https://delvingbitcoin.org/t/disclosure-dos-vulnerability-fixed-in-core-lightning-v26-06-8/3072
[cln 0.12.0]: https://github.com/ElementsProject/lightning/releases/tag/v0.12.0
[cln 26.06.7]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.7
[news424 cln rel]: /zh/newsletters/2026/09/25/#core-lightning-26-06-8
[gh smite]: https://github.com/lnfuzz/smite
[cln 25.05]: https://github.com/ElementsProject/lightning/releases/tag/v25.05
[erhardt bip editors]: https://groups.google.com/g/bitcoindev/c/zCmHEGbCADQ/m/0nXgyto-AQAJ
[news299 bip editors]: /zh/newsletters/2024/04/24/#bip-editors-update-bip
[news418 bip editors]: /zh/newsletters/2026/08/14/#bips-2248
[news230 malleable]: /zh/newsletters/2022/12/14/#when-is-a-miniscript-solution-malleable-miniscript-malleable
[news416 success]: /zh/newsletters/2026/07/31/#bip342-op-successx
[Bitcoin Core 31.3]: https://bitcoincore.org/bin/bitcoin-core-31.3/
[Bitcoin Core 30.5]: https://bitcoincore.org/bin/bitcoin-core-30.5/
[LDK #5663]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5663
[LDK #5678]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5678
[news47 createwallet]: /zh/newsletters/2019/05/21/#bitcoin-core-15006
[news426 aliases]: /zh/newsletters/2026/10/09/#dynamic-one-byte-message-type-ids-for-bip324
[news51 external funding]: /zh/newsletters/2019/06/19/#c-lightning-2672
[news319 targets]: /zh/newsletters/2024/09/06/#ldk-3268
[news431 hints]: /zh/newsletters/2026/11/13/#lnd-11481
[news432 testnet5]: /zh/newsletters/2026/11/20/#bips-2356
[news262 clnrest]: /zh/newsletters/2023/08/02/#core-lightning-6389
