Les adresses segwit natives au format bech32 ont été [proposées][bech32 proposed] publiquement pour la première fois il y a presque exactement deux ans, avant de devenir la norme [BIP173][]. Le verrouillage du soft fork segwit a suivi le 24 août 2017. Pourtant, dix-sept mois après ce verrouillage, certains portefeuilles et services populaires ne prennent toujours pas en charge l’envoi de bitcoins à des adresses bech32. Les développeurs d’autres portefeuilles et services en ont assez d’attendre et souhaitent recevoir les paiements par défaut sur des adresses bech32 pour réduire davantage les frais et améliorer la confidentialité. Bitcoin Optech souhaite faciliter cette transition. D’ici au deuxième anniversaire du verrouillage de segwit, chaque bulletin comportera donc une courte section de ressources pour généraliser la prise en charge des envois vers bech32.

Nous encourageons directement la prise en charge de l’**envoi** vers bech32. Cela permet à vos destinataires d’utiliser segwit sans que vous ayez à l’implémenter vous-même. Si vous souhaitez utiliser segwit pour réduire vos frais ou profiter de ses autres avantages, tant mieux ! Nous vous encourageons à prendre d’abord en charge l’envoi vers bech32. Vos destinataires pourront ainsi en profiter immédiatement pendant que vous adaptez le reste de votre code et de votre infrastructure pour prendre entièrement en charge segwit. Cette semaine, nous montrons à quel point l’envoi vers une ancienne adresse et l’envoi vers une adresse bech32 se ressemblent.

### Envoi vers une ancienne adresse
{:#sending-to-a-legacy-address}

Pour une ancienne adresse P2PKH que vous prenez déjà en charge, telle que 1B6FkNg199ZbPJWG5zjEiDekrCc2P7MVyC, votre bibliothèque base58check la décode en un engagement de 20 octets :

    6eafa604a503a0bb445ad1f6daa80f162b5605d6

Cet engagement est inséré dans un modèle de scriptPubKey :

<pre>OP_DUP OP_HASH160 OP_PUSH20 <b>6eafa604a503a0bb445ad1f6daa80f162b5605d6</b> OP_EQUALVERIFY OP_CHECKSIG</pre>

Une fois les codes d’opération convertis en hexadécimal, on obtient :

    76a9146eafa604a503a0bb445ad1f6daa80f162b5605d688ac

Ce scriptPubKey est inséré dans une sortie qui contient aussi la longueur du script (25 octets) et le montant payé :

<pre>     montant                          scriptPubKey
|--------------|  |------------------------------------------------|
00e1f5050000000019<b>76a9146eafa604a503a0bb445ad1f6daa80f162b5605d688ac</b>
                |
    taille : 0x19 -> 25 octets</pre>

On peut alors ajouter la sortie à la transaction, puis signer et diffuser la transaction.

### Envoi vers une adresse bech32
{:#sending-to-a-bech32-address}

Pour une adresse P2WPKH bech32 équivalente, telle que bc1qd6h6vp99qwstk3z668md42q0zc44vpwkk824zh, une des [bibliothèques de référence][bech32 ref libs] permet de décoder l’adresse en deux valeurs :

    0 6eafa604a503a0bb445ad1f6daa80f162b5605d6

Ces deux valeurs sont à leur tour insérées dans un modèle de scriptPubKey. La première est l’octet de version du script témoin, que l’on pousse sur la pile à l’aide de l’un des codes d’opération de `OP_0` à `OP_16`. La seconde est l’engagement, lui aussi poussé sur la pile :

<pre><b>OP_0</b> OP_PUSH20 <b>6eafa604a503a0bb445ad1f6daa80f162b5605d6</b></pre>

En convertissant les codes d’opération en hexadécimal, on obtient :

    00146eafa604a503a0bb445ad1f6daa80f162b5605d6

Comme précédemment, on l’insère dans la partie scriptPubKey d’une sortie :

<pre>     montant                       scriptPubKey
|--------------|  |------------------------------------------|
00e1f5050000000016<b>00146eafa604a503a0bb445ad1f6daa80f162b5605d6</b>
                |
    taille : 0x16 -> 22 octets</pre>

On ajoute la sortie à la transaction, puis on signe et on diffuse la transaction.

Pour le P2WSH bech32 (l’équivalent segwit du P2SH) ou les futures versions de témoin segwit, la procédure est la même. La version du script témoin peut être différente, auquel cas il faut utiliser le code d’opération correspondant de `OP_0` à `OP_16`. L’engagement peut aussi avoir une longueur différente, de 2 à 40 octets. Le reste de la sortie est identique. Comme la longueur peut varier, veillez à ce que votre logiciel d’estimation des frais tienne compte de la taille réelle du scriptPubKey. Évitez les constantes calculées pour les tailles P2PKH ou P2SH.

C’est tout ce qu’il faut changer dans la partie serveur de votre logiciel pour permettre l’envoi vers des adresses bech32. Sur la plupart des plateformes, la modification devrait être très simple. Consultez le [BIP173][] et les [implémentations de référence][bech32 ref libs] pour obtenir des vecteurs de test et vérifier que votre implémentation fonctionne correctement.

[bech32 proposed]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2017-March/013749.html
[bech32 ref libs]: https://github.com/sipa/bech32/tree/master/ref
