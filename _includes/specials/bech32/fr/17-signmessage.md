Comme les épisodes précédents l’ont montré, les adresses bech32 offrent de nombreux avantages sur les anciennes adresses. Elles permettent de [réduire les frais][bech32 save fees], sont [plus faciles à transcrire][bech32 transcribe], permettent de [localiser les fautes de frappe][bech32 locate typos] et sont [plus efficaces dans les QR codes][bech32 qr codes]. En revanche, la signature de messages, connue des utilisateurs d’adresses P2PKH historiques, reste peu répandue dans les portefeuilles segwit natifs. Nous abordons ici cette lacune de bech32 pour faire le point et, nous l’espérons, inciter les développeurs de portefeuilles à agir.

Pour situer le problème, de nombreux portefeuilles permettent à un utilisateur de signer un message textuel quelconque à l’aide de la clé privée associée à une adresse P2PKH historique :

    $ bitcoin-cli getnewaddress "" legacy
    125DTdGU5koq3YfAnA5GNqGfC8r1AZR2eh

    $ bitcoin-cli signmessage 125DTdGU5koq3YfAnA5GNqGfC8r1AZR2eh Test
    IJPKKyC/eFmYsUxaJx9yYfnZkm8aTjoN3iv19iZuWx7PUToF53pnQFP4CrMm0HtW1Nn0Jcm95Le/yJeTrxJwgxU=

Pour les adresses P2SH historiques, segwit encapsulées dans P2SH ou segwit natives, aucune méthode de signature de messages n’est largement implémentée. Dans Bitcoin Core et de nombreux autres portefeuilles, une tentative avec une adresse autre qu’une adresse P2PKH historique échoue :

    $ bitcoin-cli getnewaddress "" bech32
    bc1qmhtn8x34yq9t7rvw9x6kqx73vutqq2wrxawjc8

    $ bitcoin-cli signmessage bc1qmhtn8x34yq9t7rvw9x6kqx73vutqq2wrxawjc8 Test
    error code: -3
    error message:
    Address does not refer to key

Certains portefeuilles prennent en charge la signature avec des adresses segwit, chacun à sa manière. [Trezor][trezor segwit signmessage] et [Electrum][electrum segwit signmessage] l’offrent par exemple pour les adresses P2WPKH et P2WPKH encapsulées dans P2SH. Comme leurs implémentations ont été développées indépendamment et utilisent des protocoles légèrement différents, chacune est [incapable de vérifier][trezor electrum incompatible] les signatures produites par l’autre. En outre, les algorithmes employés par les portefeuilles que nous connaissons s’adaptent difficilement aux scripts P2SH et P2WSH utilisés pour les multisignatures et d’autres conditions de dépense avancées. La signature de messages est donc actuellement réservée aux adresses à signature unique.

{:#bip322}
Le [BIP322][] propose une norme qui devrait permettre de signer un message avec n’importe quel type d’adresse ou de script. Le protocole devrait aussi être compatible avec les futures versions segwit, comme [bip-taproot][] et [bip-tapscript][], avec certaines limites encore à résoudre concernant les verrous temporels. Bien que la proposition date de plus d’un an (voir le [bulletin nº 13][Newsletter #13]), aucune implémentation n’existe à ce jour, même sous la forme d’une proposition en cours de revue.

Les utilisateurs de segwit n’ont donc pas accès au même niveau de prise en charge de la signature de messages que les utilisateurs d’anciennes adresses. Cela pourrait expliquer pourquoi certains hésitent à passer aux adresses segwit. À moins d’abandonner cette fonctionnalité, les développeurs de portefeuilles devront s’accorder sur une norme, puis l’implémenter largement.

[bech32 save fees]: /fr/bech32-sending-support/#fee-savings-with-native-segwit
[bech32 transcribe]: /fr/bech32-sending-support/#reading-and-transcribing-bech32-addresses
[bech32 locate typos]: /fr/bech32-sending-support/#locating-typos-in-bech32-addresses
[bech32 qr codes]: /fr/bech32-sending-support/#creating-more-efficient-qr-codes-with-bech32-addresses
[trezor segwit signmessage]: https://github.com/trezor/trezor-mcu/issues/169
[electrum segwit signmessage]: https://github.com/spesmilo/electrum/issues/2977
[trezor electrum incompatible]: https://github.com/spesmilo/electrum/issues/3861
[newsletter #13]: /fr/newsletters/2018/09/18/#examinez-la-proposition-bip322-pour-la-signature-generique-de-messages
