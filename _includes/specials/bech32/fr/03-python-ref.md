Dans un [épisode précédent][bech32 easy], nous avons montré les quelques différences entre la création d’une sortie vers une ancienne adresse et celle d’une sortie vers une adresse segwit native. Nous vous avions simplement renvoyés vers les [bibliothèques de référence de bech32][bech32 reference libraries] en indiquant que vous obtiendriez deux valeurs. Cette semaine, nous détaillons l’utilisation de la bibliothèque de référence Python pour montrer le peu de travail nécessaire. Commençons par importer la bibliothèque :

```python3
>>> import segwit_addr
```

Les adresses bech32 comportent une partie lisible par l’humain (HRP) qui désigne le réseau auquel appartient l’adresse. Elle occupe les premiers caractères de l’adresse et le séparateur `1` la délimite de la partie contenant les données. Le réseau de test de Bitcoin utilise par exemple le préfixe `tb`, comme dans l’adresse tb1q3w[...]g7a. Dans notre code, nous utiliserons le préfixe `bc` du réseau principal de Bitcoin pour vérifier ensuite que les adresses analysées appartiennent au réseau attendu.

```python3
>>> HRP='bc'
```

Prenons trois adresses à vérifier, dont une devrait être acceptée et deux rejetées. Le [BIP173][] contient un ensemble complet de [vecteurs de test de référence][bip173 test vectors].

```python3
>>> good_address='bc1qd6h6vp99qwstk3z668md42q0zc44vpwkk824zh'
>>> typo_address='bc1qd6h6vp99qwstk3z669md42q0zc44vpwkk824zh'
>>> wrong_network_address='tb1q3wrc5yq9c300jxlfeg7ae76tk9gsx044ucyg7a'
```

On peut maintenant essayer de décoder chacune des adresses :

```python3
>>> segwit_addr.decode(HRP, good_address)
(0, [110, 175, 166, 4, 165, 3, 160, 187, 68, 90, 209,
     246, 218, 168, 15, 22, 43, 86, 5, 214])

>>> segwit_addr.decode(HRP, typo_address)
(None, None)

>>> segwit_addr.decode(HRP, wrong_network_address)
(None, None)
```

Si la première valeur renvoyée (la version du témoin) est `None`, l’adresse est invalide pour le réseau choisi. Il faut alors faire remonter une exception afin que le composant qui dialogue avec l’utilisateur puisse lui demander une adresse correcte. Si on obtient un nombre et un tableau, le décodage a réussi, la somme de contrôle est valide et la longueur se trouve dans l’intervalle autorisé.

La version du témoin doit être comprise entre 0 et 16. Vérifiez-le, par exemple avec `0 <= x <= 16`, puis convertissez-la en code d’opération de `OP_0` à `OP_16`. La valeur est 0x00 pour `OP_0` et va de 0x51 à 0x60 pour les codes de `OP_1` à `OP_16`. Ajoutez ensuite un octet qui indique combien d’octets pousser sur la pile (0x02 à 0x28 pour 2 à 40 octets), puis les octets des données. Le [code de Pieter Wuille][segwit addr to bytes] le fait de façon concise :

```python3
>>> witver, witprog = segwit_addr.decode(HRP, good_address)
>>> bytes([witver + 0x50 if witver else 0, len(witprog)] + witprog).hex()
'00146eafa604a503a0bb445ad1f6daa80f162b5605d6'
```

Vous obtenez ainsi le scriptPubKey complet. Vous pouvez l’utiliser dans une sortie d’une transaction et envoyer cette dernière. La taille des scriptPubKey bech32 pouvant varier de 4 à 42 octets virtuels, tenez compte de leur taille réelle dans votre code d’estimation des frais.

Vous pouvez utiliser d’autres langages que Python. Il existe aussi des bibliothèques de référence pour C, C++, Go, Haskell, JavaScript, Ruby et Rust. Le [BIP173][] décrit en outre bech32 avec suffisamment de précision pour qu’un programmeur puisse l’implémenter dans son langage préféré à l’aide des fonctions intégrées et de la bibliothèque standard de la plupart des langages.

**Autres nouvelles sur l’envoi vers bech32 :** BitGo a [annoncé][bitgo segwit] que son API prenait désormais en charge l’envoi vers des adresses bech32. L’annonce précise également les possibilités de réception. La plateforme d’échange Gemini a [apparemment][gemini reddit] ajouté la prise en charge de l’envoi vers bech32 cette semaine. Des utilisateurs indiquent qu’elle accepte aussi par défaut les dépôts vers des adresses bech32.

[bech32 easy]: /fr/newsletters/2019/03/19/#prise-en-charge-de-lenvoi-vers-bech32
[bech32 reference libraries]: https://github.com/sipa/bech32/tree/master/ref
[segwit addr to bytes]: https://github.com/sipa/bech32/blob/master/ref/python/tests.py#L30
[bitgo segwit]: https://blog.bitgo.com/native-segwit-addresses-via-bitgos-api-4946f2007be9
[gemini reddit]: https://www.reddit.com/r/Bitcoin/comments/b66n0v/psa_gemini_is_full_on_with_native_segwit_and_uses/
[bip173 test vectors]: https://github.com/bitcoin/bips/blob/master/bip-0173.mediawiki#Test_vectors
