Jusqu’ici, notre série encourageait les portefeuilles et services à prendre en charge l’envoi vers les adresses segwit natives bech32 en présentant surtout des informations techniques. Cette semaine, nous exprimons un avis. Plus vous tardez à ajouter cette prise en charge, plus vous risquez de dégrader l’opinion de certains utilisateurs actuels ou potentiels sur votre logiciel ou votre service.

> « Ils ne peuvent envoyer que vers d’anciennes adresses. »<br>
> « Ah. Cherchons un autre service qui prend en charge les technologies actuelles. »

Un service qui ne prend en charge que les anciennes adresses risque de donner l’impression qu’il consacre peu d’efforts au maintien de son intégration Bitcoin. Nous pensons que ses utilisateurs le percevront comme un site web qui, en 2019, serait encore couvert d’éléments Shockwave ou Adobe Flash et recommanderait Internet Explorer 7 pour une meilleure expérience. Gregory Maxwell propose une [comparaison encore plus imagée][nullc bank analogy].

L’envoi vers bech32 a déjà largement dépassé le stade expérimental. Les sorties segwit natives non dépensées détiennent actuellement [plus de 200 000 bitcoins][over 200,000 bitcoins]. Cet envoi est par ailleurs facile à implémenter, comme le montrent les bulletins [nº 38][news38 bech32] et [nº 40][news40 bech32]. Surtout, à mesure que davantage de portefeuilles et services adopteront bech32 par défaut en *réception*, il deviendra évident quels services tardent à le prendre en charge en envoi.

Si vous n’avez pas encore pris en charge l’envoi vers bech32, nous vous suggérons de le faire d’ici le 24 août 2019, deuxième anniversaire de l’activation de segwit. Peu après cette date, la prochaine version de Bitcoin Core devrait utiliser par défaut les adresses bech32 en réception dans son interface graphique et peut-être aussi dans son API. Voir les bulletins [nº 40][Newsletter #40 bech32] et [nº 42][Newsletter #42 bech32]. Nous nous attendons à ce que d’autres portefeuilles suivent, à l’exception de ceux qui utilisent déjà bech32 comme format par défaut, voire comme seul format pris en charge.

[nullc bank analogy]: https://old.reddit.com/r/Bitcoin/comments/9iw1p2/hey_guys_its_time_to_make_bech32_standard_on/e6onq8t/
[over 200,000 bitcoins]: https://p2sh.info/dashboard/db/p2wpkh-statistics?orgId=1
[news38 bech32]: /fr/newsletters/2019/03/19/#prise-en-charge-de-lenvoi-vers-bech32
[news40 bech32]: /fr/newsletters/2019/04/02/#prise-en-charge-de-lenvoi-vers-bech32
[newsletter #40 bech32]: /fr/newsletters/2019/04/02/#bitcoin-core-planifie-le-passage-aux-adresses-de-reception-bech32-par-defaut
[newsletter #42 bech32]: /fr/newsletters/2019/04/16/#bitcoin-core-15711
