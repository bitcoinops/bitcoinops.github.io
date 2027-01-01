---
title: 'Bulletin Hebdomadaire Bitcoin Optech #436 : Revue Spéciale Année 2026'
permalink: /fr/newsletters/2026/12/18/
name: 2026-12-18-newsletter-fr
slug: 2026-12-18-newsletter-fr
type: newsletter
layout: newsletter
lang: fr
excerpt: >
  Ce neuvième bilan annuel de Bitcoin Optech revient sur les principales avancées de Bitcoin en 2026.
---
{{page.excerpt}} Il fait suite à nos bilans de [2018][yirs 2018], [2019][yirs 2019], [2020][yirs 2020], [2021][yirs 2021], [2022][yirs
2022], [2023][yirs 2023], [2024][yirs 2024] et [2025][yirs 2025].

## Sommaire

* Janvier
  * [BIP3 et les éditeurs BIP](#bipprocess)
  * [Négociation de fonctionnalités P2P](#featurenegotiation)
  * [Coffres avec co-signataires et politiques](#cosigners)
  * [Théorie des réseaux de canaux de paiement](#pcntheory)
  * [Diffusion privée des transactions](#privatebroadcast)
* Février
  * [Hornet Node](#hornet)
  * [Statistiques OP_RETURN](#opreturnstats)
  * [Atténuations des attaques par poussière](#dustdisposal)
  * [Extensions de descripteurs](#descriptors)
* Mars
  * [Espace de nonce nVersion](#nversion)
  * [Splicing, canaux taproot et engagements à frais nuls](#lnspecs)
  * [Argo, BLISK, PIPEs v2 et Binohash](#nosoftfork)
* Avril
  * [Payjoin](#payjoinadoption)
  * [Bourrage des messages onion et des canaux](#lnjamming)
  * [Cluster mempool](#clustermempool)
  * [MuSig2 imbriqué pour les nœuds LN](#kofnln)
  * [API C de Bitcoin Kernel](#kernelapi)
* Mai
  * [Filtres de blocs compacts](#filters)
  * [Empreinte des nœuds](#fingerprinting)
  * [Partage de l'ensemble UTXO en P2P](#utxosetsharing)
  * [Messages signés génériques BIP322](#bip322)
  * [Traversée de NAT par TCP hole punching](#holepunching)
* Juin
  * [Testnet5](#bip95)
* Juillet
  * [Vérification formelle](#formalverification)
  * [Agrégation de signatures inter-entrées](#cisa)
  * [Offres BOLT12](#offers)
* Août
  * [Relais des pointes de chaîne périmées](#staletiprelay)
  * [Binaires statiques de Bitcoin Core](#staticbinaries)
  * [Protection facultative contre le rejeu](#replayprotection)
  * [Mode maintenance de HWI](#hwi)
* Septembre
  * [Babilonia et Shielded Bitcoin](#privacyprotocols)
  * [Utreexo et SwiftSync](#utreexo)
* Octobre
  * [Contrats hors chaîne](#lngap)
  * [Sauvegardes de portefeuille et métadonnées](#walletbackups)
* Novembre
  * [Signature anti-exfiltration](#antiexfil)
  * [Reconstruction de blocs compacts](#compactblocks)
  * [Paiements des pools de minage](#miningpayouts)
  * [Stratum v2 et Mining IPC](#stratumv2)
* Décembre
  * [Conception de mise à niveau cryptographique](#cryptoupgrade)
* Résumés en vedette
  * [Divulgations de vulnérabilités](#vulns)
  * [Paiements silencieux](#silentpayments)
  * [Quantique](#quantum)
  * [Propositions de soft fork](#softforks)
  * [Ark](#ark)
  * [Versions majeures de projets d'infrastructure populaires](#releases)
  * [Bitcoin Optech](#optech)

---

## Janvier

{:#bipprocess}

- **BIP3 et les éditeurs BIP :** À la suite de la discussion qui a eu lieu [en 2025][yir25 bip3] sur la mise à jour du processus BIP,
  [BIP3][] a été [déployé][news388 bip3] en janvier, remplaçant BIP2. Entre autres changements, il réduit le nombre de statuts d'un BIP de
  neuf à quatre (Draft, Complete, Deployed et Closed), introduit une section de journal des modifications pour garder une trace des
  changements significatifs dans un BIP, et supprime le système de commentaires. En août, Luke Dashjr a été [retiré][news418 dashjr removal]
  de la liste des éditeurs BIP. En novembre, Mark "Murch" Erhardt a [remis en avant][news433 bip editors] une proposition visant à
  renouveler l'équipe des éditeurs BIP, citant un arriéré de soumissions en attente d'examen par les éditeurs. Erhardt préférait une équipe
  de trois éditeurs contribuant tous régulièrement et a ajouté que des volontaires pourraient servir pour une durée limitée. Au cours de la
  même discussion, plusieurs personnes se sont portées volontaires et l'éditeur BIP Olaoluwa Osuntokun a indiqué son intention de se retirer
  à la fin de l'année.

{:#featurenegotiation}

- **Négociation de fonctionnalités P2P :** Anthony Towns a [proposé][news386 feature] un unique message P2P `feature`, envoyé entre
  `version` et `verack`, pour annoncer et négocier des fonctionnalités optionnelles. Il est conçu pour permettre aux implémentations
  d'étendre le protocole P2P sans coordonner une augmentation de version. La proposition a été publiée sous la forme de [BIP434][] et
  [implémentée][news410 bip434] dans Bitcoin Core 32.1, qui n'annonce encore aucune fonctionnalité. Le [relais des pointes de
  chaîne périmées](#staletiprelay) s'appuie dessus, tout comme le brouillon [BIP333][] de Towns, qui [permet][news426 aliases] à chaque pair
  de
  choisir ses propres identifiants de type de message sur un octet pour le [transport P2P v2][topic v2 p2p transport].

{:#cosigners}

- **Coffres avec co-signataires et politiques :** Johan T. Halseth a [publié][news386 vault] un prototype de schéma de type [coffre][topic
  vaults] dont les co-signataires utilisent une version aveuglée de [MuSig2][topic musig] afin qu'ils apprennent le moins possible sur ce
  qu'ils signent. Avant de signer un retrait, les co-signataires exigent une preuve à divulgation nulle de connaissance que la transaction
  aveuglée possède le verrouillage relatif du coffre. Sigbash a [annoncé][news393 sigbash] une version de son service de co-signature
  utilisant MuSig2 et des preuves à divulgation nulle de connaissance pour appliquer la politique d'un utilisateur sans voir les
  transactions qu'il signe, et la proposition de [délégation de code de chaîne][yir25 ccdelegation] de l'an dernier a été [publiée][news392
  bip89] sous la forme de [BIP89][]. En octobre, Luke Carriere a [publié][news430 policies] un brouillon standardisant les politiques
  appliquées par les co-signataires afin que les portefeuilles et co-signataires de différentes conceptions puissent interopérer.

{:#pcntheory}

- **Théorie des réseaux de canaux de paiement :** René Pickhardt a [publié][news389 channel theory] une étude approfondie sur le Lightning
  Network intitulée "A Mathematical Theory of Payment Channel Networks". Dans ce travail, Pickhardt fournit un cadre géométrique pour
  analyser plusieurs phénomènes observables sur Lightning, tels que l'épuisement des canaux et les inefficacités de capital, et la manière
  dont ils sont interconnectés. Sur la base des conclusions tirées de son étude, Pickhardt a lancé une discussion sur la possibilité que le
  [protocole Ark][topic ark] soit davantage utilisé comme [usine à canaux][topic channel factories] pour améliorer l'efficacité de
  Lightning plutôt que comme solution de paiement pour l'utilisateur final (voir le [Bulletin #387][news387 channel factories]). Plus tard,
  en août, 8144225309 a publié une implémentation de SuperScalar, la conception d'usine à canaux de ZmnSCPxj (voir le [Bulletin
  #419][news419 superscalar]).

{:#privatebroadcast}

- **Diffusion privée des transactions :** Toujours en janvier, Bitcoin Core a [ajouté][news388 private] une option `privatebroadcast` qui
  envoie chaque transaction soumise via `sendrawtransaction` sur ses propres connexions Tor ou I2P de courte durée. Elle est conçue pour
  [dissimuler][topic transaction origin privacy] l'adresse IP de l'émetteur d'origine et rendre différentes transactions non corrélables.
  L'option a été publiée dans [Bitcoin Core 31.0][news402 core31], et [31.1][news413 private] a corrigé une nouvelle tentative de connexion
  qui pouvait contourner Tor. Des correctifs ultérieurs ont traité les fuites provenant de la manière dont les pairs se comportant mal
  étaient [déconnectés][news425 private] et des tentatives de diffusion [annulées][news426 private], et la fonctionnalité a été marquée
  comme expérimentale. En novembre, Abubakar Sadiq Ismail a [publié][news434 rebroadcast] à propos d'une attaque qui relie une adresse à un
  nœud via la rediffusion du portefeuille de Bitcoin Core, qui n'utilise pas la diffusion privée, et plusieurs PR proposent de limiter ce
  que le portefeuille rediffuse.

## Février

{:#hornet}

- **Hornet Node :** Toby Sharp a [annoncé][news391 hornet] une base de données UTXO hautement parallèle pour Hornet Node, le client
  expérimental de Sharp construit autour d'une spécification exécutable des règles de consensus de Bitcoin. Dans les benchmarks
  préliminaires de Sharp sur une machine à 32 cœurs avec 128 Go de RAM, Hornet Node a revalidé la chaîne du mainnet en 15 minutes, contre
  167 minutes pour Bitcoin Core 30.0. Les deux ont sauté les vérifications des scripts et des signatures. En avril, Sharp a [achevé][news402
  hornet] la spécification des règles de validation des blocs autres que l'exécution des scripts, laissée à un travail futur. À l'époque,
  elle comportait 34 règles, chacune formulée en anglais et vérifiée par sa propre fonction C++. Le code, qui n'était pas public en février,
  est maintenant [disponible][hornet gh]. Sharp espère qu'une spécification complète permettra éventuellement une [vérification
  formelle](#formalverification) que les clients Bitcoin la suivent.

{:#opreturnstats}

- **Statistiques OP_RETURN :** Après que Bitcoin Core 30.0 a [assoupli][yir25 opreturn] ses limites de relais par défaut sur les sorties
  OP_RETURN, Anthony Towns a [publié][news393 opreturn] en février des statistiques sur leur utilisation dans environ 20 000 blocs minés
  avant et après la sortie de cette version. Sur 24,4 millions de transactions comportant de telles sorties, 396 dépassaient l'ancienne
  limite de 83 octets, représentant
  0,44 % des données OP_RETURN, et 61 en avaient plus d'une. Deux propositions de consensus sur les données embarquées, BIP110 et SegData,
  sont couvertes dans le [résumé sur les soft forks](#softforks).

{:#dustdisposal}

- **Atténuations des attaques par poussière :** Bubb1es a [proposé][news391 dust disposal] une façon de se débarrasser des UTXO envoyés lors
  d'[attaques par poussière][topic output linking]. Les portefeuilles traitent généralement une sortie poussière en l'étiquetant ou en la
  verrouillant, mais ce marquage peut être perdu lorsqu'un portefeuille est restauré à partir de ses clés. Bubb1es a proposé à la place de
  rendre cet UTXO irrécupérable en créant une transaction dépensant toute sa valeur et comportant une sortie OP_RETURN. Plus tard, en mai,
  une spécification dédiée, [BIP451][], a été fusionnée pour définir une manière standardisée permettant aux portefeuilles d'éliminer
  correctement ces sorties (voir le [Bulletin
  #404][news404 bip451]). Le brouillon de BIP exige de dépenser l'UTXO poussière
  vers une unique sortie OP_RETURN de valeur nulle, toute la valeur de l'entrée étant payée en frais de transaction.

{:#descriptors}

- **Extensions de descripteurs :** Plusieurs extensions aux [descripteurs de sortie][topic descriptors] ont été proposées cette année. Craig
  Raw a [proposé][news387 sp desc] une nouvelle expression de descripteur de premier niveau `sp()` pour les [paiements silencieux][topic
  silent payments], spécifiée dans [BIP392][]. Il a également [proposé][news394 annot desc] une spécification pour ajouter des métadonnées
  utiles sous la forme d'annotations aux descripteurs dans [BIP393][]. Jean Pablo a [proposé][news419 rawtr] `rawtr()` pour exprimer
  directement une sortie P2TR par sa clé de sortie, ce qui a été spécifié dans [BIP394][]. NTL a [proposé][news423 unspend] une
  spécification pour rendre irrécupérable le keypath [taproot][topic taproot], tandis que João Dias a [proposé][news428 hash preim]
  d'ajouter une forme privée pour les fragments de hachage à [miniscript][topic miniscript]. Enfin, Raw a [proposé][news435 canon] un autre
  BIP pour définir une forme canonique permettant d'écrire un descripteur de manière déterministe.

<div markdown="1" class="callout" id="vulns">

## Résumé 2026 : Divulgations de vulnérabilités

En 2026, Optech a résumé plus de deux douzaines de divulgations de vulnérabilités, et plusieurs projets ont changé la manière dont ils
publient et divulguent les correctifs. Les grands modèles de langage (LLM) ont aussi aidé à trouver certains bogues.

_Remarque : Optech ne publie les noms des découvreurs de vulnérabilités que si nous pensons qu'ils ont fait un effort raisonnable pour
minimiser le risque de nuire aux utilisateurs. Nous remercions toutes les personnes mentionnées dans cette section pour leur perspicacité et
leur souci manifeste de la sécurité des utilisateurs._

En octobre, Bitcoin Core a [modifié][news429 policy] sa politique de sécurité pour les bogues qu'il classe comme facilement découvrables,
comme ceux trouvés avec une simple invite LLM. Il rétroporte désormais leurs correctifs vers chaque version maintenue et publie un avis en
même temps que les versions ponctuelles, plutôt que d'attendre la fin d'un embargo. Core Lightning a adopté une approche différente en août :
il a [publié][news420 cln embargo] la version 26.06.7 sous forme de binaires et retenu le code source pendant 14 jours, en s'appuyant sur
les [builds reproductibles][topic reproducible builds] pour une vérification ultérieure. Ses versions de sécurité [suivantes][news424 cln]
ont publié le code source immédiatement mais retenu temporairement certains tests.

L'examen assisté par IA a également produit de nombreux rapports. BTCPay Server 2.4.7 a [corrigé][news430 btcpay] 85 signalements du
programme OSS Scanner d'Anthropic. Le Project Loupe de Spiral a trouvé des bogues dans [LDK][news430 loupe] et [Bitcoin Core][news433
orphan], et son scanner a été utilisé pour [auditer][news415 coinswap] Coinswap. Les versions de sécurité sont aussi devenues fréquentes.
D'août à décembre, Eclair a publié huit versions ponctuelles avec des correctifs de sécurité ([0.14.2][yir eclair 0.14.2], [0.14.3][yir
eclair 0.14.3], [0.14.4 et 0.14.5][yir eclair 0.14.4], [0.14.6][yir eclair 0.14.6], [0.14.7 et 0.14.8][yir eclair 0.14.7], et
[0.14.9][news435 eclair]), BTCPay Server six ([2.4.2][news418 btcpay], [2.4.3][yir btcpay 2.4.3], [2.4.4][yir btcpay 2.4.4], [2.4.5][yir
btcpay 2.4.5], [2.4.6][yir btcpay 2.4.6], et [2.4.7][news430 btcpay]), Core Lightning cinq ([26.06.7][yir cln 26.06.7], [26.06.8][news424
cln], [26.06.9][yir cln 26.06.9], [26.06.10][yir cln 26.06.10], et [26.06.11][yir cln 26.06.11]), et LDK cinq ([0.2.5][yir ldk 0.2.5],
[0.2.6][yir ldk 0.2.6], [0.2.7][yir ldk 0.2.7], [0.2.8][yir ldk 0.2.8], et [0.2.9][news435 ldk release]). BTCPay Server 2.5.0 a
[signalé][news435 btcpay release] 181 rapports d'avis de sécurité fermés depuis la version précédente.

En janvier, Bitcoin Core a [averti][news387 migration] qu'une migration échouée d'un portefeuille hérité non nommé dans les versions 30.0 et
30.1 pouvait supprimer le répertoire du portefeuille, entraînant potentiellement une perte de fonds. La version 30.2 a [corrigé][news388
core] le bogue.

En mai, Niklas Gögge a [divulgué][news405 uaf] CVE-2024-52911, un bogue de type use-after-free dans la validation parallèle des scripts de
Bitcoin Core qui a été découvert par Cory Fields et corrigé dans 29.0. Un mineur pouvait faire planter des nœuds avec un bloc invalide
spécialement conçu, mais au prix de la preuve de travail. Toujours en mai, Chandra Pratap a [divulgué][news407 cln] qu'un message
d'ouverture de canal avec un txid de financement entièrement nul faisait planter Core Lightning. En juin, Nishant Bansal a
[divulgué][news411 lnd] que des messages de [gossip][topic channel announcements] avec un horodatage nul faisaient planter LND. Les deux
bogues LN ont été trouvés par fuzzing.

À la fin juillet, des attaquants ont volé des fonds provenant de portefeuilles dont les seeds avaient été [générées par des dispositifs
matériels de signature COLDCARD][news416 coldcard]. Galaxy Research a ensuite [attribué][galaxy coldcard] au bogue le vol d'au moins 1 778
BTC. Un changement de firmware en 2021 avait involontairement fait basculer la génération de seed du générateur matériel de nombres
aléatoires vers un générateur logiciel prévisible, laissant les seeds générées sans lancers de dés supplémentaires sur les appareils Mk2 et
Mk3 exécutant le firmware 4.0.1 à 4.1.9 avec environ 40 bits d'entropie au lieu de 128. Les seeds générées sur les appareils Mk4, Mk5 et Q
avant la publication du firmware corrigé le 31 juillet étaient plus difficiles à attaquer, mais restaient bien en dessous du niveau de
sécurité prévu. Plusieurs développeurs ont rapidement reproduit l'attaque avec l'aide de modèles d'IA. La mise à jour du firmware ne répare
pas une seed existante, les utilisateurs concernés doivent donc déplacer leurs fonds vers un nouveau portefeuille.

Toujours en juillet, Pratap a [divulgué][news416 cln] deux bogues d'épuisement de mémoire dans la manière dont Core Lightning gère le
gossip. En août, BTCPay Server 2.4.2 a [corrigé][news418 btcpay] une vulnérabilité critique qui exposait les fichiers d'identifiants LND à
des attaquants distants non authentifiés, qui l'ont utilisée pour voler des fonds. Plus tard ce même mois, Bastien Teinturier a
[divulgué][news419 lnd] que les versions de LND antérieures à 0.21.0 oubliaient un canal fermé coopérativement après une confirmation. Si
une réorganisation de bloc supprimait ensuite la transaction de fermeture, un pair pouvait confirmer une transaction d'engagement révoquée
et vider le canal sans être pénalisé. La divulgation et notre couverture initiale indiquaient que 0.20.0 incluait le correctif, mais un
rétroport a été [annulé][lnd 10523] avant 0.20.1, et le correctif n'a été publié pour la première fois que dans 0.21.0. Les utilisateurs des
versions 0.20 devraient mettre à jour leur logiciel.

De la fin août à novembre, plusieurs divulgations ont décrit des moyens pour un pair de faire planter un nœud LN, souvent sans même
nécessiter de canal :

- *Core Lightning :* Erick Cestari a [décrit][news421 cln] un flot de messages `ping` dont les réponses n'étaient jamais lues. Bansal a
  [signalé][news429 cln] un plantage causé par une annonce de canal nommant le même nœud aux deux extrémités, puis plus tard [un
  autre][news433 cln] provoqué par deux canaux partageant un même `channel_id`, dont une variante a été trouvée par Eugene Siegel.

- *Eclair :* Matt Morehouse a [divulgué][news425 eclair] deux bogues, trouvant le premier avec son fuzzeur smite et le second en demandant à
  un LLM de rechercher dans le code source des problèmes similaires. Cestari a [divulgué][news427 eclair] deux autres bogues dans
  l'ouverture de canal, le premier ayant été trouvé par Morehouse avec smite, et rorp a [divulgué][news432 eclair] un épuisement de mémoire
  via le message `start_batch`.

D'autres correctifs LN ont traité le vol par un pair ou un payeur malveillant. En octobre, LDK a [corrigé][news426 ldk] un bogue dans lequel
un pair qui se reconnecte pouvait prétendre à tort avoir manqué un engagement puis voler un [HTLC][topic htlc] transféré. Eclair a corrigé
un bogue des [paiements trampoline][topic trampoline payments] qui [permettait][news428 trampoline] à un HTLC sortant d'expirer après le
HTLC entrant, ainsi qu'un bogue de [splicing][topic splicing] dans lequel il [signait][news428 splice] une transaction invalide à partir de
données non vérifiées provenant de son pair. Toujours en octobre, [BOLT11][] a été [mis à jour][news428 bolt11] pour exiger exactement un
hash de paiement par facture après que des attaquants ont exploité LNP2PBot, dont l'analyseur de facture et le nœud LN choisissaient des
hashs différents à partir de la même facture. Le bot traitait les paiements effectués comme impayés, si bien que les attaquants étaient
payés deux fois.

En décembre, d'abord [Eclair][news434 eclair], puis [LDK][news435 ldk], ont corrigé la même attaque de splicing : un pair pouvait abandonner
un splice, négocier à nouveau la même transaction, puis diffuser plus tard un engagement révoqué issu de la première tentative dont le nœud
ne pouvait plus réclamer les HTLC. [Eclair 0.14.9][news435 eclair] et [LDK 0.2.9][news435 ldk release] ont chacun corrigé un autre bogue qui
pouvait permettre à un pair de canal d'utiliser un engagement révoqué pour voler la valeur des HTLC.

Bitcoin Core a publié sept avis en octobre et novembre. Les [trois premiers][news429 core] ont été publiés selon la nouvelle politique.
Ils portaient sur trois failles découvertes par Project Loupe, dont deux bogues d'épuisement de mémoire et un débordement de fichier
d'annulation jugé pratiquement inexploitable. Antoine Poinsot a ensuite [annoncé][news431 core] trois autres avis pour des bogues corrigés
dans 29.2 et 30.0 :
un bogue de haute gravité pouvant empêcher des mineurs de créer des modèles de blocs après une réorganisation, un bogue qui, sur certains
nœuds, accordait à tous les pairs entrants via [Tor][topic anonymity networks] les privilèges de la liste blanche et un bogue
permettant à un pair de bloquer le traitement d'un [bloc compact][topic compact block relay]. Enfin, Greg Sanders a [divulgué][news433
orphan] un bogue, signalé par
Project Loupe et indépendamment par stutxo, qui permettait à un pair d'empêcher temporairement un nœud de traiter des blocs et des
transactions.

À la fin octobre, LND a [atténué][news430 lnd] une vulnérabilité du noyau Linux en désactivant par défaut les écouteurs Multipath TCP, que
l'exploit distant démontré nécessite. Les opérateurs ont toujours besoin d'un noyau corrigé.

</div>

## Mars

{:#nversion}

- **Espace de nonce nVersion :** Matt Corallo a [proposé][news395 nversion] de réserver 24 bits du champ `nVersion` de l'en-tête de bloc
  comme espace d'extra nonce pour les mineurs, contre 16 auparavant. Cela permet au matériel de minage d'essayer 256 fois plus d'en-têtes
  avant d'avoir besoin de nouveau travail de son contrôleur. Certains appareils avaient déjà commencé à utiliser des bits de `nTime` à la
  même fin, ce qui peut déformer les horodatages des blocs. La proposition a été publiée sous la forme de [BIP323][], qui remplacerait
  [BIP320][] et laisse 5 bits pour la [signalisation de soft fork][topic soft fork activation]. Bitcoin Core [exclut][news409 bip323]
  désormais les bits réservés de son avertissement sur les soft forks inconnus.

{:#lnspecs}

- **Splicing, canaux taproot et engagements à frais nuls :** Le [splicing][topic splicing], qui permet aux pairs d'ajouter ou de retirer des
  fonds d'un canal sans fermer le canal, a été [fusionné][news398 splicing] dans la spécification LN en mars, à la suite des [progrès
  d'implémentation][yir25 lnsplicing] de l'année dernière. En mai, la spécification a ajouté les [canaux taproot simples][news404 taproot],
  qui utilisent MuSig2 pour rendre les fermetures coopératives plus petites et plus privées mais doivent rester [non annoncés][topic
  unannounced channels] dans l'attente d'une [mise à niveau du gossip][news429 gossip], ainsi que les [engagements à frais nuls][news404
  0fc], qui laissent le paiement des frais à une transaction enfant afin que les pairs n'aient plus à s'accorder sur un taux de frais. Core
  Lightning 26.04 a [activé][news402 cln] le splicing par défaut, LND 0.21.0-beta a [ajouté][news409 lnd] des canaux taproot simples prêts
  pour la production, et Eclair 0.14.0 a [pris en charge][news407 eclair] les trois, les engagements à frais nuls étant expérimentaux.

{:#nosoftfork}

- **Argo, BLISK, PIPEs v2 et Binohash :** Quatre propositions au début de l'année ont décrit des moyens d'appliquer des conditions de
  dépense plus riches sous les règles de consensus existantes. À la suite des [verrous brouillés][yir25 garbled] de l'an dernier, Liam Eagen
  et Ying Tong Lai ont [publié][news390 argo] Argo, une technique de brouillage sur des circuits arithmétiques qui, selon eux, permet des
  vérificateurs SNARK brouillés plus de 1 000 fois plus efficaces pour des contrats de type [BitVM][topic acc], bien que la construction de
  ces vérificateurs soit laissée à des travaux ultérieurs. Oleksandr Kurbatov a [présenté][news392 blisk] BLISK, qui compile une politique
  d'autorisation ET/OU en une seule clé publique, utilisant [MuSig2][topic musig] pour les portes ET et l'échange de clés Diffie-Hellman
  pour les portes OU. Une dépense nécessite une unique [signature schnorr][topic schnorr signatures], et seuls les signataires voient la
  politique. Misha Komarov a [décrit][news393 pipes] PIPEs v2, qui utilise le chiffrement de témoin pour ne révéler une clé privée que
  lorsqu'une condition est remplie, comme l'existence d'une preuve valide à divulgation nulle de connaissance. La clé provient d'une
  configuration distribuée conçue pour la garder secrète si au moins un participant est honnête. Komarov a qualifié le résultat de
  [covenant][topic covenants] binaire parce qu'il contrôle si une sortie peut être dépensée mais pas comment, et a [estimé][pipes cost]
  le coût de location de la puissance de calcul à environ 100 à 200 dollars par utilisation. Robin Linus a [présenté][news396 binohash]
  Binohash, une fonction de hachage
  pour Bitcoin Script avec environ 84 bits de résistance aux collisions. Elle combine le grinding de signatures par preuve de travail avec
  le comportement `FindAndDelete` de l'ancien `OP_CHECKMULTISIG` et, selon l'article, permet une introspection limitée des transactions.

<div markdown="1" class="callout" id="silentpayments">

## Résumé 2026 : Paiements silencieux

Les [paiements silencieux][topic silent payments], spécifiés dans [BIP352][], permettent à un destinataire de publier une adresse
réutilisable unique sans lier sur chaîne les paiements effectués vers elle. Plusieurs portefeuilles pouvaient déjà envoyer vers ces
adresses. En 2026, de nouvelles spécifications, un module libsecp256k1 et des serveurs de balayage plus rapides ont traité la partie la plus
difficile : la réception, qui nécessite de vérifier chaque transaction éligible pour y détecter un paiement.

BIP352 lui-même a reçu un changement de protocole. En février, Sebastian Falbesoner a [décrit][news392 kmax] comment un bloc rempli de
sorties vers un même destinataire pouvait demander plusieurs minutes de balayage à ce destinataire. Le BIP [limite][news395 kmax] désormais
une transaction à 2 323 sorties par groupe de destinataires, soit le plus grand nombre de sorties taproot pouvant tenir dans une transaction
standard, ce qui réduit le pire cas à quelques dizaines de secondes. La limite est théoriquement incompatible avec les versions précédentes,
mais aucun portefeuille existant n'était censé être affecté. Le BIP [avertit][news400 filter] aussi désormais les portefeuilles de continuer
à balayer après avoir trouvé une sortie qu'ils choisissent d'ignorer, comme de la poussière, car ils pourraient autrement manquer des
sorties ultérieures dans la même transaction.

Trois nouveaux BIP couvrent les sauvegardes de portefeuille et la dépense. Le [BIP392][news396 descriptor] de Craig Raw définit les
[descripteurs][topic descriptors] `sp()`, et son [BIP393][news400 annotations] permet à n'importe quel descripteur de transporter des
indices de récupération, comme la hauteur de bloc à partir de laquelle le balayage doit commencer. Le [BIP376][news401 psbt], de nymius,
ajoute les champs [PSBT][topic psbt] nécessaires pour dépenser des sorties de paiements silencieux, en complément des champs de [BIP375][]
pour les créer.

En juillet, la bibliothèque `libbitcoinkernel` de Bitcoin Core a [commencé à exposer][news414 kernel] les données d'entrée dont les
programmes externes ont besoin pour balayer les paiements silencieux, leur évitant d'analyser eux-mêmes les transactions brutes. Plus tard
ce même mois, libsecp256k1 a [fusionné][news415 libsecp] un module de paiements silencieux pour l'envoi et pour le balayage par des nœuds
complets, qui a été [publié][news417 libsecp] dans la version 0.8.0. Bitcoin Core l'a ensuite [utilisé][news425 core] pour commencer sa
propre implémentation de BIP352 et a rapidement [corrigé][news426 core] un bogue qui aurait pu lui faire manquer des paiements. Les
utilisateurs ne peuvent pas encore envoyer ou recevoir de paiements silencieux avec Bitcoin Core : les PR pour [l'envoi][core sp send] et
[la réception][core sp receive] étaient encore ouvertes à la mi-décembre.

La prise en charge par les portefeuilles a progressé tout au long de l'année :

- *Envoi :* [Nunchuk][news393 nunchuk], un [plugin Electrum][news419 electrum], et le [SDK Breez][news432 breez] ont ajouté la prise en
  charge du paiement vers des adresses de paiements silencieux.

- *Réception :* Sparrow a [ajouté][news410 sparrow] des portefeuilles de réception, y compris pour des dispositifs matériels de signature
  isolés de tout réseau, après avoir [ajouté][news397 sparrow] la prise en charge de BIP375 plus tôt dans l'année. [Ibis Wallet][news428
  ibis sp]
  a également ajouté la réception, et Bull Bitcoin Mobile a [ajouté][news432 bull sp] l'envoi et la réception expérimentaux.

- *Balayage :* Le serveur Frigate, [couvert][news389 frigate] en janvier, balaie pour le compte des portefeuilles et a [gagné][news401
  frigate] la prise en charge de davantage de types de GPU. Les portefeuilles de réception de Sparrow s'appuient sur lui. Le serveur doit
  recevoir la clé de balayage du portefeuille, son opérateur peut donc voir les paiements entrants mais ne peut pas les dépenser. Un scanner
  distinct, [spscand][news432 spscand], permet aussi au plugin Electrum de recevoir des paiements et peut balayer en utilisant le propre
  nœud de l'utilisateur.

La recherche s'est poursuivie sur les cas plus difficiles. Rob Segers a [mesuré][news422 light] la quantité de données que des clients
légers doivent télécharger pour effectuer eux-mêmes le balayage. Avec la conception actuelle du serveur BlindBit, ils téléchargent plus de
deux fois plus de données que s'ils utilisaient des [filtres de blocs compacts][topic compact block filters] couvrant uniquement les sorties
taproot. En échange, ils n'obtiennent aucun faux positif et n'ont pas besoin de télécharger un bloc complet à chaque fois qu'ils trouvent
une correspondance. average_gary a [proposé][news421 coinbase] de payer les mineurs vers des adresses de paiements silencieux directement
depuis la transaction coinbase. Oleksandr Kurbatov a [décrit][news429 multiparty] comment des signataires utilisant [MuSig2][topic musig] ou
[FROST][topic threshold signature] pourraient envoyer conjointement un paiement silencieux, ce que BIP352 ne recommande pas car il lui
manque une preuve de sécurité. Un article contenant des preuves est en cours de revue interne.

</div>

## Avril

{:#payjoinadoption}

- **Payjoin :** Armin Sabouri a [analysé][news399 payjoin] comment des différences entre les portefeuilles du payeur et du destinataire
  peuvent permettre à un observateur de répartir les entrées et les sorties d'une transaction [payjoin][topic payjoin] par propriétaire et
  potentiellement de retrouver le montant du paiement. [BIP77][], la version asynchrone du protocole, a été [mis à jour][news409 bip77] pour
  spécifier comment un destinataire répond à un payeur qui ne prend en charge que le [BIP78][] d'origine. Payjoin Dev Kit a
  [publié][news419 pdk] sa première version stable avec les deux protocoles, et Bull Bitcoin a [rendu][news432 bull] payjoin par défaut pour
  les ordres d'échange depuis son portefeuille mobile. BTCPay Server a [supprimé][news435 btcpay] sa prise en charge de BIP78, citant un
  risque de paiements en double et le passage des portefeuilles à BIP77.

{:#lnjamming}

- **Bourrage des messages onion et des canaux :** En avril, Erick Cestari a [décrit][news402 jamming] comment des attaquants pouvaient
  saturer les [messages onion][topic onion messages], que les nœuds relaient gratuitement, en inondant le réseau jusqu'à ce que les pairs
  atteignent leurs limites de débit et abandonnent les messages légitimes. Cestari a examiné quatre atténuations, allant de frais initiaux à
  des limites de débit permettant de remonter le spam jusqu'à sa source. La spécification LN a ensuite [ajouté][news416 bit] un bit de
  fonctionnalité pour les nœuds qui n'acceptent les messages onion que de la part de pairs de canal. Pour le [bourrage de canaux][topic
  channel jamming attacks], LND a [implémenté][news428 lnd] une version expérimentale, ne journalisant que les événements, du schéma de
  réputation [simulé][yir25 channeljamming] l'an dernier, et Antoine Riard a [proposé][news418 cmtc] un contrat qui facturerait des frais en
  fonction de la durée pendant laquelle un paiement est retenu.

{:#clustermempool}

- **Cluster mempool :** Avril a aussi vu la [publication][news402 core31] de Bitcoin Core 31.0 avec la conception [cluster mempool][topic
  cluster mempool] dont l'implémentation avait été achevée [l'an dernier][yir25 clustermempool]. La version remplace les limites d'ancêtres
  et de descendants par des limites par défaut de 64 transactions et 101 000 vbytes par cluster de transactions connectées, supprime le
  [CPFP carve out][topic cpfp carve out], n'accepte les remplacements que s'ils améliorent le diagramme de taux de frais du mempool, et
  [étend][news386 1p1c] le relais de packages un-parent-un-enfant de parents payant en dessous du taux minimal de frais de relais à des
  transactions qui ne sont pas [TRUC][topic v3 transaction relay]. Chaque cluster est ordonné par l'algorithme de [linéarisation en forêt
  couvrante][news386 sfl] de Pieter Wuille, avec un [modèle de coût][news395 cost] utilisé pour borner le temps CPU dépensé. Dans Bitcoin
  Core 32.1, Anthony Towns a [remplacé][news418 ratelimit] les limites de débit par pair sur les annonces de transactions par une limite
  globale dont l'arriéré est ordonné par les règles de cluster mempool, et Abubakar Sadiq Ismail a [ajouté][news420 estimator] un estimateur
  de frais basé sur le mempool qui utilise les taux de frais par morceau et qui, par défaut, ne peut que réduire les estimations existantes.

{:#kofnln}

- **MuSig2 imbriqué pour les nœuds LN :** ZmnSCPxj a [proposé][news401 musigln] de tirer parti de [MuSig2][topic musig] imbriqué pour créer
  des nœuds Lightning multisignatures k-sur-n. La proposition modifierait les spécifications BOLTs afin de permettre aux nœuds de créer des
  clés de révocation sans utiliser de shachain, qui n'est pas adapté aux schémas multisignatures k-sur-n. ZmnSCPxj a noté le compromis selon
  lequel les pairs de canal du nœud devraient stocker des clés de révocation individuelles au lieu de la représentation compacte en
  shachain, triplant ainsi l'espace disque nécessaire à l'historique des canaux. Comme MuSig2 imbriqué est un protocole n-sur-n, ZmnSCPxj a
  ajouté que le seuil k-sur-n pourrait provenir de FROST, spécifié dans [BIP445][news435 FROST] en décembre, dont le protocole de signature
  est similaire à celui de MuSig2.

{:#kernelapi}

- **API C de Bitcoin Kernel :** À la suite de l'introduction des API `bitcoinkernel` [en 2025][yir2025 c api], plusieurs ajouts ont été
  apportés à la bibliothèque. Une PR a [ajouté][news390 header api] des méthodes pour la manipulation et la validation des en-têtes de
  blocs, tandis qu'une PR de suivi a [étendu][news401 header ser] l'API pour la sérialisation des en-têtes. Les développeurs ont
  [ajouté][news398 timelock api] des interfaces pour accéder aux champs de [timelock][topic timelocks] et pour effectuer des vérifications
  indépendantes du contexte des [blocs][news400 cont free blocks] et des [transactions][news404 cont free trans]. Les API ont été étendues
  pour prendre en charge la [récupération des ancêtres par hauteur de bloc][news403 ancestor] et pour exposer la [pile de witness et le
  `scriptSig`][news414 witness] de chaque entrée de transaction. Notamment, [Floresta 0.9.0][news401 floresta] a remplacé
  libbitcoinconsensus par Bitcoin Kernel pour une validation des scripts environ 15 fois plus rapide.

## Mai

{:#filters}

- **Filtres de blocs compacts :** Csaba Purszki a [proposé][news403 fuse] les filtres binary fuse, qui répondent à chaque requête en temps
  constant, comme alternative aux ensembles codés Golomb-Rice que [BIP158][] spécifie pour les [filtres de blocs compacts][topic compact
  block filters]. Des benchmarks préliminaires sur des blocs mainnet ont montré des requêtes 6 à 80 fois plus rapides au prix d'une bande
  passante légèrement plus élevée. Optout a ensuite [demandé des retours][news420 range] sur les filtres par plage de blocs, chacun
  construit à partir des scripts d'une plage de blocs, de sorte qu'un client ne récupère les filtres de blocs individuels que pour les
  plages qui correspondent. Dans des simulations préliminaires, des plages de 256 blocs réduisaient la taille totale des téléchargements
  d'environ 70 % à 80 % pour des scripts avec peu de transactions.

{:#fingerprinting}

- **Empreinte des nœuds :** Naiyoma a [publié][news404 fingerprinting] des correctifs candidats pour l'[attaque][yir25 fingerprinting] qui
  identifie un même nœud sur plusieurs réseaux, comme IPv4 et [Tor][topic anonymity networks], en comparant les horodatages dans ses
  messages `addr`. Bitcoin Core cesse de partager des adresses avec des horodatages vieux de plus de 30 jours, donc rendre les horodatages
  plus récents pourrait maintenir la circulation des adresses de nœuds partis, et les rendre plus anciens pourrait faire tomber les adresses
  trop tôt. Daniela Brozzoni a [suggéré][fingerprinting reply] de conserver les vrais horodatages pour les adresses du réseau du demandeur
  et de faire vieillir aléatoirement les autres, ce que Naiyoma a soutenu. Bitcoin Core a ensuite [corrigé][news432 port] une fuite
  distincte qui pouvait révéler le port d'écoute en clearnet d'un nœud à un pair Tor ou I2P malveillant.

{:#utxosetsharing}

- **Partage de l'ensemble UTXO en P2P :** En mai, Fabian Jahr a [proposé][news405 utxoshare] un projet de BIP permettant à un nouveau nœud
  utilisant [assumeUTXO][topic assumeutxo] de télécharger son instantané de l'ensemble UTXO depuis des pairs plutôt que depuis une source
  externe. L'instantané est divisé en morceaux dont le nœud vérifie les hachages par rapport à une racine merkle qu'il connaît, de sorte que
  les morceaux peuvent être récupérés auprès de plusieurs pairs et vérifiés à leur arrivée. Le brouillon négocie désormais ses messages en
  utilisant [BIP434](#featurenegotiation). Séparément, l-henri a [publié][news434 stark] une preuve STARK succincte destinée à montrer qu'un
  instantané plus récent résulte de la réexécution des blocs au-dessus d'un instantané dont Bitcoin Core code en dur le hash, sans vérifier
  les scripts ni les signatures.

{:#bip322}

- **Messages signés génériques BIP322 :** Oliver Gugger a [proposé][news406 bip322] des changements à [BIP322][topic generic signmessage],
  le brouillon de 2018 permettant à un portefeuille de signer un message pour n'importe quel script qu'il pourrait dépenser. La mise à jour
  [fusionnée][news405 bip322] introduit des changements incompatibles, en préfixant chaque signature par sa variante et en incluant des
  informations d'UTXO dans les [preuves de fonds][topic proof of reserves] afin que leurs témoins puissent être validés hors ligne. Elle
  spécifie également une signature basée sur PSBT avec un champ permettant aux dispositifs de signature d'afficher le message. Le BIP a été
  promu à Complete, et l'[application Bitcoin de Ledger][news435 ledger] ainsi que [Passport Core][news435 passport] ont ensuite ajouté la
  prise en charge.

{:#holepunching}

- **Traversée de NAT par TCP hole punching :** 0xB10C a [suggéré][news406 holepunch] le TCP hole punching. Deux nœuds derrière des
  routeurs domestiques ouvrent des connexions l'un vers l'autre au même moment de sorte que chaque routeur laisse passer le trafic de
  l'autre. Cela faisait suite à des données indiquant que [l'activation][news365 natpmp] du transfert de port automatique par défaut dans
  Bitcoin Core 30.0 n'avait pas rendu beaucoup plus de nœuds domestiques joignables. Davantage de nœuds honnêtes joignables pourraient
  rendre plus difficile pour des attaquants d'[éclipser][topic eclipse attacks] un nœud. 0xB10C a plus tard [exploré][news430 holepunch] une
  conception ne nécessitant aucun coordinateur tiers.

<div markdown="1" class="callout" id="quantum">

## Résumé 2026 : Quantique

Les signatures de Bitcoin ne sont sûres que tant que personne ne peut calculer une clé privée à partir de sa clé publique. Un ordinateur
quantique suffisamment puissant pourrait le faire, permettant le vol de toutes les pièces dont la clé publique est connue. Les travaux sur
la [résistance quantique][topic quantum resistance] cette année ont [continué][yir25 quantum] à traiter des schémas de signature
post-quantiques que Bitcoin pourrait utiliser, des types de sorties qui les porteraient, et de ce qui devrait arriver aux pièces qui ne
migrent pas. En décembre, la crainte que des progrès en cryptanalyse puissent affaiblir les signatures actuelles de Bitcoin sans ordinateur
quantique a conduit neuf développeurs, qui ont dit ne connaître aucune attaque concrète, à faire des signatures post-quantiques leur
priorité absolue.

- *Schémas de signature :* Une grande partie des travaux s'est concentrée sur les signatures basées sur le hachage, dont la sécurité repose
  uniquement sur une fonction de hachage telle que SHA256. L'[évaluation][news386 hash] de Mikhail Kudinov et Jonas Nick, publiée à la fin
  de l'année dernière, a trouvé des moyens de les réduire mais aucun moyen efficace de dériver des clés publiques enfants à partir de clés
  publiques parentes, ni de schémas multisignatures ou à seuil pratiques. Les plus petites signatures basées sur le hachage sont à état, et
  un signataire qui perd son état, par exemple en restaurant une sauvegarde, peut réutiliser une clé à usage unique et permettre à un
  observateur de forger des signatures. Le [SHRINCS][news391 shrincs] de Nick signe avec état en fonctionnement normal et retombe sur des
  signatures sans état plus grandes lorsque son état a peut-être été perdu. Son [brouillon de BIP][news421 shrincs] (depuis assigné au
  BIP363) spécifie des signatures à état commençant à 548 octets et un mécanisme de secours sans état de 5 777 octets, contre 64 octets pour
  schnorr. SHRINCS a également reçu une [bibliothèque][news419 libshrincs] avec des preuves vérifiées par machine de son composant de
  signature à usage unique et une première [analyse de sécurité][news434 shrincs]. [SHRIMPS][news399 shrimps] est une conception apparentée
  pour des clés utilisées depuis plusieurs dispositifs.

  Conduition a [rapporté][news391 slhdsa] qu'une vérification optimisée de signatures basées sur le hachage SLH-DSA avait des performances à
  peu près comparables, sous charge, à la vérification schnorr monothread. Des développeurs ont [comparé][news412 lattice] les schémas basés
  sur le hachage à des schémas plus compacts fondés sur les réseaux euclidiens, tels que [Falcon][news391 falcon], et Conduition a
  [écrit][news399 isogeny] que les
  schémas basés sur les isogénies sont encore plus petits et pourraient préserver la dérivation de style BIP32. Pieter Wuille a
  [décrit][news412 bop2] BoP-2, qui combine schnorr avec un schéma post-quantique de sorte que quelqu'un qui casse l'un ou l'autre ne puisse
  pas modifier la signature combinée. Conduition a [listé][news434 stack] des options pour des signatures dépassant la limite de 520 octets
  des éléments de pile de Script, que même la plus petite signature SHRINCS dépasse. Pour compenser la taille des signatures, remix7531 a
  [benchmarqué][news412 stark] l'agrégation de nombreuses vérifications de signatures en une preuve STARK unique, et Conduition a
  [esquissé][news425 snark] la compression des signatures post-quantiques d'un bloc en un SNARK unique. Conduition a aussi [conçu][news403
  hd] des portefeuilles de style BIP32 dérivant des clés de secours SPHINCS aux côtés de clés secp256k1.

- *Types de sorties :* [BIP360][] a été [publié][news393 p2mr], spécifiant pay-to-merkle-root (P2MR), un type de sortie semblable à taproot
  mais sans dépense keypath. Ses sorties s'engagent sur la racine merkle d'un arbre de scripts et non sur une clé publique, de sorte qu'une
  sortie ne révèle elle-même aucune clé publique. Protéger les clés révélées pendant la dépense nécessite toujours un schéma de signature
  post-quantique. Ethan Heilman a [proposé][news395 agility] que les scripts P2MR incluent un algorithme de signature de secours plus
  coûteux au cas où le principal serait cassé. Wuille a [répondu][news395 limits] que Bitcoin dans son ensemble dépend de chaque schéma de
  signature adopté à grande échelle, de sorte que le passage à un nouveau exige finalement de désactiver l'ancien. Antoine Poinsot a
  [soutenu][news403 pqout] un type de sortie post-quantique simple, afin que le fait de laisser les utilisateurs migrer n'attende pas la
  décision de désactiver ou non les dépenses vulnérables au quantique.

  Wuille a [soutenu][news412 trigger] qu'un type de sortie conservant des dépenses bon marché sur courbe elliptique offre une résistance
  quantique peu claire à moins que les utilisateurs n'aient confiance dans le fait que ces dépenses seront désactivées, et a proposé
  d'écrire cette attente dans le consensus avec un déclencheur. Le déclencheur désactive les dépenses sur courbe elliptique de ce type dès
  que quelqu'un dépense depuis une clé publique générée de sorte que personne ne connaisse sa clé privée. Wuille a écrit que le déclencheur
  n'est pas censé se produire et que, puisque les utilisateurs doivent toujours être préparés à une désactivation, un soft fork ultérieur
  désactivant ces dépenses ne pourrait pas être considéré comme confiscatoire. Un second mécanisme permettrait à une majorité de hashrate de
  déclencher la désactivation.

  La [comparaison][news417 pqout] de Wuille des types de sorties candidats a favorisé le déploiement de deux d'entre eux. P2TRv2, un type
  semblable à taproot avec ces déclencheurs, conserverait les coûts de transaction actuels pour faciliter la migration avant l'existence
  d'un ordinateur quantique suffisamment puissant. Un type à plus long terme basé sur P2MR avec un [nouveau style de witness][news417 pqwit]
  permettrait de tarifer indépendamment les dépenses sur courbe elliptique et les dépenses post-quantiques. Conduition a [soutenu][news421
  pqout] que l'association de P2TRv2 avec l'[agrégation de signatures inter-entrées](#cisa) donnerait aux utilisateurs une incitation sur
  les frais à migrer, mais plusieurs développeurs ont [préféré][news425 pqout] ne pas regrouper les deux.

- *Pièces non migrées :* Un recensement de duncan0k a [trouvé][news434 census] 35,6 % de la valeur de l'ensemble UTXO dans des sorties dont
  la clé publique ou le script sont déjà sur chaîne. Tadge Dryja a [décrit][news434 framework] un dilemme dans la récupération des pièces
  dont les propriétaires ne sont pas préparés. Exiger la preuve d'un secret contrôlant à lui seul les pièces, tel qu'une seed BIP32, détruit
  les pièces qui n'en dérivent pas, y compris chaque sortie antérieure à l'existence de BIP32. Accepter des informations qui n'ont
  simplement pas été publiées, comme la clé publique derrière une adresse hachée, permet à toute personne avec qui le propriétaire a partagé
  ces informations de voler les fonds.

  Jameson Lopp a [examiné][news408 game] les incitations des acteurs du marché si un attaquant obtenait soudainement de grandes quantités de
  bitcoin, et la proposition [Hourglass][news395 hourglass] mise à jour vise à limiter cet impact en autorisant une dépense P2PK par bloc
  qui retire au plus un bitcoin de sa sortie. [BIP361][] a été [publié][news402 bip361], décrivant une première phase qui interdit l'envoi
  vers des adresses vulnérables au quantique et une seconde dans laquelle les dépenses ECDSA et schnorr doivent également satisfaire à un
  protocole de secours sûr face au quantique. Olaoluwa Osuntokun a [implémenté][news403 recovery] un mécanisme longtemps discuté pour un tel
  secours, une preuve zk-STARK qu'une clé a été dérivée d'une seed BIP32, qu'un attaquant ayant calculé seulement la clé privée ne pourrait
  pas produire.

  Shinobi a [proposé][news417 layered] d'accepter n'importe laquelle de plusieurs méthodes de récupération pour les adresses hachées,
  puisqu'aucune méthode unique ne couvre toutes les façons dont les clés ont été générées. Le [DropKick][news421 dropkick] de Conduition
  fait en sorte que les utilisateurs s'engagent sur une clé post-quantique avant de révéler leur preuve de propriété, et le [QSAVE][news430
  qsave] de James Tagg enverrait les pièces non migrées dépensées sans second facteur vers des sorties de récupération au lieu de les
  détruire. D'autres idées comprenaient le [proof-of-decay][news430 decay] de bitKingAE, qui réduit progressivement la valeur des sorties
  exposées qui ne sont pas déplacées, et l'[expérience de pensée][news434 landmines] de Cory Fields dans laquelle toute personne dépensant
  une sortie héritée doit déposer une garantie qu'un propriétaire préparé pourrait réclamer.

- *Autres protocoles :* Osuntokun a [présenté][news408 bip324] des options pour une mise à niveau post-quantique du transport chiffré
  [BIP324][], qui ne nécessiterait pas de changement de consensus, et a [analysé][news408 ln] LN couche par couche, concluant qu'il devrait
  probablement abandonner sa clé de nœud unique. Ahmet Kurt a [proposé][news424 pqln] PQLN, qui met à niveau les couches hors chaîne de LN
  et laisse ses parties sur chaîne à un changement de consensus.

En décembre, neuf développeurs ont [déclaré][news434 statement] que rendre des signatures post-quantiques disponibles dans Bitcoin était
leur priorité absolue. La déclaration attribuait le calendrier accéléré à des événements récents, notamment des découvertes que des
laboratoires d'IA ont décrites comme des faiblesses dans les mathématiques sous-jacentes à certaines cryptographies largement utilisées et
que des agences gouvernementales ont citées pour appeler à un passage plus rapide à la cryptographie post-quantique. Les signataires ont
écrit qu'ils n'avaient connaissance d'aucune attaque concrète et ne disposaient d'aucune information non publique. Ils entendent rédiger
d'ici fin janvier 2027 des propositions pour un schéma de signature, son intégration dans Script et au moins un nouveau type de sortie.

Quatre jours après la déclaration, ses signataires et un autre développeur ont publié une conception de haut niveau (voir [Conception de
mise à niveau cryptographique](#cryptoupgrade)) dont la préoccupation immédiate n'est pas un ordinateur quantique mais l'érosion de la
confiance dans secp256k1 à la suite de ces rapports. Dans sa version initiale, elle utilisait un type de sortie de style P2MR, SHRINCS
comme schéma de signature de long terme, et un déclencheur sur ses dépenses sur courbe elliptique, qui utilisent la courbe plus grande
P-521. Le déclencheur ne se serait appliqué qu'au nouveau type de sortie, et les auteurs ont écrit qu'en tant que groupe, ils ne prennent
pas position sur le gel ou la destruction des pièces vulnérables. Après de nombreuses objections, le groupe a abandonné le déclencheur dans
une [révision][waystone] publiée le 17 décembre. La conception et de nombreuses propositions alternatives faisaient encore l'objet de
discussions actives au moment de la rédaction.

</div>

## Juin

{:#bip95}

- **Testnet5 :** En juin, Pol Espinasa et Fabian Jahr ont [proposé][news409 testnet5] testnet5 pour remplacer [testnet4][topic testnet].
  L'exploitation persistante de l'exception de testnet4 autorisant des blocs à difficulté minimale après de longues pauses provoquait de
  fréquentes petites réorganisations. Le [BIP95][] qui en résulte supprime l'exception, augmente la difficulté minimale d'environ un facteur
  d'un million, et applique les règles proposées de [nettoyage du consensus][topic consensus cleanup] de BIP54 dès le bloc 1 afin que les
  mineurs puissent tester les logiciels par rapport à elles. Anthony Towns a [mis en place][news431 testnet5] un pool public pour miner le
  bloc genesis, qui s'engage sur un hash de bloc mainnet afin que personne ne puisse miner des blocs à l'avance. Le bloc a été
  [miné][news432 testnet5] en novembre, et [Rust Bitcoin][news433 rust] ainsi que [Sparrow][news435 sparrow] ont ensuite ajouté la prise en
  charge.

<div markdown="1" class="callout" id="softforks">

## Résumé 2026 : Propositions de soft fork

Ce résumé couvre les propositions de changement de consensus de l'année autres que les propositions post-quantiques, qui se trouvent dans le
[résumé quantique](#quantum), et l'agrégation de signatures inter-entrées, qui fait l’objet d’une [section distincte](#cisa).

- *Nettoyage du consensus :* La proposition de [nettoyage du consensus][topic consensus cleanup] ([BIP54][]) a été [implémentée][news392
  inquisition] dans Bitcoin Inquisition et est appliquée dès le bloc 1 sur [testnet5](#bip95). Antoine Poinsot a [démontré][news403 slow]
  sur [signet][topic signet] le type de blocs lents à valider qu'elle empêche. Les modèles de blocs de Bitcoin Core [suivent][news422
  template] désormais ses deux règles d'horodatage, et libbitcoin a [implémenté][news434 bip54] l'ensemble complet des règles.

  La discussion a [continué][news391 bip54] sur la règle fixant le `nLockTime` de la transaction coinbase, dont certains craignaient qu'elle
  ne prenne de l'espace de nonce potentiel aux mineurs, et sur la règle rendant invalides les transactions dont la taille sans witness est
  de 64 octets. Jeremy Rubin a [décrit][news408 64byte] des utilisations possibles pour de telles transactions et a [proposé][news412
  merkle] à la place de rendre invalides les blocs dont l'arbre merkle contient un nœud interne avec une préimage qui pourrait être analysée
  comme telle. Plusieurs réponses ont préféré la règle plus simple de BIP54, et sa justification a été [mise à jour][news414 rationale] pour
  décrire l'alternative. Josh Doman a [demandé][news386 relax] si les règles d'horodatage de BIP54 devraient être assouplies afin que le
  débordement des horodatages de blocs en 2106 puisse être corrigé par un soft fork.

- *Modèles de transactions :* `OP_TEMPLATEHASH` a été [publié][news397 bip448] comme brouillon [BIP446][], avec [BIP448][], qui le regroupe
  avec `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]) et `OP_INTERNALKEY`. Antoine Poinsot a [décrit][news395 tooling] des
  travaux préliminaires ajoutant ce lot à [miniscript][topic miniscript] et aux [PSBT][topic psbt], et Bitcoin Inquisition a
  [activé][news415 inquisition] `OP_TEMPLATEHASH` sur signet. Greg Sanders a [migré][news390 symmetry] une preuve de concept
  [LN-Symmetry][topic eltoo] vers ce lot. AaronZhang a [fait tourner][news434 symmetry] un canal LN-Symmetry de démonstration sur signet
  dans lequel un état plus récent remplaçait un ancien état publié délibérément. Steven Roose a [démontré][news419 ark] une implémentation
  d'[Ark](#ark) utilisant cet opcode.

  Ademan a [publié][news408 vault] un [coffre][topic vaults] construit à partir de `OP_CHECKTEMPLATEVERIFY` ([CTV][topic
  op_checktemplateverify]) seul, et Lillian Wang a [comparé][news425 vaults] des constructions de coffres sous plusieurs propositions de
  covenant. John Law a [décrit][news425 depots] les depots, dans lesquels les canaux LN de nombreux utilisateurs partagent une seule sortie
  et chaque petite créance est remplacée par une chance d'en obtenir une grande. Les depots ont besoin de CTV et de CSFS.

- *Autres propositions d'opcodes :* Des brouillons de BIP ont été publiés pour [`OP_TXHASH`][news390 txhash] (BIP346),
  [`OP_PAIRCOMMIT`][news395 paircommit] (BIP442), et [`OP_TWEAKADD`][news407 tweakadd] (BIP449). billymcbip a [proposé][news386 cc]
  `OP_CHECKCONSOLIDATION` pour rendre moins coûteuse la consolidation de sorties partageant un `scriptPubKey`.

- *Restauration de Script :* Le budget varops, qui limite le coût de validation des scripts, et la version de [tapscript][topic tapscript]
  qui restaure des opcodes désactivés en 2010 ont été [publiés][news400 gsr] comme brouillons [BIP440][] et [BIP441][]. En novembre, Julian
  Moik et Rusty Russell ont [publié][news434 gsr] une vue d'ensemble des cinq documents spécifiant désormais cette version de tapscript, qui
  ajoutent aussi un opcode d'introspection `OP_TX`, CSFS, `OP_TWEAKADD`, et des macros réutilisables. Ils ont proposé d'activer les cinq
  ensemble comme un seul soft fork.

- *Données embarquées :* [BIP110][], une restriction proposée d'un an sur certains types de techniques de transport de données au sein des
  transactions, a été [publié][news392 bip110] puis [marqué][news418 bip110] Closed après que des nœuds l'appliquant se sont séparés en août
  sur une chaîne qui s'est arrêtée. MrHash a [rédigé][news417 segdata] Segregated Data, une région de bloc élagable pour des données
  arbitraires.

- *Autres propositions :* Asher Haim a [exhorté][news386 2106] les développeurs à se préparer à migrer les horodatages de blocs de 32 à 64
  bits avant leur débordement en 2106. Josh Doman a [proposé][news417 expiry] de permettre à une dépense d'expirer si sa transaction parente
  était confirmée trop tard, ce qui évite le problème de [relais gratuit][topic free relay] des propositions antérieures d'expiration de
  transaction. Ori Newman a [soutenu][news430 bip300] qu'un mineur disposant de 26 % du hashrate pourrait censurer indéfiniment un retrait
  dans la proposition [drivechains][topic sidechains] (BIP300).

</div>

## Juillet

{:#formalverification}

- **Vérification formelle :** Une preuve Rocq vérifiée par machine réalisée par remix7531 a [montré][news401 secp] que du code C tiré de
  libsecp256k1 multiplie correctement les scalaires modulo l'ordre de la courbe. Avec Jonas Nick, remix7531 a ensuite [publié][news419
  libshrincs] libshrincs, une implémentation en C du schéma de signature à usage unique utilisé par la proposition [post-quantique][topic
  quantum resistance] SHRINCS, avec des preuves vérifiées par machine de correction fonctionnelle et une borne d'inforgeabilité. Keagan
  McClelland a [annoncé][news414 btcverified] btc-verified, qui spécifie des parties du protocole Bitcoin en Lean, et a prouvé que, dans son
  modèle, aucune paire de listes de transactions passant la vérification de mutation de racine merkle de Bitcoin Core ne peut partager une
  racine sans collision SHA256. Pieter Wuille a [publié][news425 bounds] une preuve Lean selon laquelle les deux règles d'horodatage de la
  proposition de [nettoyage du consensus][topic consensus cleanup] bornent la longueur d'une chaîne pour un temps écoulé et un travail total
  donnés. Hyunhum Cho a [présenté][news391 bithoven] Bithoven, un langage impératif compilant vers Bitcoin Script, avec une sémantique
  formellement définie et des preuves de propriétés de sûreté.

{:#cisa}

- **Agrégation de signatures inter-entrées :** En juillet, Fabian Jahr a [publié][news415 dahlias] un brouillon de BIP pour [DahLIAS][yir25
  dahlias], un protocole interactif qui produit une unique signature de 64 octets pour plusieurs clés et messages. Jahr a ensuite
  [proposé][news417 cisa] BIP460, un soft fork ajoutant l'[agrégation de signatures inter-entrées][topic cisa] (CISA) afin de réduire la
  taille des transactions avec plusieurs entrées. Les dépenses keypath de sorties utilisant une nouvelle version de witness pourraient
  partager une signature DahLIAS, utiliser une demi-agrégation non interactive pour réduire d'environ moitié leurs données de signature, ou
  se retirer du mécanisme. Les dépenses scriptpath ne seraient pas agrégées. BIP460 et les deux schémas d'agrégation qu'il utilise ont été
  [publiés][news430 cisa] comme brouillons de BIP en novembre.

{:#offers}

- **Offres BOLT12 :** En juillet, les [preuves de payeur][topic proof of payment] ont été [ajoutées][news416 proofs] à la spécification
  BOLT12 des [offres][topic offers], qui avait été [fusionnée][yir24 offers] en 2024. Une préimage de paiement prouve qu'une facture a été
  payée mais pas par qui. Une preuve de payeur prouve aussi que le payeur a demandé la facture et peut omettre certains champs de la
  facture. Plus tôt, BLIP42 a [spécifié][news406 contacts] comment une demande de facture peut transporter un secret de contact et l'offre
  propre du payeur, permettant au destinataire de reconnaître des contacts connus et de les payer en retour. LND a [commencé][news410
  lnd] à implémenter les offres et, en décembre, avait [fusionné][news435 lnd] la prise en charge de la réception des paiements d'offres,
  désactivée par défaut, mais pas du paiement des offres.

## Août

{:#staletiprelay}

- **Relais des pointes de chaîne périmées :** Ram et w0xlt ont [proposé][news417 staletip] un message P2P `staletip` facultatif, négocié
  avec [BIP434](#featurenegotiation), pour annoncer les pointes de chaîne récemment devenues obsolètes. Le taux de blocs périmés
  [indique][yir25
  stalerates] la qualité de propagation des blocs, mais il est difficile à mesurer car un bloc cesse d'être relayé dès qu'un bloc concurrent
  l'emporte. Chaque annonce transporte les en-têtes de la branche périmée et indique si l'émetteur servira les données du bloc. La
  proposition a été [publiée][news423 staletip] sous la forme du brouillon [BIP332][]. Antoine Poinsot a [suggéré][news432 staletip] de ne
  relayer d'abord que les en-têtes, car le relais des données de blocs pourrait modifier les incitations au minage, un effet que Poinsot
  comme le co-auteur du BIP Anthony Towns s'attendaient à voir rester faible.

{:#staticbinaries}

- **Binaires statiques de Bitcoin Core :** En août, Michael Ford (fanquake) a [annoncé][news418 static bin] des builds de test pour les
  binaires statiques de publication de Bitcoin Core sur Linux, utilisant l'[infrastructure Guix][topic reproducible builds] existante et
  supprimant les dernières dépendances d'exécution restantes. Les binaires de publication Linux actuels chargent la bibliothèque C (glibc)
  depuis le système d'exploitation de l'utilisateur, de sorte qu'ils ne fonctionnent que sur les systèmes ayant une version compatible et
  exécutent du code en dehors du binaire que les builds reproductibles permettent aux utilisateurs de vérifier. Ford a publié des binaires
  de test pour `bitcoind` et les autres utilitaires en ligne de commande. Le travail, commencé dès 2022, a nécessité plusieurs modifications
  des dépendances externes, telles que le compilateur GCC et glibc lui-même.

{:#replayprotection}

- **Protection facultative contre le rejeu :** À la suite de la tentative d'activation infructueuse de [BIP110](#softforks),
  Moonsettler a [proposé][news420 replay] une protection facultative contre le rejeu, qui rendrait une transaction
  valide d'un seul côté d'une scission de chaîne. La transaction s'engagerait sur le hash d'un bloc antérieur dans son [annex taproot][topic
  annex] et ne serait valide que sur une chaîne contenant ce bloc. Sjors Provoost a ensuite [prototypé][news430 replay] une variante
  utilisant une nouvelle version de witness. Son annex désigne un bloc par sa hauteur, et les signatures s'engagent sur le hash de ce bloc
  sans l'inclure. Anthony Towns a répondu qu'un encodage de clé publique de style [BIP118][] éviterait la nouvelle version de witness, mais
  Provoost pensait que cela ne fonctionnerait pas pour les dépenses keypath.

{:#hwi}

- **Mode maintenance de HWI :** Toujours en août, Ava Chow a [annoncé][news420 hwi] que la Hardware Wallet Interface ([HWI][topic hwi]), qui
  permet à Bitcoin Core et à d'autres logiciels de communiquer avec des dispositifs matériels de signature, n'acceptera ni nouvelles
  fonctionnalités ni nouveaux appareils au-delà de l'achèvement de la prise en charge de [MuSig2][topic musig] commencée dans [HWI
  3.2.0][news392 hwi]. Une version avec MuSig2 sera probablement sa dernière, et le dépôt sera archivé une fois qu'un remplaçant sera prêt.
  Chow a déclaré que la base de code Python de HWI l'empêche d'être [construite de manière reproductible][topic reproducible builds] et
  distribuée avec Bitcoin Core, et a cité [BHWI][bhwi], une implémentation Rust en cours de développement, comme successeur prometteur.

<div markdown="1" class="callout" id="ark">

## Résumé 2026 : Ark

[Ark][topic ark] est un protocole dans lequel de nombreux utilisateurs partagent des sorties onchain au moyen d'arbres de transactions
présignées coordonnés par un serveur. La portion de chaque utilisateur, appelée UTXO virtuel (VTXO), peut être transférée hors chaîne avec
la coopération du serveur ou retirée onchain sans elle.

En janvier, l'implémentation Bark de Second est [passée][news393 hark] à hashlock Ark (hArk), qui permet aux utilisateurs hors ligne pendant
un round de déléguer la signature de leurs nouveaux VTXO à un ensemble de cosignataires, avec pour hypothèse de confiance que tous les
cosignataires ne se concertent pas. Second a [ouvert][news410 bark] un serveur Bark public sur le mainnet en juin, à la suite du
[lancement][news381 arkade] l'an dernier d'Arkade, une autre implémentation. Lightning Labs a [publié][news415 wavelength] une alpha de
Wavelength, une boîte à outils de paiements utilisant une couche de règlement de type Ark, sur des réseaux de test en juillet et l'a [rendue
disponible][news432 wavelength] à tous sur le mainnet en octobre. De nouveaux portefeuilles [Arké][news410 arke] et [Noah][news410 noah] ont
été construits sur Bark, [Ibis Wallet][news428 ibis] a ajouté la prise en charge d'Ark en l'utilisant, et Alby Hub a [livré][news410 alby]
un backend Ark expérimental. Comme les implémentations construisent les VTXO différemment, Jgmcalpine a [proposé][news395 vpack] V-PACK, un
format commun et un vérificateur visant à permettre aux signataires matériels de vérifier le chemin de sortie unilatérale d'un VTXO.

René Pickhardt a [demandé][news387 channel factories] si la meilleure utilisation d'Ark ne serait pas comme [usine à canaux][topic channel
factories] LN, regroupant les ouvertures, fermetures et [splices][topic splicing] de canaux dans ses arbres de transactions afin de réduire
les coûts onchain au prix d'une liquidité supplémentaire. Greg Sanders a répondu que hArk pourrait être utilisé pour déplacer l'état d'un
canal d'un arbre au suivant.

Second a [écrit][hark explained] que la plupart des propositions de [covenant][topic covenants] lui permettraient d'appliquer la structure
d'arbre d'Ark sans transactions présignées, de sorte que les utilisateurs hors ligne pendant un round n'auraient pas besoin de
cosignataires. Steven Roose a [démontré][news419 ark] Bark utilisant `OP_TEMPLATEHASH` sur signet (voir le [résumé sur les soft
forks](#softforks)). Ademan a [décrit][news421 bond] une caution qui pourrait être confisquée avec une preuve qu'un serveur Ark a attribué
le même VTXO préalloué à plus d'un [canal just-in-time][topic jit channels]. La conception nécessite `OP_CHECKSIGFROMSTACK` et un opcode de
modèle tel que `OP_TEMPLATEHASH`. Dans une discussion sur les [paiements des pools de minage](#miningpayouts), Roose a [écrit][news432
payouts] qu'un covenant permettrait à une sortie de transaction coinbase de s'engager sur un arbre de transactions Ark payant chaque mineur
utilisant le même serveur Ark.

</div>

## Septembre

{:#privacyprotocols}

- **Babilonia et Shielded Bitcoin :** Adam Gibson a [proposé][news422 babilonia] Babilonia, un [coinjoin][topic coinjoin] probabiliste dans
  lequel deux utilisateurs font un pari équitable en utilisant des transactions de type [payjoin][topic payjoin] destinées à ressembler à
  des paiements ordinaires. Gibson a ensuite [signalé][babilonia fingerprint] que les paris étaient identifiables parce que le gain du
  gagnant était un multiple entier de sa contribution, et a publié une version qui divise chaque pari en sous-paris avec des cotes inégales.
  Séparément, Misha Komarov, Clara Shikhelman et Aleksei Moskvin ont [décrit][news426 shielded] Shielded Bitcoin, un métaprotocole qui vise
  à masquer les montants transférés et les contreparties sans changements de consensus ni opérateurs de confiance. Les utilisateurs publient
  dans des transactions Bitcoin des notes chiffrées de type Zcash et des preuves à divulgation nulle de connaissance, et n'importe qui peut
  exécuter un indexeur pour les vérifier. Le système de preuve de référence nécessite une configuration de confiance à usage unique, et les
  peg-ins et peg-outs basés sur [PIPEs](#nosoftfork) sont laissés à un article compagnon.

{:#utreexo}

- **Utreexo et SwiftSync :** En septembre, Davidson Souza a [décrit][news423 utreexo] comment les nœuds [Utreexo][topic utreexo], qui ne
  stockent que les racines d'une forêt merkle s'engageant sur l'ensemble UTXO, peuvent terminer le téléchargement initial des blocs (IBD)
  sans les preuves d'inclusion qui, selon l'estimation de Souza, ajoutent environ 200 Go au téléchargement même avec mise en cache. Un
  fichier d'indices [SwiftSync][topic swiftsync], vérifié par le nœud lorsque la synchronisation se termine, identifie les sorties dépensées
  pendant la synchronisation, de sorte que chacune peut être traitée comme supprimée lorsqu'elle est ajoutée à la forêt. Les preuves restent
  nécessaires après l'IBD. Utreexod 0.5 avait [introduit][news401 utreexod] un IBD basé sur SwiftSync en avril, et Floresta 0.10.0 l'a
  ensuite [ajouté][news435 floresta].

<div markdown="1" class="callout" id="releases">

## Résumé 2026 : Versions majeures de projets d'infrastructure populaires

- [BTCPay Server 2.3.0][] a ajouté sa fonctionnalité Abonnements à l'interface utilisateur et à l'API et a amélioré les demandes de
  paiement.

- [Bitcoin Inquisition 29.2][] a implémenté le soft fork proposé de [nettoyage du consensus][topic consensus cleanup] (BIP54) pour des tests
  sur [signet][topic signet] et a désactivé [testnet4][topic testnet].

- [Rust Bitcoin 0.33.0-beta][] a introduit une crate `bitcoin-consensus-encoding`, ajouté des traits d'encodage pour les messages réseau
  P2P, et commencé à rejeter les transactions avec des entrées en double ou des sommes de sorties supérieures à `MAX_MONEY` lors du
  décodage.

- [BDK wallet 3.0.0][] a ajouté le verrouillage d'UTXO persistant entre les redémarrages, des événements de portefeuille structurés, et
  l'import et l'export du format de portefeuille Caravan.

- [Bitcoin Core 31.0][] a implémenté la conception [cluster mempool](#clustermempool), ajouté l'option `-privatebroadcast` pour la
  [diffusion privée des transactions](#privatebroadcast), livré des données `asmap` intégrées que les utilisateurs peuvent activer pour se
  protéger contre les [attaques par éclipse][topic eclipse attacks], et augmenté la valeur par défaut de `-dbcache` à 1024 Mio sur les
  systèmes disposant d'au moins 4096 Mio de RAM.

- [Core Lightning 26.04][] a activé le [splicing][topic splicing] par défaut, ajouté les commandes `splicein` et `spliceout` ainsi que la
  recherche de chemin parallèle dans `askrene`, et supprimé la prise en charge de l'ancien format onion.

- [Eclair v0.14.0][] a ajouté le splicing et les canaux taproot simples tels que [spécifiés](#lnspecs) dans les BOLTs, ajouté des
  engagements à frais nuls expérimentaux et un score des pairs, et supprimé la prise en charge des canaux sans [sorties d'ancrage][topic
  anchor outputs].

- [Core Lightning 26.06][] a commencé à déprécier `pay` en faveur de `xpay` et a ajouté plusieurs nouveaux RPC ainsi qu'une prise en charge
  expérimentale des preuves de paiement [BOLT12][topic offers].

- [LND 0.21.0-beta][] a ajouté un relais de base des [messages onion][topic onion messages], des canaux taproot simples prêts pour la
  production avec augmentation de frais [RBF][topic rbf] pour les fermetures coopératives, une protection contre les réorganisations pour
  les fermetures de canaux, et une synchronisation initiale plus rapide pour les nœuds s'appuyant sur Neutrino.

- [BTCPay Server 2.4.0][] a ajouté la recherche globale, l'authentification par passkey, un guidage pour la configuration de portefeuilles
  multisig, et des permissions de portefeuille plus granulaires.

- [Bitcoin Inquisition 29.4][] a activé sur signet l'opcode proposé `OP_TEMPLATEHASH` ([BIP446][]), qui pousse sur la pile un hash de la
  transaction dépensante.

- [Libsecp256k1 0.8.0][] a ajouté un module de [paiements silencieux][topic silent payments], permis aux applications de fournir des
  implémentations optimisées matériellement de la compression SHA256, et accéléré la vérification des signatures jusqu'à environ 11 % dans
  certaines builds.

- [Bitcoin Core 32.1][], publié après que 32.0 a été étiqueté mais jamais complètement publié, a ajouté une [estimation des frais][topic fee
  estimation] basée sur le mempool, fait des [PSBT][topic psbt] version 2 la valeur par défaut, ajouté des exports de portefeuilles
  watch-only, et accéléré la validation des blocs.

- [BTCPay Server 2.5.0][] a supprimé la prise en charge de [payjoin][topic payjoin], commencé à exiger une confirmation avant de régler les
  factures payées onchain, supprimé ses backends de stockage cloud, et ajouté des dates d'expiration facultatives ainsi que des restrictions
  de chemin pour les clés API.

</div>

## Octobre

{:#lngap}

- **Contrats hors chaîne :** En octobre, Adam Gibson a [proposé][news427 lngap] LN-GAP, un protocole pour exécuter des contrats à deux
  parties tels qu'une partie d'échecs à l'intérieur d'un canal LN, avec des litiges réglés onchain dans un nombre constant de transactions.
  Un comité atteste que chaque coup signé a été publié à temps, de sorte qu'un joueur qui bloque peut être pénalisé, mais une majorité de
  ses membres s'entendant avec l'un des joueurs pourrait voler des fonds. Le [Lichen][news428 lichen] de Gibson remplace le comité par un
  litige [BitVMX][topic acc] onchain. Il permet aux utilisateurs d'une couche 2 de convertir en bitcoins les jetons d'un émetteur unique
  sans
  faire confiance à cet émetteur, jusqu'au montant verrouillé dans leur contrat avec lui. Gibson a ensuite [signalé][lichen update] avoir
  remplacé le litige par BABE, qui utilise des circuits brouillés et prend environ cinq transactions au lieu de plus de 20.

{:#walletbackups}

- **Sauvegardes de portefeuille et métadonnées :** Plusieurs propositions ont traité des données de portefeuille qu'une seule sauvegarde de
  seed ne peut pas restaurer. Pyth a [proposé][news399 metadata] un format JSON, depuis [publié][news429 bip139] comme brouillon [BIP139][],
  pour exporter les [descripteurs][topic descriptors], transactions, [étiquettes][topic wallet labels], et PSBT d'un portefeuille vers un
  autre portefeuille. [BIP138][], également de Pyth, [spécifie][news424 bip138] le chiffrement des sauvegardes de descripteurs et des
  exports BIP139 de sorte que l'un des xpub du descripteur suffise à les déchiffrer, permettant à un co-signataire de restaurer un
  descripteur multisig à partir de sa propre seed. Liana a [adopté][news432 liana] ce schéma. [BIP128][] [définit][news395 bip128] désormais
  un format pour stocker des transactions de récupération à timelock présignées. Jakub a [proposé][news425 labels] la synchronisation des
  étiquettes [BIP329][] via un stockage non fiable entre des portefeuilles qui partagent un descripteur.

## Novembre

{:#antiexfil}

- **Signature anti-exfiltration :** Un dispositif matériel de signature compromis peut divulguer sa seed via les nonces qu'il choisit pour
  des signatures autrement valides. En novembre, Connor Avila a [publié][news431 antiexfil] deux brouillons de BIP pour standardiser la
  [signature résistante à l'exfiltration][topic exfiltration-resistant signing], que certains appareils prennent déjà en charge. Le premier
  spécifie un protocole en deux tours pour [schnorr][topic schnorr signatures] et ECDSA dans lequel le logiciel hôte ajoute une part d’aléa
  à
  chaque nonce et vérifie que l'appareil l'a utilisé. Le second ajoute des champs [PSBT][topic psbt] pour l'exécuter. [BIP461][news424
  bip461], fusionné en septembre, spécifie à la place une signature ECDSA déterministe, de sorte qu'une divergence entre deux signataires
  indépendants recevant la même clé et le même message révèle un écart.

{:#compactblocks}

- **Reconstruction de blocs compacts :** En [poursuivant][yir25 compactblockstats] les mesures du [relais de blocs compacts][topic compact
  block relay], 0xB10C a [rapporté][news431 compact] qu'à partir de la mi-juillet, les nœuds surveillés ne reconstruisaient que 1 % à 5 %
  des blocs sans demander de transactions. Les enquêteurs ont retracé les transactions manquantes à des chaînes de frappes de jetons à
  faibles taux de frais poussées vers les nœuds sans annonce, chacune dépensant la sortie [pay-to-anchor][topic ephemeral anchors] de la
  transaction précédente. D'autres transactions dépensaient ces sorties anyone-can-spend au milieu de la chaîne, remplaçant le reste de la
  chaîne sur les nœuds qui les acceptaient. 0xB10C soupçonnait que cette combinaison causait une grande partie de la différence entre les
  mempools. La reconstruction s'est améliorée le jour où les chaînes se sont arrêtées à la mi-octobre. Plus tôt dans l'année, Localhost
  Research avait [relancé][news397 fibre] le réseau de relais de blocs FIBRE.

{:#miningpayouts}

- **Paiements des pools de minage :** 7d5x9 a [analysé][news432 payouts] comment des [pools de minage][topic pooled mining] décentralisés
  peuvent payer les mineurs directement depuis les transactions coinbase. Lorsqu'un pool a plus de mineurs que de sorties coinbase,
  soutenait le message, toute règle classant les mineurs par travail permet à un grand mineur de répartir son hashrate entre plusieurs
  identités afin d'évincer les plus petits. Les mineurs font varier la transaction coinbase pour obtenir de l'espace d'extra nonce, de sorte
  que les sorties unilatérales d'une sortie partagée par tous les mineurs ne peuvent pas être présignées. 7d5x9 pense que cela laisse la
  sortie contrôlée par une clé ou un seuil de clés en l'absence d'un soft fork tel que [BIP448](#softforks). Plus tôt, average_gary avait
  [proposé][news421 spc] des paiements coinbase vers des adresses de [paiements silencieux][topic silent payments], et le portefeuille de
  preuve de concept Landfall a [montré][news428 landfall] comment recevoir via LN des paiements du pool OCEAN.

{:#stratumv2}

- **Stratum v2 et Mining IPC :** MARA Foundation a [annoncé][news432 sv2] le premier bloc de MARA miné en utilisant [Stratum v2][topic
  pooled mining], et Foundry a déclaré avoir commencé à tester le protocole sur son pool. Plus tôt dans l'année, l'interface de minage de
  communication inter-processus ([IPC][yir25 stratumv2]) de Bitcoin Core a reçu des méthodes pour [soumettre][news408 ipc] des blocs
  complets et [rechercher][news413 ipc] des transactions du mempool, toutes deux utiles lorsque les mineurs proposent leurs propres modèles
  de blocs. L'implémentation de référence de Stratum v2 a ensuite commencé à utiliser la méthode de soumission. Eric Price a
  [analysé][news423 vardiff] comment un logiciel de pool qui n'ajuste la difficulté de part d'un mineur que lorsque des parts arrivent peut
  maintenir trop haute la difficulté d'un mineur qui ralentit. En décembre, mutatrum a [publié][news435 local] un brouillon de BIP pour
  Stratum Local, un protocole permettant de miner en utilisant son propre nœud sur un réseau local de confiance au moyen de cette interface.

<div markdown="1" class="callout" id="optech">

## Résumé 2026 : Bitcoin Optech

{% comment %}<!-- Numbers as of 2026-12-17: newsletters through #435, podcast
episodes through the #435 recap.  Words count the 50 weekly newsletters only,
not this file, as in 2025.

wc -w of _posts/en/newsletters/2026-* without this file (1 book page = 350
words, rounded to the nearest 25 pages)
ls _posts/{cs,fr,ja,pt,zh}/newsletters/2026-* | wc -l
podcast hours: sum itunes:duration for 2026 items in
  https://anchor.fm/s/d9918154/podcast/rss
transcript words: wc -w of the Transcription sections in
  _posts/en/podcast/2026-*
guests: the "joined by" line of each _posts/en/podcast/2026-* page
-->{% endcomment %}

Au cours de la neuvième année d'Optech, nous avons publié 50 [bulletins][] hebdomadaires et ce numéro spécial de rétrospective annuelle. Au
total, Optech a publié cette année plus de 105 000 mots en anglais sur la recherche et le développement des logiciels Bitcoin, soit
l'équivalent approximatif d'un livre de 300 pages.

Chaque bulletin a été traduit en chinois, en français et en japonais, d'autres langues recevant également des traductions, pour un total de
plus de 170 traductions en 2026.

De plus, chaque bulletin de cette année a été accompagné d'un épisode de [podcast][]. Ces épisodes représentent plus de 70 heures
d'écoute et plus de 550 000 mots de transcription. Beaucoup des principaux contributeurs de Bitcoin ont été invités dans l'émission,
certains à plus d'un
épisode, pour un total de 83 invités uniques en 2026 :

- 0xB10C (x2)
- Abubakar Sadiq Ismail (x2)
- Adam Gibson (x3)
- Ahmet Kurt
- Andrew Toth
- Anthony Towns
- Antoine Poinsot (x4)
- arbedout
- Armin Sabouri
- average_gary
- Bastien Teinturier
- Brandon Black
- Bruno Garcia
- Chandra Pratap (x2)
- Chris Hyunhum Cho
- Clara Shikhelman
- Conduition (x4)
- Craig Raw (x3)
- Daniel Roberts
- Daniela Brozzoni
- Davidson Souza
- Dusty Daemon
- Elias Rohrer (x2)
- Eric Price
- Erick Cestari (x2)
- Erik De Smedt
- Ethan Heilman
- Fabian Jahr (x4)
- fabohax
- Greg Sanders (x3)
- Henri Lieutaud
- Jan B
- Jarol Rodriguez
- Jeremy Rubin
- João Dias
- Jon McAlpine
- Jonas Nick (x2)
- Jonathan Harvey-Buschel
- Julian Moik
- jungly
- Kamilla Nazirkhanova
- Keagan McClelland
- Kruw
- Liam Eagen
- Luis Schwab
- Luke Carriere
- Martin Zumsande
- Matt Corallo
- Matt Morehouse
- Matthew Zipkin
- Michael Ford
- Mike Casey
- Mikhail Kudinov
- Misha Komarov
- Mojo
- Moonsettler
- mutatrum
- Naiyoma
- Níckolas Goline
- Nishant Bansal (x3)
- Olaoluwa Osuntokun
- Oleksandr Kurbatov (x2)
- Oliver Gugger
- Optout
- PortlandHODL (x2)
- Pyth (x2)
- Ram
- Remix7531
- René Pickhardt (x2)
- rkrux
- Rob Hamilton
- Rob Segers
- Roland Bewick
- Salvatore Ingala
- Sebastian Falbesoner
- Sebastian van Staa
- Sjors Provoost (x2)
- spacebear
- Steven Roose
- Thomas Voegtlin
- Toby Sharp (x2)
- Vasil Dimov
- Vincenzo Palazzo

</div>

## Décembre

{:#cryptoupgrade}

- **Conception de mise à niveau cryptographique :** En décembre, quatre jours après que neuf développeurs ont fait des signatures
  post-quantiques leur [priorité absolue](#quantum), Antoine Poinsot a [publié][news435 design] une conception de haut niveau provenant des
  mêmes neuf développeurs et d'un autre développeur pour un type de sortie permettant aux utilisateurs de migrer hors de secp256k1. À
  l'instar de [BIP360][] P2MR, il s'engage sur un arbre merkle de scripts. Dans la proposition initiale, les feuilles d’une version
  exigeaient
  une signature du schéma basé sur le hachage SHRINCS, seule ou conjointement avec une signature pour la plus grande courbe elliptique
  P-521. Les feuilles de l'autre version acceptaient des signatures P-521 sans SHRINCS, préservant de petites signatures et la dérivation de
  clés publiques de style BIP32 tant que les courbes elliptiques restent sûres. Ces feuilles pouvaient plus tard être désactivées, donc les
  portefeuilles étaient censés, par convention et non par règle de consensus, donner à chaque sortie un chemin SHRINCS. Un déclencheur
  aurait désactivé ces feuilles dès que quelqu'un signerait pour une clé publique P-521 générée de sorte que personne n'en connaisse la clé
  privée.

  Après des objections selon lesquelles la conception ne faisait aucun usage de secp256k1, les deux versions de feuilles ont gagné des
  options exigeant une signature secp256k1 en plus d'une signature P-521, mais aucun chemin ne repose sur secp256k1 seul. De nombreuses
  réponses se sont opposées au caractère obligatoire du déclencheur. Pieter Wuille a soutenu qu'un déclencheur facultatif ne
  serait pas adopté assez largement pour éviter une dépendance de long terme à P-521, et Salvatore Ingala en a suggéré un que les
  portefeuilles adopteraient par défaut, puisque l'adhésion ne coûte rien aux utilisateurs. Parmi les alternatives proposées, Jesse Posner a
  suggéré un premier soft fork avec seulement P2MR et SHRINCS. Le 17 décembre, le groupe a [publié][waystone] une proposition révisée,
  nommée Waystone, qui abandonne le déclencheur et l'attente que chaque sortie ait un chemin SHRINCS. La discussion se poursuivait au moment
  de la rédaction, les brouillons de propositions des développeurs étant attendus pour fin janvier 2027.

*Nous remercions tous les contributeurs Bitcoin nommés ci-dessus, ainsi que les nombreux autres dont le travail a été tout aussi important,
pour une nouvelle année incroyable de développement de Bitcoin. Le bulletin Optech reprendra son rythme de publication habituel le vendredi 1er janvier.*

<style>
#optech ul {
  max-width: 800px;
  display: flex;
  flex-wrap: wrap;
  list-style: none;
  padding: 0;
  margin: 0;
  justify-content: center;
}

#optech li {
  flex: 1 0 220px;
  max-width: 220px;
  box-sizing: border-box;
  padding: 5px;
  margin: 5px;
}

@media (max-width: 720px) {
  #optech li {
    flex-basis: calc(50% - 10px);
  }
}

@media (max-width: 360px) {
  #optech li {
    flex-basis: calc(100% - 10px);
  }
}
</style>

{% assign current_epoch_time = site.time | date: "%s" %}
{% assign recap_epoch_time = "2026-12-22 17:30" | date: "%s" %}
{% if recap_epoch_time > current_epoch_time %}
<div markdown="1" class="callout">

## En voulez-vous plus ?

Pour plus de discussions sur les sujets mentionnés dans ce bulletin, rejoignez-nous pour le Bitcoin Optech Recap sur [X/Twitter
Spaces][recap space] à 17h30 UTC le 22 décembre. La discussion est également enregistrée et sera disponible sur notre page
[podcasts][podcast].

</div>
{% endif %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[yirs 2018]: /fr/newsletters/2018/12/28/
[yirs 2019]: /fr/newsletters/2019/12/28/
[yirs 2020]: /fr/newsletters/2020/12/23/
[yirs 2021]: /fr/newsletters/2021/12/22/
[yirs 2022]: /fr/newsletters/2022/12/21/
[yirs 2023]: /fr/newsletters/2023/12/20/
[yirs 2024]: /fr/newsletters/2024/12/20/
[yirs 2025]: /fr/newsletters/2025/12/19/
[yir25 bip3]: /fr/newsletters/2025/12/19/#bip3
[news388 bip3]: /fr/newsletters/2026/01/16/#processus-bip-mis-a-jour
[news433 bip editors]: /fr/newsletters/2026/11/27/#discussion-sur-le-renouvellement-des-editeurs-bip
[news418 dashjr removal]: /fr/newsletters/2026/08/14/#bips-2248
[news386 feature]: /fr/newsletters/2026/01/02/#negociation-de-fonctionnalites-entre-pairs
[news410 bip434]: /fr/newsletters/2026/06/19/#bitcoin-core-35221
[news426 aliases]: /fr/newsletters/2026/10/09/#identifiants-dynamiques-de-type-de-message-sur-un-octet-pour-bip324
[news386 vault]: /fr/newsletters/2026/01/02/#construire-un-coffre-fort-en-utilisant-des-co-signataires-aveugles
[news393 sigbash]: /fr/newsletters/2026/02/20/#annonce-de-sigbash-v2
[yir25 ccdelegation]: /fr/newsletters/2025/12/19/#ccdelegation
[news392 bip89]: /fr/newsletters/2026/02/13/#bips-2004
[news430 policies]: /fr/newsletters/2026/11/06/#projet-de-bip-pour-des-politiques-de-depense-de-co-signataires-standardisees
[news389 channel theory]: /fr/newsletters/2026/01/23/#une-theorie-mathematique-des-reseaux-de-canaux-de-paiement
[news387 channel factories]: /fr/newsletters/2026/01/09/#utiliser-ark-comme-une-fabrique-de-canaux
[news419 superscalar]: /fr/newsletters/2026/08/21/#annonce-d-une-implementation-de-superscalar
[news388 private]: /fr/newsletters/2026/01/16/#bitcoin-core-29415
[news402 core31]: /fr/newsletters/2026/04/24/#bitcoin-core-31-0
[news413 private]: /fr/newsletters/2026/07/10/#bitcoin-core-31-1
[news425 private]: /fr/newsletters/2026/10/02/#bitcoin-core-36312
[news426 private]: /fr/newsletters/2026/10/09/#bitcoin-core-36277
[news434 rebroadcast]: /fr/newsletters/2026/12/04/#relier-des-adresses-a-des-noeuds-via-la-rediffusion-du-portefeuille
[yir25 opreturn]: /fr/newsletters/2025/12/19/#opreturn
[news393 opreturn]: /fr/newsletters/2026/02/20/#statistiques-recentes-sur-les-sorties-op-return
[news391 dust disposal]: /fr/newsletters/2026/02/06/#discussion-sur-les-attenuations-des-attaques-par-poussiere
[news404 bip451]: /fr/newsletters/2026/05/08/#bips-2150
[news387 sp desc]: /fr/newsletters/2026/01/09/#projet-de-bip-pour-descripteurs-de-paiement-silencieux
[news394 annot desc]: /fr/newsletters/2026/02/27/#brouillon-de-bip-pour-les-annotations-de-descripteur-de-script-de-sortie
[news419 rawtr]: /fr/newsletters/2026/08/21/#projet-de-bip-pour-le-descripteur-de-script-de-sortie-rawtr
[news423 unspend]: /fr/newsletters/2026/09/18/#nouvelle-ebauche-de-bip-pour-les-cles-internes-non-depensables
[news428 hash preim]: /fr/newsletters/2026/10/23/#syntaxe-de-descripteur-pour-les-preimages-de-hachage
[news435 canon]: /fr/newsletters/2026/12/11/#projet-de-bip-pour-des-descripteurs-canoniques
[news395 nversion]: /fr/newsletters/2026/03/06/#projet-de-bip-pour-l-expansion-de-l-espace-nonce-nversion-pour-les-mineurs
[news409 bip323]: /fr/newsletters/2026/06/12/#bitcoin-core-34779
[news398 splicing]: /fr/newsletters/2026/03/27/#bolts-1160
[yir25 lnsplicing]: /fr/newsletters/2025/12/19/#lnsplicing
[news404 taproot]: /fr/newsletters/2026/05/08/#bolts-995
[news429 gossip]: /fr/newsletters/2026/10/30/#lnd-11164
[news404 0fc]: /fr/newsletters/2026/05/08/#bolts-1228
[news402 cln]: /fr/newsletters/2026/04/24/#core-lightning-26-04
[news409 lnd]: /fr/newsletters/2026/06/12/#lnd-0-21-0-beta
[news407 eclair]: /fr/newsletters/2026/05/29/#eclair-v0-14-0
[yir25 garbled]: /fr/newsletters/2025/12/19/#garbledlocks
[news390 argo]: /fr/newsletters/2026/01/30/#argo-un-schema-de-circuits-embrouilles-avec-un-calcul-offchain-plus-efficace
[news392 blisk]: /fr/newsletters/2026/02/13/#blisk-logique-de-circuit-booleen-integree-dans-la-cle-unique
[news393 pipes]: /fr/newsletters/2026/02/20/#bitcoin-pipes-v2
[pipes cost]: https://delvingbitcoin.org/t/bitcoin-pipes-v2/2249
[news396 binohash]: /fr/newsletters/2026/03/13/#fonction-de-hachage-resistante-aux-collisions-pour-le-script-bitcoin
[news399 payjoin]: /fr/newsletters/2026/04/03/#risques-de-l-empreinte-des-portefeuilles-pour-la-confidentialite-de-payjoin
[news409 bip77]: /fr/newsletters/2026/06/12/#bips-2186
[news419 pdk]: /fr/newsletters/2026/08/21/#publication-de-payjoin-dev-kit-rust-payjoin-1-0-0
[news432 bull]: /fr/newsletters/2026/11/20/#bull-bitcoin-rend-payjoin-par-defaut-pour-les-ordres-de-change
[news435 btcpay]: /fr/newsletters/2026/12/11/#btcpay-server-7899
[news402 jamming]: /fr/newsletters/2026/04/24/#brouillage-par-saturation-des-messages-onion-dans-le-reseau-lightning
[news416 bit]: /fr/newsletters/2026/07/31/#bolts-1343
[news428 lnd]: /fr/newsletters/2026/10/23/#lnd-10919
[yir25 channeljamming]: /fr/newsletters/2025/12/19/#channeljamming
[news418 cmtc]: /fr/newsletters/2026/08/14/#contrat-de-transfert-conditionnel-de-message-pour-resoudre-le-brouillage
[yir25 clustermempool]: /fr/newsletters/2025/12/19/#clustermempool
[news386 1p1c]: /fr/newsletters/2026/01/02/#bitcoin-core-33892
[news386 sfl]: /fr/newsletters/2026/01/02/#bitcoin-core-32545
[news395 cost]: /fr/newsletters/2026/03/06/#bitcoin-core-34616
[news418 ratelimit]: /fr/newsletters/2026/08/14/#remplacement-de-la-limitation-du-debit-de-transactions-par-pair-par-des-limites-globales
[news420 estimator]: /fr/newsletters/2026/08/28/#bitcoin-core-34075
[news401 musigln]: /fr/newsletters/2026/04/17/#discussion-sur-l-utilisation-de-musig2-imbrique-dans-le-lightning-network
[news435 FROST]: /fr/newsletters/2026/12/11/#bips-2070
[yir2025 c api]: /fr/newsletters/2025/12/19/#introduction-de-l-api-c-au-noyau-bitcoin
[news390 header api]: /fr/newsletters/2026/01/30/#bitcoin-core-33822
[news401 header ser]: /fr/newsletters/2026/04/17/#bitcoin-core-34401
[news398 timelock api]: /fr/newsletters/2026/03/27/#bitcoin-core-34846
[news400 cont free blocks]: /fr/newsletters/2026/04/10/#bitcoin-core-33908
[news404 cont free trans]: /fr/newsletters/2026/05/08/#bitcoin-core-33796
[news403 ancestor]: /fr/newsletters/2026/05/01/#bitcoin-core-34885
[news414 witness]: /fr/newsletters/2026/07/17/#bitcoin-core-35380
[news401 floresta]: /fr/newsletters/2026/04/17/#floresta-0-9-0-publie
[news403 fuse]: /fr/newsletters/2026/05/01/#filtres-binary-fuse-comme-alternative-aux-gcs-de-bip158
[news420 range]: /fr/newsletters/2026/08/28/#demande-de-commentaires-sur-l-utilisation-de-filtres-par-plage-de-blocs
[news404 fingerprinting]: /fr/newsletters/2026/05/08/#solutions-possibles-au-fingerprinting-des-noeuds
[yir25 fingerprinting]: /fr/newsletters/2025/12/19/#fingerprinting
[fingerprinting reply]: https://delvingbitcoin.org/t/fingerprinting-nodes-possible-solutions/2466/2
[news432 port]: /fr/newsletters/2026/11/20/#bitcoin-core-36757
[news405 utxoshare]: /fr/newsletters/2026/05/15/#proposition-de-bip-pour-le-partage-de-l-ensemble-utxo-sur-le-reseau-p2p
[news434 stark]: /fr/newsletters/2026/12/04/#preuve-stark-de-l-ensemble-utxo-au-bloc-972-500
[news406 bip322]: /fr/newsletters/2026/05/22/#mises-a-jour-importantes-du-format-generique-de-message-signe-bip322
[news405 bip322]: /fr/newsletters/2026/05/15/#bips-2141
[news435 ledger]: /fr/newsletters/2026/12/11/#l-application-bitcoin-ledger-2-6-0-ajoute-la-signature-de-messages-bip322
[news435 passport]: /fr/newsletters/2026/12/11/#le-firmware-passport-core-2-4-0-ajoute-la-prise-en-charge-de-miniscript
[news406 holepunch]: /fr/newsletters/2026/05/22/#perforage-de-trous-tcp-pour-les-noeuds-bitcoin-derriere-des-nat
[news365 natpmp]: /fr/newsletters/2025/08/01/#bitcoin-core-33004
[news430 holepunch]: /fr/newsletters/2026/11/06/#poursuite-de-la-discussion-sur-le-tcp-hole-punching-pour-les-noeuds-domestiques
[yir25 quantum]: /fr/newsletters/2025/12/19/#quantum
[news386 hash]: /fr/newsletters/2026/01/02/#signatures-basees-sur-le-hachage-pour-le-futur-post-quantique-de-bitcoin
[news391 shrincs]: /fr/newsletters/2026/02/06/#shrincs-signatures-post-quantiques-etatiques-de-324-octets-avec-sauvegardes-statiques
[news421 shrincs]: /fr/newsletters/2026/09/04/#bip-preliminaire-shrincs
[news434 shrincs]: /fr/newsletters/2026/12/04/#analyse-de-securite-de-shrincs
[news399 shrimps]: /fr/newsletters/2026/04/03/#shrimps-signatures-post-quantiques-de-2-5-ko-sur-plusieurs-appareils-a-etat
[news391 slhdsa]: /fr/newsletters/2026/02/06/#la-verification-slh-dsa-peut-rivaliser-avec-ecc
[news412 lattice]: /fr/newsletters/2026/07/03/#signatures-basees-sur-des-reseaux-euclidiens
[news391 falcon]: /fr/newsletters/2026/02/06/#proposition-de-schema-de-signature-post-quantique-falcon
[news399 isogeny]: /fr/newsletters/2026/04/03/#compact-isogeny-pqc-peut-remplacer-les-portefeuilles-hd-l-ajustement-de-cle-les-silent-payments
[news412 bop2]: /fr/newsletters/2026/07/03/#bird-of-prey-2-bop-2-signatures-schnorr-et-pq-non-malleables
[news434 stack]: /fr/newsletters/2026/12/04/#signatures-post-quantiques-sur-la-pile
[news412 stark]: /fr/newsletters/2026/07/03/#evaluation-de-performance-de-l-agregation-stark-pour-slh-dsa
[news425 snark]: /fr/newsletters/2026/10/02/#agregation-de-signatures-a-l-echelle-du-bloc-via-des-snarks
[news403 hd]: /fr/newsletters/2026/05/01/#portefeuilles-hd-post-quantiques-avec-cles-sphincs-de-secours
[news393 p2mr]: /fr/newsletters/2026/02/20/#bips-1670
[news395 agility]: /fr/newsletters/2026/03/06/#agilite-algorithmique-pour-bitcoin
[news395 limits]: /fr/newsletters/2026/03/06/#les-limitations-de-l-agilite-cryptographique-dans-bitcoin
[news403 pqout]: /fr/newsletters/2026/05/01/#discussion-d-un-type-de-sortie-post-quantique
[news412 trigger]: /fr/newsletters/2026/07/03/#declencher-la-desactivation-d-ec-par-une-depense-vers-un-point-nums-ou-par-une-majorite-de-hashrate
[news417 pqout]: /fr/newsletters/2026/08/07/#discussion-sur-les-types-de-sortie-pqc
[news417 pqwit]: /fr/newsletters/2026/08/07/#engagement-segwit-vers-des-donnees-de-temoin-post-quantiques
[news421 pqout]: /fr/newsletters/2026/09/04/#poursuite-de-la-discussion-sur-les-types-de-sorties-pqc
[news425 pqout]: /fr/newsletters/2026/10/02/#poursuite-de-la-discussion-sur-les-types-de-sorties-pqc
[news434 census]: /fr/newsletters/2026/12/04/#recensement-des-sorties-exposees
[news434 framework]: /fr/newsletters/2026/12/04/#cadre-de-recuperation-post-quantique
[news408 game]: /fr/newsletters/2026/06/05/#theorie-des-jeux-d-une-attaque-quantique
[news395 hourglass]: /fr/newsletters/2026/03/06/#mise-a-jour-hourglass-v2
[news402 bip361]: /fr/newsletters/2026/04/24/#bips-1895
[news403 recovery]: /fr/newsletters/2026/05/01/#recuperation-post-quantique-bip86-a-l-aide-de-preuves-zk-stark-de-seeds-bip32
[news417 layered]: /fr/newsletters/2026/08/07/#recuperation-quantique-en-couches-des-adresses-hachees
[news421 dropkick]: /fr/newsletters/2026/09/04/#sauvetage-pqc-commit-reveal-dropkick
[news430 qsave]: /fr/newsletters/2026/11/06/#qsave-pour-les-pieces-non-migrees
[news430 decay]: /fr/newsletters/2026/11/06/#proof-of-decay-pour-les-sorties-non-migrees
[news434 landmines]: /fr/newsletters/2026/12/04/#mines-quantiques-et-encheres-de-pieces-vulnerables
[news408 bip324]: /fr/newsletters/2026/06/05/#une-voie-post-quantique-pour-bip324
[news408 ln]: /fr/newsletters/2026/06/05/#discussion-sur-lightning-post-quantique
[news424 pqln]: /fr/newsletters/2026/09/25/#proposition-pour-un-lightning-network-post-quantique
[news434 statement]: /fr/newsletters/2026/12/04/#declaration-commune-sur-la-priorisation-des-signatures-post-quantiques
[waystone]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789
[news409 testnet5]: /fr/newsletters/2026/06/12/#projet-de-bip-pour-testnet5
[news431 testnet5]: /fr/newsletters/2026/11/13/#minage-du-bloc-de-genese-de-testnet5
[news432 testnet5]: /fr/newsletters/2026/11/20/#bips-2356
[news433 rust]: /fr/newsletters/2026/11/27/#rust-bitcoin-7160
[news435 sparrow]: /fr/newsletters/2026/12/11/#sparrow-2-5-7-ajoute-la-prise-en-charge-de-testnet5
[news392 inquisition]: /fr/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[news403 slow]: /fr/newsletters/2026/05/01/#demonstration-par-bip54-de-blocs-lents-sur-signet
[news422 template]: /fr/newsletters/2026/09/11/#bitcoin-core-35949
[news434 bip54]: /fr/newsletters/2026/12/04/#poursuite-de-la-discussion-sur-bip54
[news391 bip54]: /fr/newsletters/2026/02/06/#abordant-les-points-restants-sur-bip54
[news408 64byte]: /fr/newsletters/2026/06/05/#transactions-de-64-octets-de-bip54-et-usages-legitimes-potentiels
[news412 merkle]: /fr/newsletters/2026/07/03/#interdire-les-preimages-de-noeuds-internes-de-merkle-qui-encodent-des-transactions-minimales-de-64-octets
[news414 rationale]: /fr/newsletters/2026/07/17/#bips-2208
[news386 relax]: /fr/newsletters/2026/01/02/#assouplir-la-restriction-d-horodatage-bip54-pour-le-soft-fork-de-2106
[news397 bip448]: /fr/newsletters/2026/03/20/#bips-1974
[news395 tooling]: /fr/newsletters/2026/03/06/#extensions-aux-outils-standards-pour-le-support-de-templatehash-csfs-ik
[news415 inquisition]: /fr/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[news390 symmetry]: /fr/newsletters/2026/01/30/#mise-a-jour-ln-symmetry
[news434 symmetry]: /fr/newsletters/2026/12/04/#canal-ln-symmetry-sur-signet
[news419 ark]: /fr/newsletters/2026/08/21/#demonstration-ark-avec-op-templatehash
[news408 vault]: /fr/newsletters/2026/06/05/#preuve-de-concept-de-coffre-fort-uniquement-ctv
[news425 vaults]: /fr/newsletters/2026/10/02/#comparaison-de-propositions-de-covenants-pour-les-coffres
[news425 depots]: /fr/newsletters/2026/10/02/#depots-pour-des-canaux-lightning-probabilistes
[news390 txhash]: /fr/newsletters/2026/01/30/#bips-1500
[news395 paircommit]: /fr/newsletters/2026/03/06/#bips-1699
[news407 tweakadd]: /fr/newsletters/2026/05/29/#bips-1944
[news386 cc]: /fr/newsletters/2026/01/02/#op-checkconsolidation-pour-permettre-des-consolidations-moins-cheres
[news400 gsr]: /fr/newsletters/2026/04/10/#bips-2118
[news434 gsr]: /fr/newsletters/2026/12/04/#tapleaf-0xc2-et-la-grande-restauration-de-script
[news392 bip110]: /fr/newsletters/2026/02/13/#bips-2017
[news418 bip110]: /fr/newsletters/2026/08/14/#bips-2225
[news417 segdata]: /fr/newsletters/2026/08/07/#ebauche-de-bip-segregated-data-segdata
[news386 2106]: /fr/newsletters/2026/01/02/#debordement-de-timestamp-de-l-annee-2106-migration-uint64
[news417 expiry]: /fr/newsletters/2026/08/07/#expiration-de-transaction-declenchee-par-entree
[news430 bip300]: /fr/newsletters/2026/11/06/#censure-des-bundles-bip300
[news401 secp]: /fr/newsletters/2026/04/17/#verification-formelle-de-la-multiplication-scalaire-modulaire-de-secp256k1
[news419 libshrincs]: /fr/newsletters/2026/08/21/#signatures-basees-sur-des-hachages-formellement-verifiees-de-libshrincs
[news414 btcverified]: /fr/newsletters/2026/07/17/#verification-formelle-du-protocole-bitcoin
[news425 bounds]: /fr/newsletters/2026/10/02/#bornes-sur-la-longueur-de-chaine-avec-les-correctifs-de-time-warp-de-bip54
[news391 bithoven]: /fr/newsletters/2026/02/06/#bithoven-un-langage-imperatif-formellement-verifie-pour-bitcoin-script
[news415 dahlias]: /fr/newsletters/2026/07/24/#projet-de-bip-pour-l-agregation-complete-des-signatures-bip340
[yir25 dahlias]: /fr/newsletters/2025/12/19/#dahlias
[news417 cisa]: /fr/newsletters/2026/08/07/#cisa-pour-les-depenses-keypath-taproot-bip460
[news430 cisa]: /fr/newsletters/2026/11/06/#bips-2205
[news416 proofs]: /fr/newsletters/2026/07/31/#bolts-1346
[yir24 offers]: /fr/newsletters/2024/12/20/#offers
[news406 contacts]: /fr/newsletters/2026/05/22/#blips-42
[news410 lnd]: /fr/newsletters/2026/06/19/#lnd-10789
[news435 lnd]: /fr/newsletters/2026/12/11/#lnd-11713
[news417 staletip]: /fr/newsletters/2026/08/07/#ebauche-de-bip-pour-le-relais-des-pointes-perimees
[yir25 stalerates]: /fr/newsletters/2025/12/19/#stalerates
[news423 staletip]: /fr/newsletters/2026/09/18/#bips-2241
[news432 staletip]: /fr/newsletters/2026/11/20/#poursuite-de-la-discussion-sur-le-relais-des-pointes-perimees
[news418 static bin]: /fr/newsletters/2026/08/14/#binaires-statiques-de-bitcoin-core-disponibles-pour-les-tests
[news420 replay]: /fr/newsletters/2026/08/28/#discussion-sur-une-protection-universelle-contre-la-relecture-par-adhesion-volontaire
[news430 replay]: /fr/newsletters/2026/11/06/#prototype-de-protection-contre-la-relecture-sur-adhesion-volontaire
[news420 hwi]: /fr/newsletters/2026/08/28/#le-depot-hwi-passera-en-mode-maintenance
[bhwi]: https://github.com/wizardsardine/bhwi
[news392 hwi]: /fr/newsletters/2026/02/13/#hwi-3-2-0
[news393 hark]: /fr/newsletters/2026/02/20/#second-lance-la-version-hark-based-du-logiciel-ark
[news410 bark]: /fr/newsletters/2026/06/19/#bark-en-ligne-sur-le-mainnet-bitcoin
[news381 arkade]: /fr/newsletters/2025/11/21/#lancement-d-arkade
[news415 wavelength]: /fr/newsletters/2026/07/24/#publication-de-l-alpha-de-wavelength
[news432 wavelength]: /fr/newsletters/2026/11/20/#wavelength-publie-sur-mainnet
[news410 arke]: /fr/newsletters/2026/06/19/#annonce-du-portefeuille-ark-arke
[news410 noah]: /fr/newsletters/2026/06/19/#annonce-du-portefeuille-ark-noah
[news428 ibis]: /fr/newsletters/2026/10/23/#publication-d-ibis-wallet-v5-0-beta
[news410 alby]: /fr/newsletters/2026/06/19/#publication-d-alby-hub-v1-23-0
[news395 vpack]: /fr/newsletters/2026/03/06/#une-norme-pour-la-verification-vtxo-sans-etat
[hark explained]: https://second.tech/blog/hark-explained/
[news421 bond]: /fr/newsletters/2026/09/04/#bip448-et-demonstrations-et-applications-de-csfs-ctv
[news432 payouts]: /fr/newsletters/2026/11/20/#cadre-pour-les-paiements-de-pools-de-minage-decentralises
[news422 babilonia]: /fr/newsletters/2026/09/11/#un-protocole-pour-coinjoin-probabiliste-et-paris-dissimules
[babilonia fingerprint]: https://delvingbitcoin.org/t/babilonia-probabilistic-coinjoin-and-covert-betting/2704/6
[news426 shielded]: /fr/newsletters/2026/10/09/#proposition-de-transferts-prives-onchain-de-bitcoins-sans-modification-du-consensus
[news423 utreexo]: /fr/newsletters/2026/09/18/#ameliorations-du-telechargement-initial-des-blocs-d-utreexo
[news401 utreexod]: /fr/newsletters/2026/04/17/#utreexod-0-5-publie
[news435 floresta]: /fr/newsletters/2026/12/11/#floresta-0-10-0-ajoute-swiftsync
[BTCPay Server 2.3.0]: /fr/newsletters/2026/01/02/#btcpay-server-2-3-0
[Bitcoin Inquisition 29.2]: /fr/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[Rust Bitcoin 0.33.0-beta]: /fr/newsletters/2026/02/27/#rust-bitcoin-0-33-0-beta
[BDK wallet 3.0.0]: /fr/newsletters/2026/03/13/#bdk-wallet-3-0-0-rc-1
[Bitcoin Core 31.0]: /fr/newsletters/2026/04/24/#bitcoin-core-31-0
[Core Lightning 26.04]: /fr/newsletters/2026/04/24/#core-lightning-26-04
[Eclair v0.14.0]: /fr/newsletters/2026/05/29/#eclair-v0-14-0
[Core Lightning 26.06]: /fr/newsletters/2026/06/05/#core-lightning-26-06
[LND 0.21.0-beta]: /fr/newsletters/2026/06/12/#lnd-0-21-0-beta
[BTCPay Server 2.4.0]: /fr/newsletters/2026/06/26/#btcpay-server-2-4-0
[Bitcoin Inquisition 29.4]: /fr/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[Libsecp256k1 0.8.0]: /fr/newsletters/2026/08/07/#libsecp256k1-0-8-0
[Bitcoin Core 32.1]: /fr/newsletters/2026/10/30/#bitcoin-core-32-1
[BTCPay Server 2.5.0]: /fr/newsletters/2026/12/11/#btcpay-server-2-5-0
[news427 lngap]: /fr/newsletters/2026/10/16/#contrats-hors-chaine-dans-les-canaux-lightning
[news428 lichen]: /fr/newsletters/2026/10/23/#sorties-a-confiance-minimisee-depuis-une-couche-2-a-emetteur-unique
[lichen update]: https://gnusha.org/pi/bitcoindev/eed59d04-8620-4b04-b97e-48d2432e74fbn@googlegroups.com/
[news399 metadata]: /fr/newsletters/2026/04/03/#projet-de-bip-pour-un-format-de-metadonnees-de-sauvegarde-de-portefeuille
[news429 bip139]: /fr/newsletters/2026/10/30/#bips-2130
[news424 bip138]: /fr/newsletters/2026/09/25/#bips-1951
[news432 liana]: /fr/newsletters/2026/11/20/#liana-v16-0-publiee
[news395 bip128]: /fr/newsletters/2026/03/06/#bips-2068
[news425 labels]: /fr/newsletters/2026/10/02/#proposition-de-synchronisation-des-libelles-de-portefeuille
[news431 antiexfil]: /fr/newsletters/2026/11/13/#projets-de-bip-pour-la-signature-anti-exfiltration
[news424 bip461]: /fr/newsletters/2026/09/25/#bips-2224
[yir25 compactblockstats]: /fr/newsletters/2025/12/19/#compactblockstats
[news431 compact]: /fr/newsletters/2026/11/13/#poursuite-de-la-discussion-sur-les-statistiques-de-reconstruction-des-blocs-compacts
[news397 fibre]: /fr/newsletters/2026/03/20/#reactivation-du-reseau-fibre
[news421 spc]: /fr/newsletters/2026/09/04/#utilisation-des-silent-payments-pour-les-paiements-aux-mineurs-dans-la-transaction-coinbase
[news428 landfall]: /fr/newsletters/2026/10/23/#portefeuille-landfall-pour-les-paiements-de-minage-lightning
[news432 sv2]: /fr/newsletters/2026/11/20/#versions-de-stratum-v2-et-adoption-par-les-pools
[yir25 stratumv2]: /fr/newsletters/2025/12/19/#stratumv2
[news408 ipc]: /fr/newsletters/2026/06/05/#bitcoin-core-34644
[news413 ipc]: /fr/newsletters/2026/07/10/#bitcoin-core-34020
[news423 vardiff]: /fr/newsletters/2026/09/18/#controleurs-vardiff-qui-laissent-de-cote-les-mineurs-ralentis
[news435 local]: /fr/newsletters/2026/12/11/#projet-de-bip-pour-un-protocole-de-minage-local
[news435 design]: /fr/newsletters/2026/12/11/#conception-d-une-mise-a-niveau-de-la-cryptographie-de-bitcoin
[bulletins]: /fr/newsletters/
[news429 policy]: /fr/newsletters/2026/10/30/#mise-a-jour-de-la-politique-de-securite-de-bitcoin-core
[news420 cln embargo]: /fr/newsletters/2026/08/28/#preparez-vous-a-une-prochaine-version-de-securite-de-core-lightning
[news424 cln]: /fr/newsletters/2026/09/25/#core-lightning-26-06-8
[news430 btcpay]: /fr/newsletters/2026/11/06/#btcpay-server-2-4-7
[news435 btcpay release]: /fr/newsletters/2026/12/11/#btcpay-server-2-5-0
[news430 loupe]: /fr/newsletters/2026/11/06/#ldk-5089
[news433 orphan]: /fr/newsletters/2026/11/27/#divulgation-d-une-vulnerabilite-de-severite-moyenne-dans-bitcoin-core
[news415 coinswap]: /fr/newsletters/2026/07/24/#coinswap-v0-2-2-publie
[news435 eclair]: /fr/newsletters/2026/12/11/#eclair-v0-14-9
[news387 migration]: /fr/newsletters/2026/01/09/#bug-de-migration-de-portefeuille-bitcoin-core
[news388 core]: /fr/newsletters/2026/01/16/#bitcoin-core-30-2
[news405 uaf]: /fr/newsletters/2026/05/15/#divulgation-d-un-plantage-a-distance-de-l-interpreteur-de-script-de-bitcoin-core
[news407 cln]: /fr/newsletters/2026/05/29/#divulgation-d-un-dos-par-assertion-dans-core-lightning
[news411 lnd]: /fr/newsletters/2026/06/26/#divulgation-d-un-dos-de-gossip-a-horodatage-nul-dans-lnd
[news416 coldcard]: /fr/newsletters/2026/07/31/#les-portefeuilles-generes-par-coldcard-risquent-le-vol
[news416 cln]: /fr/newsletters/2026/07/31/#divulgation-de-deux-vulnerabilites-dos-dans-core-lightning
[news418 btcpay]: /fr/newsletters/2026/08/14/#btcpay-server-2-4-2
[news419 lnd]: /fr/newsletters/2026/08/21/#vulnerabilite-de-reorganisation-dans-les-fermetures-de-canaux-de-lnd
[news421 cln]: /fr/newsletters/2026/09/04/#divulgation-responsable-d-une-vulnerabilite-de-deni-de-service-dans-cln
[news425 eclair]: /fr/newsletters/2026/10/02/#divulgation-de-deux-vulnerabilites-dos-dans-eclair
[news426 ldk]: /fr/newsletters/2026/10/09/#ldk-5057
[news427 eclair]: /fr/newsletters/2026/10/16/#divulgation-de-deux-vulnerabilites-dos-corrigees-dans-eclair-v0-14-1
[news428 trampoline]: /fr/newsletters/2026/10/23/#eclair-3409
[news428 splice]: /fr/newsletters/2026/10/23/#eclair-3411
[news429 cln]: /fr/newsletters/2026/10/30/#divulgation-d-un-dos-d-annonce-de-canal-auto-referentielle-dans-cln
[news429 core]: /fr/newsletters/2026/10/30/#bitcoin-core-36665
[news430 lnd]: /fr/newsletters/2026/11/06/#lnd-v0-21-6-beta
[news431 core]: /fr/newsletters/2026/11/13/#divulgation-de-trois-vulnerabilites-dans-bitcoin-core
[news432 eclair]: /fr/newsletters/2026/11/20/#divulgation-d-une-vulnerabilite-dos-dans-eclair
[news433 cln]: /fr/newsletters/2026/11/27/#divulgation-d-une-vulnerabilite-dos-dans-cln
[news434 eclair]: /fr/newsletters/2026/12/04/#eclair-3438
[news435 ldk]: /fr/newsletters/2026/12/11/#ldk-5803
[news435 ldk release]: /fr/newsletters/2026/12/11/#ldk-v0-2-9
[galaxy coldcard]: https://www.galaxy.com/insights/research/coldcard-exploit-abates-as-total-losses-climb-to-at-least-1700-btc
[news428 bolt11]: /fr/newsletters/2026/10/23/#bolts-1357
[lnd 10523]: https://github.com/lightningnetwork/lnd/pull/10523
[yir eclair 0.14.2]: /fr/newsletters/2026/08/28/#eclair-0-14-2
[yir eclair 0.14.3]: /fr/newsletters/2026/09/18/#eclair-0-14-3
[yir eclair 0.14.4]: /fr/newsletters/2026/10/23/#eclair-0-14-4
[yir eclair 0.14.6]: /fr/newsletters/2026/10/30/#eclair-0-14-6
[yir eclair 0.14.7]: /fr/newsletters/2026/12/04/#eclair-0-14-7
[yir btcpay 2.4.3]: /fr/newsletters/2026/08/28/#btcpay-server-2-4-3
[yir btcpay 2.4.4]: /fr/newsletters/2026/09/11/#btcpay-server-2-4-4
[yir btcpay 2.4.5]: /fr/newsletters/2026/10/09/#btcpay-server-2-4-5
[yir btcpay 2.4.6]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.6
[yir cln 26.06.7]: /fr/newsletters/2026/09/04/#core-lightning-26-06-7
[yir cln 26.06.9]: /fr/newsletters/2026/10/09/#core-lightning-26-06-9
[yir cln 26.06.10]: /fr/newsletters/2026/11/06/#core-lightning-26-06-10
[yir cln 26.06.11]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.11
[yir ldk 0.2.5]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.5
[yir ldk 0.2.6]: /fr/newsletters/2026/09/11/#ldk-v0-2-6
[yir ldk 0.2.7]: /fr/newsletters/2026/10/09/#ldk-v0-2-7
[yir ldk 0.2.8]: /fr/newsletters/2026/11/13/#ldk-v0-2-8
[news389 frigate]: /fr/newsletters/2026/01/23/#serveur-electrum-pour-tester-les-paiements-silencieux
[news392 kmax]: /fr/newsletters/2026/02/13/#proposition-pour-limiter-le-nombre-de-destinataires-de-paiement-silencieux-par-groupe
[news393 nunchuk]: /fr/newsletters/2026/02/20/#nunchuk-ajoute-le-support-des-paiements-silencieux
[news395 kmax]: /fr/newsletters/2026/03/06/#bips-2106
[news396 descriptor]: /fr/newsletters/2026/03/13/#bips-2047
[news397 sparrow]: /fr/newsletters/2026/03/20/#sparrow-2-4-0-et-2-4-2-disponibles
[news400 annotations]: /fr/newsletters/2026/04/10/#bips-2099
[news400 filter]: /fr/newsletters/2026/04/10/#bips-2134
[news401 frigate]: /fr/newsletters/2026/04/17/#frigate-1-4-0-publie
[news401 psbt]: /fr/newsletters/2026/04/17/#bips-2089
[news410 sparrow]: /fr/newsletters/2026/06/19/#sparrow-wallet-2-5-0-ajoute-la-reception-de-silent-payments
[news414 kernel]: /fr/newsletters/2026/07/17/#bitcoin-core-35380
[news415 libsecp]: /fr/newsletters/2026/07/24/#libsecp256k1-1765
[news417 libsecp]: /fr/newsletters/2026/08/07/#libsecp256k1-0-8-0
[news419 electrum]: /fr/newsletters/2026/08/21/#plugin-d-envoi-silent-payments-pour-electrum
[news421 coinbase]: /fr/newsletters/2026/09/04/#utilisation-des-silent-payments-pour-les-paiements-aux-mineurs-dans-la-transaction-coinbase
[news422 light]: /fr/newsletters/2026/09/11/#mise-a-jour-sur-les-clients-legers-pour-silent-payments
[news425 core]: /fr/newsletters/2026/10/02/#bitcoin-core-35301
[news426 core]: /fr/newsletters/2026/10/09/#bitcoin-core-36338
[news428 ibis sp]: /fr/newsletters/2026/10/23/#publication-d-ibis-wallet-v5-0-beta
[news429 multiparty]: /fr/newsletters/2026/10/30/#silent-payments-pour-les-portefeuilles-multipartites
[news432 breez]: /fr/newsletters/2026/11/20/#breez-sdk-ajoute-l-envoi-silent-payment
[news432 bull sp]: /fr/newsletters/2026/11/20/#bull-bitcoin-rend-payjoin-par-defaut-pour-les-ordres-de-change
[news432 spscand]: /fr/newsletters/2026/11/20/#scanner-silent-payments-pour-le-plugin-electrum
[core sp send]: https://github.com/bitcoin/bitcoin/pull/35302
[core sp receive]: https://github.com/bitcoin/bitcoin/pull/32966
[news391 hornet]: /fr/newsletters/2026/02/06/#une-base-de-donnees-utxo-parallelisee-en-temps-constant
[news402 hornet]: /fr/newsletters/2026/04/24/#specification-executable-declarative-des-regles-de-consensus-bitcoin-par-hornet-node
[hornet gh]: https://github.com/tobysharp/hornet
[recap space]: https://x.com/i/spaces/1brXeKNLoyoaWR
