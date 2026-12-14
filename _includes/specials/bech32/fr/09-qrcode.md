Le [BIP173][] interdit de mélanger majuscules et minuscules dans une adresse bech32. On écrit de préférence ces adresses entièrement en minuscules. Les QR codes constituent un cas où les majuscules présentent un intérêt. Comparez les deux QR codes qui suivent. Ils représentent la même adresse, l’une en minuscules, l’autre en majuscules :

![QR codes d’une adresse bech32 en minuscules et en majuscules](/img/posts/2019-05-bech32-qr-uc.png)
{:.center}

C’est un choix de conception de bech32. On peut créer des QR codes dans plusieurs modes, chacun prenant en charge un jeu de caractères différent. Les anciennes adresses exigent de mélanger majuscules et minuscules, d’où l’utilisation du mode binaire. Les adresses bech32 de Bitcoin[^only-bc] peuvent en revanche être représentées uniquement par des chiffres et des majuscules. Le jeu alphanumérique en majuscules, plus restreint, encode chaque caractère sur moins de bits et permet donc de produire un QR code moins complexe.

Les adresses Bitcoin sont souvent utilisées dans des URI [BIP21][]. BIP21 exige formellement le format base58check, mais certains portefeuilles prenant en charge les adresses segwit natives, dont Bitcoin Core, acceptent aussi bech32. Le schéma BIP21 `bitcoin:` s’écrit de préférence en minuscules, mais BIP21 et la [RFC3986][] autorisent aussi les majuscules. Cela simplifie l’image obtenue, bien que dans ce cas notre bibliothèque ait produit deux images de mêmes dimensions.

![QR codes BIP21 et bech32 en minuscules et en majuscules](/img/posts/2019-05-bip21-bech32-qr-uc.png)
{:.center}

<div markdown="1" id="bip21-complications">

Les caractères `?` et `&`, nécessaires pour transmettre des paramètres supplémentaires dans une URI BIP21, sont absents du jeu de caractères en majuscules des QR codes. Seul le mode binaire peut les encoder. De plus, BIP21 précise que les noms des paramètres, tels que `amount` et `label`, sont sensibles à la casse. Leurs variantes en majuscules ne devraient donc pas fonctionner.

{:#qrcode-edit}
Les QR codes permettent toutefois de combiner plusieurs jeux de caractères. Utiliser cette possibilité est toujours au moins un peu plus efficace pour une chaîne qui commence ou se termine par une adresse bech32 en majuscules. Avec la longueur minimale d’une adresse bech32 (14 caractères), le gain d’efficacité du mode majuscules (31,25 %) dépasse le surcoût maximal d’un changement de mode (20 bits). Au moins deux encodeurs que nous connaissons, [libqrencode][] (C) et [node-qrcode][] (JavaScript), combinent automatiquement les jeux de caractères pour produire le QR code le moins complexe possible :

![QR code BIP21 et bech32 combinant plusieurs modes d’encodage](/img/posts/2019-05-bip21-bech32-qr-mixed.png)
{:.center}

</div>

Pour produire des QR codes plus petits et moins complexes, pensez à passer en majuscules les adresses bech32 et les caractères qui les jouxtent, lorsque c’est possible. Pour tout autre usage, écrivez les adresses bech32 entièrement en minuscules.

*Correction.* Une version précédente affirmait que les QR codes contenant des paramètres BIP21 devaient utiliser le mode binaire. Nadav Ivgi nous a [signalé][ivgi tweet] qu’il était possible de combiner plusieurs modes. Les deux derniers paragraphes en tiennent désormais compte.

[rfc3986]: https://tools.ietf.org/html/rfc3986#section-3.1
[ivgi tweet]: https://twitter.com/shesek/status/1131733590235131905
[node-qrcode]: https://github.com/soldair/node-qrcode#mixed-modes
[libqrencode]: https://fukuchi.org/works/qrencode/

[^only-bc]:
    Les adresses bech32 se composent d’un préfixe lisible par l’humain
    (HRP), tel que `bc`, d’un séparateur (toujours `1`) et d’une partie de
    données. Le séparateur et la partie de données appartiennent
    nécessairement au jeu *alphanumérique en majuscules* des QR codes.
    BIP173 autorise en revanche dans le HRP les signes de ponctuation
    suivants, qui ne font pas partie de ce jeu :

    ```
    !"#&'()';<=>?@[\]^_`{|}~
    ```

    Aucun des HRP bech32 de Bitcoin (`bc`, `tb`, `bcrt`) n’utilise ces
    caractères. À notre connaissance, aucune autre application ne les
    utilise non plus. Évitez toutefois de supposer dans votre code
    que les majuscules produisent toujours des QR codes plus petits
    pour des adresses bech32 étrangères à Bitcoin.
