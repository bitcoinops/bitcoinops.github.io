---
title: 'Bitcoin Optech Newsletter #93'
permalink: /hi/newsletters/2020/04/15/
name: 2020-04-15-newsletter-hi
slug: 2020-04-15-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह हम कई वॉलेट का एक साझा बैकअप बनाने का प्रस्ताव देखते हैं। यह उस सीमा का समाधान देता है
जहाँ कोई वॉलेट नियतात्मक कुंजी व्युत्पत्ति का समर्थन तो करता है, लेकिन BIP32 की विस्तारित निजी
कुंजी आयात नहीं कर सकता। साथ ही नए रिलीज़ कैंडिडेट और Bitcoin सॉफ़्टवेयर के प्रमुख बदलाव पढ़ें।

## सुझाए गए कदम

*इस सप्ताह कोई नहीं।*

## समाचार

- **एक BIP32 कुंजी-श्रृंखला से कई अलग कुंजी-श्रृंखलाओं के सीड:** कुछ सप्ताह पहले Ethan
  Kosakovsky ने Bitcoin-Dev मेलिंग सूची पर एक [प्रस्ताव][kosakovsky proposal]
  [साझा किया][kosakovsky post]। इसमें एक [BIP32][] पदानुक्रमित नियतात्मक (HD) कुंजी-श्रृंखला से
  अलग-अलग उपयोगों के लिए नई HD कुंजी-श्रृंखलाओं के सीड बनाए जाते हैं। BIP32 पहले से ही विस्तारित
  निजी कुंजियाँ (xprv) देता है जिन्हें हस्ताक्षर करने वाले वॉलेट साझा कर सकते हैं। कठिनाई यह है
  कि कई वॉलेट xprv आयात नहीं करते। वे केवल HD सीड या ऐसा इनपुट स्वीकार करते हैं जिससे सीड बनता
  है, जैसे [BIP39][] या [SLIP39][] के शब्द।

  प्रस्ताव में एक मूल कुंजी-श्रृंखला की संतान कुंजियों को सीड, सीड शब्दों या अन्य ऐसे डेटा में
  बदला जाता है जिसे संबंधित वॉलेट की रिकवरी प्रक्रिया स्वीकार करे। इस तरह कई वॉलेट बहाल करने के
  लिए उपयोगकर्ता को मूल श्रृंखला के सीड के साथ व्युत्पत्ति पथ और नियतात्मक एंट्रॉपी को सही इनपुट
  में बदलने वाली लाइब्रेरी चाहिए।

  {% assign img="/img/posts/2020-04-subkeychains.dot.png" %}
  [![एक BIP32 कुंजी-श्रृंखला से संतान BIP32 श्रृंखलाओं के सीड बनाना]({{img}})]({{img}})

  प्रस्ताव पर [समर्थन][react gray] [भी मिला][react back] और [आपत्तियाँ][react allen]
  [भी उठीं][react rusnak]। इस सप्ताह एक हार्डवेयर वॉलेट निर्माता ने इसे लागू करने का
  [इरादा जताया][novak post] और प्रस्ताव की आगे समीक्षा माँगी।

## नई रिलीज़ और रिलीज़ कैंडिडेट

*Bitcoin परियोजनाओं के नए संस्करण उपलब्ध हैं। आप नई रिलीज़ पर अपग्रेड कर सकते हैं या रिलीज़
कैंडिडेट के परीक्षण में मदद कर सकते हैं।*

- [Bitcoin Core 0.20.0rc1][bitcoin core 0.20.0] अगले प्रमुख संस्करण का पहला रिलीज़ कैंडिडेट है।
  अनुभवी उपयोगकर्ता इसे आज़मा सकते हैं। कोई समस्या मिले तो [रिपोर्ट करें][bitcoin core issue]
  ताकि अंतिम रिलीज़ से पहले उसे सुधारा जा सके।

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [C-Lightning][c-lightning repo], [Eclair][eclair repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo] और [Lightning BOLTs][bolts repo] में हुए
प्रमुख बदलाव।*

- [LND #3967][] से LND अब [मल्टीपाथ भुगतान][topic multipath payments] भेज भी सकता है। इन्हें
  प्राप्त करने का समर्थन पहले से था। पहले यदि किसी एक रास्ते पर इनवॉइस की पूरी राशि भेजना संभव
  नहीं होता तो भुगतान विफल हो जाता था। अब LND उसे छोटे HTLC में बाँटकर अलग-अलग रास्तों से भेज
  सकता है, जिससे LN में उपलब्ध तरलता का बेहतर उपयोग होता है। उपयोगकर्ता RPC पैरामीटर या कमांड
  लाइन विकल्प से हिस्सों की अधिकतम संख्या तय कर सकता है।

- [LND #4075][] ने लगभग 0.043 BTC की पुरानी सीमा से अधिक राशि के इनवॉइस बनाने की सुविधा जोड़ी
  है। पूरे नेटवर्क में लागू 0.043 BTC की HTLC सीमा के कारण इससे बड़ी राशि एक चैनल पर एक ही HTLC
  में नहीं भेजी जा सकती। [इसी सप्ताह LND में आए बदलाव](#lnd-3967) के बाद इनवॉइस की कुल राशि
  0.043 BTC से अधिक हो सकती है और प्रेषक उसे छोटे भुगतानों में बाँट सकता है।

{% include references.md %}
{% include linkers/issues.md issues="3967,4075" %}
[bitcoin core 0.20.0]: https://bitcoincore.org/bin/bitcoin-core-0.20.0
[kosakovsky post]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-March/017683.html
[kosakovsky proposal]: https://gist.github.com/ethankosakovsky/268c52f018b94bea29a6e809381c05d6
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[novak post]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-April/017751.html
[bitcoin core issue]: https://github.com/bitcoin/bitcoin/issues/new/choose
[react gray]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-March/017687.html
[react back]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-March/017713.html
[react allen]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-March/017688.html
[react rusnak]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2020-March/017684.html
