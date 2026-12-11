---
title: 'Bitcoin Optech Newsletter #143'
permalink: /hi/newsletters/2021/04/07/
name: 2021-04-07-newsletter-hi
slug: 2021-04-07-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह के नियमित खंडों में नए संस्करण और रिलीज़ कैंडिडेट की घोषणाएँ तथा Bitcoin सॉफ़्टवेयर
परियोजनाओं में हुए प्रमुख बदलाव शामिल हैं।

## समाचार

*इस सप्ताह कोई उल्लेखनीय ख़बर नहीं है।*

## नई रिलीज़ और रिलीज़ कैंडिडेट

*Bitcoin परियोजनाओं के नए संस्करण उपलब्ध हैं। आप नई रिलीज़ पर अपग्रेड कर सकते हैं या रिलीज़
कैंडिडेट के परीक्षण में मदद कर सकते हैं।*

- [C-Lightning 0.10.0][C-Lightning 0.10.0] इस Lightning नोड सॉफ़्टवेयर की नई प्रमुख रिलीज़ है।
  इसमें API में कई सुधार हैं और [दोनों पक्षों द्वारा चैनल फ़ंड करने][topic dual funding] का
  प्रायोगिक समर्थन है।

- [BTCPay 1.0.7.2][] ने पिछले सप्ताह की सुरक्षा रिलीज़ के बाद मिली कुछ छोटी गड़बड़ियाँ सुधारी हैं।

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [C-Lightning][c-lightning repo], [Eclair][eclair repo],
[LND][lnd repo], [Rust-Lightning][rust-lightning repo], [libsecp256k1][libsecp256k1 repo],
[Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo],
[BTCPay Server][btcpay server repo], [Bitcoin Improvement Proposals (BIPs)][bips repo] और
[Lightning BOLTs][bolts repo] में हुए प्रमुख बदलाव।*

- [Bitcoin Core #20286][] ने `gettxout`, `getrawtransaction`, `decoderawtransaction`,
  `decodescript` और `gettransaction` RPC के परिणामों तथा `/rest/tx`, `/rest/getutxos` और
  `/rest/block` REST एंडपॉइंट से `addresses` और `reqSigs` फ़ील्ड हटा दिए हैं। जहाँ पता स्पष्ट
  रूप से निर्धारित किया जा सकता है वहाँ अब वैकल्पिक `address` फ़ील्ड मिलता है। पुराने फ़ील्ड
  सीधे स्क्रिप्ट में लिखे मल्टीसिग (bare multisig) के लिए इस्तेमाल होते थे, जिसका नेटवर्क पर
  उपयोग अब नगण्य है। Bitcoin Core 23.0 में विकल्प हटाए जाने तक `-deprecatedrpc=addresses` सेट
  करके पुराने फ़ील्ड प्राप्त किए जा सकते हैं।

- [Bitcoin Core #20197][] आने वाले कनेक्शन में से किन पीयर को हटाया जाए, यह तय करते समय सबसे
  लंबे समय से जुड़े onion पीयर की रक्षा करता है। इससे कनेक्शन की विविधता बढ़ती है। इस बदलाव में
  मौजूदा सुरक्षा नियमों के यूनिट टेस्ट भी हैं। IPv4 और IPv6 पीयर की तुलना में onion पीयर की अधिक
  देरी के कारण उनके कनेक्शन हटने का जोखिम अधिक था। उपयोगकर्ताओं ने इस पर
  [एक][Bitcoin Core #11537] से [अधिक][Bitcoin Core #19500] शिकायतें दर्ज की थीं।
  [शुरुआती बदलाव][news114 core19670] में localhost पीयर के लिए जगह आरक्षित रखी गई क्योंकि वे
  onion कनेक्शन का संकेत हो सकते थे। बाद में
  [आने वाले onion कनेक्शन की सीधी पहचान][news118 core19991] जोड़ी गई।

  नए नियम में आरक्षित स्थानों का आधा हिस्सा onion और localhost पीयर को मिलता है और onion पीयर को
  प्राथमिकता दी जाती है। Bitcoin Core में I2P नेटवर्क का समर्थन आने के बाद
  ([अंक #139][news139 i2p]) अगला कदम I2P पीयर को भी यही सुरक्षा देना होगा। उनकी देरी सामान्यतः
  onion पीयर से भी अधिक होती है।

- [Eclair #1750][] ने Electrum का समर्थन और उससे जुड़ी लगभग 10,000 पंक्तियाँ हटा दी हैं। Eclair
  पहले मोबाइल वॉलेट के लिए Electrum का उपयोग करता था। अब मोबाइल वॉलेट के लिए नया कार्यान्वयन
  [Eclair-kmp][eclair-kmp github] सुझाया जाता है, इसलिए Eclair में इस समर्थन की ज़रूरत नहीं रही।

- [Eclair #1751][] ने `payinvoice` में `blocking` विकल्प जोड़ा है। इसे चुनने पर कॉल भुगतान पूरा
  होने तक प्रतीक्षा करती है। पहले भुगतान पूरा होने का पता लगाने के लिए बार-बार `getsentinfo` API
  से पूछना पड़ता था।

{% include references.md %}
{% include linkers/issues.md issues="20286,20197,1750,1751,19500,11537,19670,19991" %}
[c-lightning 0.10.0]: https://github.com/ElementsProject/lightning/releases/tag/v0.10.0
[btcpay 1.0.7.2]: https://github.com/btcpayserver/btcpayserver/releases/tag/v1.0.7.2
[news139 i2p]: /en/newsletters/2021/03/10/#bitcoin-core-20685
[news114 core19670]: /en/newsletters/2020/09/09/#bitcoin-core-19670
[news118 core19991]: /en/newsletters/2020/10/07/#bitcoin-core-19991
[eclair-kmp github]: https://github.com/ACINQ/eclair-kmp
