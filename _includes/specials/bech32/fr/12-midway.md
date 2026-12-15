{% auto_anchor %}
Nous voici à mi-parcours de notre série sur bech32. Cette semaine, nous avons décidé de nous amuser en partageant quelques anecdotes intéressantes, chacune trop courte pour mériter son propre épisode.

- **Comment prononce-t-on bech32 ?** Pieter Wuille, coauteur de la proposition, emploie le son « ch », comme dans [« besh thirty two »][wuille bech32]. Le nom est un mot-valise qui mêle les lettres du code correcteur d’erreurs de l’adresse (BCH) et le nom de sa base numérique (base32). Prononcée ainsi, la première syllabe de *bech32* rappelle la façon dont on prononce en anglais *base58*, le format historique des adresses Bitcoin. Cette longue explication gâche un peu la plaisanterie, mais c’est un jeu de mots astucieux.

- **Le sigle BCH est indépendant du symbole boursier de Bitcoin Cash.** Les codes BCH qui sous-tendent bech32 tirent leur nom de [Bose, Chaudhuri et Hocquenghem][wikipedia bch]. Hocquenghem a inventé ce type de codes cycliques en 1959. Bose et Ray-Chaudhuri les ont redécouverts indépendamment en 1960. Le format bech32 a en outre été annoncé en mars 2017, trois mois avant les [premiers projets][first plans] de ce qui allait s’appeler Bitcoin Cash, avec *BCC* pour symbole initialement prévu.

- **Plus de dix années de calcul.** À partir des connaissances sur les codes BCH, les auteurs de bech32 ont trouvé l’ensemble des codes offrant le niveau minimal souhaité de détection d’erreurs pour les adresses Bitcoin. Cet ensemble comptait près de 160 000 codes admissibles et les auteurs s’attendaient à ce que certains soient meilleurs que d’autres. Pour trouver le meilleur, ils ont mobilisé plus de 200 cœurs de processeur et [plus de dix ans de temps de calcul][cpu time].

[wuille bech32]: https://youtu.be/NqiN9VFE4CU?t=1827
[cpu time]: https://youtu.be/NqiN9VFE4CU?t=1329
[wikipedia bch]: https://en.wikipedia.org/wiki/BCH_code
[first plans]:https://blog.bitmain.com/en/uahf-contingency-plan-uasf-bip148/
{% endauto_anchor %}
