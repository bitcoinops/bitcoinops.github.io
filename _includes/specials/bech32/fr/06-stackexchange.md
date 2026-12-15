{% auto_anchor %}
Cette semaine, nous revenons sur quelques-unes des [questions et réponses les mieux notées sur bech32][top bech32 qa] sur le Bitcoin Stack Exchange, depuis la première annonce de bech32 il y a environ deux ans.

{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [Un soft fork Schnorr introduira-t-il un nouveau format d’adresse ?]({{bse}}82952)
  La prise en charge de l’envoi vers bech32 devrait être facile à ajouter, mais vous préférerez sans doute éviter de refaire ce travail lors des prochaines mises à niveau de Bitcoin. Pieter Wuille explique comment une mise à niveau vers les clés publiques et signatures Schnorr pourra continuer à utiliser les adresses bech32. Optech reviendra plus en détail sur ce sujet dans un prochain épisode.

- [Peut-on convertir sans risque une adresse P2WPKH bech32 en ancienne adresse P2PKH ?]({{bse}}62207)
  D’après le [bulletin nº 38][bech32 easy], pour une même clé publique, seuls quelques caractères du scriptPubKey distinguent le P2WPKH du P2PKH. Il est donc possible de convertir automatiquement l’un en l’autre. Andrew Chow et les commentaires qui accompagnent sa réponse expliquent pourquoi la conversion pourrait faire perdre des fonds aux utilisateurs.

- [Pourquoi faut-il fournir au décodeur bech32 la partie lisible par l’humain (HRP) de l’adresse au lieu de l’extraire automatiquement ?]({{bse}}83454)
  Le séparateur `1` délimite le HRP du reste de l’adresse. Le décodeur pourrait donc sembler capable d’ignorer cette partie tout seul. Pieter Wuille explique que fournir le HRP attendu protège contre l’envoi accidentel de bitcoins à une adresse destinée au réseau de test, à Litecoin ou à un autre réseau. Gregory Maxwell corrige également une autre hypothèse de la question.

- [Quels explorateurs de blocs reconnaissent les adresses bech32 ?]({{bse}}66458)
  Plus de deux ans après la première proposition de bech32 et un an après la publication de la question, plusieurs explorateurs populaires ne permettent toujours pas de rechercher ou d’afficher ces adresses. La réponse recommande de consulter la [page d’adoption de bech32][bech32 adoption] du wiki Bitcoin pour vérifier la compatibilité des explorateurs.

[bech32 easy]: /fr/newsletters/2019/03/19/#prise-en-charge-de-lenvoi-vers-bech32
[top bech32 qa]: https://bitcoin.stackexchange.com/search?tab=votes&q=bech32
[bech32 adoption]: https://en.bitcoin.it/wiki/Bech32_adoption
{% endauto_anchor %}
