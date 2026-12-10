La part des sorties segwit natives, c’est-à-dire des paiements vers des adresses bech32, a légèrement baissé au cours de l’année écoulée (environ 50 000 blocs). On pourrait penser que des utilisateurs ont essayé bech32, puis sont revenus aux anciennes adresses ou à segwit encapsulé dans P2SH. Si tel est le cas, faut-il renoncer aux adresses bech32 ?

![Part des transactions payant vers des sorties segwit natives en bech32](/img/posts/2019-07-tx-types-bech32-percentage.png)

{:.center}
*Tous les graphiques de cet épisode utilisent une moyenne mobile simple sur 10 000 blocs.*

Cherchons d’abord une autre explication. Un pourcentage est un résultat calculé à partir de plusieurs données. Commençons donc par examiner les données brutes. Le graphique ci-dessous montre le nombre total de sorties pour différents types de scripts au cours des deux dernières années :

![Nombre total de sorties P2PKH, P2SH, bech32 et nulldata](/img/posts/2019-07-tx-types-bech32-all-totals.png)

En nombre absolu, les sorties P2WPKH augmentent lentement mais régulièrement. Le nombre de sorties d’autres types augmente lui aussi. Pour mieux le voir, superposons les totaux :

![Nombre total de sorties P2PKH, P2SH, bech32 et nulldata, en données empilées](/img/posts/2019-07-tx-types-bech32-all-totals-stacked.png)

Le nombre moyen de sorties dépasse légèrement celui du précédent pic d’activité de Bitcoin, entre la fin de 2017 et le début de 2018. C’est cohérent : plus les transactions utilisent segwit, plus il reste de place dans les blocs pour d’autres transactions. Malgré cette hausse globale, les sorties de paiement (P2PKH, P2SH et segwit natif) sont légèrement moins nombreuses. Les autres sorties correspondent à une forte augmentation des scripts `OP_RETURN` (nulldata).

La croissance du nombre total de sorties, et en particulier des sorties nulldata, explique pourquoi la part de bech32 a baissé alors que le nombre absolu de sorties bech32 a augmenté. Il n’y a donc pas lieu de renoncer à bech32. Le récent pic du nombre total de sorties et [d’autres données récentes][return to fees] pourraient d’ailleurs annoncer une hausse des taux de frais. Davantage d’utilisateurs et d’organisations seraient alors incités à réduire leurs coûts en passant à bech32.

[return to fees]: https://www.youtube.com/watch?v=ihUQ4C42KUk
