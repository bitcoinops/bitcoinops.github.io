Certains utilisateurs de multisignatures, parmi lesquels de nombreuses plateformes d’échange et d’autres entreprises, [économisent sur les frais][bech32 fee savings] avec les adresses bech32 et bénéficient d’une meilleure protection contre une attaque appelée *collision de hachage*.

Toutes les adresses Bitcoin à signature unique courantes aujourd’hui résultent de la conversion d’une clé publique en une empreinte RIPEMD160 de 160 bits. En théorie, un attaquant pourrait générer une seconde clé publique qu’il contrôle et obtenir la même adresse en la hachant. Si la sortie de la fonction de hachage est parfaitement imprévisible, chaque clé publique essayée a une chance sur 2<sup>160</sup> de produire cette adresse avec une fonction de 160 bits comme RIPEMD160.

<!-- $ bitcoin-cli getmininginfo | jq .networkhashps
     65134463000474080000

    log2(65134463000474080000 * 60 * 60 * 5)
    79.95576417220315 -->

À titre de comparaison, au moment où nous écrivons, les mineurs de Bitcoin effectuent 2<sup>80</sup> opérations de hachage environ toutes les cinq heures. Le SHA256d qu’ils calculent diffère du hachage utilisé dans cette attaque par collision sur RIPEMD160. Leur matériel ne peut donc pas servir à cette tâche, mais le chiffre donne un ordre de grandeur de la capacité de calcul par force brute d’un système réel, à grands frais. À ce rythme, les 2<sup>159</sup> opérations nécessaires pour avoir 50 % de chances de réussir prendraient environ 25 millions de fois l’âge estimé de l’univers. <!-- 2**79 * 5 / 24 / 365.25 / 14e9 / 1e9 -->

Dans le cas d’adresses multisignatures, l’attaquant peut toutefois être l’une des parties qui participent à la création de l’adresse et donc influencer le choix final. Bob envoie par exemple sa clé publique à Mallory en s’attendant à ce qu’elle lui communique la sienne. Ils doivent ensuite insérer les deux clés publiques dans un modèle de script multisignature, le hacher pour en tirer une adresse, puis faire déposer des fonds à cette adresse.

Mallory peut prendre le modèle et la clé publique de Bob, y insérer l’une de ses clés à l’insu de Bob et hacher le script pour obtenir l’adresse. Elle connaît ainsi l’adresse que Bob acceptera avant de s’engager à utiliser cette clé publique. Elle peut ensuite comparer cette adresse à un ensemble d’adresses issues de scripts dont elle est l’unique bénéficiaire. Si deux adresses correspondent, Mallory communique la clé publique à Bob, attend le dépôt des fonds, puis les dérobe avec le script correspondant de son ensemble. Si elle ne trouve aucune correspondance, elle peut réessayer avec une autre clé publique, autant de fois que le permettent son temps et ses ressources.

Cette recherche ressemble à l’attaque par force brute décrite plus haut, qui avait une chance sur 2<sup>160</sup> de réussir par essai. La taille de l’ensemble d’adresses de Mallory change cependant la probabilité. S’il contient 100 adresses, chacune des clés publiques essayées a 100 chances sur 2<sup>160</sup> de réussir, puisqu’il suffit de correspondre à une seule adresse de l’ensemble.

Il s’agit d’une [attaque par collision][collision attack]. Plusieurs algorithmes permettent de privilégier le temps de calcul ou la mémoire. En règle générale, les chercheurs estiment que ce type d’attaque réduit la sécurité d’une fonction de hachage idéale à la racine carrée de son nombre de combinaisons, soit la moitié de sa taille en bits. On peut donc estimer la sécurité de RIPEMD160 à environ 80 bits dans ce contexte. C’est le nombre d’opérations que les mineurs de Bitcoin effectuent aujourd’hui toutes les cinq heures. Leur matériel ne convient pas à l’attaque. Concevoir et fabriquer suffisamment de matériel spécialisé pour trouver une collision en cinq heures pourrait coûter des milliards de dollars. Cette attaque reste possible en théorie et mérite l’attention des personnes qui conservent de grosses sommes en P2SH, surtout à mesure que le matériel spécialisé gagne en rapidité et baisse en prix. Des faiblesses de RIPEMD160 pourraient aussi permettre des variantes moins coûteuses.

Il est possible de concevoir des protocoles de configuration multisignature qui évitent ce problème et gardent une résistance aux collisions de 160 bits. Les développeurs de segwit ont toutefois [estimé][sipa collision resistance] qu’il valait mieux utiliser une fonction de hachage un peu plus longue pour P2WSH, l’équivalent segwit de P2SH, afin d’épargner aux utilisateurs ces préoccupations cryptographiques. En conséquence, P2WSH offre 256 bits de sécurité lorsqu’une seule partie intervient et 128 bits dans le pire cas lorsque plusieurs parties interviennent. Pour reprendre notre comparaison approximative, si 80 bits correspondent à cinq heures de minage de Bitcoin, 128 bits équivalent à 160 milliards d’années de minage. <!-- 128-80=48, 2**48 * 5 / 24 / 365 / 1e9 -->

Quelques précisions avant de conclure :

1. Il nous paraît peu probable que quelqu’un soit aujourd’hui en mesure d’effectuer l’attaque décrite, mais le risque ne peut pas être écarté.
2. L’attaque ne peut intervenir qu’à la création des adresses, même si le vol peut se produire longtemps après.
3. Elle ne s’applique qu’aux adresses multisignatures impliquant plusieurs parties. Une seule partie utilisant P2SH multisignature sur ses propres appareils de confiance, ou utilisant P2SH-P2WPKH à signature unique, n’est pas exposée à cette attaque.
4. L’attaque concerne les adresses P2SH-P2WSH encapsulées comme les adresses P2SH ordinaires. Pour écarter le risque, il faut passer aux adresses segwit natives (bech32) ou utiliser un protocole sûr d’échange de clés.

Les utilisateurs de multisignatures à plusieurs parties qui recherchent la meilleure sécurité devraient donc migrer vers les adresses P2WSH bech32 pour bénéficier de leur plus grande résistance aux collisions. À mesure que les utilisateurs opéreront cette migration, il deviendra encore plus important que les services prennent en charge l’envoi vers bech32 pour pouvoir leur envoyer des paiements.

[bech32 fee savings]: /fr/bech32-sending-support/#fee-savings-with-native-segwit
[sipa collision resistance]: https://gnusha.org/url/https://lists.linuxfoundation.org/pipermail/bitcoin-dev/2016-January/012205.html
[collision attack]: https://en.wikipedia.org/wiki/Collision_attack
