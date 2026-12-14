---
title: 'Bulletin Hebdomadaire Bitcoin Optech #435'
permalink: /fr/newsletters/2026/12/11/
name: 2026-12-11-newsletter-fr
slug: 2026-12-11-newsletter-fr
type: newsletter
layout: newsletter
lang: fr
---
Le bulletin de cette semaine résume une conception proposée pour une mise à niveau de la cryptographie de Bitcoin, décrit un projet de BIP
définissant une forme canonique pour les descripteurs de script de sortie, renvoie vers un projet de BIP pour les messages échangés entre
les portefeuilles et les dispositifs matériels de signature, et relaie une proposition de protocole qui permet aux mineurs à domicile de
miner directement contre leur propre nœud Bitcoin Core. Sont également incluses nos sections régulières décrivant les changements récents
dans les services et logiciels clients, résumant des questions et réponses populaires de Bitcoin Stack Exchange, annonçant de nouvelles
versions et versions candidates, et décrivant des changements notables dans les logiciels d'infrastructure Bitcoin populaires.

## Nouvelles

- **Conception d'une mise à niveau de la cryptographie de Bitcoin :** Antoine Poinsot a [publié][ap crypto] sur Delving Bitcoin une
  conception de haut niveau pour un nouveau type de sortie issue d'un groupe de dix développeurs qui ont l'intention de produire des projets
  de BIP avec du code. La publication fait suite à la déclaration de la semaine dernière de développeurs donnant la priorité aux signatures
  [post-quantiques][topic quantum resistance] (voir Le [Bulletin #434][news434 statement]), mais la préoccupation immédiate n'est pas les
  ordinateurs quantiques. Anthropic et OpenAI ont [affirmé][ai statement] que, lors de tests de modèles d'IA non publiés, leurs chercheurs
  avaient trouvé des faiblesses dans les mathématiques sous-jacentes à certaines cryptographies largement utilisées. Ils n'ont pas publié de
  détails et ont dit que les faiblesses ne représentaient pas une menace immédiate pour le public. Poinsot a écrit que la confiance dans la
  sécurité de secp256k1 semble s'éroder et que la conception est cohérente avec les actions de [Google][chrome p256] et [Microsoft][edge
  p256], qui prévoient chacun de cesser de faire confiance aux clés d'autorité de certification utilisant P-256, une autre courbe de 256
  bits, d'ici le 15 mars 2027.

  Le type de sortie engage la racine d'un arbre de merkle de scripts de type [tapscript][topic tapscript], comme dans [BIP360][]
  pay-to-merkle-root (P2MR), et possède deux versions de feuille. La conception les appelle feuilles de cryptographie post-quantique (PQC)
  et feuilles de cryptographie à courbe elliptique (ECC). Les feuilles PQC exigent une signature de SHRINCS (voir Le [Bulletin #421][news421
  shrincs]), un schéma basé sur le hachage conçu pour ne reposer que sur la sécurité de SHA256, soit seul soit avec une signature pour la
  courbe NIST P-521. Les feuilles ECC vérifient des signatures P-521 sans SHRINCS, ce qui préserve des signatures de petite taille et la
  dérivation de clé publique de type [BIP32][topic bip32] aussi longtemps que les courbes elliptiques restent sûres.

  Telle que publiée initialement, la conception n'utilisait pas secp256k1. Les premières réponses s'y sont opposées, James O'Beirne
  [disant][jo secp] que de nombreux utilisateurs seraient réticents à migrer sans cela. En réponse, Poinsot a [ajouté][ap crypto update] aux
  deux versions de feuille des options qui exigent une signature secp256k1 en plus de la signature P-521. Il n'y a toujours pas de chemin de
  dépense uniquement secp256k1 parce que la conception vise à offrir des moyens de migrer hors de secp256k1, et un chemin qui ne repose que
  sur celui-ci irait à l'encontre de cet objectif. Kevin Loaec et d'autres ont [continué][kl alone] à en demander un.

  Les feuilles ECC peuvent être désactivées par un soft fork ultérieur si les fonds qu'elles protègent courent un risque imminent de vol,
  donc les portefeuilles doivent donner à chaque sortie un chemin de dépense SHRINCS. Un déclencheur (voir le [Bulletin #412][news412
  tripwire]) inscrirait cette attente dans le consensus en désactivant les feuilles ECC dès que quelqu'un produirait une signature pour un
  point nothing-up-my-sleeve (NUMS) P-521, une clé publique générée de sorte que personne ne connaisse sa clé privée. La division en
  versions de feuille suit un [message][pw leaves] de Pieter Wuille publié un jour plus tôt soutenant que la désactivation d'ECC est bien
  plus facile à raisonner lorsqu'elle s'applique à des feuilles entières plutôt qu'à des opcodes individuels.

  De nombreuses réponses se sont opposées au déclencheur obligatoire, que Brandon Black a [dit][bb tripwire] être une raison suffisante pour
  ne pas migrer. Wuille a [fait valoir][pw tripwire] dans un fil distinct que le déclencheur existe afin qu'un soft fork ultérieur
  désactivant P-521 soit attendu et non confiscatoire. Wuille a ajouté que cela laisse SHA256 comme seule hypothèse cryptographique à long
  terme de la conception et qu'un déclencheur optionnel ne serait pas adopté suffisamment largement pour préserver cette propriété.
  Salvatore Ingala a [suggéré][si optin] un déclencheur optionnel que les portefeuilles adopteraient par défaut, puisque l'adhésion n'aurait
  aucun coût supplémentaire pour les utilisateurs. Shinobi a [objecté][sh consensus] que les règles de consensus n'ont jamais été utilisées
  pour empêcher les utilisateurs de créer des scripts non sûrs, ce à quoi Wuille a [répondu][pw scale] que de tels scripts menacent
  l'ensemble de l'écosystème lorsqu'ils sont adoptés à grande échelle.

  D'autres réponses ont mis en question l'opportunité de modifier le consensus avant qu'une rupture ne soit démontrée, le choix d'une courbe
  NIST, et le coût de vérification de P-521, que Greg Sanders a [estimé][gs p521 cost] à partir de chiffres très préliminaires à 3,6 fois
  celui de secp256k1 par octet. Ava Chow a [douté][chow shrincs] qu'un portefeuille restauré à partir d'une sauvegarde puisse utiliser en
  toute sécurité les signatures avec état de SHRINCS, ce qui laisserait les utilisateurs en auto-garde avec des signatures sans état environ
  dix fois plus grandes. Parmi les alternatives proposées, Jesse Posner a [suggéré][jp minimal] un premier soft fork avec seulement P2MR et
  SHRINCS, benthecarman a [suggéré][btc opcodes] un opcode distinct pour chaque schéma de signature plus un opcode de déclencheur optionnel
  (ensuite [détaillé][ec opcodes] par Erick Cestari), et Maxim Orlovsky a [proposé][mo simple] de conserver secp256k1 et d'ajouter des
  opcodes pour SHRINCS et la courbe decaf448 sans déclencheur. La discussion était toujours en cours au moment de la rédaction.

- **Projet de BIP pour des descripteurs canoniques :** Craig Raw a [publié][raw canon ml] sur la liste de diffusion Bitcoin-Dev un [projet
  de BIP][raw canon bip] définissant une forme canonique pour les [descripteurs de script de sortie][topic descriptors]. La forme canonique
  est une manière déterministe d'écrire un descripteur, de sorte que des copies ne différant que par leur écriture produisent la même chaîne
  et la même somme de contrôle [BIP380][]. Raw note qu'on demande couramment aux utilisateurs de comparer des descripteurs afin de vérifier
  qu'un portefeuille restauré correspond à l'original ou que chaque participant d'un multisig détient le même portefeuille. Aujourd'hui,
  deux copies valides d'un descripteur peuvent différer sur le marqueur de dérivation durcie (`h` ou `'`), la casse de l'hexadécimal
  (`deadbeef` ou `DEADBEEF`), ou l'ordre des clés dans `sortedmulti()` (ce qui n'affecte pas les scripts produits).

  La canonicalisation ne change que le texte et ne dérive aucune clé. Ses règles incluent l'écriture de la dérivation durcie avec `h` et de
  l'hexadécimal en minuscules, ainsi que le tri des éléments dont l'ordre n'a pas de signification, tels que les clés de `sortedmulti()` et
  `musig()`, selon leur texte canonique. Les analyseurs doivent continuer à accepter des descripteurs sous toute forme valide.

- **Projet de BIP pour les messages des dispositifs de signature :** Pyth a [publié][pyth sme ml] sur la liste de diffusion Bitcoin-Dev un
  [projet de BIP][pyth sme bip] basé sur une proposition antérieure pour des charges utiles de signature par QR (voir le [Bulletin
  #408][news408 qr]). Il définit un encodage binaire pour les messages échangés entre un coordinateur de portefeuille et un dispositif
  matériel de signature lors de la récupération de xpubs, de l'enregistrement d'un [descripteur][topic descriptors], de la vérification
  d'adresses, et de la signature de [PSBT][topic psbt]. Selon Pyth, les formats existants ne couvrent pas [miniscript][topic miniscript],
  les politiques de portefeuille [BIP388][], [MuSig2][topic musig], ni les [paiements silencieux][topic silent payments]. L' encodage n'est
  plus spécifique aux codes QR et peut être utilisé sur n'importe quel transport, tel que l'USB ou le NFC. Le projet a reçu le numéro
  BIP377, et Pyth recherche des retours et une revue.

- **Projet de BIP pour un protocole de minage local :** mutatrum a [publié][loc stratum del] sur Delving Bitcoin une proposition pour un
  protocole de minage local, appelé Stratum Local, afin de miner directement via l'interface IPC de minage de Bitcoin Core (voir Le
  [Bulletin #310][news310 ipc]) sur un réseau local (LAN). La proposition s'accompagne d'un [projet de BIP][loc stratum draft git], qui ne
  requiert pas de modification du consensus, d'une [implémentation de référence][loc stratum ref git], et de clients pour les mineurs
  [Bitaxe][loc stratum bitaxe git] et [Avalon][loc stratum ava git], ce dernier étant expérimental et non testé sur le matériel.

  Selon l'auteur, bien que chaque protocole de minage disponible résolve un problème différent, faire fonctionner un mineur domestique sur
  un LAN reste une question ouverte. [Stratum v2][topic pooled mining], conçu pour fonctionner sur des liaisons non fiables, requiert une
  poignée de main Noise pour établir des sessions mineur-vers-pool, ce que l'auteur soutient être inutile lorsqu'un mineur se connecte à son
  propre nœud.

  La configuration proposée nécessite l'exécution d'un petit binaire, appelé `sl-server`, qui se connecte à l'IPC de minage de Bitcoin Core
  et écoute les mineurs sur le port TCP 3332 (texte en clair) ou 4332 (TLS). Le serveur Stratum Local décide des limites dans lesquelles un
  mineur peut opérer. Le nœud Bitcoin Core, en revanche, fixe les paramètres à suivre : pointe de chaîne, sélection des transactions du
  mempool, récompense totale du bloc, et poids réservé de la coinbase.

## Changements dans les services et logiciels clients

*Dans cette rubrique mensuelle, nous mettons en lumière des mises à jour intéressantes des portefeuilles et services Bitcoin.*

- **L'application Bitcoin Ledger 2.6.0 ajoute la signature de messages BIP322 :** La version [2.6.0][ledger 2.6.0] de l'application Bitcoin
  de Ledger ajoute la prise en charge des messages génériques signés [BIP322][topic generic signmessage], y compris pour la [preuve de
  réserves][topic proof of reserves]. Elle [modifie également][ingala nonces] ses sessions de signature [MuSig2][topic musig] (voir Le
  [Bulletin #292][news292 musig2]) afin que les nonces puissent être générés avant que la transaction soit connue.

- **Le firmware Passport Core 2.4.0 ajoute la prise en charge de miniscript :** La [version 2.4.0][passport 2.4.0] du firmware du dispositif
  matériel de signature Passport Core ajoute la prise en charge de l'enregistrement de politiques de portefeuille [miniscript][topic
  miniscript] segwit natif, y compris celles utilisées par Liana, chaque chemin de dépense étant affiché en langage clair pour révision. Il
  ajoute également la signature de messages [BIP322][topic generic signmessage] pour les adresses [taproot][topic taproot].

- **Sparrow 2.5.7 ajoute la prise en charge de testnet5 :** [Sparrow 2.5.7][sparrow 2.5.7] ajoute la prise en charge de [testnet5][topic
  testnet] et des vérifications supplémentaires pour les [PSBT][topic psbt] comportant des sorties [paiement silencieux][topic silent
  payments], comme le refus de celles-ci lorsqu'une entrée dépense une sortie segwit de version 2 ou supérieure et l'application
  systématique de `SIGHASH_ALL` à leurs entrées.

- **Floresta 0.10.0 ajoute SwiftSync :** [Floresta v0.10.0][floresta v0.10.0] ajoute [SwiftSync][topic swiftsync] avec construction
  d'accumulateur [Utreexo][topic utreexo] (voir le [Bulletin #423][news423 swiftsync]), ce qui réduit les données téléchargées pendant la
  synchronisation initiale lorsqu'un fichier d'indices est disponible. La version ajoute également la prise en charge de la connexion à des
  adresses onion, active par défaut l'authentification JSON-RPC, et ajoute des vérifications de validation incluant l'application des
  [verrous temporels relatifs][topic timelocks] BIP68.

- **Annonce d'Exnode :** Bruno Garcia a [annoncé][exnode delving] exnode, un nœud complet Bitcoin expérimental écrit en Elixir et construit
  à partir de libbitcoinkernel de Bitcoin Core v32.1. Garcia l'a décrit comme étant en grande partie généré par IA et non prêt pour la
  production, avec pour objectif d'expérimenter et de valider des décisions architecturales.

- **Annonce du protocole de coordination multisig RoundTable :** [RoundTable][roundtable delving] est un protocole pour configurer et signer
  avec des portefeuilles multisig via des relais Nostr sans serveur coordinateur. Le portefeuille de chaque membre reconstruit chaque
  dépense depuis sa propre vue de la chaîne avant de signer. L'[implémentation de référence][roundtable repo], un aperçu de recherche pour
  des fonds de test, prend en charge les portefeuilles P2WSH, [MuSig2][topic musig], et [FROST][topic threshold signature]. Pour MuSig2 et
  FROST, les membres publient des nonces à l'avance afin que les signataires n'aient pas besoin d'être en ligne ensemble, un mécanisme qui,
  selon l'annonce, nécessite davantage de revue.

## Questions et réponses sélectionnées de Bitcoin Stack Exchange

*[Bitcoin Stack Exchange][bitcoin.se] est l'un des premiers endroits où les contributeurs d'Optech cherchent des réponses à leurs
questions---ou quand nous avons quelques moments libres pour aider les utilisateurs curieux ou confus. Dans cette rubrique mensuelle, nous
mettons en lumière certaines des questions et réponses les mieux votées postées depuis notre dernière mise à jour.*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [Une politique d'héritage miniscript devrait-elle utiliser un verrou temporel relatif ou absolu ?]({{bse}}131127) LearnBitcoin recommande
  un [verrou temporel][topic timelocks] relatif car redépenser un UTXO vers le même [descripteur][topic descriptors] redémarre son verrou
  temporel, tandis que prolonger un verrou temporel absolu exige de déplacer tous les fonds vers un nouveau descripteur et de le donner à
  chaque héritier. Ils notent que [BIP68][] limite les verrous temporels relatifs basés sur la hauteur à 65 535 blocs, soit environ 455
  jours, et suggèrent d'utiliser la clé du propriétaire comme clé interne [taproot][topic taproot] afin que les dépenses ordinaires
  utilisent le chemin de clé et ne révèlent pas le script d'héritage.

- [Sauvegarde de seed Shamir : SLIP39 (Trezor) contre fractionnement d'une seed BIP39 en parts chiffrées ?]({{bse}}131155) LearnBitcoin note
  que [SLIP39][] est un standard avec des implémentations indépendantes, et que chaque part inclut un identifiant, un seuil, un indice, et
  une somme de contrôle, de sorte que les erreurs sont détectées avant que les parts ne soient combinées. Un schéma personnalisé dépend de
  l'outil qui l'a créé, et un simple partage de secret de Shamir de l'entropie [BIP39][] renvoie une seed différente sans erreur lorsqu'on
  lui fournit une mauvaise part.

- [Est-il possible de n'accepter que des connexions entrantes provenant de nœuds complets ?]({{bse}}131062) LearnBitcoin répond que Bitcoin
  Core n'a pas d'option pour refuser les pairs entrants selon leurs bits de service ou leur agent utilisateur, tous deux choisis par le
  pair. Ils ajoutent que Bitcoin Core déconnecte par défaut tout pair qui lui envoie un [filtre bloom][topic transaction bloom filtering],
  donc les pairs avec des agents utilisateur bitcoinj ou Breadwallet qui restent connectés sont probablement des robots d'exploration du
  réseau.

## Mises à jour et versions candidates

_Nouvelles versions et versions candidates pour des projets d'infrastructure Bitcoin populaires. Veuillez envisager de mettre à niveau vers
les nouvelles versions ou d'aider à tester les versions candidates._

- [LDK v0.2.9][] est une version de sécurité de la branche 0.2 de cette bibliothèque pour construire des portefeuilles et applications
  compatibles LN. Elle corrige deux vulnérabilités qui pourraient permettre à un pair de canal malveillant de voler des fonds. Les deux
  affectent les nœuds avec des pairs de canal non fiables, et la seconde n'affecte que les nœuds qui acceptent des splices initiés par des
  pairs. Dans la première, un pair qui diffusait une transaction d'engagement révoquée pouvait ensuite confirmer l'une de ses [transactions
  HTLC-timeout transactions][topic htlc] en dépensant le HTLC avec la préimage de paiement au lieu d'utiliser le chemin de temporisation. La
  signature de LDK sur cette transaction, que LDK doit donner à son pair à l'avance, satisfait aussi le chemin préimage du script. LDK n'a
  pas reconnu le résultat comme une transaction qu'il devait [pénaliser][topic ln-penalty], de sorte que le pair conservait la valeur des
  HTLC qu'il avait offerts. La seconde est la vulnérabilité de [splicing][topic splicing] décrite dans la section sur le code notable
  ci-dessous. La version empêche également un pair de brûler de la valeur de canal en frais sur les nœuds utilisant la fonctionnalité alpha
  de signature asynchrone de LDK, et corrige plusieurs bogues de DoS, y compris les échecs de redémarrage décrits ci-dessous. Elle corrige
  également les contournements des limites de HTLC décrits ci-dessous.

- [Eclair v0.14.9][] est une version de sécurité de cette implémentation de nœud LN. Le projet recommande fortement la mise à niveau. Elle
  corrige une [vulnérabilité][eclair #3455] qui pourrait permettre à un pair de canal malveillant de voler la valeur de [HTLC][topic htlc]
  en attente. Si le pair envoyait un message `shutdown` alors qu'Eclair avait des HTLC sortants non signés, puis se reconnectait, Eclair
  pouvait faire échouer ces HTLC en retour vers le pair amont et forcer la fermeture sans stocker la révocation par le pair de son
  engagement précédent. Si le pair diffusait ensuite cet engagement révoqué, Eclair ne pouvait pas le [pénaliser][topic ln-penalty], et le
  pair pouvait réclamer les HTLC avec leurs préimages. La version inclut également le correctif [BOLT12][topic offers] décrit dans la
  section sur le code notable ci-dessous et corrige plusieurs bogues qui permettaient à un pair d'arrêter le nœud, de forcer la fermeture
  d'un canal, ou d'empêcher le nœud de redémarrer.

- [BTCPay Server 2.5.0][] est une nouvelle version de ce processeur de paiement auto-hébergé. Elle supprime la prise en charge de
  [payjoin][topic payjoin] (voir la section sur le code notable ci-dessous) et exige désormais au moins une confirmation avant de régler une
  facture payée onchain, y compris pour les boutiques qui acceptaient auparavant les paiements non confirmés. Elle supprime les backends de
  fichiers Amazon S3, Azure Blob Storage, et Google Cloud Storage, de sorte que les opérateurs qui les utilisent doivent déplacer les
  fichiers existants vers un stockage local, et elle exige que les serveurs antérieurs à 2.0.0 passent d'abord à 2.0.x. Elle ajoute
  également des dates d'expiration et restrictions de chemin optionnelles pour les clés API, et des points de terminaison API pour installer
  et gérer des plugins. Les notes de version indiquent que 181 rapports d'avis de sécurité ont été clos depuis la version précédente.

- [LDK v0.3-rc5][] est la cinquième version candidate de la prochaine version majeure de cette bibliothèque, à la suite de la candidate
  décrite dans le [Bulletin #431][news431 ldk rc]. Elle inclut les correctifs de sécurité de LDK v0.2.9. Elle corrige également deux
  problèmes qui empêchaient certains nœuds mis à niveau depuis LDK 0.2 de démarrer : l'un affectait les nœuds avec un [splice][topic
  splicing] en attente de signatures, et l'autre affectait les nœuds dont les moniteurs de canal contenaient un échec de HTLC en file
  d'attente écrit par LDK 0.2.7 ou 0.2.8.

- [Core Lightning 26.12rc4][] est la dernière version candidate de la prochaine version majeure de cette implémentation populaire de nœud
  LN, à la suite de la candidate décrite dans le [Bulletin #434][news434 cln rc3]. Elle corrige une régression dans Core Lightning 26.06.10
  : après avoir abandonné un message de gossip surdimensionné provenant d'un pair, le nœud cessait de lire les messages suivants de ce pair.
  La connexion expirait alors et était rétablie en boucle, ce qu'un utilisateur a signalé se produire environ 13 fois par heure. Aucune
  version de maintenance 26.06 ne contient encore le correctif. La candidate corrige également les recherches `fetchbip353` d' instructions
  de paiement [BIP353][] pour des domaines dont la configuration DNSSEC est en cours de changement d'algorithmes de signature.

## Changements notables dans le code et la documentation

_Changements récents notables dans [Bitcoin Core][bitcoin core repo], [Core Lightning][core lightning repo], [Eclair][eclair repo],
[LDK][ldk repo], [LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Interface de portefeuille matériel (HWI)][hwi repo], [Rust
Bitcoin][rust bitcoin repo], [BTCPay Server][btcpay server repo], [BDK][bdk repo], [Propositions d'amélioration de Bitcoin (BIP)][bips
repo], [Lightning BOLTs][bolts repo], [Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition repo], et [BINANAs][binana
repo]._

- [Bitcoin Core #36506][] et [#36328][bitcoin core #36328] corrigent plusieurs cas où le relais [one-parent-one-child (1p1c)][topic package
  relay] pouvait cesser de propager une augmentation de frais [CPFP][topic cpfp]. Auparavant, un nœud assignait la nouvelle tentative d'un
  enfant orphelin à l'un des pairs qui l'avaient annoncé, et si ce pair se déconnectait en premier, l'enfant n'était jamais réessayé. La
  réception d'une copie d'un parent déjà dans le mempool dépourvue de witness marquait le txid du parent comme rejeté, de sorte que si le
  parent quittait ensuite le mempool, ses enfants étaient abandonnés. Si le parent était toujours manquant, une copie dépouillée de celui-ci
  pouvait à la place annuler les requêtes du nœud visant à le récupérer. Un package qui échouait à la vérification du taux de frais
  abandonnait également l'enfant, même s'il pouvait encore réussir avec la version du parent d'un autre pair. Certains de ces cas pouvaient
  être provoqués délibérément par un pair. La seconde PR permet à un package accepté puis immédiatement évincé d'un mempool plein d'être
  réexaminé avec un enfant à plus haut taux de frais avant le bloc suivant.

- [Bitcoin Core #36948][] corrige un bogue affectant Bitcoin Core 32.1 qui pouvait empêcher un nœud élagué utilisant [assumeUTXO][topic
  assumeutxo] avec l' option `-blockfilterindex` ou `-coinstatsindex` activée, après quoi l'index ne pouvait plus être reconstruit qu'avec
  une réindexation complète. Depuis Bitcoin Core #34897 (voir Le [Bulletin #414][news414 index]), un index n'enregistre sa progression que
  jusqu'au dernier flush de l'état de chaîne, et chaque flush rapporte le bloc qu'il a effectivement flushé. Un flush effectué pendant la
  connexion d'un bloc rapportait donc ce bloc avant que l' index ne l'ait traité, et une ancienne vérification dans l'index sautait
  l'enregistrement chaque fois que le bloc rapporté n'était pas encore sur la chaîne de l'index. Pendant qu'un snapshot était validé en
  arrière-plan, la progression enregistrée de l'index cessait d'avancer, mais l'élagage suivait sa progression non enregistrée et supprimait
  des blocs dont il aurait à nouveau besoin. Lorsque la validation en arrière-plan se terminait, l'index redémarrait depuis sa progression
  enregistrée, et le nœud s'arrêtait avec une erreur fatale. Il refusait alors de démarrer avec l'index activé. Le correctif supprime cette
  ancienne vérification.

- [Bitcoin Core #35433][] déprécie l'argument `replaceable` de dix RPC de portefeuille et de transaction brute, y compris
  `createrawtransaction`, `createpsbt`, `send`, `sendtoaddress`, et `bumpfee`. Le lui passer renvoie désormais une erreur à moins que le
  nœud ne soit démarré avec `-deprecatedrpc=bip125`. L'argument définit le signal d'adhésion [RBF][topic rbf] [BIP125][], mais depuis que le
  full RBF est devenu la politique par défaut dans Bitcoin Core 28.0, les nœuds utilisant la politique par défaut relaient les remplacements
  qu'une transaction émette ou non un signal. Cela poursuit la suppression des champs et options liés à BIP125 (voir le [Bulletin
  #407][news407 rbf]).

- [Eclair #3452][] corrige un bogue qui pouvait permettre à un payeur d'obtenir une facture [BOLT12][topic offers] pour bien moins que le
  prix d'une offre. Une offre peut permettre au payeur d'acheter plusieurs unités d'un article, et sa demande de facture indique combien.
  Eclair calculait le montant de la facture en multipliant le prix unitaire par cette quantité, sans vérifier le dépassement de capacité. Un
  payeur demandant une très grande quantité pouvait faire revenir le résultat à un petit nombre et recevoir une facture pour peu ou rien. Un
  commerçant qui livrait la quantité demandée pouvait perdre presque toute sa valeur. Eclair rejette désormais de telles demandes de
  facture. Il rejette également une quantité de zéro, que BOLT12 interdit déjà. Seules les offres créées par des plugins Eclair sont
  affectées, parce que le RPC `createoffer` d'Eclair ne peut pas créer d'offres permettant une quantité.

- [LDK #5803][] corrige une vulnérabilité qui pourrait permettre à un pair de [splicing][topic splicing] malveillant de voler la valeur de
  [HTLC][topic htlc] en attente. Lors d'un splice, LDK envoie sa signature pour la nouvelle transaction d'engagement avant que son
  `ChannelMonitor`, qui surveille la chaîne et [pénalise][topic ln-penalty] les engagements révoqués, n'enregistre cet engagement.
  Auparavant, si le pair abandonnait ensuite le splice, LDK oubliait la négociation, mais le pair conservait la signature. Une fois cet
  engagement révoqué, le pair pouvait négocier à nouveau la même transaction de splice, la faire confirmer, et diffuser l'engagement
  révoqué. Sans les données de HTLC pour cet engagement, LDK ne pouvait pas réclamer ses sorties HTLC. LDK refuse désormais de renégocier
  une transaction de splice qu'il a signée dans une négociation abandonnée. Seuls les nœuds qui acceptent des splices initiés par des pairs
  sont affectés, ce qui est désactivé par défaut. Eclair a corrigé la semaine dernière un bogue exploitable par la même attaque (voir le
  [Bulletin
  #434][news434 eclair]).

- [LDK #5800][] et [#5801][ldk #5801] corrigent deux façons pour un pair de canal de contourner les limites sur les [HTLC][topic htlc] qu'il
  envoie à LDK. La première corrige les limites de LDK sur le nombre et la valeur totale des HTLC entrants. Elles ne comptaient pas les HTLC
  que LDK avait retirés mais dont le retrait n'avait pas encore été acquitté par le pair avec `revoke_and_ack`. En retenant cet
  acquittement, un pair pouvait ajouter des HTLC au-delà des deux limites. La seconde corrige la vérification selon laquelle l' ouvreur du
  canal peut se permettre chaque nouveau HTLC. Lorsque l'ouvreur relevait le taux de frais avec un message `update_fee` et signait un
  engagement au nouveau taux, LDK continuait à vérifier les nouveaux HTLC à l'ancien taux jusqu'à ce que l'ouvreur acquitte un engagement
  antérieur avec `revoke_and_ack`. En retardant cet acquittement, l'ouvreur pouvait ajouter des HTLC qui laissaient trop peu de son solde
  pour payer les frais plus élevés et conserver sa réserve de canal. Voir le [Bulletin #434][news434 ldk fee] pour un correctif lié à une
  mise à jour de frais.

- [LDK #5788][], [#5787][ldk #5787], [#5786][ldk #5786], [#5784][ldk #5784], et [#5782][ldk #5782] corrigent plusieurs façons pour un pair
  de canal de laisser un nœud LDK incapable de redémarrer. Dans chaque cas, les actions du pair laissaient un état sauvegardé qui faisait
  paniquer LDK ou l'empêchait de se charger à chaque démarrage suivant, de sorte que le nœud ne pouvait ni surveiller ni faire respecter ses
  canaux. Dans un cas, un pair ouvrait un canal dont l'identifiant correspondait à celui d'un canal que LDK avait fermé et archivé, sans
  rien financer. LDK prenait alors le nouveau canal pour le canal archivé lors du redémarrage (voir le [Bulletin #432][news432 ldk id] pour
  des collisions d'identifiants de canal connexes). Dans un autre, un pair retenait un message `commitment_signed` qu'il devait jusqu'à ce
  que le nœud redémarre, après quoi LDK procédait à un [splice][topic splicing] et sauvegardait un HTLC sans enregistrer d'où il provenait.
  Deux des autres cas n'affectent que les nœuds utilisant la persistance asynchrone de LDK, qui est encore en bêta, et le troisième exige
  qu'un mineur confirme une transaction non standard.

- [LND #11713][] permet aux builds de version de LND de recevoir des paiements [offre BOLT12][topic offers], complétant une série qui
  comprend aussi [#11532][lnd #11532], [#11636][lnd #11636], [#11683][lnd #11683], [#11696][lnd #11696], et [#11700][lnd #11700]. Les
  travaux antérieurs pouvaient créer des offres et répondre à des demandes de facture uniquement dans des builds de développement, et LND ne
  pouvait pas régler les paiements résultants (voir le [Bulletin #431][news431 lnd]). LND répond désormais à une demande de facture sans
  rien stocker : les données nécessaires au règlement du paiement circulent, authentifiées, à l'intérieur du [chemin aveuglé][topic rv
  routing] utilisé par le paiement, et la facture est écrite dans la base de données lorsque le paiement est terminé. Les nouvelles offres
  sont aveuglées par défaut, masquant le nœud récepteur derrière un chemin qui commence chez l'un de ses pairs de canal. De nouveaux RPC
  listent, désactivent, et réactivent les offres. La réception est désactivée par défaut tant que LND ne dispose pas d'une limite par pair
  sur les demandes de facture, et elle exige le backend de base de données SQL de LND. Les builds de version ne peuvent toujours pas payer
  des offres.

- [BTCPay Server #7899][] supprime la prise en charge de l'envoi et de la réception de paiements [payjoin][topic payjoin] utilisant
  [BIP78][], que BTCPay Server avait ajouté en 2020 (voir le [Bulletin #94][news94 payjoin]). Lors de la réception, BTCPay Server planifiait
  la diffusion de la transaction originale du dépensier au cas où la transaction payjoin ne serait jamais diffusée. L'auteur de la PR
  explique que ce mécanisme de repli pouvait conduire à des paiements en double : un client qui croyait qu'un paiement avait échoué pouvait
  payer à nouveau, et la transaction originale serait diffusée plus tard. L'auteur a jugé qu'un correctif sûr serait trop complexe à
  maintenir et a noté que certains portefeuilles sont passés au protocole payjoin asynchrone de [BIP77][], que BTCPay Server n'a jamais
  implémenté. Après la mise à niveau, les boutiques qui avaient activé payjoin cessent de le proposer, et les transactions de repli encore
  en attente de diffusion sont supprimées. [BIPs #2383][] retire BTCPay Server de la liste des implémentations de BIP78.

- [BIPs #2070][] ajoute [BIP445][], qui spécifie le protocole FROST pour créer des [signatures à seuil][topic threshold signature] qui sont
  des signatures schnorr [BIP340][] valides (voir le [Bulletin #315][news315 frost]). Après une configuration dans laquelle n participants
  reçoivent chacun une part d'une clé, n'importe lesquels parmi t peuvent signer conjointement. Le résultat est indiscernable onchain d'une
  dépense taproot par chemin de clé à signataire unique. Le BIP ne couvre que la signature : les participants doivent d'abord créer la clé
  partagée avec un protocole séparé, tel que ChillDKG (voir le [Bulletin #312][news312 chilldkg]), ou un distributeur de confiance. Suivant
  la conception de MuSig2 ([BIP327][]), il prend en charge [BIP32][] et le tweaking de clé taproot et permet aux signataires de vérifier les
  signatures partielles des autres afin d'identifier un participant qui fait échouer la signature. Les groupes sont limités à 128
  participants. Le BIP inclut une implémentation de référence et des vecteurs de test.

- [BIPs #2388][] annule une modification de [BIP360][], la proposition P2MR, qui rendait une sortie avec un arbre de scripts à feuille
  unique dépensable par quiconque révélait cette feuille (voir le [Bulletin #411][news411 p2mr]). Cette règle visait à décourager les
  portefeuilles d'omettre une feuille de repli [post-quantique][topic quantum resistance] ou autre. L'auteur de la PR a noté que du code de
  portefeuille réutilisant la construction d'arbre de taproot pouvait alors créer accidentellement une sortie à feuille unique que les
  mineurs pouvaient prendre. Le script de la feuille est désormais exécuté, comme dans tapscript, et le BIP note que la politique des
  portefeuilles et de relais peut encore décourager les arbres à feuille unique sans règle de consensus. Deux autres PR, [BIPs #2232][] et
  [#2376][bips
  #2376], ajoutent les premiers vecteurs de test pour dépenser des sorties P2MR et corrigent un
  vecteur de test dont le script pouvait être dépensé sans signature.

## Joyeuses fêtes !

Il s'agit du dernier bulletin régulier de l'année de Bitcoin Optech. Le vendredi 18 décembre, nous publierons notre neuvième bulletin annuel
de rétrospective. La publication régulière reprendra le vendredi 1er janvier.

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /fr/newsletters/2026/12/04/#declaration-commune-sur-la-priorisation-des-signatures-post-quantiques
[ai statement]: https://www.anthropic.com/news/joint-statement-cryptography
[chrome p256]: https://blog.google/security/keeping-https-connections-safe-in-chrome/
[edge p256]: https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/
[news421 shrincs]: /fr/newsletters/2026/09/04/#bip-preliminaire-shrincs
[jo secp]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/6
[ap crypto update]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/65
[kl alone]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/73
[news412 tripwire]: /fr/newsletters/2026/07/03/#declencher-la-desactivation-d-ec-par-une-depense-vers-un-point-nums-ou-par-une-majorite-de-hashrate
[pw leaves]: https://delvingbitcoin.org/t/separate-leaf-types-for-ecc-and-pqc-scripts/3288
[bb tripwire]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/62
[pw tripwire]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485
[si optin]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/2
[sh consensus]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/5
[pw scale]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/9
[gs p521 cost]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/98
[chow shrincs]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/113
[jp minimal]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/104
[btc opcodes]: https://x.com/benthecarman/status/2130578719576351058
[ec opcodes]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/122
[mo simple]: https://delvingbitcoin.org/t/simply-modernized-bitcoin-cryptography/3459
[raw canon ml]: https://groups.google.com/g/bitcoindev/c/RAgajcn-gp4
[raw canon bip]: https://github.com/craigraw/bips/blob/canonical-descriptor/bip-canonical-descriptor.md
[pyth sme ml]: https://groups.google.com/g/bitcoindev/c/gmHOr6JRJyU
[pyth sme bip]: https://github.com/bitcoin/bips/pull/2353
[news408 qr]: /fr/newsletters/2026/06/05/#discussion-sur-les-charges-utiles-de-signature-par-qr-pour-les-portefeuilles-miniscript
[ledger 2.6.0]: https://github.com/LedgerHQ/app-bitcoin-new/blob/master/CHANGELOG.md
[ingala nonces]: https://delvingbitcoin.org/t/state-minimization-in-musig2-signing-sessions/626/11
[news292 musig2]: /fr/newsletters/2024/03/06/#psbt-pour-plusieurs-sessions-de-signature-musig2-concurrentes
[passport 2.4.0]: https://github.com/Foundation-Devices/passport2/releases/tag/v2.4.0
[sparrow 2.5.7]: https://github.com/sparrowwallet/sparrow/releases/tag/2.5.7
[floresta v0.10.0]: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0
[news423 swiftsync]: /fr/newsletters/2026/09/18/#ameliorations-du-telechargement-initial-des-blocs-d-utreexo
[exnode delving]: https://delvingbitcoin.org/t/exnode-a-bitcoin-full-node-in-elixir-otp/3144
[roundtable delving]: https://delvingbitcoin.org/t/roundtable-a-protocol-for-multisig-coordination-over-public-nostr-relays/3451
[roundtable repo]: https://github.com/cofund-org/roundtable
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[loc stratum del]: https://delvingbitcoin.org/t/stratum-local-a-binary-local-mining-protocol-for-home-miners-and-lans/3146
[news310 ipc]: /fr/newsletters/2024/07/05/#bitcoin-core-30200
[loc stratum draft git]: https://git.mutatrum.com/mutatrum/stratum-local/src/branch/master/spec/bip-stratum-local.md
[loc stratum ref git]: https://git.mutatrum.com/mutatrum/stratum-local
[loc stratum bitaxe git]: https://github.com/mutatrum/ESP-Miner/tree/stratum-local
[loc stratum ava git]: https://github.com/mutatrum/canaan_sdk_for_linux/tree/stratum-local
[LDK v0.2.9]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.9
[LDK v0.3-rc5]: https://github.com/lightningdevkit/rust-lightning/tree/v0.3-rc5
[Core Lightning 26.12rc4]: https://github.com/ElementsProject/lightning/releases/tag/v26.12rc4
[LDK #5803]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5803
[LDK #5800]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5800
[ldk #5801]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5801
[LDK #5788]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5788
[ldk #5787]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5787
[ldk #5786]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5786
[ldk #5784]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5784
[ldk #5782]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5782
[news431 ldk rc]: /fr/newsletters/2026/11/13/#ldk-v0-3-rc4
[news434 cln rc3]: /fr/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /fr/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /fr/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /fr/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /fr/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /fr/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /fr/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /en/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /fr/newsletters/2024/08/09/#proposition-de-bip-pour-les-signatures-a-seuil-sans-script
[news312 chilldkg]: /fr/newsletters/2024/07/19/#protocole-de-generation-de-cles-distribue-pour-frost
[news411 p2mr]: /fr/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
