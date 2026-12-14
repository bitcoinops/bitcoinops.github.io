{% auto_anchor %}
*Cette étude de cas, proposée par [BRD][], entreprise membre d’Optech, décrit les enseignements tirés de l’implémentation de bech32 et d’autres fonctions de segwit dans son portefeuille.*

Nous avons commencé à implémenter bech32 dans le portefeuille BRD en janvier 2018, en [ajoutant l’encodage et le décodage bech32][brd pr1] à [breadwallet-core][]. Cette bibliothèque C multiplateforme, sous licence MIT, est dépourvue de dépendances externes. Dans l’ensemble de nos logiciels, nous limitons autant que possible les dépendances à des bibliothèques tierces. Nous utilisons aujourd’hui uniquement [libsecp256k1][] de Pieter Wuille. Cette approche est courante dans les projets cryptographiques qui exigent un haut niveau de sécurité. Le [BIP173][] documente suffisamment bien bech32 pour que nous n’ayons rencontré aucune difficulté particulière dans son implémentation.

En mars 2018, nous avons [mis à jour][brd pr2] breadwallet-core pour que la bibliothèque puisse analyser automatiquement toute valeur fournie comme adresse Bitcoin. Elle distingue le P2PKH historique, le P2SH historique et le segwit bech32, puis génère le scriptPubKey correspondant. Cela a permis à BRD d’envoyer vers les adresses bech32. En octobre 2018, nous avons complété la prise en charge de segwit dans la bibliothèque et dans les interfaces mobiles. Les utilisateurs ont alors pu recevoir sur des adresses bech32 et toutes les adresses de monnaie rendue sont devenues des adresses bech32 par défaut.

Nous sommes passés directement à la réception en bech32. Pour la réception, prendre en charge segwit encapsulé dans P2SH aurait compliqué l’usage des filtres de Bloom que BRD emploie pour repérer les transactions qui concernent les portefeuilles de ses utilisateurs. Pour savoir si l’utilisateur a reçu un paiement, les filtres sont comparés à chaque élément de données d’un scriptPubKey. Pour une même clé publique, cet élément est identique dans un scriptPubKey P2PKH historique et dans un P2WPKH segwit natif (bech32). Optech en a déjà [donné cet exemple][identical spk data] :

- ScriptPubKey P2PKH historique de l’adresse 1B6FkNg199ZbPJWG5zjEiDekrCc2P7MVyC :

  <pre>OP_DUP OP_HASH160 OP_PUSH20 <b>6eafa604a503a0bb445ad1f6daa80f162b5605d6</b> OP_EQUALVERIFY OP_CHECKSIG</pre>

- ScriptPubKey P2WPKH segwit natif (bech32) de l’adresse bc1qd6h6vp99qwstk3z668md42q0zc44vpwkk824zh :

  <pre>OP_0 OP_PUSH20 <b>6eafa604a503a0bb445ad1f6daa80f162b5605d6</b></pre>

Comme un filtre de Bloom pour cet élément correspond aux adresses P2PKH et P2WPKH de la même clé publique, BRD peut détecter les deux types de paiements sans coût supplémentaire. L’implémentation est aussi plus simple et la charge des nœuds publics qui servent les filtres de Bloom reste identique. Les portefeuilles et services qui emploient d’autres méthodes de recherche pourraient aussi y gagner, si cette optimisation est moins coûteuse que le chemin de dérivation HD distinct recommandé par le [BIP84][].

La longueur des scriptPubKey générés à partir d’adresses bech32 varie et influe sur les frais à payer. Le calcul des frais sur Bitcoin est difficile : les taux peuvent bondir de plusieurs ordres de grandeur en 24 heures. Comme c’était déjà le cas avant segwit, nous avions consacré beaucoup de temps à rendre notre calcul des frais aussi souple que possible. La taille variable des scriptPubKey bech32 est donc déjà prise en compte chez BRD.

Pour que l’application puisse évoluer, notre code prend en charge les envois vers les futures versions segwit (voir l’[explication d’Optech][bech32 future]). BRD prendra par exemple automatiquement en charge les paiements vers les adresses [Taproot][bip-taproot] si les utilisateurs de Bitcoin choisissent d’adopter ce soft fork des règles de consensus.

Lorsque l’adoption aura suffisamment progressé et que la majorité des autres portefeuilles et services prendront en charge l’envoi vers bech32, nous activerons la réception en bech32 par défaut pour tous les utilisateurs de BRD. En préparation, il est important que le plus possible d’entreprises et de services choisissent de prendre en charge l’envoi vers bech32. Pour encourager cette adoption, nous avons lancé le site [WhenSegwit][] et rejoint Optech. Nous espérons que d’autres portefeuilles et services passeront bientôt à une prise en charge complète de segwit, pendant que les frais restent relativement bas.

[BRD]: https://brd.com/
[brd pr1]: https://github.com/breadwallet/breadwallet-core/commit/2b17fe44619442c31f8a47c175f84b8992933346
[brd pr2]: https://github.com/breadwallet/breadwallet-core/commit/fd0abb92b07e41429e1170fb56716965cc7b64ab
[breadwallet-core]: https://github.com/breadwallet/breadwallet-core/
[identical spk data]: /fr/bech32-sending-support/#sending-to-a-legacy-address
[bech32 future]: /fr/bech32-sending-support/#automatic-bech32-support-for-future-soft-forks
[whensegwit]: https://whensegwit.com/
{% endauto_anchor %}
