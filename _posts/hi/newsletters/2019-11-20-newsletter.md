---
title: 'Bitcoin Optech Newsletter #73'
permalink: /hi/newsletters/2019/11/20/
name: 2019-11-20-newsletter-hi
slug: 2019-11-20-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस अंक में LND का नया रखरखाव संस्करण, डेवलपर मेलिंग सूचियों की सेवा में आया व्यवधान, वॉलेट और
एक्सचेंजों में हुए बदलाव और Bitcoin परियोजनाओं के हाल के अपडेट शामिल हैं।

{% include references.md %}

## सुझाए गए कदम

- **LND 0.8.1-beta पर अपग्रेड करें:** इस [रिलीज़][lnd 0.8.1-beta] में कई छोटी गड़बड़ियाँ सुधारी
  गई हैं। यह आगामी Bitcoin Core 0.19 के साथ भी काम करती है।

## समाचार

- **Bitcoin-Dev और Lightning-Dev की सेवा में व्यवधान:** पिछले सप्ताह सर्वर बदलने की अग्रिम सूचना
  दिए बिना Bitcoin-Dev और Lightning-Dev मेलिंग सूचियों को स्थानांतरित किया गया। इस दौरान
  [दोनों की सेवा बाधित रही][bishop migration]। लिखे जाने के समय दोनों फिर से काम कर रही हैं।

## सेवाओं और क्लाइंट सॉफ़्टवेयर में बदलाव

*इस मासिक खंड में हम Bitcoin वॉलेट और सेवाओं के दिलचस्प अपडेट चुनते हैं।*

- **Bitfinex से bech32 पते पर निकासी:** Bitfinex ने एक [ब्लॉग पोस्ट][bitfinex bech32 blog] में
  बताया कि अब एक्सचेंज से सीधे नेटिव bech32 पते पर बिटकॉइन भेजे जा सकते हैं। उपयोगकर्ता पहले
  P2SH में लिपटे segwit पतों का इस्तेमाल कर सकते थे। अब निकासी के लिए नेटिव segwit पते भी चुन
  सकते हैं।

- **Wasabi में Bitcoin Core नोड:** Bitcoin Core को अपने वॉलेट के साथ जोड़ने के प्रयास में Wasabi
  ने अपने इंटरफ़ेस से [एक क्लिक में Bitcoin Core नोड चलाने][wasabi bitcoin core bundle] की
  सुविधा जोड़ी है। Bitcoin Core की बाइनरी फ़ाइलें Wasabi के डाउनलोड में शामिल हैं। Wasabi के
  अनुरक्षक उन्हें PGP से सत्यापित करते हैं।

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [C-Lightning][c-lightning repo], [Eclair][eclair repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo] और [Lightning BOLTs][bolts repo] में हुए
प्रमुख बदलाव।*

- [Bitcoin Core #17437][] के बाद `gettransaction`, `listtransactions` और `listsinceblock` RPC के
  परिणाम में हर लेनदेन के साथ उस ब्लॉक की ऊँचाई भी मिलती है जिसमें वह शामिल है।

- [C-Lightning #3223][] के बाद `listpeers` RPC वह पता भी दिखाता है जहाँ चैनल बंद होने पर भुगतान
  भेजा जाएगा।

- [C-Lightning #3186][] में `hsmtool` नाम का औज़ार जोड़ा गया है जो C-Lightning की अन्य बाइनरी
  फ़ाइलों के साथ बनता है। इससे वॉलेट को एन्क्रिप्ट और डिक्रिप्ट किया जा सकता है और अपने कमिटमेंट
  लेनदेन से जुड़ी निजी जानकारी देखी जा सकती है।

- [Eclair #1209][] में प्रस्तावित [ट्रैम्पोलिन भुगतान][topic trampoline payments] प्रारूप के
  ऑनियन पैकेट बनाने और डिक्रिप्ट करने की सुविधा है। यह आगे आने वाले बदलावों की तैयारी है जिनसे
  ऐसे भुगतानों को रूट किया जा सकेगा।

- [Eclair #1153][] में [मल्टीपाथ भुगतान][topic multipath payments] का प्रायोगिक समर्थन है।
  भुगतान को दो या अधिक हिस्सों में बाँटकर अलग-अलग रास्तों से भेजा जा सकता है। इससे उपयोगकर्ता एक
  ही भुगतान के लिए कई खुले चैनलों की राशि इस्तेमाल कर सकता है। दूसरे LN कार्यान्वयनों के तैयार
  होने और विभाजन व रूटिंग एल्गोरिदम के वास्तविक प्रदर्शन के आँकड़े मिलने पर इस कोड में और बदलाव
  की ज़रूरत पड़ सकती है।
{% include linkers/issues.md issues="16442,3649,17437,3223,3186,1209,1153,17449" %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}
[lnd 0.8.1-beta]: https://github.com/lightningnetwork/lnd/releases/tag/v0.8.1-beta
[bishop migration]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/lightning-dev/2019-November/002335.html
[bitfinex bech32 blog]: https://www.bitfinex.com/posts/427
[wasabi bitcoin core bundle]: https://github.com/zkSNACKs/WalletWasabi/pull/2495
