---
title: 'Bitcoin Optech Newsletter #380'
permalink: /hi/newsletters/2025/11/14/
name: 2025-11-14-newsletter-hi
slug: 2025-11-14-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह के अंक में नई रिलीज़ और रिलीज़ कैंडिडेट की घोषणाएँ तथा Bitcoin का बुनियादी ढाँचा चलाने
वाले सॉफ़्टवेयर में हुए प्रमुख बदलाव पढ़ें।

## समाचार

*इस सप्ताह हमारे [स्रोतों][optech sources] में कोई प्रमुख ख़बर नहीं मिली।*

## नई रिलीज़ और रिलीज़ कैंडिडेट

*Bitcoin परियोजनाओं के नए संस्करण उपलब्ध हैं। आप नई रिलीज़ पर अपग्रेड कर सकते हैं या रिलीज़
कैंडिडेट के परीक्षण में मदद कर सकते हैं।*

- [LND 0.20.0-beta.rc4][] इस लोकप्रिय LN नोड सॉफ़्टवेयर के अगले संस्करण का रिलीज़ कैंडिडेट है।
  इसमें कई गड़बड़ियाँ सुधारी गई हैं। नए noopAdd प्रकार के [HTLC][topic htlc], BOLT11 इनवॉइस में
  वैकल्पिक [P2TR][topic taproot] पते और RPC व `lncli` में अनेक नई सुविधाएँ और सुधार शामिल हैं।
  [रिलीज़ नोट्स][release notes] देखें। {% assign timestamp="1:30" %}

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [Core Lightning][core lightning repo],
[Eclair][eclair repo], [LDK][ldk repo], [LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo],
[BTCPay Server][btcpay server repo], [BDK][bdk repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition repo] और
[BINANAs][binana repo] में हुए प्रमुख बदलाव।*

- [Bitcoin Core #30595][] एक C हेडर जोड़ता है जो `libbitcoinkernel` के लिए API प्रदान करता है
  (देखें अंक [#191][news191 lib], [#198][news198 lib] और [#367][news367 lib])। बाहरी परियोजनाएँ
  इस C लाइब्रेरी से Bitcoin Core के ब्लॉक सत्यापन और चेनस्टेट संबंधी कोड का उपयोग कर सकती हैं।
  फ़िलहाल यह ब्लॉक से जुड़े कार्यों तक सीमित है और इसमें पुरानी, अब बंद हो चुकी
  `libbitcoin-consensus` लाइब्रेरी जितनी सुविधाएँ हैं ([अंक #288][news288 lib])। इसके उपयोगों
  में वैकल्पिक नोड, Electrum सर्वर के लिए इंडेक्स बनाना, [साइलेंट भुगतान][topic silent payments]
  ढूँढ़ना, ब्लॉक का विश्लेषण और स्क्रिप्ट सत्यापन को तेज़ करना शामिल हैं।
  {% assign timestamp="2:56" %}

- [Bitcoin Core #33443][] उस स्थिति में लॉग की मात्रा घटाता है जब रीइंडेक्स के बीच नोड बंद हो और
  दोबारा शुरू होने पर उसे ब्लॉक फिर से संसाधित करने पड़ें। अब हर ब्लॉक पर संदेश लिखने की जगह
  शुरू में पूरी सीमा दर्ज की जाती है और फिर हर 10,000 ब्लॉक पर प्रगति दर्ज होती है।
  {% assign timestamp="28:03" %}

- [Core Lightning #8656][] के बाद `newaddr` इस्तेमाल करते समय पता प्रकार न देने पर पहले के
  bech32 पते की जगह डिफ़ॉल्ट रूप से [P2TR][topic taproot] पता मिलता है।
  {% assign timestamp="29:42" %}

- [Core Lightning #8671][] ने `htlc_accepted` हुक में `invoice_msat` फ़ील्ड जोड़ा है। इससे
  प्लगइन भुगतान की जाँच के लिए इनवॉइस की प्रभावी राशि बदल सकता है। यदि [HTLC][topic htlc] और
  इनवॉइस की राशियाँ अलग हों तो HTLC की राशि इस्तेमाल की जा सकती है। यह तब उपयोगी है जब Lightning
  सेवा प्रदाता (LSP) HTLC आगे भेजने का शुल्क लेता है। {% assign timestamp="30:22" %}

- [LDK #4204][] के बाद पीयर हस्ताक्षरों का आदान-प्रदान होने से पहले [स्प्लाइस][topic splicing]
  रद्द कर सकते हैं और चैनल खुला रहता है। पहले स्प्लाइस की बातचीत के दौरान किसी भी `tx_abort`
  संदेश से चैनल एकतरफ़ा बंद हो जाता था। अब ऐसा सिर्फ़ हस्ताक्षरों का आदान-प्रदान हो जाने पर होता
  है। {% assign timestamp="33:09" %}

- [BIPs #2022][] ने [BIP3][] में BIP नंबर देने की प्रक्रिया स्पष्ट की है
  ([अंक #344][news344 bip3])। किसी नंबर को तभी आवंटित माना जा सकता है जब कोई BIP संपादक पुल
  अनुरोध में सार्वजनिक रूप से उसकी घोषणा कर दे। सोशल मीडिया पर घोषणा या संपादकों के आंतरिक नोट्स
  में अस्थायी प्रविष्टि से नंबर आवंटित नहीं हो जाता। {% assign timestamp="34:45" %}

{% include snippets/recap-ad.md when="2025-11-18 16:30" %}

{% include references.md %}
{% include linkers/issues.md v=2 issues="30595,33443,8656,8671,4204,2022" %}
[LND 0.20.0-beta.rc4]: https://github.com/lightningnetwork/lnd/releases/tag/v0.20.0-beta.rc4
[release notes]: https://github.com/lightningnetwork/lnd/blob/master/docs/release-notes/release-notes-0.20.0.md
[news191 lib]: /en/newsletters/2022/03/16/#bitcoin-core-24304
[news198 lib]: /en/newsletters/2022/05/04/#bitcoin-core-24322
[news367 lib]: /en/newsletters/2025/08/15/#bitcoin-core-33077
[news288 lib]: /en/newsletters/2024/02/07/#bitcoin-core-29189
[news344 bip3]: /en/newsletters/2025/03/07/#bips-1712
