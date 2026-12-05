Dans [le bulletin de la semaine dernière][Newsletter #40 bech32], nous avons utilisé la bibliothèque de référence Python de bech32 pour décoder une adresse en un scriptPubKey auquel envoyer un paiement. Un utilisateur peut toutefois saisir une adresse contenant une erreur. Le code proposé détectait cette erreur et empêchait de payer une mauvaise adresse. Bech32 peut aussi aider l’utilisateur à localiser l’erreur. Cette semaine, nous illustrons cette possibilité avec un [exemple de code JavaScript][Javascript sample code].

Le code utilise la syntaxe de Node.js pour charger les modules. La première étape consiste donc à le compiler sous une forme utilisable dans un navigateur. Pour cela, installons un outil de type [browserify][] :

```bash
sudo apt install node-browserify-lite
```

Compilons ensuite le code dans un fichier autonome :

```bash
browserify-lite ./segwit_addr_ecc.js --outfile bech32-demo.js --standalone segwit_addr_ecc
```

Puis incluons ce fichier dans notre HTML :

```html
<script src="bech32-demo.js"></script>
```

Nous avons inclus ce fichier dans la [version web][Newsletter #41 bech32] du bulletin. Pour suivre le reste de l’exemple, il vous suffit donc d’ouvrir la console de développement de votre navigateur. Commençons par vérifier une adresse valide. Comme la semaine dernière, il faut fournir l’identifiant du réseau lorsque l’on vérifie une adresse (`bc` pour le réseau principal de Bitcoin) :

```text
>> segwit_addr_ecc.check('bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4', 'bc')
error: null
program: Array(20) [ 117, 30, 118, … ]
version: 0
```

On obtient la version du témoin et le programme témoin, comme la semaine dernière. La version est renseignée et aucune erreur n’est signalée, ce qui indique que le décodage a réussi et que la somme de contrôle est valide.

Remplaçons maintenant un caractère de cette adresse et lançons de nouveau la vérification :

```text
>> segwit_addr_ecc.check('bc1qw508d6qejxtdg4y5r4zarvary0c5xw7kv8f3t4', 'bc')
error: "Invalid"
pos: Array [ 21 ]
```

Cette fois, le résultat contient une description de l’erreur (l’adresse est invalide parce qu’elle ne correspond pas à sa somme de contrôle) ainsi qu’une position. En superposant les deux adresses et en numérotant les caractères, on constate que la position 21 désigne l’emplacement exact de l’erreur :

```text
                   1x        2x
         0123456789012345678901
>> good='bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4'
>> typo='bc1qw508d6qejxtdg4y5r4zarvary0c5xw7kv8f3t4'
                              ^
```

Que se passe-t-il si l’on remplace un caractère supplémentaire dans l’adresse erronée ?

```text
>> segwit_addr_ecc.check('bc1qw508d6qejxtdg4y5r4zarvary0c5yw7kv8f3t4', 'bc')
error: "Invalid"
pos: Array [ 32, 21 ]
```

On obtient deux positions. La comparaison des adresses confirme que les deux caractères incorrects ont été localisés :

```text
                   1x        2x        3x
         012345678901234567890123456789012
>> good='bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4'
>> typo='bc1qw508d6qejxtdg4y5r4zarvary0c5yw7kv8f3t4'
                              ^          ^
```

La [démonstration interactive][interactive demo] de Pieter Wuille ajoute quelques lignes à ce code JavaScript pour surligner en rouge les caractères erronés à partir de leur position. Vous pouvez voir la fonction en consultant le code source de la page :

![Démonstration interactive bech32 avec l’adresse erronée ci-dessus](/img/posts/2019-04-bech32-demo.png)

La fonction `check()` ne peut localiser qu’un nombre limité d’erreurs. Au-delà, elle peut toujours détecter qu’une adresse contient une erreur, mais sans pouvoir indiquer où chercher. Elle déclare alors l’adresse invalide sans renvoyer de position :

```text
>> segwit_addr_ecc.check('bc1qw508z6qejxtdg4y5r4zarvary0c5yw7kv8f3t4', 'bc')
error: "Invalid"
pos: null
```

Si l’adresse présente un autre problème, le champ `error` contient un message plus précis, parfois accompagné de la position de l’erreur. Par exemple :

```text
>> segwit_addr_ecc.check('bc1zw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4yolo', 'bc')
error: "Invalid character"
pos: Array [ 43 ]
```

Le [code source][bech32 errors] contient la liste complète des erreurs.

Ce tutoriel s’est attardé sur les erreurs pour montrer combien il est facile de fournir un retour interactif aux utilisateurs qui saisissent des adresses bech32 sur une plateforme web. Essayez la [démonstration interactive][interactive demo] pour voir ce que vos utilisateurs pourraient obtenir avec cette fonctionnalité.

<script src="/misc/bech32-demo.js"></script>
[browserify]: http://browserify.org/
[javascript sample code]: https://github.com/sipa/bech32/tree/master/ecc/javascript
[interactive demo]: http://bitcoin.sipa.be/bech32/demo/demo.html
[bech32 errors]: https://github.com/sipa/bech32/blob/master/ecc/javascript/segwit_addr_ecc.js#L54
[newsletter #40 bech32]: /fr/newsletters/2019/04/02/#prise-en-charge-de-lenvoi-vers-bech32
[newsletter #41 bech32]: /fr/newsletters/2019/04/09/#prise-en-charge-de-lenvoi-vers-bech32
