Comme nous l’avons expliqué [la semaine dernière][bech32 easy], prendre en charge le seul envoi vers segwit devrait être facile. Certains responsables se demandent toutefois peut-être si segwit compte assez d’utilisateurs pour justifier que leur équipe y consacre du temps de développement. Cette semaine, nous examinons les sites qui mesurent l’adoption de segwit. Vous pourrez ainsi juger si sa popularité risque bientôt de reléguer votre portefeuille ou service parmi les rares à ne pas le prendre en charge.

Le site [P2SH.info][] suit notamment ces statistiques. En moyenne, environ 200 sorties par bloc sont envoyées vers des adresses segwit natives (bech32). Ces sorties sont ensuite dépensées dans environ 10 % des transactions Bitcoin. Les paiements impliquant des adresses segwit natives sont donc plus populaires que la quasi-totalité des altcoins.

![Statistiques d’utilisation de segwit dans le tableau de bord Optech](/img/posts/2019-03-segwit-usage.png)

De nombreux portefeuilles souhaitent utiliser segwit tout en restant compatibles avec les services qui ne prennent pas encore en charge l’envoi vers bech32. Ils peuvent générer une adresse P2SH qui renvoie à leurs données segwit. C’est moins efficace que bech32, mais plus efficace que de se passer de segwit. Ces adresses P2SH sont ordinaires. À la seule lecture des sorties de transaction, une sortie P2SH antérieure à segwit est impossible à distinguer d’une sortie contenant un engagement segwit imbriqué. Le nombre réel de paiements vers des adresses segwit imbriquées nous échappe donc. En revanche, la dépense d’une telle sortie révèle si elle utilisait segwit. D’après les statistiques ci-dessus, environ 37 % des transactions dépensent actuellement au moins une sortie segwit imbriquée. Cela correspond en moyenne à environ 1 400 sorties par bloc.

Un portefeuille qui prend en charge les adresses segwit imbriquées en P2SH prend probablement aussi en charge les adresses natives bech32. La part des transactions effectuées par des portefeuilles susceptibles de vouloir profiter de l’envoi vers bech32 dépasse donc actuellement 45 % et continue d’augmenter.

Pour mieux apprécier la popularité de segwit, vous pouvez également consulter la liste des principaux portefeuilles et services Bitcoin qui le prennent en charge. Nous recommandons la [page sur l’adoption de bech32][bech32 adoption], tenue à jour par la communauté sur le wiki Bitcoin, ou la page [When Segwit][when segwit], maintenue par le portefeuille BRD.

Les statistiques et les données de compatibilité montrent que segwit est déjà largement pris en charge et fréquemment utilisé, à quelques exceptions notables près. Nous espérons que notre campagne et les autres efforts de la communauté convaincront les derniers retardataires de prendre en charge l’envoi vers bech32, afin que tous les portefeuilles qui le souhaitent puissent profiter de segwit natif dans les prochains mois.

[bech32 easy]: /fr/newsletters/2019/03/19/#prise-en-charge-de-lenvoi-vers-bech32
[p2sh.info]: https://p2sh.info/
[bech32 adoption]: https://en.bitcoin.it/wiki/Bech32_adoption
[when segwit]: https://whensegwit.com/
