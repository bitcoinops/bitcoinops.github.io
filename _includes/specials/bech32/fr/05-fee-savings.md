{% auto_anchor %}
Vos utilisateurs et vos clients peuvent souhaiter que vous preniez en charge l’envoi vers bech32 pour que les destinataires économisent sur les frais lorsqu’ils dépenseront à leur tour les fonds reçus. Cette semaine, nous chiffrons cette économie et expliquons comment elle pourrait aussi vous faire économiser.

Pour le format d’adresse historique P2PKH, mis en œuvre dans la première version de Bitcoin, le scriptSig qui autorise la dépense pèse généralement 107 octets virtuels. Pour le P2WPKH segwit encapsulé dans P2SH, ces mêmes données figurent dans le témoin et ne pèsent qu’un quart de ce total (27 octets virtuels). L’encapsulation P2SH ajoute 23 octets virtuels, soit un total de 50. Pour le P2WPKH segwit natif, les seuls 27 octets virtuels suffisent grâce à l’absence d’encapsulation P2SH.

Sur cette base, le P2SH-P2WPKH économise plus de 50 % par rapport au P2PKH, et le P2WPKH économise à son tour près de 50 % par rapport au P2SH-P2WPKH, soit 75 % par rapport au P2PKH. Cependant, une transaction contient d’autres éléments que les scriptSig et les témoins. Nous comparons donc généralement des transactions types. Prenons une transaction à une entrée et deux sorties, l’une pour le destinataire, l’autre pour la monnaie rendue à l’émetteur :

- La dépense d’une sortie P2PKH donne une transaction de 220 octets virtuels.
- La dépense d’une sortie P2SH-P2WPKH donne 167 octets virtuels, soit 24 % d’économie.
- La dépense d’une sortie P2WPKH donne 141 octets virtuels, soit 16 % d’économie par rapport au P2SH-P2WPKH ou 35 % par rapport au P2PKH.

Les transactions multisignatures simples, qui utilisent une seule instruction `OP_CHECKMULTISIG`, sont plus difficiles à comparer. La taille d’une entrée multisignature de type k parmi n dépend du nombre de signatures (k) et du nombre de clés publiques (n). Comparons simplement les tailles en P2SH historique et en P2SH-P2WSH, jusqu’au maximum de 15 signatures parmi 15 pris en charge par le P2SH historique. Le passage au P2SH-P2WSH économise environ 40 % pour une signature parmi deux et jusqu’à environ 70 % pour 15 signatures parmi 15.

![Taille des transactions multisignatures en P2SH et en P2SH-P2WSH](/img/posts/2019-04-segwit-multisig-size-p2sh-to-p2sh-p2wsh.png)

Comparons ensuite le P2SH-P2WSH au P2WSH natif. L’économie supplémentaire est constante, à environ 35 octets par transaction, soit de 5 % à 15 %.

![Taille des transactions multisignatures en P2SH-P2WSH et en P2WSH](/img/posts/2019-04-segwit-multisig-size-p2sh-p2wsh-to-p2wsh.png)

Les scripts ci-dessus représentent la quasi-totalité de ceux utilisés avec des adresses autres que segwit natives. Les utilisateurs de scripts plus complexes, comme ceux du réseau Lightning, emploient aujourd’hui surtout segwit natif. Les scripts les moins efficaces occupent actuellement la majorité de la capacité des blocs, mesurée en poids. En passant à segwit natif, vous pouvez réduire les frais d’une transaction dans la même proportion que son poids, à délai de confirmation égal, toutes choses égales par ailleurs.

Mais le poids ainsi libéré dans les blocs permet d’inclure d’autres transactions. Si la capacité disponible augmente alors que la demande reste constante, les frais devraient baisser, sauf s’ils atteignent déjà le minimum de relais par défaut. Plus les utilisateurs dépensent d’entrées segwit natives, plus les frais baissent donc pour l’ensemble de ceux qui créent des transactions, y compris les portefeuilles et services qui prennent en charge l’envoi vers bech32.
{% endauto_anchor %}
