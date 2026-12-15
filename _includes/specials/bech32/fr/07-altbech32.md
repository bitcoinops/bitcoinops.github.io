{% auto_anchor %}
On dit que « l’imitation est la forme la plus sincère de la flatterie ». Cette semaine, nous examinons quelques autres systèmes qui utilisent des variantes de bech32. Si vous devez déjà implémenter une variante pour un autre projet, cela vaut probablement la peine d’implémenter bech32 pour Bitcoin aussi.

- **Les factures Lightning** utilisent le format bech32 avec une partie lisible par l’humain (HRP) étendue et sans la limite habituelle de 90 caractères. La spécification complète figure dans [BOLT11][]. Exemple :
  `lnbc2500u1pvjluezpp5qqqsyqcyq5rqwzqfqqqsyqcyq5rqwzqfqqqsyqcyq5rqwzqfqypqdq5xysxxatsyp3k7enxv4jsxqzpuaztrnwngzn3kdzw5hydlzf03qdgm2hdq27cqv3agm2awhz5se903vruatfhq77w3ls4evs3ch9zw97j25emudupq63nyw24cg27h2rspfj9srp`

- **Les adresses Bitcoin Cash de nouveau format** utilisent bech32 avec le HRP `bitcoincash` et le séparateur `:`. L’octet de version indique si le hachage encodé dans l’adresse doit servir en P2PKH ou en P2SH. Dans Bitcoin, cet octet encode la version du témoin segwit. Voir la [spécification CashAddr][spec-cashaddr]. Exemple :
  `bitcoincash:qpm2qsznhks23z7629mms6s4cwef74vcwvy22gdx6a`

- **Les graines de sauvegarde.** En juin 2018, Jonas Schnelli a proposé Bech32X, un procédé pour encoder les clés privées Bitcoin, les clés privées étendues (xpriv) et les clés publiques étendues (xpub) en utilisant bech32 pour corriger les erreurs. Voir le [projet de spécification][bech32x]. Exemple :
  `pk1lmll7u25wppjn5ghyhgm7kndgjwgphae8lez0gra436mj7ygaptggl447a4xh7`

- **Les chaînes latérales fondées sur Elements**, comme [Blockstream Liquid][], utilisent des adresses bech32 et une variante appelée « blech32 ». Les adresses blech32 sont destinées aux [actifs confidentiels][confidential assets] de ces chaînes. L’explorateur de blocs Esplora devrait bientôt les prendre en charge pour Liquid. Nous ne connaissons pas de spécification de blech32, mais [ce code][blech32 py] est présenté comme l’implémentation de référence. Le projet [Elements][ElementsProject.org] renvoie par ailleurs à `liquid_addr.py` pour voir en quoi blech32 diffère de bech32. Exemple :
  `lq1qqf8er278e6nyvuwtgf39e6ewvdcnjupn9a86rzpx655y5lhkt0walu3djf9cklkxd3ryld97hu8h3xepw7sh2rlu7q45dcew5`

- **Les descripteurs de scripts de sortie.** Les [descripteurs de scripts de sortie][output script descriptors] pris en charge par Bitcoin Core utilisent des sommes de contrôle fondées sur les mêmes codes de Bose-Chaudhuri-Hocquenghem (BCH) que bech32. Voir le [commentaire détaillé][descriptors checksum] de Pieter Wuille. Exemple :
  `wpkh([f6bb4c63/0'/0'/28']02bf9d38386db60191f2f785cbf7ba90d01bed5958efb7b449a552b89da7550177)#efkksxw6`

[descriptors checksum]: https://github.com/bitcoin/bitcoin/blob/fd637be8d21a606e98c037b40b268c4a1fae2244/src/script/descriptor.cpp#L24
[spec-cashaddr]: https://github.com/bitcoincashorg/bitcoincash.org/blob/master/spec/cashaddr.md
[bech32x]: https://gist.github.com/jonasschnelli/68a2a5a5a5b796dc9992f432e794d719
[elementsproject.org]: https://elementsproject.org/
[blockstream liquid]: https://blockstream.com/liquid/
[confidential assets]: https://elementsproject.org/features/confidential-transactions
[blech32 py]: https://github.com/ElementsProject/elements/commit/9cb2fa051fcbe0fe66f15e6b88d224d1935376f4#diff-265badc7e18059096c32a61b0eada470
[output script descriptors]: https://github.com/bitcoin/bitcoin/blob/master/doc/descriptors.md
{% endauto_anchor %}
