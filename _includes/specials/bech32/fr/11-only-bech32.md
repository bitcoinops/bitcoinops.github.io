{% auto_anchor %}
[La semaine dernière][bech32 week 10], nous avons décrit l’un des coûts du retard à prendre en charge l’envoi vers bech32. Vos utilisateurs pourraient penser que votre service est dépassé et chercher une solution de remplacement. Cette semaine, nous abordons un cas plus concret, celui des portefeuilles qui **reçoivent exclusivement sur des adresses bech32**. Si vos utilisateurs souhaitent recevoir un paiement ou effectuer un retrait depuis votre service et que vous ne prenez pas encore en charge ces envois, ils devront utiliser un second portefeuille ou passer par un de vos concurrents.

<!-- Wasabi source: their documentation; see provided links -->
- [Wasabi Wallet][], connu pour son mode coinjoin qui améliore la confidentialité et pour le contrôle obligatoire des pièces par l’utilisateur, [n’accepte les paiements que vers des adresses bech32][wasabi bech32 only]. Ce portefeuille relativement récent a été conçu autour de filtres de blocs compacts semblables à ceux du [BIP158][]. Comme l’infrastructure de Wasabi fournit tous les filtres, il a été [décidé]["only generate filters regarding bech32 addresses"] de réduire leur taille en n’y incluant que les sorties P2WPKH et leurs dépenses. Le portefeuille ne peut donc pas détecter les paiements vers d’autres types de sorties, y compris les sorties P2SH contenant du segwit imbriqué.

<!-- Trust wallet source: private conversation harding had with a tester
of this wallet in Februray 2019 -->
- [Trust Wallet][] est un portefeuille propriétaire assez récent de la plateforme d’échange Binance, compatible avec Android et iOS. Comme il partait de zéro, il n’avait pas besoin de prendre en charge la réception sur d’anciennes adresses et a implémenté uniquement segwit. Bech32 est donc le seul format pris en charge pour lui envoyer des bitcoins.

<!-- Electrum source: harding tested default download from their website 2019-05-27 -->
- [Electrum][] est un portefeuille répandu sur ordinateur et sur mobile. Lors de la création d’une graine, vous pouvez choisir entre un portefeuille historique et un portefeuille segwit. Ce dernier est actuellement sélectionné par défaut et ne génère que des adresses bech32 pour la réception. Electrum avertit les utilisateurs des problèmes de compatibilité possibles avec les logiciels et services qui ne prennent pas encore en charge l’envoi vers bech32 :

  ![Electrum permet de choisir le type d’adresse et avertit que certains services ne prennent pas en charge les adresses bech32](/img/posts/2019-05-electrum-choose-wallet-type.png)

  Les concepteurs de portefeuilles n’ont pas besoin de créer une nouvelle graine pour prendre en charge un nouveau format d’adresse, et nous le déconseillons. D’autres portefeuilles, dont Bitcoin Core à partir de la version 0.16.0, peuvent générer des adresses historiques, p2sh-segwit et bech32 avec la même graine. L’utilisateur peut préciser le type d’adresse souhaité si le type par défaut ne lui convient pas.

Au fil du temps, nous pensons que davantage de nouveaux portefeuilles ne prendront en charge en réception que le meilleur format du moment. Actuellement, il s’agit des adresses segwit v0 P2WPKH et P2WSH en bech32. Si Taproot est adopté, ses adresses segwit v1 [utiliseront elles aussi bech32][news45 bech32]. Plus votre service tarde à prendre en charge l’envoi vers bech32, plus il risque de perdre des clients qui ne peuvent pas vous demander de payer vers leur portefeuille préféré.

[wasabi bech32 only]: https://github.com/zkSNACKs/WalletWasabi/blob/master/WalletWasabi.Documentation/FAQ.md#my-wallet-cant-send-to-bech32-addresses---what-wallets-can-i-use-instead
["only generate filters regarding bech32 addresses"]: https://github.com/zkSNACKs/Meta/blob/master/README.md#wasabi-wallet-under-the-hood
[wasabi wallet]: https://wasabiwallet.io/
[trust wallet]: https://trustwallet.com/
[electrum]: https://electrum.org/
[bech32 week 10]: /fr/newsletters/2019/05/21/#prise-en-charge-de-lenvoi-vers-bech32
[news45 bech32]: /fr/newsletters/2019/05/07/#prise-en-charge-de-lenvoi-vers-bech32
{% endauto_anchor %}
