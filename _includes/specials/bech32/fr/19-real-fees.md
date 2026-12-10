Au moment où nous écrivons, le cours du bitcoin en monnaies nationales augmente rapidement depuis quelques mois. Les fortes variations de cours comptent pour bech32, puisque les frais de transaction sont payés en bitcoins. Même à taux de frais constant, le coût d’envoi d’une transaction devrait donc augmenter en monnaie nationale quand le cours du bitcoin monte.

Nous avons déjà expliqué [combien les utilisateurs et services peuvent économiser][bech32 savings segment] en passant aux adresses segwit natives (bech32). Nous avions exprimé ces économies en octets virtuels et en pourcentage. Cette semaine, nous les chiffrons en monnaie nationale.

En pratique, le taux de frais le plus bas est de 0,00000001 BTC par octet virtuel. Les taux courants les plus élevés observés jusqu’ici, en décembre 2017 et en janvier 2018, avoisinaient 0,00001000 BTC par octet virtuel. Dans cet intervalle, les graphiques suivants indiquent les économies possibles pour deux modèles de transaction courants, la signature unique et la multisignature de type deux parmi trois :

![Signature unique en P2PKH historique et en P2WPKH segwit](/img/posts/2019-07-real-cost-p2pkh-p2wpkh.png)

![Multisignature de type deux parmi trois en P2SH historique et en P2WSH segwit](/img/posts/2019-07-real-cost-p2sh-p2wsh.png)

Si vous utilisez un autre modèle de transaction historique, vous pouvez estimer le pourcentage d’économie en saisissant l’identifiant d’une transaction représentative dans un explorateur Esplora comme [Blockstream.info][]. Multipliez ce pourcentage par la taille de votre transaction en octets virtuels pour connaître le nombre d’octets virtuels économisés. Le recours à un service tiers lui révèle votre intérêt pour cette transaction, ce qui peut fortement réduire votre confidentialité. Vous pouvez aussi estimer l’économie à titre privé en examinant l’une de vos transactions habituelles.[^measure-scriptsigs] Une fois le nombre d’octets virtuels économisés connu, multipliez-le par le taux de frais prévu en BTC par octet virtuel puis par le cours attendu du bitcoin pour obtenir le montant de l’économie dans une autre monnaie, par exemple `saved_vbytes * feerate * price`.

Si les utilisateurs de segwit natif commencent à économiser des dizaines ou des centaines de dollars par transaction, la pression concurrentielle devrait inciter les acteurs qui dépensent fréquemment, comme les plateformes d’échange, à n’accepter les dépôts que sur des adresses bech32. Comme les dépôts auprès des plateformes représentent une très grande part des transactions Bitcoin quotidiennes, les utilisateurs délaisseraient probablement rapidement les portefeuilles et services qui ne prennent pas en charge l’envoi vers bech32.

[bech32 savings segment]: /fr/bech32-sending-support/#fee-savings-with-native-segwit
[transactionfee.info]: https://transactionfee.info/
[blockstream.info]: https://blockstream.info/

[^measure-scriptsigs]:
    1. Analysez la transaction avec un outil adapté. Bitcoin Core inclut
       `bitcoin-tx`, qui peut s’en charger. Exécutez
       `bitcoin-tx -json <hex_serialized_tx>`.

    2. Additionnez la taille de tous les scriptSig. `bitcoin-tx` produit
       chaque scriptSig en hexadécimal. Divisez la longueur de chaque
       chaîne hexadécimale par deux pour obtenir la taille du scriptSig.

    3. Multipliez la taille totale des scriptSig par 0,75 pour obtenir
       le nombre d’octets virtuels économisés.
