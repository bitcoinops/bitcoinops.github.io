---
title: 'Bitcoin Optech Newsletter #199'
permalink: /hi/newsletters/2022/05/11/
name: 2022-05-11-newsletter-hi
slug: 2022-05-11-newsletter-hi
type: newsletter
layout: newsletter
lang: hi
---
इस सप्ताह के संक्षिप्त अंक में Bitcoin Core PR Review Club की चर्चा का सार और Rust Bitcoin का एक
बदलाव पढ़ें।

## समाचार

इस सप्ताह कोई प्रमुख ख़बर नहीं है। [OP_CHECKTEMPLATEVERIFY][topic op_checktemplateverify] और
[SIGHASH_ANYPREVOUT][topic sighash_anyprevout] जैसे विषयों पर काफ़ी नई टिप्पणियाँ आईं, लेकिन
उनमें से अधिकतर या तो ग़ैर-तकनीकी थीं या ऐसी बारीकियों पर थीं जो सीमित पाठकों के लिए प्रासंगिक
हैं। इस अंक के संपादन के दौरान डेवलपर मेलिंग सूचियों पर कई दिलचस्प पोस्ट आईं। अगले सप्ताह हम उन
पर विस्तार से चर्चा करेंगे।

## Bitcoin Core PR Review Club

*इस मासिक खंड में हम [Bitcoin Core PR Review Club][] की एक हालिया बैठक से प्रमुख सवाल-जवाब चुनते
हैं। उत्तर का सार पढ़ने के लिए सवाल पर क्लिक करें।*

Fabian Jahr के [PR][review club pr] में तय करने का नया तरीका दिया गया है कि ब्लॉक स्टोरेज से कोई
ब्लॉक कब सुरक्षित रूप से हटाया जा सकता है। इससे पुराने ब्लॉक हटाने वाले नोड भी Coinstats इंडेक्स
बनाए रख सकते हैं। साथ ही सत्यापन मॉड्यूल की इंडेक्स से जुड़े कोड पर निर्भरता समाप्त होती है।

{% include functions/details-list.md

  q0="Bitcoin Core में कौन-से इंडेक्स हैं और वे क्या करते हैं?"
  a0="डिस्क से जानकारी जल्दी निकालने के लिए नोड तीन वैकल्पिक इंडेक्स रख सकता है। लेनदेन इंडेक्स (`-txindex`) लेनदेन के हैश से उसका ब्लॉक ढूँढ़ता है। ब्लॉक फ़िल्टर इंडेक्स (`-blockfilterindex`) हर ब्लॉक के BIP157 फ़िल्टर को सूचीबद्ध करता है। कॉइन स्टैट्स इंडेक्स (`-coinstatsindex`) UTXO सेट के आँकड़े रखता है।"
  a0link="https://bitcoincore.reviews/21726#l-28"

  q1="चक्रीय निर्भरता (circular dependency) क्या है और इससे बचना क्यों अच्छा है?"
  a1="यदि दो मॉड्यूल में से किसी का भी उपयोग दूसरे के बिना नहीं हो सकता, तो उनके बीच चक्रीय निर्भरता है। यह अपने आप में सुरक्षा की खामी नहीं है, पर इससे कोड का संगठन कमज़ोर होता है और किसी एक मॉड्यूल या सुविधा को अलग से बनाना, इस्तेमाल करना और जाँचना कठिन हो जाता है।"
  a1link="https://bitcoincore.reviews/21726#l-44"

  q2="[इस कमिट][review club commit] में जोड़े गए प्रून लॉक कैसे काम करते हैं?"
  a2="PR हर इंडेक्स के लिए सबसे पुराने उस ब्लॉक की ऊँचाई दर्ज करता है जिसे अभी रखना ज़रूरी है। इन सीमाओं को प्रून लॉक कहा गया है। जब `CChainState::FlushStateToDisk` तय करता है कि कौन-से ब्लॉक हटाने हैं, तो वह इन सीमाओं को ध्यान में रखता है और इनके आगे के ब्लॉक नहीं हटाता। जब भी कोई इंडेक्स सर्वश्रेष्ठ ब्लॉक की अपनी जानकारी अपडेट करता है, प्रून लॉक भी अपडेट होते हैं।"
  a2link="https://bitcoincore.reviews/21726#l-68"

  q3="ब्लॉक हटाने (pruning) के पुराने तरीके की तुलना में नए तरीके के लाभ और लागत क्या हैं?"
  a3="पहले `CChainState::FlushStateToDisk` हर इंडेक्स से उसकी नवीनतम ऊँचाई पूछता था ताकि पता चले कि ब्लॉक हटाना कहाँ रोकना है। इंडेक्स और सत्यापन कोड एक-दूसरे पर निर्भर थे। अब प्रून लॉक पहले से गणना करके रखे जाते हैं। गणना अधिक बार हो सकती है, लेकिन सत्यापन कोड को इंडेक्स से पूछना नहीं पड़ता।"
%}

## कोड और दस्तावेज़ों में प्रमुख बदलाव

*[Bitcoin Core][bitcoin core repo], [Core Lightning][core lightning repo],
[Eclair][eclair repo], [LDK][ldk repo], [LND][lnd repo], [libsecp256k1][libsecp256k1 repo],
[Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo],
[BTCPay Server][btcpay server repo], [BDK][bdk repo],
[Bitcoin Improvement Proposals (BIPs)][bips repo] और [Lightning BOLTs][bolts repo] में हुए
प्रमुख बदलाव।*

- [Rust Bitcoin #716][] ने `amount::Display` जोड़ा है। इससे अलग-अलग इकाइयों में राशि दिखाने का
  प्रारूप तय किया जा सकता है। डिफ़ॉल्ट रूप में संख्या अब उतने ही अंकों में दिखाई जाती है जितने
  ज़रूरी हैं। पहले अनावश्यक शून्यों से [BIP21][] URI लंबे हो जाते थे और उनके QR कोड ज़रूरत से
  बड़े या स्कैन करने में कठिन हो सकते थे।

{% include references.md %}
{% include linkers/issues.md v=2 issues="716" %}
[review club commit]: https://github.com/bitcoin-core-review-club/bitcoin/commit/527ef4463b23ab8c80b8502cd833d64245c5cfc4
[review club pr]: https://bitcoincore.reviews/21726
