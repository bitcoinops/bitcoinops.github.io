---
title: 'Bitcoin Optech Newsletter #134'
permalink: /hi/newsletters/2021/02/03/
name: 2021-02-03-newsletter-hi
slug: 2021-02-03-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह एक ब्लॉग लेख बताता है कि Taproot सक्रिय होने के बाद Script भाषा में एक छोटा बदलाव
Bitcoin पर अधिक लचीले अनुबंध कैसे संभव बना सकता है। साथ ही Bitcoin परियोजनाओं के कोड और
दस्तावेज़ों में आए प्रमुख बदलाव पढ़ें।

## समाचार

- **BIP340 और `OP_CAT` से `OP_CHECKSIGFROMSTACK` जैसा व्यवहार:** Andrew Poelstra ने एक
  [ब्लॉग लेख][poelstra 340cat] में बताया कि [ElementsProject.org][] के
  [OP_CHECKSIGFROMSTACK][topic op_checksigfromstack] (`OP_CSFS`) ऑपकोड का काम Bitcoin में कैसे
  किया जा सकता है। उनका तरीका [Schnorr हस्ताक्षरों][topic schnorr signatures] के प्रस्तावित
  [BIP340][] विनिर्देश और [OP_CAT][] का उपयोग करता है। OP_CAT 2010 के मध्य तक Bitcoin में था और
  अक्सर उसे बहाल करने का सुझाव दिया जाता है। CSFS जैसा व्यवहार मिलने पर
  [कोवेनेंट][topic covenants] और अन्य उन्नत अनुबंधों के लिए खर्च करने वाले लेनदेन पर पहले से
  हस्ताक्षर करने की ज़रूरत नहीं रहेगी। इससे जटिलता और सहेजे जाने वाले डेटा में कमी आ सकती है।
  लेख के अंत में Poelstra इस शृंखला के अगले भागों की झलक देते हैं (लिंक Optech ने जोड़े हैं)।

  > अगले लेखों में हम देखेंगे कि सहायक इनपुट की मदद से [SIGHASH_NOINPUT][topic sighash_anyprevout] जैसा व्यवहार कैसे पाया जा सकता है और Lightning चैनलों के बैकअप का आकार स्थिर कैसे रखा जा सकता है। हम यह भी देखेंगे कि “value-switching” से [वॉल्ट][topic vaults] कैसे बनाए जा सकते हैं। अंतिम लेख में [Miniscript][topic miniscript] के विशेष प्रयोजनों के लिए विस्तार और ऐसे निर्माणों के लिए आसानी से रखरखाव योग्य सॉफ़्टवेयर विकसित करने पर बात होगी।

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [C-Lightning][c-lightning repo], [Eclair][eclair repo],
[LND][lnd repo], [Rust-Lightning][rust-lightning repo], [libsecp256k1][libsecp256k1 repo],
[Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo],
[BTCPay Server][btcpay server repo], [Bitcoin Improvement Proposals (BIPs)][bips repo] और
[Lightning BOLTs][bolts repo] में हुए प्रमुख बदलाव।*

- [Bitcoin Core #20226][] वॉलेट के लिए `listdescriptors` RPC जोड़ता है। हाल की
  [0.21.0 रिलीज़][news132 bitcoin core v0.21] में शामिल [PR #16528][news96 descriptor wallets]
  ने [डिस्क्रिप्टर][topic descriptors] वॉलेट का समर्थन जोड़ा था। नया RPC ऐसे वॉलेट में आयात किए
  गए सभी डिस्क्रिप्टर सूचीबद्ध करता है।

- [Bitcoin Core GUI #163][] में पीयर के विवरण में दिखने वाले *Direction* फ़ील्ड की जगह
  *Connection Type* है। इसमें कनेक्शन की दिशा और प्रकार, दोनों दिखते हैं। फ़ील्ड के नाम पर कर्सर
  रखने से नीचे दिखाया गया स्पष्टीकरण मिलता है।

  {:.center}
  ![GUI में पीयर के कनेक्शन प्रकार और उसके स्पष्टीकरण का उदाहरण](/img/posts/2021-02-gui-peer-connection-type.png)

- [HWI #430][] के बाद `displayaddress` कमांड Trezor One पर मल्टीसिग पतों के लिए [BIP32][]
  विस्तारित सार्वजनिक कुंजियाँ (xpub) दिखा सकता है।

- [HWI #415][] ने `getkeypool` और `displayaddress` कमांड में `--sh_wpkh` व `--wpkh` विकल्पों की
  जगह `--addr-type` विकल्प जोड़ा है। पता प्रकार अब पैरामीटर के रूप में दिया जाता है, जैसे
  `--addr-type sh_wpkh`।

{% include references.md %}
{% include linkers/issues.md issues="16528,20226,163,430,415" %}
[btcpay server 1.0.6.8]: https://github.com/btcpayserver/btcpayserver/releases/tag/v1.0.6.8
[poelstra 340cat]: https://medium.com/blockstream/cat-and-schnorr-tricks-i-faf1b59bd298
[news96 descriptor wallets]: /en/newsletters/2020/05/06/#bitcoin-core-16528
[news132 bitcoin core v0.21]: /en/newsletters/2021/01/20/#bitcoin-core-0-21-0
