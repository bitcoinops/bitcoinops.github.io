---
title: 'Bitcoin Optech Newsletter #90'
permalink: /hi/newsletters/2020/03/25/
name: 2020-03-25-newsletter-hi
slug: 2020-03-25-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह Bitcoin Stack Exchange से चुने गए सवाल-जवाब और Bitcoin के बुनियादी ढाँचे से जुड़ी
परियोजनाओं में हुए प्रमुख बदलाव पढ़ें।

## सुझाए गए कदम

*इस सप्ताह कोई नहीं।*

## समाचार

*इस सप्ताह Bitcoin के बुनियादी ढाँचे के विकास से जुड़ी कोई प्रमुख ख़बर नहीं है।*

## Bitcoin Stack Exchange से चुने गए सवाल-जवाब

*[Bitcoin Stack Exchange][bitcoin.se] उन पहली जगहों में से एक है जहाँ Optech के योगदानकर्ता अपने
सवालों के जवाब ढूँढ़ते हैं। समय मिलने पर वे वहाँ दूसरों के सवालों के जवाब भी देते हैं। इस मासिक
खंड में हम पिछले अंक के बाद प्रकाशित कुछ लोकप्रिय सवाल-जवाब चुनते हैं।*

{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [डिफ़ॉल्ट banscore 100 क्यों है?]({{bse}}93795) Anonymous नाम के उपयोगकर्ता ने `banscore` का
  इतिहास बताया। यह नोड को अनुचित व्यवहार करने वाले पीयर से बचाता है। कुछ मामलों में स्कोर एक बार
  में 100 अंक बढ़ता है, जिससे डिफ़ॉल्ट सेटिंग पर पीयर तुरंत प्रतिबंधित हो जाता है।
  [`net_processing.cpp`][bitcoin net processing] में दिए गए अन्य मामलों के लिए अंक अलग हैं।

- [<!--block-timestamp-->ब्लॉक 620826 का टाइमस्टैम्प ब्लॉक 620825 से एक सेकंड पहले का क्यों है?]({{bse}}93696) Andrew
  Chow और Raghav Sood बताते हैं कि ब्लॉक हेडर का टाइमस्टैम्प पिछले हर ब्लॉक से बड़ा होना ज़रूरी
  नहीं है। वह पिछले 11 ब्लॉकों के टाइमस्टैम्प की माध्यिका से बड़ा होना चाहिए। उसकी ऊपरी सीमा नोड
  चलाने वाले कंप्यूटर की घड़ी के अनुसार वर्तमान समय से दो घंटे आगे है।

- [Miniscript की पॉलिसी भाषा का विनिर्देश कहाँ है?]({{bse}}93764) Andrew Chow और Pieter Wuille
  के अनुसार [Miniscript][topic miniscript] की पॉलिसी भाषा से Miniscript बनाने की विधि का कोई तय
  विनिर्देश नहीं है। मौजूदा C++ और Rust कार्यान्वयन व्यवहार में सभी विकल्प आज़माकर वह Miniscript
  चुनते हैं जिससे `scriptWitness` का आकार सबसे छोटा हो।

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [C-Lightning][c-lightning repo], [Eclair][eclair repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo] और [Lightning BOLTs][bolts repo] में हुए
प्रमुख बदलाव।*

- [Eclair #1339][] उपयोगकर्ताओं को न्यूनतम HTLC राशि शून्य मिलीसतोशी रखने से रोकता है, क्योंकि
  ऐसा करना [BOLT2][] के विरुद्ध है। अब न्यूनतम राशि एक मिलीसतोशी है।

- [LND #4051][] हर पीयर की दस तक त्रुटियों का रिकॉर्ड रखता है और ज़रूरत पड़ने पर दोबारा जुड़ने
  के बाद भी उन्हें बनाए रखता है। `ListPeers` के परिणाम में नवीनतम त्रुटि संदेश मिलने से समस्या
  की पहचान आसान होती है।

- [BOLTs #751][] ने [BOLT7][] को बदला है ताकि नोड एक ही प्रकार के कई पते, जैसे कई IPv4, IPv6 या
  Tor पते, घोषित कर सके। इससे कई नेटवर्क कनेक्शन वाले नोड बता सकते हैं कि उन तक कैसे पहुँचा जाए।
  कई LN कार्यान्वयन पहले ही ऐसे पते घोषित या स्वीकार करते थे। अब विनिर्देश भी उस व्यवहार को
  दर्शाता है।

{% include references.md %}
{% include linkers/issues.md issues="1339,3697,4051,751" %}
[bitcoin net processing]: https://github.com/bitcoin/bitcoin/blob/master/src/net_processing.cpp
