---
title: 'Bitcoin Optech Newsletter #242'
permalink: /hi/newsletters/2023/03/15/
name: 2023-03-15-newsletter-hi
slug: 2023-03-15-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह हम Utreexo के परीक्षण के लिए इस्तेमाल होने वाले सर्विस बिट की घोषणा, कुछ नई रिलीज़ और
रिलीज़ कैंडिडेट, तथा Bitcoin Core में शामिल हुए एक बदलाव पर नज़र डालते हैं।

## समाचार

- **Utreexo के लिए सर्विस बिट:** Calvin Kim ने Bitcoin-Dev मेलिंग सूची पर [बताया][kim utreexo]
  कि signet और testnet पर प्रयोग के लिए विकसित सॉफ़्टवेयर P2P प्रोटोकॉल का सर्विस बिट 24
  इस्तेमाल करेगा। यह सॉफ़्टवेयर [Utreexo][topic utreexo] का समर्थन करता है। इस प्रोटोकॉल के
  ज़रिए नोड UTXO सेट की प्रति रखे बिना भी लेनदेन का पूरा सत्यापन कर सकता है। उस समय के Bitcoin
  Core फ़ुल नोड की तुलना में इससे सुरक्षा घटाए बिना डिस्क पर 5 GB तक जगह बच सकती है। किसी अपुष्ट
  लेनदेन या पुष्ट लेनदेन से भरे ब्लॉक के सत्यापन के लिए Utreexo नोड को अतिरिक्त डेटा चाहिए। इस
  बिट से नोड उन पीयर को पहचान सकता है जो यह डेटा दे सकते हैं। {% assign timestamp="1:28"%}

## नई रिलीज़ और रिलीज़ कैंडिडेट

*Bitcoin परियोजनाओं के नए संस्करण उपलब्ध हैं। आप नई रिलीज़ पर अपग्रेड कर सकते हैं या रिलीज़
कैंडिडेट के परीक्षण में मदद कर सकते हैं।*

- [Core Lightning v23.02.2][] इस LN नोड सॉफ़्टवेयर की रखरखाव रिलीज़ है। इसमें `pay` RPC का वह
  बदलाव वापस लिया गया है जिससे दूसरे सॉफ़्टवेयर को दिक्कत हो रही थी। कुछ और बदलाव भी शामिल हैं।
  {% assign timestamp="22:04"%}

- [Libsecp256k1 0.3.0][] क्रिप्टोग्राफ़ी लाइब्रेरी का नया संस्करण है। इसमें API के एक बदलाव से
  पुराने संस्करण के साथ बाइनरी स्तर की संगतता (ABI) टूटती है। {% assign timestamp="25:47"%}

- [LND v0.16.0-beta.rc3][] इस लोकप्रिय LN कार्यान्वयन के अगले प्रमुख संस्करण का रिलीज़ कैंडिडेट
  है। {% assign timestamp="29:01"%}

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [Core Lightning][core lightning repo],
[Eclair][eclair repo], [LDK][ldk repo], [LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo],
[BTCPay Server][btcpay server repo], [BDK][bdk repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo] और [Lightning BOLTs][bolts repo] में हुए
प्रमुख बदलाव।*

- [Bitcoin Core #25740][] से [assumeUTXO][topic assumeutxo] इस्तेमाल करने वाला नोड सर्वश्रेष्ठ
  चेन के सभी ब्लॉक और लेनदेन उस ब्लॉक तक सत्यापित कर सकता है जिससे स्नैपशॉट बनने का दावा है। ऐसा
  करते हुए नोड उस ऊँचाई का UTXO सेट (चेनस्टेट) ख़ुद बनाता है। यदि वह पहली बार नोड शुरू करते समय
  डाउनलोड किए गए चेनस्टेट से मेल खाता है, तो स्नैपशॉट पूरी तरह सत्यापित है। इस बिंदु पर नोड ने
  किसी भी दूसरे फ़ुल नोड की तरह सर्वश्रेष्ठ चेन का हर ब्लॉक जाँचा है। केवल जाँच का क्रम अलग था।
  अगली बार नोड शुरू होने पर पुराने ब्लॉक जाँचने के लिए बना अलग चेनस्टेट हटा दिया जाता है, जिससे
  डिस्क पर जगह खाली होती है। सुविधा इस्तेमाल योग्य होने से पहले
  [assumeUTXO परियोजना][assumeutxo project] के अन्य हिस्से अभी शामिल होने हैं।
  {% assign timestamp="30:01"%}

{% include references.md %}
{% include linkers/issues.md v=2 issues="25740" %}
[lnd v0.16.0-beta.rc3]: https://github.com/lightningnetwork/lnd/releases/tag/v0.16.0-beta.rc3
[libsecp256k1 0.3.0]: https://github.com/bitcoin-core/secp256k1/releases/tag/v0.3.0
[core lightning v23.02.2]: https://github.com/ElementsProject/lightning/releases/tag/v23.02.2
[kim utreexo]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2023-March/021515.html
[assumeutxo project]: https://github.com/bitcoin/bitcoin/projects/11
