Les adresses bech32 ne constituent pas le premier changement de format d’adresse pour les utilisateurs de Bitcoin. En avril 2012, les adresses P2SH commençant par un `3` ont été introduites. Elles ont fini par représenter environ 25 % des sorties de transaction. Cette semaine, nous comparons la vitesse d’adoption des deux formats. Pour les raisons exposées plus loin, le rapprochement a ses limites, mais il peut donner un ordre de grandeur de l’adoption de bech32 à ce jour.

Mesurons d’abord le pourcentage de sorties par bloc envoyées vers des adresses P2SH ou segwit natives (bech32), à partir du jour de l’activation de chaque proposition sur le réseau principal. Tous les graphiques de cet épisode utilisent une moyenne mobile simple sur 30 jours. Nous arrêtons la série P2SH environ deux mois avant l’activation de segwit pour éviter de comptabiliser des sorties segwit encapsulées dans P2SH parmi les sorties P2SH historiques.

![Vitesse d’adoption de P2SH et de segwit natif, avec une seule courbe pour P2WPKH et P2WSH](/img/posts/2019-06-p2sh-vs-segwit-aggregate.png)

La comparaison est biaisée par le fait que P2SH est surtout utile pour les scripts avancés, comme les multisignatures. Les utilisateurs d’adresses à signature unique, commençant par un `1`, n’avaient aucune raison de passer au P2SH. Avec segwit natif, il existe des adresses pour les utilisateurs de signatures uniques (P2WPKH) comme pour ceux de scripts avancés (P2WSH). Sur une période plus courte, le graphique suivant sépare ces deux usages pour faciliter la comparaison entre le P2WSH bech32 et son équivalent approximatif, le P2SH.

![Vitesse d’adoption de P2SH et de segwit natif, avec des courbes distinctes pour P2WPKH et P2WSH](/img/posts/2019-06-p2sh-vs-segwit-separate.png)

L’essentiel de l’utilisation de segwit natif à ce jour concerne le P2WPKH à signature unique. L’activité P2SH antérieure à l’activation de segwit, qui a culminé à 25 % des sorties, ne s’est pas reportée vers les sorties P2WSH natives. Si l’on tient compte du fait que toutes les transactions d’ouverture de canaux Lightning et au moins certaines autres transactions Lightning sur la chaîne utilisent des sorties P2WSH natives, presque aucune activité P2SH de fin 2017 ne semble avoir migré vers le P2WSH.

Autre difficulté de comparaison, tout ce que permettait le P2SH historique reste possible avec les adresses segwit encapsulées dans P2SH ou les adresses P2WSH natives. Les premières restent compatibles avec les anciens portefeuilles et peuvent [réduire sensiblement les frais][bech32 fees]. Les adresses bech32 sont incompatibles avec les anciens portefeuilles et n’apportent par rapport au segwit encapsulé qu’une petite économie fixe supplémentaire. Les utilisateurs de scripts avancés ont donc peut-être moins de raisons que les autres de passer à segwit natif à court terme.

Dans l’ensemble, le graphique suggère qu’il a fallu environ trois ans pour que l’adoption de P2SH décolle, alors que les adresses bech32 ont rencontré le succès quelques mois après l’activation du soft fork segwit. Certains portefeuilles utilisent déjà bech32 par défaut et plusieurs autres prévoient de le faire dans les mois qui viennent. Nous nous attendons donc à une adoption accrue d’ici la fin de 2019.

[bech32 fees]: /fr/newsletters/2019/04/16/#prise-en-charge-de-lenvoi-vers-bech32
