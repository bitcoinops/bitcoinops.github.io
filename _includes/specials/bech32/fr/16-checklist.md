Un contributeur d’Optech a récemment passé en revue de nombreux portefeuilles et plateformes d’échange Bitcoin populaires pour identifier les fonctionnalités techniques qu’ils prenaient en charge. Il avait d’abord indiqué qu’une plateforme pouvait envoyer vers des adresses bech32, avant de découvrir que cette prise en charge était incomplète.

La plateforme acceptait les adresses bech32 P2WPKH à signature unique, mais refusait les adresses bech32 P2WSH, utilisées pour les multisignatures et les scripts complexes. Elle acceptait aussi les adresses entièrement en minuscules, mais refusait les adresses entièrement en majuscules. Une autre plateforme limitait la longueur de ses champs de saisie, ce qui l’empêchait d’accepter certaines adresses bech32 valides.

À partir de ces observations, nous avons dressé une courte liste de vérifications pour tester la prise en charge de base de l’envoi vers bech32. N’effectuez ces essais qu’avec de petits montants de bitcoins que vous pouvez vous permettre de perdre en cas de problème.

1. Générez deux de vos propres adresses, l’une en P2WPKH, l’autre en P2WSH. Par exemple, avec Bitcoin Core, l’analyseur JSON [jq][] et l’interpréteur de commandes Bash, vous pouvez exécuter :

     ```bash
     $ p2wpkh=$( bitcoin-cli getnewaddress "bech32 test" bech32 )
     $ p2wsh=$(
       bitcoin-cli addmultisigaddress 1 \[$(
         bitcoin-cli getaddressinfo $p2wpkh | jq .pubkey
       )\] "bech32 test" bech32 | jq -r .address
     )
     $ echo $p2wpkh $p2wsh
     $ echo $p2wpkh $p2wsh | tr '[a-z]' '[A-Z]'
     ```

2. Essayez d’envoyer des bitcoins à chaque adresse en minuscules à l’aide du formulaire habituel de paiement ou de retrait de votre logiciel ou service.

3. Répétez l’essai avec chaque adresse écrite en majuscules, une forme utile avec les [QR codes][bech32 qr code section].

4. Vérifiez la réception des fonds dans le portefeuille utilisé pour créer les adresses ou avec un explorateur de blocs. Si les essais réussissent, votre logiciel prend entièrement en charge les types actuels d’adresses bech32 pour l’envoi.

     Si vous avez créé les adresses dans un portefeuille Bitcoin Core temporaire, vous pouvez attendre la confirmation des transactions, puis renvoyer tous les fonds à votre portefeuille habituel avec la commande suivante : `bitcoin-cli sendtoaddress YOUR_ADDRESS $( bitcoin-cli getbalance ) '' '' true`.

Pour les tests unitaires sans envoi effectif d’argent, ou pour les tests d’intégration sur le réseau de test ou en mode regtest, BIP173 fournit un ensemble plus complet de [vecteurs de test][bip173 test vectors].

[jq]: https://stedolan.github.io/jq/
[bech32 qr code section]: /fr/bech32-sending-support/#creating-more-efficient-qr-codes-with-bech32-addresses
[bip173 test vectors]: https://github.com/bitcoin/bips/blob/master/bip-0173.mediawiki#Test_vectors
