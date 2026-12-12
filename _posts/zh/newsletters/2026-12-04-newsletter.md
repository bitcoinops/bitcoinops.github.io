---
title: 'Bitcoin Optech 周报 #434'
permalink: /zh/newsletters/2026/12/04/
name: 2026-12-04-newsletter-zh
slug: 2026-12-04-newsletter-zh
type: newsletter
layout: newsletter
lang: zh
---
本周周报转述了九位开发者将比特币后量子签名列为首要任务的联合声明，介绍了一份 UTXO 集的 STARK 证明，总结了对密钥或脚本已在链上公开的输出的普查，并分析了一种通过钱包重新广播将地址关联到节点的攻击。此外还包括我们的常规栏目：关于改变比特币共识规则的提案和讨论摘要、新版本和候选版本的公告，以及流行比特币基础设施软件的重大变更。

## 新闻

- **<!--joint-statement-on-post-quantum-signature-prioritization-->****优先推进后量子签名的联合声明：** Pieter Wuille 在 Delving Bitcoin 上[发布][pq statement]了一份由九位开发者签署的声明，表示他们正把为比特币引入[后量子][topic quantum resistance]签名支持列为首要任务。签署者为 Antoine Poinsot、Cory Fields、Greg Sanders、Jonas Nick、Matt Corallo、Michael Ford、Mark “Murch” Erhardt、Pieter Wuille 和 Tim Ruffing。他们均以个人身份签署，并声明不代表任何组织或项目。

  签署者计划在 2027 年 1 月底之前起草一组提案，让用户无需仅依赖椭圆曲线密码学，就能安全地使用比特币交易。提案将包含一种后量子签名方案、将其整合进比特币脚本的方式，以及至少一种新输出类型。声明表示，这项工作将建立在现有后量子签名 BIP 草案和关于升级路径的大量讨论之上（见周报 [#421][news421 shrincs] 和 [#425][news425 pqout]）。

  声明将提高优先级、加快进度归因于近期事件，包括“美国政府在 12 月 2 日提到的发现”。签署者表示，他们不知道有任何具体攻击，也没有掌握非公开信息。

- **<!--stark-proof-of-the-utxo-set-at-block-972-500-->****区块 972,500 处 UTXO 集的 STARK 证明：** l-henri 在 Delving Bitcoin 上[发帖][lh stark]，介绍了一份大小为 1.6 MB、证明区块 972,500 之后 UTXO 集的 STARK 证明，浏览器只需约半秒就能验证。STARK 是一种证明计算已正确执行的简洁证明。据 l-henri 称，这份证明表明，从创世区块开始的区块头链具有所声明的累计工作量，并遵循 Bitcoin Core 的区块头规则，但不包括禁止时间戳过于超前的规则；它还表明，在 Bitcoin Core 为高度 935,000 硬编码了哈希的 [assumeUTXO][topic assumeutxo] 快照之上，重放区块 935,001 至 972,500，得到的 UTXO 集的 `hash_serialized` 与 Bitcoin Core 计算的值相同。由于重放从该快照开始，这个结果依赖于与加载该快照相同的信任，并不是从创世区块开始的证明。ZeroSync 此前曾演示过区块头链的 STARK 证明（见[周报 #269][news269 zerosync]）。

  与 Bitcoin Core 的 `assumevalid` 设置一样，这份证明不检查脚本或签名。l-henri 后来[补充][lh stark fix]说，与 `assumevalid` 不同，它也不执行 [BIP68][] 相对时间锁规则，而且在计算区块签名操作上限时，不计入 P2SH 和见证签名操作。经过机器检查的 Lean 4 证明表明，这些约束能保证遵守用 Lean 编写的规则规范；不过，这份规范只与 Bitcoin Core 代码做过差分模糊测试，并未被证明与之等价。这份证明还假定底层证明系统具有健全性（soundness），包括递归使用时的健全性（见[周报 #425][news425 snark]），而这项工作尚未经过外部审查。

  l-henri 计划尝试编写一个补丁，让 Bitcoin Core 加载由这类证明证实的快照，并跳过后台验证，但预计这会引起争议，因此先征求意见。Anthony Towns [认为][towns stark]，UTXO 集更新的证明会比完整区块验证的证明更长久地保持实用性，因为软分叉通常只会改变后者。Towns 还[询问][towns stark hash]，Bitcoin Core 是否应该输出 UTXO 集的默克尔化哈希。l-henri [回复][lh stark hash]说，这样就能为单个钱币提供包含和排除证明，并分块检查快照。

- **<!--census-of-exposed-outputs-->****已暴露输出普查：** duncan0k 在 Delving Bitcoin 上[发帖][exposed del]，公布了对区块 975,019 处 UTXO 集的一次普查，统计公钥或脚本已在链上公开的输出所持有的金额。在此之前，作者提出了一份 BIP362 草案（[BIPs #2294][]），将输出的暴露情况分为四类：`EXPOSED_AT_REST` 表示 [BIP360][] 所述的长期暴露；`EXPOSED_ON_SPEND` 表示同一 BIP 所述的短期暴露；`NOT_EXPOSED` 表示每条花费路径都要求有效后量子签名的输出；`UNDETERMINED` 则表示无法推断其脚本语义的输出。

  普查考虑了截至区块高度 975,019 的所有 UTXO。研究发现，UTXO 集总金额的 35.6% 位于公钥或脚本已经公开的输出中，合计 7,164,754.12 BTC。其中，1,937,232.46 BTC 位于 P2TR、P2PK 和裸多签输出中，其公钥直接出现在输出里；其余则位于 P2PKH、P2WPKH、P2SH 和 P2WSH 输出中，因为对应的密钥或脚本已在链上公开而被计入。这些数值是将 UTXO 集中的各种哈希，与截至指定区块高度时在链上公开过的所有脚本或密钥进行比较得出的。关于所用方法的更多信息，读者可以查阅[代码仓库][exposed repo]。

  duncan0k 指出，普查计入的输出与 BIP362 的 `EXPOSED_AT_REST` 分类并不相同。他还表示，未被计入的输出也不等同于草案的 `EXPOSED_ON_SPEND` 分类，因为其中一些属于 `UNDETERMINED`。

- **<!--linking-addresses-to-nodes-through-wallet-rebroadcast-->****通过钱包重新广播将地址关联到节点：** Abubakar Sadiq Ismail 在 Delving Bitcoin 上[发帖][ismail rebroadcast]，介绍了他与 Pol Espinasa 共同构思的一种攻击，利用 Bitcoin Core 钱包的重新广播行为，将某个地址与跟踪该地址的钱包所在节点的 IP 地址关联起来。节点通常不会向新连接的对等节点通告其交易池中已有的交易，但 Bitcoin Core 钱包每隔 12 至 36 小时，就会重新通告自己发送或接收的未确认交易。攻击者以不太可能很快确认的费率，向目标地址支付一小笔资金，跟踪该地址的钱包之后就会重新广播这笔支付。攻击者再用一个新的对等节点连接每个候选节点，观察哪个节点通告这笔交易。这种泄露自 2014 年起就已为人所知（见 [Bitcoin Core #3828][] 和[周报 #64][news64 rebroadcast]）。Ismail 的 regtest 模拟在 30 次尝试中全部识别出了正确节点，他估计每笔交易的开销约为 300 至 570 sat。

  Ismail 指出，这种攻击适用于任何 Bitcoin Core 钱包，包括仅观察钱包，以及 Sparrow、Specter Desktop、Liana、JoinMarket 和 Eclair 等软件使用的钱包。他还指出，重新广播不会使用[私密广播][topic transaction origin privacy]，即使交易最初是通过这种方式发送的；同时连接了 [Tor][topic anonymity networks] 和明网对等节点的节点，会暴露自己的明网 IP 地址。

  设置 `-walletbroadcast=0` 可以停止重新广播，但也会禁用钱包对自身交易的首次广播。三个尚未合并的 PR 提出了影响范围更小的改动。这些改动并不互斥，但开发者对于钱包是否应停止重新广播收到的交易仍有分歧。Ava Chow 的 [Bitcoin Core #36482][] 只重新广播尚未在节点交易池中的交易。Martin Zumsande [回复][zumsande rebroadcast]说，攻击者仍可以通过[替换][topic rbf]将植入的交易从交易池中移除，同时让该交易保持有效，供钱包重新广播。Zumsande 建议再加入他的 [Bitcoin Core #36398][]，让钱包停止重新广播不花费自身输入的交易，也不再将它们加入节点交易池；以及 Chow 的 [Bitcoin Core #36481][]，增加 `rebroadcastwallettx` RPC 和 GUI 操作，让接收者可以手动重新广播。Chow 此前曾[反对][chow rebroadcast] Zumsande 的 PR，认为重新广播收到的交易有助于其确认，而且通过 [CPFP][topic cpfp] 追加手续费要求父交易位于节点的交易池中。Chow 建议改为让节点也重新广播与自身钱包无关的交易（见[周报 #148][news148 rebroadcast]）。

## 共识变更

_这个每月栏目总结了关于改变比特币共识规则的提案和讨论。_

- **<!--continued-discussion-of-bip54-->****关于 BIP54 的后续讨论：** 上个月我们[总结][news430 bip54]了[共识清理][topic consensus cleanup]软分叉（[BIP54][]）的讨论。此后，LearnBitcoin.com [发布][lb delving grace]了主网上难度周期交界处的区块时间戳测量结果，针对的是 BIP54 将要限制的[时间扭曲][topic time warp]情形。在截至区块 973,728 的所有难度调整中，新周期第一个区块的时间戳早于上一周期最后一个区块的情况只出现过十次。最大倒退为 1,127 秒，发生在 2012 年 10 月的区块 203,616。2015 年以来最大倒退为 43 秒，发生在区块 812,448，没有一次接近允许的 7,200 秒。交界处记录已以 [CSV 文件][time warp seams]发布。Antoine Poinsot 修改主网区块头同步程序，对每个区块执行 BIP54 的时间扭曲规则，[复现][ap delving grace]了最坏情况的数值。区块 203,616 通过了检查。

  Antoine Riard [指出][ar delving libbitcoin]，libbitcoin-system 现在已实现 BIP54 的全部变更（[libbitcoin-system #2149][libbitcoin bip54]，于 11 月 3 日合并），他仍计划对照 Bitcoin Core 审查这份实现。Riard [探讨][ar delving mtp]了难度调整区块的规则 —— 时间戳最多比前一区块早 7,200 秒 —— 是否让设置前一区块时间戳的人能够使某些矿工的下一个区块无效。他表示，他所描述的钉死行为需要多数算力，可能与自私挖矿结合使用，但他认为这并不改变支持 BIP54 的理由。LearnBitcoin.com [回复][lb delving mtp]说，这条规则以前一区块的时间戳为基准，而非过去时间中位数；节点原本就会拒绝时间戳超前两小时以上的区块，两者的余量相同。只要两个时钟一致，对于该节点已经接受的任何前一区块，如实填写时间戳的下一个区块仍能通过规则。Bitcoin Core 的区块模板也早已使用更严格的要求：难度调整区块的最小时间为前一区块时间减去 600 秒，即 [BIP94][] 规定的值。

- **<!--tapleaf-0xc2-and-the-great-script-restoration-->****Tapleaf 0xc2 与 Great Script Restoration：** Julian Moik 和 Rusty Russell 在 Bitcoin-Dev 邮件列表上[发帖][ju ml gsr]，概述了五份文档，为 [taproot][topic taproot] 规定了第二个叶子版本 0xc2。该提案不修改传统脚本、segwit v0 或 tapleaf 0xc0 脚本。这是[周报 #399][news399 gsr]介绍过的 [BIP440][] 和 [BIP441][] 工作更新后的五文档版本。BIP440 将 [BIP342][] 的签名操作预算推广到每一种操作，形成由交易重量提供额度的、覆盖整笔交易的预算。在最新草案中，已有自身签名限制的输入，其重量不再为变长操作码（varops）预算提供额度，而且每个被执行的操作码和数据压栈操作都消耗固定额度。[可复用宏][gsr macros]让脚本只需声明一次重复使用的指令序列。每次引用都会在执行前展开，因此脚本的运行效果与将这些指令直接写在原处相同。针对整笔交易预算按操作收取固定额度，正是经过宏压缩的脚本仍能保持安全的原因：它仍须为包含的每个操作付出预算，验证开销也不会超过现有脚本（包括叶子 0xc0）已允许的最坏情况。

  BIP441 恢复了 Bitcoin 0.3.1 中禁用的十五个操作码，将数字改为任意长度的无符号整数，并提高栈限制。`OP_TX` 将花费交易、被花费输出和 taproot 上下文中的指定字段压入栈。扩展后的原语没有加入新的密码学机制。`OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）和 `OP_TWEAKADD` 保留 [BIP348][] 和 [BIP449][] 中的名称、数值和语义，`OP_BYTEREV` 则反转一个栈元素的字节顺序。两位作者表示，这组操作可以表达通用[限制条款][topic covenants]，包括递归限制条款，还能通过脚本检查基于哈希的签名，作为后量子后备方案；不过，用于这种用途时仍须禁用密钥路径花费。他们提议将五份文档作为一次软分叉共同激活。更新后的脚本恢复提案仍兼容在叶子 0xc0 中激活 [`OP_CHECKTEMPLATEVERIFY`][topic op_checktemplateverify]、[CSFS][topic op_checksigfromstack] 或 `OP_TEMPLATEHASH`（[BIP446][]）。规范位于 [gsr-full 分支][gsr specs]，实现这些规范的分叉版本为 [bitcoin-gsr][gsr fork]。

  他们将矿工可提取价值（MEV）列为尚未解决的风险之一。如果共享合约的结果取决于交易顺序，例如链上交易所或拍卖，矿工就可能通过选择顺序获利，这会让规模较大、技术能力较强的矿工占据优势。他们还询问，是否应该有一个操作码，让验证过程检查多个输入所声称的金额，如 [BIP443][] 和 [BIP345][] 所提议的那样。此前一个版本提出过 `OP_MULTI`，让下一个操作码接受可变数量的栈元素。这样，脚本无需循环，也无需 `OP_VAULT` 式的延迟检查，就能将输入金额相加。这次概述仍将是否加入该操作码留作开放问题。

- **<!--ln-symmetry-channel-on-signet-->****signet 上的 LN-Symmetry 通道：** AaronZhang 在 Delving Bitcoin 上[发帖][az delving eltoo]，介绍了同一个用于演示的 Alice/Bob/Carol [LN-Symmetry][topic eltoo] 通道的第三次运行，这次使用了 Bitcoin Inquisition 29.4 启用的 `OP_TEMPLATEHASH`。他在 [signet][topic signet] 上使用 Greg Sanders 的 [BOLT 草案][eltoo bolt]中的脚本（见[周报 #390][news390 eltoo]），包含 `OP_TEMPLATEHASH`（[BIP446][]）、`OP_CHECKSIGFROMSTACK`（[CSFS][topic op_checksigfromstack]）和 `OP_INTERNALKEY`（[BIP349][]）。更新叶子为 10 字节，更新见证保持固定的 143 字节。他故意发布了一个旧状态，而一个更新的状态跳过中间状态，替换了它。由于 `OP_TEMPLATEHASH` 会将交易的模板哈希压入栈，CSFS 可以检查对该哈希的签名，无需见证提供哈希。他指出，这只是一个演示通道：只有一个密钥，没有 HTLC。

- **<!--quantum-landmines-and-vulnerable-coin-auctions-->****量子地雷与脆弱钱币拍卖：** Cory Fields 在 Bitcoin-Dev 邮件列表上[发帖][cf ml landmines]，介绍了他为传统输出设计[后量子][topic quantum resistance]规则的思想实验，软分叉机制则留待后续文章介绍。在 Q-day 之后，花费传统输出必须提供金额相匹配的量子安全抵押品。在 Q-day 之前，所有者将传统密钥的知识证明，隐藏在一个持有极少金额、除此之外十分普通的量子安全输出中。花费传统输出的攻击者必须加入自己的抵押品，而且由于没有那份证明，须等待超时期限（他的例子是 30 天）。如果所有者在期限内揭示证明，就能同时取得传统钱币和攻击者的抵押品。他指出，这会奖励放置诱饵的行为，也使脆弱钱币的数量无法观测。他还勾勒了几种拍卖方案，用于处理攻击者在超时后花费的传统钱币，其中包括一个他归功于 Neha Narula 的美元拍卖（dollar auction）方案，但没有确定选择哪种设计。

  Conduition [回复][cd ml landmines]说，能够布置地雷的人本来就可以转移钱币，因此诱饵带来了错误的激励。Phlebas [回应][ph ml landmines]说，未经所有者同意的拍卖已经构成对钱币的没收。Phlebas 认为，Fields 的方案优于 [Hourglass][news395 hourglass]，但增加了不必要的复杂性，还可能迫使传统钱币的所有者暴露身份。

- **<!--post-quantum-recovery-framework-->****后量子恢复框架：** Tadge Dryja 在 Delving Bitcoin 上[发帖][td delving recovery]，提出了一个共识变更框架，在椭圆曲线安全性被攻破时，为已有输出增加花费条件。他最感兴趣的是无需事先准备的方案：用户在 Q-day 之前没有采取任何行动，恢复也不依赖于所选择的后量子输出类型。偶然秘密（accidental secret）是指在椭圆曲线安全性仍然成立时，即使公开也不会失去钱币控制权、但往往尚未公开的数据，例如隐藏在哈希输出中的密钥或脚本、[BIP32][] xpub 或 taproot 内部密钥。必要秘密（essential secret）则是本身就赋予控制权的数据，例如种子。对于 2009 至 2011 年的 P2PK 输出，如果要求提供 BIP32 派生过程，就会使这些输出无法花费，因为 BIP32 直到 2012 年才出现。他介绍了一个两难问题：要求必要秘密会毁掉部分钱币，而接受偶然秘密则会让部分钱币被盗。接受任意一种秘密（逻辑或）会面临盗窃，等同于只接受偶然秘密；要求同时提供两种秘密（逻辑与）则会面临销毁，等同于只接受必要秘密。他提出的一种缓解方法是划分时期：从 Q-day 到两年后要求必要秘密的证明，此后再接受偶然秘密。在采用偶然秘密的规则下，如果每个签名者都拥有一台能实施密码学攻击的量子计算机，一个 2-of-3 P2WSH 就会变成 1-of-3。

  duncan0k [回复][d0k delving recovery]，给出了他对区块 975,019 的普查中的一部分数据（见上文）。从普查总计 35.6% 的结果中排除 P2TR 后，他统计出 47,351,492 个密钥或脚本已在链上公开的输出，持有 6,942,209 BTC，占 20,109,207 BTC 未花费资金的 34.5%。他单独统计 P2TR：输出密钥已在链上公开，但内部密钥或脚本树在通过脚本路径花费之前并未公开。

- **<!--shrincs-security-analysis-->****SHRINCS 安全性分析：** Mikhail Kudinov 在 Bitcoin-Dev 邮件列表上发布 SHRINCS 草案的讨论帖中[发帖][mk ml shrincs]（见[周报 #421][news421 shrincs]），公布了对该方案的首份[安全性分析][shrincs analysis]。主论文论证了：如果有人能够伪造签名，也就能够攻破该方案所依赖的哈希函数（此处为 SHA256）。有状态签名和无状态后备方案共用一个公钥及同一种哈希，因此不能分别分析两部分，再简单合并结果。由于签名者可以选择有状态树的形状，论证必须覆盖所有树形。对于拟议的参数，他给出的可证明安全强度为对抗经典计算机时的 121.4 至 122.7 比特。他表示，相比通用界限，对两部分共用的一个步骤采用更紧的界限，可以将无状态路径的经典安全强度提高 34 比特。对抗量子计算机时，证明在约 `2^58.0` 至 `2^59.2` 次哈希计算处不再提供保证。这些数值依赖于三个未经证明的假设，他还表示，草案尚未得到足够的外部审查。Kev 正在编写这份证明的机器检查版本，见 [Security-Analysis #1][shrincs lean]。

- **<!--post-quantum-signatures-on-the-stack-->****栈上的后量子签名：** Conduition 在 Delving Bitcoin 上[发帖][c delving stack]，讨论 520 字节的栈元素限制与后量子签名。目前除同源映射方案之外，没有哪种可用方案能装进 520 字节。一份 [BIP 草案][shrincs stack bip]将增加一个重新定义 `CHECKSIG` 操作码的 [tapscript][topic tapscript] 版本，并将限制提高到 6 kB；他表示，这份草案正在重写。担忧在于拒绝服务：脚本可以复制大型元素并对其进行哈希，使验证开销超过 520 字节限制下的任何可能情况。他介绍了几种选择：按现有限制将签名分块、让某些操作码拒绝过大元素、优化解释器（例如 [Bitcoin Core #36721][]）、使用 [BIP440][] 的 varops 预算，或将签名放在单独的栈上。Anthony Towns [回复][aj delving stack]说，分块是不必要的绕行方案，因为可以提高 tapscript 的限制；如果脚本需要处理不简单的数据，他更倾向于 varops。Julian Moik [写道][ju delving stack]，如果完整恢复方案规模太大，后量子叶子可以只依赖 BIP440：引入叶子 0xc2，提高栈限制，将恢复操作码留到以后。Pieter Wuille [区分][pw delving stack]了短期阶段和后续迁移：短期阶段应尽量少改共识、钱包和工作流。针对这个初始阶段，他认为分块很不合理，禁用部分操作码就已足够，因为现实中的策略不需要复制签名、对签名进行哈希，或检查签名是否相等。

- **<!--naest-for-watch-only-wallets-and-stealth-addresses-->****面向仅观察钱包和隐身地址的 NAEST：** nazirk 在 Delving Bitcoin 上[发帖][nz delving naest]介绍 NAEST，这是一种将 FAEST 签名中的 AES 步骤执行多次的方法。他提出用它替换 [SHRINCS][news421 shrincs] 中的无状态签名，这也意味着需要改变该方案的公钥格式。他没有为使用新密钥的比特币脚本定义编码。在他引用的 [FAEST v3 规范][faest spec]中，签名者证明自己知道一个 AES 密钥。这个方案是无状态的：同一个密钥可以反复签名，无需跟踪计数器。对于仅观察钱包，方案执行两次 AES，并将中间结果作为查看密钥共享。另一台设备就可以识别收到的支付，而花费仍需要底层秘密。他估计，这种签名约为 7,210 字节，比他用于比较的 5,170 字节 FAEST 签名大 39% 左右。任何获知查看密钥的人都能识别该钱包的地址。他将单层结构与 [BIP32][] 作比较，并指出其能力更弱：一个查看密钥可以看到其根下的所有地址，无法创建可以独立查看或花费的子树。他还大致描述了增加一层嵌套的做法，让一个分支拥有自己的子节点。隐身版本为每笔支付使用一个新密钥，有些类似 [BIP352][] 静默支付，但花费者需要在每笔支付中附带数据，让接收者知道使用了哪个密钥。隐身变体的签名约为 8,570 字节。附带的数据是一段密文，大小取决于所选的密钥封装机制；它随每个新输出附带，而不是签名的一部分。

  Conduition [回复][c delving naest]说，将查看密钥交给某人，就让对方能够像持有普通 FAEST 密钥一样签名。他表示，只要公钥编码记录 AES 步骤重复执行的次数，这就是安全的。Jonas Nick [回复][jn delving naest]说，NAEST 应当成为独立提案。SHRINCS 的无状态签名为 5,777 字节，而且已经有证明草案。按他的计算，NAEST 签名分别大 25% 和 48%；每笔隐身支付还要增加一段密文（使用 ML-KEM-768 时为 1,088 字节），让接收者恢复该输出的密钥。他还表示，这两项功能都无法与 SHRINCS 的小型有状态签名配合使用，因此用户会失去使用其 548 字节签名的能力。他将 NAEST 与一种他称为 SHRINCS+ 的更长期设计作比较，后者约为 3.3 kB，签名和验证开销约为 SHRINCS 无状态签名的 1.3 倍。nazirk [同意][nz delving naest reply]，NAEST 的仅观察和隐身功能无法用于 SHRINCS 的有状态签名，并表示成熟的 NAEST 值得拥有独立提案。

## 版本和候选版本

_流行比特币基础设施项目的新版本和候选版本。请考虑升级到新版本，或帮助测试候选版本。_

- [Eclair 0.14.7][] 和 [0.14.8][Eclair 0.14.8] 是这一闪电网络节点实现的安全版本。0.14.7 修复了下文代码变更栏目介绍的[拼接][topic splicing]问题，还修复了其他节点发送的无效数据可能让入站 [HTLC][topic htlc] 一直得不到回应、直到上游对等节点强制关闭通道的问题，以及可能让 Eclair 自行强制关闭通道的问题。其他修复限制了过早发送的 `announcement_signatures` 消息所占用的内存，并阻止付款者利用带有负手续费的[盲化路径][topic rv routing]，让向该路径付款的 Eclair 节点向下游发送的金额超过其收到的金额。0.14.8 修复了 Eclair 重启后运行的 HTLC 清理过程中的崩溃，以及为超过 20 跳的路径解密[归因数据][topic attributable failures]时出现的异常。它还要求使用 Bitcoin Core 32.x，必须先升级 Bitcoin Core，再升级 Eclair。发布说明感谢 Erick Cestari、Matt Corallo 和 tcp-raw 按[负责任披露][topic responsible disclosures]流程报告问题，并强烈建议升级，因为恶意节点可能利用部分已修复的 bug。详情见 [0.14.7][eclair 0.14.7 notes] 和 [0.14.8][eclair 0.14.8 notes] 的发布说明。

- [Core Lightning 26.12rc3][] 是这一流行闪电网络节点实现下一个主版本的最新候选版本，接续[周报 #432][news432 cln rc1]介绍的候选版本。从这个版本起，项目为每种架构发布一个静态的、[可复现构建][topic reproducible builds]的二进制文件，不再为每个 Linux 发行版分别发布二进制文件。它还包含下文代码变更栏目介绍的两项 Core Lightning 变更。

## 重大的代码和文档变更

_以下是来自 [Bitcoin Core][bitcoin core repo]、[Core Lightning][core lightning repo]、[Eclair][eclair repo]、[LDK][ldk repo]、[LND][lnd repo]、[libsecp256k1][libsecp256k1 repo]、[硬件钱包接口（HWI）][hwi repo]、[Rust Bitcoin][rust bitcoin repo]、[BTCPay Server][btcpay server repo]、[BDK][bdk repo]、[比特币改进提案（BIPs）][bips repo]、[Lightning BOLTs][bolts repo]、[Lightning BLIPs][blips repo]、[Bitcoin Inquisition][bitcoin inquisition repo] 和 [BINANAs][binana repo] 的近期重大变更。_

- [Bitcoin Core #34193][] 修复了一个 bug：将传统钱包迁移为[描述符][topic descriptors]钱包失败时，可能导致节点停止，并留下只完成部分迁移的钱包。此前，迁移过程会先删除原有的 Berkeley DB（BDB）钱包文件，再写入新的 SQLite 数据库。如果写入失败，就会触发断言，使 Bitcoin Core 停止。用户随后必须从迁移时自动创建的备份中手动恢复钱包。现在，Bitcoin Core 会先在临时目录写入新数据库，只有在新数据库完整写出后才替换原文件。如果写入失败，原文件会保持不变，迁移返回错误而不会停止节点。如果后续步骤失败，Bitcoin Core 会自动恢复备份。此前另一个迁移 bug 可能在迁移失败时删除钱包目录（见[周报 #387][news387 migration]）。

- [Bitcoin Core #36895][] 减少了交易[见证][topic segwit]的内存占用：将每个见证栈序列化后存入一块分配的内存，而不是为每个栈元素单独分配。此前，每个元素都有各自的内存分配开销，因此包含大量微小见证元素的交易，其内存占用可能远超交易重量所暗示的水平。普通交易每个输入只有少量元素，受益较小。作者报告称，保存在内存中的交易在最坏情况下的内存占用，从每重量单位约 28 字节降至 1.6 字节，使交易池可以在 `-maxmempool` 限额内容纳更多交易。不过，现在访问单个元素需要从见证开头进行解析，作者报告最坏情况下的区块验证时间会增加 50 至 70 ms。

- [Core Lightning #9684][] 修复了一个 bug：当符合[对等节点存储][topic peer storage]条件的对等节点超过两个时，节点会停止更新存储在这些对等节点上的通道备份。每当对等节点连接，Core Lightning 都会向它发送包含所有通道的加密备份。在通道开启、关闭和承诺撤销之后，Core Lightning 还会向随机选择的两个对等节点发送更新后的副本（见[周报 #355][news355 storage]）。此前，选择循环检查的是符合条件的节点数量，而非已经选中的数量，所以符合条件的节点超过两个时，一个也不会选中，这些更新也就从未发出。因此，每个对等节点保存的备份都只更新到该对等节点上次连接时，此后开启的通道不在备份中。现在，Core Lightning 会从符合条件的对等节点中随机选择两个。这个 bug 影响自 25.05 起的版本。

- [Core Lightning #9380][] 增加了两个 RPC，为 `askrene` 寻路插件（见[周报 #316][news316 askrene]）提供通道流动性信息。`askrene-channel-observation` 记录通过某条通道尝试支付指定金额时，结果是失败、被接受还是成功。与此前使用 `askrene-inform-channel` 记录的固定界限不同，从观测中得到的界限会在新观测与其矛盾时放宽。第二个 RPC `askrene-constrain-channel` 设置永不放宽的硬性界限。`xpay` 现在会自动报告观测结果，`askrene-inform-channel` 则已弃用。这扩展了[周报 #418][news418 impressions]介绍的利用成功支付的做法。

- [Eclair #3438][] 和 [#3444][eclair #3444] 修复了恶意通道对等节点可以利用的两个[拼接][topic splicing] bug。第一个修复了在未先请求[静默状态][topic channel commitment upgrades]时发送 `splice_init` 或 `tx_init_rbf` 消息的处理方式。此前，Eclair 会回复 `tx_abort`，却随后将通道视为已进入静默状态，而且没有超时限制，因此停止签名，使一个新转发的 [HTLC][topic htlc] 一直未签名，直到对等节点确认中止。对等节点可以拖延这个确认，让 HTLC 在上游到期后仍未签名，然后在上游 HTLC 已在链上退款后兑现它。现在，Eclair 会断开与这种对等节点的连接，从而可以将 HTLC 失败消息传回上游（相关加固见[周报 #421][news421 eclair]）。第二个修复涉及对等节点中止拼接后，又重新协商同一笔拼接交易的情况。第一次尝试中签署的承诺交易即使后来已被撤销，一旦那笔拼接交易确认，仍可以广播；但 Eclair 会在确认时删除其 HTLC 数据，而对已撤销承诺交易实施[惩罚][topic ln-penalty]、领取 HTLC 输出需要这些数据。现在，Eclair 只会删除早于该拼接所花费的注资交易的承诺交易的 HTLC 数据。

- [LDK #5741][] 修复了转发节点在重启时，`ChannelManager` 状态比 `ChannelMonitor` 更旧而可能损失资金的另一种情况（见周报 [#392][news392 ldk holding] 和 [#426][news426 ldk stale]）。如果节点在监视器保存新的通道更新之后、管理器再次保存之前停止，就会出现这种情况。重启时，LDK 会强制关闭受影响的通道。此前，它还会将旧管理器保持单元（holding cell）中的每个 [HTLC][topic htlc] 都向上游报告失败；保持单元是尚未发送给下游对等节点的更新队列。然而，较新的监视器可能记录其中一些 HTLC 此后已经在下游承诺交易中锁定。这样，下游对等节点就能在 LDK 已向上游退款后，在链上领取它们。对于节点自身发起的支付，LDK 可能报告失败，导致重试并重复支付。现在，LDK 会将监视器已知的 HTLC 留给监视器处理。

- [LDK #5745][] 修复了一个 bug：单区块重组可能让 LDK 停止重新广播两类链上交易，并停止为其[追加手续费][topic rbf]。LDK 会跟踪每笔需要确认的交易，并用其所花费输出所在区块的高度标记该交易。如果重组移除了这个区块，LDK 就会丢弃该交易，因为输出可能已不存在。此前，两类交易却被标记为创建交易时的链尖高度。第一类是 LDK 强制关闭通道时广播的承诺交易，花费注资输出；第二类是在承诺交易确认后，使用新获知的[原像][topic htlc]兑现 HTLC 的交易，花费承诺交易的输出。仅链尖区块发生重组，就可能让 LDK 丢弃这两类交易，即使其花费的输出仍处于已确认状态。现在，LDK 会用该输出实际确认时的高度标记这两类交易。

- [LDK #5731][] 修复了一个 bug：通道开启者发送的 `update_fee` 消息，可能让 LDK 遗忘一个已包含在承诺交易中的手续费更新的费率。[BOLT2][] 允许开启者在先前更新尚未完成全部承诺流程时，就发送新的手续费更新（相关 LND 变更见[周报 #418][news418 lnd fee]）。此前，LDK 只存储一个待处理的手续费更新，因此在旧更新尚未应用完毕时，新更新就会替换已经进入承诺交易的旧更新。随后，LDK 会继续使用两次更新之前的费率，可能生成诚实对等节点无法接受的签名，导致通道失败。在没有[锚点][topic anchor outputs]的通道上，恶意开启者还可以利用这种不一致，让 LDK 承担的[被裁剪 HTLC][topic trimmed htlc]风险超过其配置的限额（见[周报 #162][news162 dust]）。现在，LDK 会分别跟踪已通告和已进入承诺交易的手续费更新。

- [LND #11422][] 停止开启或接受使用静态远程密钥承诺格式的新通道（见[周报 #67][news67 static remote key]）。自动通道类型协商现在要求双方都支持[锚点输出][topic anchor outputs]，否则就会失败，不再回退到静态远程密钥格式。已有的静态远程密钥通道不受影响。`protocol.no-anchors` 配置选项不再起作用，因此设置了该选项的节点现在会通告锚点支持。发布说明提醒，使用 LDK 且禁用了锚点协商的应用（LDK 0.2.8 的默认设置），无法与包含这项变更的 LND 节点开启新通道。LND 此前已停止开启新的传统通道（见[周报 #425][news425 lnd legacy]），Eclair 则在去年移除了对这两种格式的支持（见[周报 #378][news378 eclair legacy]）。

- [LND #11632][] 实现了 [BOLTs #1341][] 加入 [BOLT1][] 的文本规则，禁止在节点别名和发票描述等文本字段中使用控制字符、格式字符以及另外几类 Unicode 字符。现在，LND 会拒绝描述包含这些字符的 [BOLT11][] 发票，包括换行符和部分表情符号使用的零宽连接符。一位审查者指出，其他一些实现仍会创建包含换行符的描述。LND 现在也不再创建描述带有换行符的发票，如果配置的节点别名违反规则，则会拒绝启动。这个 PR 还将过早到达的 gossip 消息缓存的限制从消息数量改为占用大小，因为此前任何已连接的对等节点都可以让缓存占用数百兆字节。

- [BTCPay Server #7874][] 修复了一个可能让拉取式支付通过闪电网络重复付款的 bug（闪电网络拉取式支付见[周报 #207][news207 pull]）。在核对进行中的闪电网络付款时，BTCPay Server 会取消所有没有记录[支付证明][topic proof of payment]的付款。如果 BTCPay Server 在发送支付后、保存证明前崩溃，就可能取消一笔其实已支付的付款。取消付款会将其金额释放回拉取式支付中，接收者就能再次领取。现在，BTCPay Server 会让这类付款保持进行中状态，交由商户处理。

{% include snippets/recap-ad.md when="2026-12-08 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481,36721,34193,36895,9684,9380,3438,3444,5741,5745,5731,11422,11632,1341,7874" %}
[pq statement]: https://delvingbitcoin.org/t/joint-statement-on-post-quantum-signature-prioritization/3166
[news425 pqout]: /zh/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types
[lh stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070
[news269 zerosync]: /zh/newsletters/2023/09/20/#stark
[lh stark fix]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/4
[news425 snark]: /zh/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
[towns stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/3
[towns stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/5
[lh stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/6
[exposed del]: https://delvingbitcoin.org/t/how-much-btc-sits-behind-keys-or-scripts-already-on-chain-block-975-019/3088
[exposed repo]: https://github.com/duncan0k/btc-exposure-index
[ismail rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123
[news64 rebroadcast]: /zh/newsletters/2019/09/18/#bitcoin-core-rebroadcasting-logic
[zumsande rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123/2
[chow rebroadcast]: https://github.com/bitcoin/bitcoin/pull/36398#issuecomment-5936779475
[news148 rebroadcast]: /zh/newsletters/2021/05/12/#bitcoin-core-pr-审查俱乐部
[news430 bip54]: /zh/newsletters/2026/11/06/#continued-discussion-of-bip54
[lb delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/95
[time warp seams]: https://www.learnbitcoin.com/downloads/time-warp-seams.csv
[ap delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/96
[ar delving libbitcoin]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/97
[libbitcoin bip54]: https://github.com/libbitcoin/libbitcoin-system/pull/2149
[ar delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101
[lb delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101/2
[ju ml gsr]: https://groups.google.com/g/bitcoindev/c/wTUXHpzpV60
[news399 gsr]: /zh/newsletters/2026/04/03/#varops-budget-and-tapscript-leaf-0xc2-aka-script-restoration-are-bips-440-and-441
[gsr specs]: https://github.com/jmoik/bips/tree/gsr-full
[gsr macros]: https://github.com/jmoik/bips/blob/gsr-full/bip-unknown-reusable-macros.md
[gsr fork]: https://github.com/bitcoin-gsr/bitcoin/tree/gsr
[az delving eltoo]: https://delvingbitcoin.org/t/eltoo-state-chain-on-signet-third-time-templatehash-csfs-internalkey/3012
[eltoo bolt]: https://github.com/instagibbs/bolts/tree/2026-01-eltoo_th
[news390 eltoo]: /zh/newsletters/2026/01/30/#ln-symmetry-update-ln-symmetry
[cf ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A
[cd ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/7z91TjbGAAAJ
[ph ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/Os3tLx8IBQAJ
[news395 hourglass]: /zh/newsletters/2026/03/06/#hourglass-v2-update
[td delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099
[d0k delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099/2
[mk ml shrincs]: https://groups.google.com/g/bitcoindev/c/HbVboXIFiG8
[news421 shrincs]: /zh/newsletters/2026/09/04/#shrincs-draft-bip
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
[news432 cln rc1]: /zh/newsletters/2026/11/20/#core-lightning-26-12rc1
[news387 migration]: /zh/newsletters/2026/01/09/#bitcoin-core-wallet-migration-bug
[news355 storage]: /zh/newsletters/2025/05/23/#core-lightning-8140
[news418 impressions]: /zh/newsletters/2026/08/14/#core-lightning-9150
[news421 eclair]: /zh/newsletters/2026/09/04/#eclair-3366
[news426 ldk stale]: /zh/newsletters/2026/10/09/#ldk-5046
[news316 askrene]: /zh/newsletters/2024/08/16/#core-lightning-7517
[news392 ldk holding]: /zh/newsletters/2026/02/13/#ldk-4303
[LDK #5745]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5745
[LDK #5731]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5731
[news418 lnd fee]: /zh/newsletters/2026/08/14/#lnd-11023
[news162 dust]: /zh/newsletters/2021/08/18/#rust-lightning-1009
[news67 static remote key]: /zh/newsletters/2019/10/09/#lnd-3365
[news425 lnd legacy]: /zh/newsletters/2026/10/02/#lnd-11212
[news378 eclair legacy]: /zh/newsletters/2025/10/31/#eclair-3173
[news207 pull]: /zh/newsletters/2022/07/06/#btcpay-server-3709
