---
title: 'Bulletin Hebdomadaire Bitcoin Optech #434'
permalink: /fr/newsletters/2026/12/04/
name: 2026-12-04-newsletter-fr
slug: 2026-12-04-newsletter-fr
type: newsletter
layout: newsletter
lang: fr
---
Le bulletin de cette semaine relaie une déclaration commune de neuf développeurs donnant la priorité aux signatures post-quantiques pour
Bitcoin, décrit une preuve STARK de l'ensemble UTXO, résume un recensement des sorties dont les clés ou scripts sont déjà onchain, et
examine une attaque qui relie des adresses à des nœuds via la rediffusion du portefeuille. Sont également incluses nos rubriques régulières
résumant les propositions et discussions sur la modification des règles de consensus de Bitcoin, annonçant de nouvelles versions et versions
candidates, et décrivant les changements notables dans les logiciels populaires d'infrastructure Bitcoin.

## Nouvelles

- **Déclaration commune sur la priorisation des signatures post-quantiques :** Pieter Wuille a [publié][pq statement] sur Delving Bitcoin
  une déclaration signée par neuf développeurs indiquant qu'ils font de la disponibilité des signatures [post-quantiques][topic quantum
  resistance] dans Bitcoin leur priorité absolue. Les signataires sont Antoine Poinsot, Cory Fields, Greg Sanders, Jonas Nick, Matt Corallo,
  Michael Ford, Mark "Murch" Erhardt, Pieter Wuille, et Tim Ruffing. Ils ont signé en tant qu'individus et ont écrit qu'ils ne parlent au
  nom d'aucune organisation ni d'aucun projet.

  Les signataires ont l'intention de rédiger un ensemble de propositions d'ici la fin janvier 2027 qui permettrait aux utilisateurs
  d'effectuer des transactions en toute sécurité sur Bitcoin sans dépendre uniquement de la cryptographie à courbe elliptique. Les
  propositions incluront un schéma de signature post-quantique, son intégration dans Bitcoin Script, et au moins un nouveau type de sortie.
  La déclaration indique que cela s'appuie sur les projets de BIP existants pour les signatures post-quantiques et sur une vaste discussion
  des chemins de mise à niveau (voir les bulletins [#421][news421 shrincs] et [#425][news425 pqout]).

  La déclaration attribue cette priorité plus élevée et ce calendrier accéléré à des événements récents, notamment "les découvertes
  auxquelles le gouvernement américain a fait référence le 2 décembre". Les signataires ont écrit qu'ils ne sont au courant d'aucune attaque
  concrète et ne disposent d'aucune information non publique.

- **Preuve STARK de l'ensemble UTXO au bloc 972 500 :** l-henri a [publié][lh stark] sur Delving Bitcoin une preuve STARK de 1,6 Mo de
  l'ensemble UTXO après le bloc 972 500 qu'un navigateur vérifie en environ une demi-seconde. Un STARK est une preuve succincte qu'un calcul
  a été effectué correctement. Selon l-henri, celle-ci montre qu'une chaîne d'en-têtes depuis le bloc genesis a le chainwork indiqué et suit
  les règles d'en-tête de Bitcoin Core, à l'exception de la règle contre les horodatages trop éloignés dans le futur, et que rejouer les
  blocs 935 001 à 972 500 au-dessus de l'instantané [assumeUTXO][topic assumeutxo] dont le hachage est intégré en dur dans Bitcoin Core pour
  la hauteur 935 000 produit un ensemble UTXO dont le `hash_serialized` correspond à celui calculé par Bitcoin Core. Comme le rejeu commence
  à partir de cet instantané, le résultat repose sur la même confiance que son chargement et n'est pas une preuve depuis le genesis.
  ZeroSync avait précédemment démontré une preuve STARK de la chaîne d'en-têtes (voir le [Bulletin #269][news269 zerosync]).

  Comme avec le paramètre `assumevalid` de Bitcoin Core, la preuve ne vérifie pas les scripts ni les signatures. l-henri a ensuite
  [ajouté][lh stark fix] que, contrairement à `assumevalid`, elle n'applique pas non plus les verrous temporels relatifs de [BIP68][] et ne
  compte pas les opérations de signature P2SH et witness dans la limite par bloc. Des preuves Lean 4 vérifiées par machine montrent que ses
  contraintes appliquent une spécification Lean des règles, mais cette spécification a été fuzzée de manière différentielle contre le code
  de Bitcoin Core plutôt que démontrée équivalente à celui-ci. La preuve suppose également la solidité du système de preuve sous-jacent, y
  compris lorsqu'il est utilisé récursivement (voir le [Bulletin #425][news425 snark]), et ce travail n'a fait l'objet d'aucune revue
  externe.

  l-henri prévoit d'essayer un correctif permettant à Bitcoin Core de charger un instantané attesté par une telle preuve et de sauter la
  validation en arrière-plan, mais s'attend à ce que cela soit controversé et a d'abord demandé des avis. Anthony Towns a [soutenu][towns
  stark] que les preuves de mises à jour de l'ensemble UTXO resteraient utiles plus longtemps que les preuves de validation complète des
  blocs, puisque les soft forks ne changent généralement que cette dernière. Towns a également [demandé][towns stark hash] si Bitcoin Core
  devrait produire un hachage merklisé de l'ensemble UTXO, ce à quoi l-henri a [répondu][lh stark hash] que cela permettrait des preuves
  d'inclusion et d'exclusion par pièce et la vérification d'un instantané par morceaux.

- **Recensement des sorties exposées :** duncan0k a [publié][exposed del] sur Delving Bitcoin un recensement de l'ensemble UTXO au bloc 975
  019 qui comptabilise la valeur détenue dans les sorties dont la clé publique ou le script a déjà été publié onchain. Ce recensement fait
  suite à la proposition de l'auteur pour un projet de BIP362 ([BIPs #2294][]) qui définit une classification des sorties exposées en quatre
  niveaux : `EXPOSED_AT_REST`, qui identifie une exposition longue telle que décrite dans [BIP360][], `EXPOSED_ON_SPEND`, qui identifie une
  exposition courte telle que décrite dans le même BIP, `NOT_EXPOSED`, qui identifie les sorties qui nécessitent une signature
  post-quantique valide sur chaque chemin de dépense, et `UNDETERMINED`, qui identifie les sorties pour lesquelles la sémantique du script
  n'a pas pu être déduite.

  Le recensement a pris en compte tous les UTXO jusqu'à la hauteur de bloc 975 019. Selon l'étude, 35,6 % de la valeur de l'ensemble UTXO se
  trouve dans des sorties dont la clé publique ou le script est déjà public, pour un total de 7 164 754,12 BTC. Parmi ceux-ci, 1 937 232,46
  BTC se trouvent dans des sorties P2TR, P2PK et multisig nues, dont les clés publiques en clair sont dans les sorties, tandis que le reste
  se trouve dans des sorties P2PKH, P2WPKH, P2SH et P2WSH, qui comptent parce que leurs clés ou scripts ont été publiés onchain. Ces
  chiffres ont été obtenus en prenant les divers hachages de l'ensemble UTXO et en les comparant à chaque script ou clé publié onchain,
  jusqu'à la hauteur de bloc spécifiée. Pour plus d'informations sur les méthodes adoptées, les lecteurs peuvent se référer au
  [dépôt][exposed repo].

  duncan0k a souligné que le décompte du recensement diffère de la classification `EXPOSED_AT_REST` exprimée dans BIP362. Il a également
  déclaré que le décompte des sorties non comptées ne correspond pas aux classifications `EXPOSED_ON_SPEND` du projet, puisque certaines
  sorties non comptées sont classées comme `UNDETERMINED`.

- **Relier des adresses à des nœuds via la rediffusion du portefeuille :** Abubakar Sadiq Ismail a [publié][ismail rebroadcast] sur Delving
  Bitcoin une attaque, imaginée avec Pol Espinasa, qui utilise la rediffusion du portefeuille de Bitcoin Core pour relier une adresse à
  l'adresse IP du nœud dont le portefeuille la suit. Un nœud n'annonce normalement pas une transaction déjà présente dans son mempool à un
  pair nouvellement connecté, mais le portefeuille de Bitcoin Core réannonce toutes les 12 à 36 heures les transactions non confirmées qu'il
  a envoyées ou reçues. Un attaquant paie un petit montant à une adresse cible avec un taux de frais peu susceptible d'être confirmé
  rapidement, de sorte que le portefeuille qui suit cette adresse rediffuse plus tard le paiement. L'attaquant connecte ensuite un nouveau
  pair à chaque nœud candidat et voit lequel l'annonce. Cette fuite est connue depuis 2014 (voir [Bitcoin Core #3828][] et le [Bulletin
  #64][news64 rebroadcast]). La simulation regtest d'Ismail a identifié le bon nœud dans 30 tentatives sur 30, et il a estimé le coût à
  environ 300 à 570 sats par transaction.

  Ismail a noté que l'attaque fonctionne contre tout portefeuille Bitcoin Core, y compris les portefeuilles watch-only et ceux utilisés par
  des logiciels tels que Sparrow, Specter Desktop, Liana, JoinMarket, et Eclair. Il a également noté que la rediffusion n'utilise pas la
  [diffusion privée][topic transaction origin privacy], même pour une transaction initialement envoyée de cette manière, et qu'un nœud avec
  à la fois des pairs [Tor][topic anonymity networks] et des pairs clearnet révèle son adresse IP clearnet.

  Régler `-walletbroadcast=0` arrête la rediffusion mais désactive aussi la diffusion initiale par le portefeuille de ses propres
  transactions. Trois PR ouvertes proposent des changements plus ciblés. Elles ne sont pas mutuellement exclusives, mais les développeurs ne
  sont pas d'accord sur la question de savoir si le portefeuille devrait cesser de rediffuser les transactions qu'il reçoit. [Bitcoin Core
  #36482][] par Ava Chow ne rediffuse qu'une transaction qui n'était pas déjà dans le mempool du nœud. Martin Zumsande a [répondu][zumsande
  rebroadcast] qu'un attaquant pourrait toujours utiliser des [remplacements][topic rbf] pour retirer la transaction implantée des mempools
  tout en la laissant valide pour que le portefeuille la rediffuse. Zumsande a suggéré d'ajouter sa [Bitcoin Core #36398][], qui empêche le
  portefeuille de rediffuser les transactions qui ne dépensent pas ses propres entrées ou de les réajouter au mempool du nœud, ainsi que la
  [Bitcoin Core #36481][] de Chow, qui ajoute une RPC `rebroadcastwallettx` et une action GUI afin que les récepteurs puissent rediffuser
  manuellement. Chow s'était auparavant [opposée][chow rebroadcast] à la PR de Zumsande, arguant que rediffuser les transactions reçues aide
  à leur confirmation et que l'augmentation de frais [CPFP][topic cpfp] requiert que la transaction parente soit dans le mempool du nœud.
  Chow a suggéré à la place que les nœuds rediffusent aussi des transactions sans lien avec leurs portefeuilles (voir le [Bulletin
  #148][news148 rebroadcast]).

## Modification du consensus

_Une nouvelle section mensuelle résumant les propositions et discussions sur la modification des règles de consensus de Bitcoin._

- **Poursuite de la discussion sur BIP54 :** À la suite du [résumé][news430 bip54] du mois dernier sur le soft fork de [nettoyage du
  consensus][topic consensus cleanup] ([BIP54][]), LearnBitcoin.com a [publié][lb delving grace] des mesures sur mainnet des discontinuités
  d'horodatage de blocs [time warp][topic time warp] que BIP54 encadrerait. Sur tous les ajustements de difficulté jusqu'au bloc 973 728, le
  premier bloc d'une période était antérieur au dernier bloc de la période précédente seulement dix fois. Le pire cas était de 1 127
  secondes, au bloc 203 616 en octobre 2012. Depuis 2015, le pire cas est de 43 secondes, au bloc 812 448. Rien n'approche l'autorisation de
  7 200 secondes. La liste des discontinuités est publiée sous forme de [fichier CSV][time warp seams]. Antoine Poinsot a [reproduit][ap
  delving grace] le chiffre du pire cas avec une synchronisation des en-têtes mainnet modifiée pour appliquer la règle time warp de BIP54
  sur chaque bloc. Le bloc 203 616 est passé.

  Antoine Riard a [noté][ar delving libbitcoin] que libbitcoin-system implémente désormais la liste complète des changements de BIP54
  ([libbitcoin-system #2149][libbitcoin bip54], fusionnée le 3 novembre). Il prévoit toujours de la passer en revue par rapport à Bitcoin
  Core. Riard s'est [interrogé][ar delving mtp] sur le point de savoir si la règle du bloc de retarget, au maximum 7 200 secondes plus tôt
  que le bloc précédent, permet à celui qui fixe cet horodatage précédent d'invalider les prochains blocs de certains mineurs. Il a écrit
  que l'épinglage qu'il a décrit nécessiterait une majorité du hashrate, qu'il pourrait être combiné avec du selfish mining, et qu'il ne
  pense pas que cela change le dossier en faveur de BIP54. LearnBitcoin.com a [répondu][lb delving mtp] que la règle est mesurée à partir de
  l'horodatage du bloc précédent, et non du median time past, et qu'un nœud rejette déjà un bloc de plus de deux heures dans le futur, soit
  la même marge. Un bloc suivant horodaté honnêtement respecte toujours la règle pour tout bloc précédent que ce nœud a accepté, tant que
  les deux horloges concordent. Le modèle de bloc de Bitcoin Core est déjà aussi plus strict : un bloc de retarget a pour temps minimal
  l'heure du bloc précédent moins 600 secondes, la valeur de [BIP94][].

- **Tapleaf 0xc2 et la grande restauration de Script :** Julian Moik et Rusty Russell ont [publié][ju ml gsr] sur la liste de diffusion
  Bitcoin-Dev une vue d'ensemble de cinq documents spécifiant une seconde version de feuille [taproot][topic taproot], la feuille 0xc2. La
  proposition ne modifie pas les scripts legacy, segwit v0 ou tapleaf 0xc0. Il s'agit de la version mise à jour en cinq documents des
  travaux [BIP440][] et [BIP441][] traités dans le [Bulletin #399][news399 gsr]. BIP440 généralise le budget d'opérations de signature de
  [BIP342][] à chaque opération : un budget à l'échelle de la transaction financé par le poids. Dans le dernier projet, le poids des entrées
  qui ont déjà leurs propres limites de signature ne finance plus le budget varops, et chaque opcode exécuté ainsi que chaque poussée de
  données paie une charge fixe. Des [macros réutilisables][gsr macros] permettent à un script de déclarer une séquence d'instructions
  répétée une seule fois. Chaque référence est remplacée avant l'exécution, de sorte que le script s'exécute comme si ces instructions
  avaient été écrites inline. La charge fixe par opération, face à ce budget à l'échelle de la transaction, est ce qui maintient la sécurité
  d'un script compressé par macros : il paie toujours pour chaque opération qu'il contient, et son coût de validation reste dans le pire cas
  que les scripts existants, y compris la feuille 0xc0, autorisent déjà.

  BIP441 restaure les quinze opcodes désactivés dans Bitcoin 0.3.1, transforme les nombres en entiers non signés de longueur arbitraire, et
  augmente les limites de pile. `OP_TX` pousse des champs sélectionnés de la transaction de dépense, des sorties dépensées, et du contexte
  taproot. Les primitives étendues n'ajoutent aucune nouvelle cryptographie. `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]) et
  `OP_TWEAKADD` conservent les noms, valeurs et sémantiques de [BIP348][] et [BIP449][], et `OP_BYTEREV` inverse les octets d'un élément de
  pile. Ils ont écrit que cet ensemble peut exprimer des [covenants][topic covenants] généraux, y compris récursifs, ainsi que des
  vérifications par script de signatures basées sur des hachages comme solution de secours post-quantique, bien que les dépenses keypath
  devraient toujours être désactivées pour cet usage. Ils ont proposé d'activer les cinq documents ensemble comme un seul soft fork. La
  proposition mise à jour de restauration de Script reste compatible avec l'activation de [`OP_CHECKTEMPLATEVERIFY`][topic
  op_checktemplateverify], de [CSFS][topic op_checksigfromstack], ou de `OP_TEMPLATEHASH` ([BIP446][]) dans la feuille 0xc0. Les
  spécifications sont sur la [branche gsr-full][gsr specs], et un fork les implémentant est [bitcoin-gsr][gsr fork].

  Ils ont listé la valeur extractible par les mineurs (MEV) parmi les risques ouverts. Si l'issue d'un contrat partagé dépend de l'ordre des
  transactions, comme pour une bourse ou une enchère onchain, les mineurs pourraient tirer profit du choix de cet ordre, ce qui favoriserait
  les mineurs importants et sophistiqués. Ils ont également demandé si un opcode devrait permettre à la validation de vérifier les montants
  revendiqués par plusieurs entrées, comme le proposent [BIP443][] et [BIP345][]. Une itération antérieure proposait `OP_MULTI`, qui ferait
  en sorte que l'opcode suivant prenne un nombre variable d'éléments de pile. Un script pourrait additionner les montants des entrées sans
  boucle, et sans vérification différée de style `OP_VAULT`. Cette vue d'ensemble laisse cet opcode comme question ouverte.

- **Canal LN-Symmetry sur signet :** AaronZhang a [publié][az delving eltoo] sur Delving Bitcoin une troisième exécution du même canal jouet
  Alice/Bob/Carol [LN-Symmetry][topic eltoo], maintenant que Bitcoin Inquisition 29.4 active `OP_TEMPLATEHASH`. Il a utilisé les scripts du
  [projet BOLT][eltoo bolt] de Greg Sanders (voir le [Bulletin #390][news390 eltoo]) sur [signet][topic signet] : `OP_TEMPLATEHASH`
  ([BIP446][]), `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]), et `OP_INTERNALKEY` ([BIP349][]). La feuille de mise à jour
  fait 10 octets, et le witness de mise à jour reste constant à 143 octets. Il a publié intentionnellement un ancien état, et une mise à
  jour plus récente l'a remplacé, en sautant l'état intermédiaire. Comme `OP_TEMPLATEHASH` place le hachage de gabarit de la transaction sur
  la pile, CSFS peut vérifier une signature dessus sans que le witness fournisse le hachage. Il a noté qu'il ne s'agit que d'un canal jouet
  : une clé et aucun HTLC.

- **Mines quantiques et enchères de pièces vulnérables :** Cory Fields a [publié][cf ml landmines] sur la liste de diffusion Bitcoin-Dev ses
  expériences de pensée sur des règles [post-quantiques][topic quantum resistance] pour les sorties legacy, en laissant les mécanismes de
  soft fork pour un texte ultérieur. Après le jour Q, une dépense legacy devrait apporter une garantie collatérale quantiquement sûre
  correspondante. Avant le jour Q, le propriétaire cache une preuve de connaissance de la clé legacy dans une sortie quantiquement sûre par
  ailleurs ordinaire contenant un montant insignifiant. Un attaquant qui dépense la sortie legacy doit ajouter sa propre garantie
  collatérale et, faute de cette preuve, attendre l'expiration d'un délai (son exemple était 30 jours). Si le propriétaire révèle la preuve
  pendant le délai, il récupère à la fois les pièces legacy et la garantie collatérale de l'attaquant. Il a noté que cela récompense le fait
  de planter des appâts et rend non observable le nombre de pièces vulnérables. Il a également esquissé des enchères pour les pièces legacy
  qu'un attaquant dépense après ce délai, y compris une enchère en dollars qu'il a attribuée à Neha Narula, et a laissé le choix de la
  conception ouvert.

  Conduition a [répondu][cd ml landmines] que quelqu'un qui peut planter une mine aurait pu déplacer les pièces, donc l'appât est une
  mauvaise incitation. Phlebas a [répondu][ph ml landmines] qu'une enchère sans le consentement du propriétaire confisque les pièces.
  Phlebas a écrit que l'approche de Fields est préférable à [Hourglass][news395 hourglass] mais ajoute une complexité inutile et peut forcer
  les propriétaires de pièces legacy à se révéler.

- **Cadre de récupération post-quantique :** Tadge Dryja a [publié][td delving recovery] sur Delving Bitcoin un cadre pour des modifications
  du consensus qui ajoutent des conditions de dépense aux sorties existantes si la sécurité des courbes elliptiques est rompue. Il
  s'intéressait surtout aux schémas non préparés, où l'utilisateur n'a rien fait avant le jour Q et où la récupération ne dépend pas du type
  de sortie post-quantique choisi. Un secret accidentel, comme une clé ou un script caché dans une sortie hachée, un xpub [BIP32][], ou une
  clé interne taproot, est une donnée qui pourrait être rendue publique sans perdre le contrôle des pièces tant que la sécurité des courbes
  elliptiques tient, mais qui souvent ne l'a pas été. Un secret essentiel, comme une seed, confère le contrôle à lui seul. Exiger une
  dérivation BIP32 pour les sorties P2PK de 2009-2011 rendrait ces sorties indépensables, car BIP32 date de 2012. Il a décrit un dilemme.
  Exiger des secrets essentiels détruit certaines pièces, et accepter des secrets accidentels permet d'en voler certaines. Accepter l'un ou
  l'autre type (un OU logique) ouvre au vol et équivaut à l'option accidentels seulement, et exiger les deux (un ET logique) ouvre à la
  destruction et équivaut à l'option essentiels seulement. Une atténuation qu'il a décrite est celle des ères : preuves par secret essentiel
  du jour Q jusqu'à deux ans plus tard, puis secrets accidentels. Sous le régime des secrets accidentels, un P2WSH 2-sur-3 devient un
  1-sur-3 si chaque signataire dispose d'un ordinateur quantique cryptographiquement pertinent.

  duncan0k a [répondu][d0k delving recovery] avec une extraction de son recensement au bloc 975 019 (voir l'élément ci-dessus). En mettant
  P2TR de côté par rapport au chiffre principal de 35,6 % de ce recensement, il a compté 6 942 209 BTC, soit 34,5 % des 20 109 207 BTC non
  dépensés, dans 47 351 492 sorties dont la clé ou le script est déjà onchain. Il a compté P2TR séparément : la clé de sortie est onchain,
  tandis que la clé interne ou l'arbre de scripts ne l'est pas jusqu'à une dépense scriptpath.

- **Analyse de sécurité de SHRINCS :** Mikhail Kudinov a [publié][mk ml shrincs] sur la liste de diffusion Bitcoin-Dev, dans le fil qui
  portait le projet SHRINCS (voir le [Bulletin #421][news421 shrincs]), une première [analyse de sécurité][shrincs analysis] de ce schéma.
  L'article principal soutient que quelqu'un qui peut forger une signature peut aussi casser la fonction de hachage à partir de laquelle le
  schéma est construit (SHA256 dans ce cas). Une signature avec état et une solution de secours sans état partagent une même clé publique et
  ce même hachage, de sorte que les deux moitiés ne peuvent pas être vérifiées séparément puis additionnées. Comme le signataire choisit la
  forme de l'arbre avec état, l'argument doit couvrir toutes les formes d'arbres. Pour les paramètres proposés, il évalue la sécurité
  démontrée à 121,4 à 122,7 bits contre un ordinateur classique. Il a écrit qu'une borne plus serrée sur une étape partagée par les deux
  moitiés ajoute 34 bits à la valeur classique du chemin sans état, comparé aux bornes génériques. Contre un ordinateur quantique, la preuve
  cesse de fournir une garantie à environ 2^58,0 à 2^59,2 calculs de hachage. Ces chiffres reposent sur trois hypothèses non démontrées, et
  il a écrit que les projets n'ont pas reçu assez de revue externe. Kev rédige une version vérifiée par machine de la preuve,
  [Security-Analysis #1][shrincs lean].

- **Signatures post-quantiques sur la pile :** Conduition a [publié][c delving stack] sur Delving Bitcoin au sujet de la limite de 520
  octets par élément de pile et des signatures post-quantiques. Aucun schéma disponible aujourd'hui, autre que les isogénies, ne tient dans
  520 octets. Un [projet de BIP][shrincs stack bip], qu'il a dit en cours de réécriture, ajouterait une version de [tapscript][topic
  tapscript] qui redéfinit les opcodes `CHECKSIG` et relève la limite à 6 ko. L'inquiétude est le déni de service : un script peut dupliquer
  et hacher un grand élément, ce qui augmente le coût de validation au-delà de tout ce qui est possible sous la limite de 520 octets. Il a
  décrit les options disponibles : diviser les signatures en morceaux sous la limite actuelle, faire rejeter par certains opcodes les
  éléments surdimensionnés, optimiser l'interpréteur (par ex. [Bitcoin Core #36721][]), utiliser le budget varops de [BIP440][], ou
  conserver les signatures sur une pile séparée. Anthony Towns a [répondu][aj delving stack] que le découpage en morceaux est une rustine
  inutile, parce que les limites de tapscript peuvent être relevées, et qu'il préfère varops lorsque les scripts doivent manipuler des
  données non triviales. Julian Moik a [écrit][ju delving stack] que si la restauration complète est trop importante, une feuille
  post-quantique pourrait ne dépendre que de BIP440 : introduire la feuille 0xc2, relever les limites de pile, et laisser les opcodes
  restaurés pour plus tard. Pieter Wuille a [distingué][pw delving stack] une phase de court terme, qui devrait modifier le consensus, les
  portefeuilles et le workflow aussi peu que possible, d'une migration ultérieure. Pour cette phase initiale, il a qualifié le découpage en
  morceaux de stupide et considéré qu'une liste noire d'opcodes suffit, parce que des politiques réalistes n'ont pas besoin de dupliquer,
  hacher ou vérifier l'égalité de signatures.

- **NAEST pour les portefeuilles watch-only et les adresses stealth :** nazirk a [publié][nz delving naest] sur Delving Bitcoin une
  introduction à NAEST, une manière d'exécuter plus d'une fois l'étape AES de la signature FAEST. Il l'a proposée comme remplacement de la
  signature sans état dans [SHRINCS][news421 shrincs], ce qui impliquerait aussi de changer la façon dont ce schéma formate sa clé publique.
  Il n'a pas défini d'encodage pour des scripts Bitcoin utilisant la nouvelle clé. Dans la [spécification FAEST v3][faest spec] qu'il a
  citée, le signataire prouve la connaissance d'une clé AES. Le schéma est sans état : une clé peut signer de façon répétée sans suivre de
  compteur. Pour un portefeuille watch-only, le schéma exécute AES deux fois et partage le résultat intermédiaire comme clé de
  visualisation. Un autre appareil peut alors reconnaître les paiements entrants, tandis que la dépense requiert toujours le secret
  sous-jacent. Il a estimé cette signature à environ 7 210 octets, soit environ 39 % de plus que la signature FAEST de 5 170 octets à
  laquelle il l'a comparée. Toute personne qui apprend la clé de visualisation peut reconnaître les adresses du portefeuille. Il a comparé
  cette configuration à un niveau à [BIP32][], notant qu'elle a moins de capacités : une seule clé de visualisation voit chaque adresse sous
  sa racine, et elle ne crée pas de sous-arbres qui peuvent visualiser ou dépenser par eux-mêmes. Un niveau d'imbrication supplémentaire,
  décrit de manière approximative, permettrait à une branche d'avoir ses propres enfants. Une version stealth utilise une nouvelle clé pour
  chaque paiement, un peu comme les silent payments de [BIP352][], sauf que le dépensier inclut des données dans chaque paiement pour que le
  récepteur sache quelle clé a été utilisée. Les signatures de la variante stealth feraient environ 8 570 octets. Ces données sont un texte
  chiffré dont la taille dépend du mécanisme d'encapsulation de clé choisi, et elles accompagnent chaque nouvelle sortie au lieu de faire
  partie de la signature.

  Conduition a [répondu][c delving naest] que donner à quelqu'un la clé de visualisation lui permet de signer comme s'il détenait une clé
  FAEST normale. Il a écrit que cela est sûr si l'encodage de la clé publique enregistre combien de fois l'étape AES a été répétée. Jonas
  Nick a [répondu][jn delving naest] que NAEST devrait être sa propre proposition. La signature sans état de SHRINCS fait 5 777 octets et
  dispose déjà de preuves de projet. Selon son décompte, les signatures NAEST sont 25 % et 48 % plus grandes, et chaque paiement stealth
  ajoute un texte chiffré (1 088 octets avec ML-KEM-768) afin que le récepteur puisse récupérer la clé de cette sortie. Il a également écrit
  qu'aucune des deux fonctionnalités ne fonctionne en parallèle de la petite signature avec état de SHRINCS, de sorte que les utilisateurs
  renonceraient à ses signatures de 548 octets. Il a comparé NAEST à une conception plus long terme qu'il a appelée SHRINCS+, à environ 3,3
  ko et environ 1,3 fois le coût de signature et de vérification de la signature sans état de SHRINCS. nazirk a [approuvé][nz delving naest
  reply] que les fonctionnalités watch-only et stealth de NAEST ne se transposent pas à la signature avec état de SHRINCS, et a écrit qu'un
  NAEST mûr justifierait sa propre proposition.

## Mises à jour et versions candidates

_Nouvelles versions et versions candidates pour des projets d'infrastructure Bitcoin populaires. Veuillez envisager de mettre à niveau vers
les nouvelles versions ou d'aider à tester les versions candidates._

- [Eclair 0.14.7][] et [0.14.8][Eclair 0.14.8] sont des versions de sécurité pour cette implémentation de nœud LN. La version 0.14.7 corrige
  les bogues de [splicing][topic splicing] décrits dans la section des changements notables dans le code ci-dessous. Elle corrige aussi des
  bogues où des données invalides envoyées par un autre nœud pouvaient laisser un [HTLC][topic htlc] entrant sans réponse jusqu'à ce que le
  pair amont ferme le canal de force, ou amener Eclair à fermer lui-même un canal de force. D'autres corrections limitent la mémoire
  utilisée par des messages `announcement_signatures` précoces et empêchent un payeur d'utiliser un [chemin aveuglé][topic rv routing] avec
  des frais négatifs pour amener un nœud Eclair qui paie dans ce chemin à envoyer plus en aval qu'il n'a reçu. La version 0.14.8 corrige un
  plantage dans le processus de nettoyage des HTLC qu'Eclair exécute après un redémarrage et une exception lors du déchiffrement des
  [données d'attribution][topic attributable failures] pour des chemins de plus de 20 sauts. Elle exige également Bitcoin Core 32.x, qui
  doit être mis à niveau avant Eclair. Les versions remercient Erick Cestari, Matt Corallo, et tcp-raw pour leurs [divulgations
  responsables][topic responsible disclosures] et recommandent fortement la mise à niveau, car des nœuds malveillants pourraient exploiter
  certains des bogues corrigés. Voir les notes de version de [0.14.7][eclair 0.14.7 notes] et [0.14.8][eclair 0.14.8 notes] pour plus de
  détails.

- [Core Lightning 26.12rc3][] est la dernière version candidate pour la prochaine version majeure de cette implémentation populaire de nœud
  LN, à la suite de la candidate décrite dans le [Bulletin #432][news432 cln rc1]. À partir de cette version, le projet publie un binaire
  statique [construit de manière reproductible][topic reproducible builds] par architecture au lieu de binaires séparés pour chaque
  distribution Linux. Elle inclut également les deux changements de Core Lightning décrits dans la section des changements notables dans le
  code ci-dessous.

## Changements notables dans le code et la documentation

_Changements récents notables dans [Bitcoin Core][bitcoin core repo], [Core Lightning][core lightning repo], [Eclair][eclair repo],
[LDK][ldk repo], [LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet Interface (HWI)][hwi repo], [Rust Bitcoin][rust
bitcoin repo], [BTCPay Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement Proposals (BIPs)][bips repo], [Lightning
BOLTs][bolts repo], [Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition repo], et [BINANAs][binana repo]._

- [Bitcoin Core #34193][] corrige un bogue où une migration échouée d'un portefeuille legacy vers un portefeuille [descriptor][topic
  descriptors] pouvait arrêter le nœud et laisser un portefeuille partiellement migré. Auparavant, la migration supprimait le fichier
  original du portefeuille Berkeley DB (BDB) avant d'écrire la nouvelle base de données SQLite. Si une écriture échouait, cela déclenchait
  une assertion qui arrêtait Bitcoin Core. L'utilisateur devait alors restaurer manuellement le portefeuille à partir de la sauvegarde que
  la migration crée automatiquement. Bitcoin Core écrit désormais la nouvelle base de données dans un répertoire temporaire et ne remplace
  le fichier d'origine qu'une fois la nouvelle base de données complète. Si l'écriture échoue, le fichier d'origine est laissé intact et la
  migration renvoie une erreur au lieu d'arrêter le nœud. Si une étape ultérieure échoue, Bitcoin Core restaure automatiquement la
  sauvegarde. Un bogue antérieur de migration pouvait supprimer le répertoire du portefeuille lorsqu'une migration échouait (voir le
  [Bulletin #387][news387 migration]).

- [Bitcoin Core #36895][] réduit la mémoire utilisée par les [witnesses][topic segwit] des transactions en stockant chaque pile witness
  comme une unique allocation sérialisée au lieu d'une allocation séparée pour chaque élément de pile. Auparavant, chaque élément supportait
  son propre surcoût d'allocation, de sorte qu'une transaction construite avec de nombreux petits éléments witness pouvait occuper bien plus
  de mémoire que son poids ne le suggère. Les transactions ordinaires n'ont que quelques éléments par entrée et en bénéficient moins.
  L'auteur rapporte que la mémoire utilisée dans le pire cas par les transactions gardées en mémoire passe d'environ 28 à 1,6 octet par
  unité de poids. Cela permet au mempool de contenir plus de transactions dans sa limite `-maxmempool`. L'accès à un élément individuel
  requiert désormais l'analyse du witness depuis son début, et l'auteur rapporte que les blocs du pire cas prennent 50 à 70 ms de plus à
  valider.

- [Core Lightning #9684][] corrige un bogue où les nœuds avec plus de deux pairs [peer storage][topic peer storage] éligibles cessaient de
  mettre à jour les sauvegardes de canaux stockées chez ces pairs. Core Lightning envoie une sauvegarde chiffrée de tous ses canaux à chaque
  pair quand celui-ci se connecte. Après les ouvertures de canaux, fermetures, et révocations de commitment, il envoie aussi une copie mise
  à jour à deux pairs choisis aléatoirement (voir le [Bulletin #355][news355 storage]). Auparavant, la boucle de sélection testait le nombre
  de pairs éligibles au lieu du nombre déjà sélectionné, si bien qu'elle ne sélectionnait aucun pair lorsque plus de deux étaient éligibles
  et que ces mises à jour n'étaient jamais envoyées. La sauvegarde de chaque pair n'était donc à jour qu'à la date de la dernière connexion
  de ce pair, et les canaux ouverts depuis lors en étaient absents. Core Lightning sélectionne désormais deux des pairs éligibles au hasard.
  Le bogue affectait les versions depuis 25.05.

- [Core Lightning #9380][] ajoute deux RPC qui donnent au plugin de recherche de chemin `askrene` (voir le [Bulletin #316][news316 askrene])
  des informations sur la liquidité des canaux. `askrene-channel-observation` enregistre si une tentative de paiement d'un montant donné via
  un canal a échoué, a été acceptée, ou a réussi. Contrairement aux bornes fixes précédemment enregistrées avec `askrene-inform-channel`,
  les bornes apprises à partir des observations sont relâchées lorsque des observations plus récentes les contredisent. La deuxième RPC,
  `askrene-constrain-channel`, fixe des bornes strictes qui ne sont jamais relâchées. `xpay` rapporte désormais automatiquement des
  observations, et `askrene-inform-channel` est dépréciée. Cela étend l'utilisation des paiements réussis décrite dans le [Bulletin
  #418][news418 impressions].

- [Eclair #3438][] et [#3444][eclair #3444] corrigent deux bogues de [splicing][topic splicing] qu'un pair de canal malveillant pouvait
  exploiter. Le premier corrige la gestion d'un message `splice_init` ou `tx_init_rbf` envoyé sans avoir d'abord demandé la
  [quiescence][topic channel commitment upgrades]. Eclair répondait par `tx_abort` mais traitait ensuite le canal comme quiescent sans
  temporisation, de sorte qu'il cessait de signer, laissant un [HTLC][topic htlc] nouvellement relayé non signé jusqu'à ce que le pair
  accuse réception de l'abandon. En retardant cet accusé de réception, le pair pouvait garder le HTLC non signé au-delà de son expiration
  amont puis l'exécuter après que le HTLC amont avait été remboursé onchain. Eclair déconnecte désormais un tel pair, ce qui lui permet de
  faire échouer le HTLC vers l'amont (voir le [Bulletin #421][news421 eclair] pour un durcissement lié). Le second corrige un cas où un pair
  abandonnait un splice puis renégociait la même transaction de splice. Un commitment signé pendant la première tentative, bien que révoqué
  par la suite, pouvait toujours être diffusé une fois cette transaction confirmée, mais Eclair supprimait ses données HTLC à la
  confirmation. Il a besoin de ces données pour réclamer les sorties HTLC lors de la [pénalisation][topic ln-penalty] d'un commitment
  révoqué. Eclair ne supprime désormais que les données HTLC des commitments antérieurs à la transaction de financement que le splice
  dépense.

- [LDK #5741][] corrige un autre cas où un nœud de transfert pouvait perdre des fonds lors d'un redémarrage avec un état `ChannelManager`
  plus ancien que son `ChannelMonitor` (voir les bulletins [#392][news392 ldk holding] et [#426][news426 ldk stale]). Cela se produit
  lorsque le nœud s'arrête après que le moniteur a sauvegardé de nouvelles mises à jour de canal mais avant que le gestionnaire ne soit à
  nouveau sauvegardé. Au redémarrage, LDK ferme de force les canaux affectés. Auparavant, il faisait aussi échouer vers l'amont chaque
  [HTLC][topic htlc] que l'ancien gestionnaire gardait dans sa holding cell, la file des mises à jour pas encore envoyées au pair aval.
  Cependant, le moniteur plus récent pouvait montrer que certains de ces HTLC avaient depuis été engagés en aval. Le pair aval pouvait alors
  les réclamer onchain après que LDK avait remboursé le pair amont. Pour les paiements que le nœud avait envoyés lui-même, LDK pouvait
  signaler un échec, ce qui pouvait déclencher une nouvelle tentative qui paie deux fois. LDK laisse désormais aux HTLC connus du moniteur
  le soin d'être résolus par le moniteur.

- [LDK #5745][] corrige un bogue où une réorganisation d'un bloc pouvait amener LDK à cesser de rediffuser et d'[augmenter les frais][topic
  rbf] de deux types de transactions onchain. LDK suit chaque transaction qu'il doit faire confirmer, étiquetée avec la hauteur du bloc
  contenant la sortie qu'elle dépense. Si une réorganisation retire ce bloc, LDK abandonne la transaction parce que la sortie peut ne plus
  exister. Auparavant, deux transactions étaient à la place étiquetées avec la pointe de chaîne au moment de leur création. La première est
  la transaction de commitment que LDK diffuse lors d'une fermeture forcée de canal, qui dépense la sortie de financement. La seconde est
  une réclamation de HTLC utilisant une [préimage][topic htlc] apprise après la confirmation du commitment, qui dépense une sortie de
  commitment. Une réorganisation du seul bloc de pointe pouvait alors amener LDK à abandonner l'une ou l'autre transaction même si la sortie
  qu'elle dépense restait confirmée. LDK étiquette désormais les deux avec la hauteur où cette sortie a été confirmée.

- [LDK #5731][] corrige un bogue où un message `update_fee` de la part de l'ouvreur du canal pouvait amener LDK à oublier le taux de frais
  d'une mise à jour de frais déjà incluse dans un commitment. [BOLT2][] permet à l'ouvreur d'envoyer une nouvelle mise à jour de frais avant
  qu'une précédente n'ait été complètement engagée (voir le [Bulletin #418][news418 lnd fee] pour un changement LND connexe). Auparavant,
  LDK ne stockait qu'une seule mise à jour de frais en attente, de sorte que la plus récente remplaçait celle déjà engagée avant que LDK ait
  fini de l'appliquer. LDK continuait alors à utiliser le taux de frais antérieur aux deux mises à jour et pouvait produire des signatures
  qu'un pair honnête rejette, provoquant l'échec du canal. Sur les canaux non-[anchor][topic anchor outputs], un ouvreur malveillant pouvait
  aussi utiliser ce décalage pour pousser l'exposition de LDK aux [HTLC rognés][topic trimmed htlc] au-delà de sa limite configurée (voir le
  [Bulletin #162][news162 dust]). LDK suit désormais séparément les mises à jour de frais annoncées et engagées.

- [LND #11422][] empêche LND d'ouvrir ou d'accepter de nouveaux canaux utilisant le format de commitment static remote key (voir le
  [Bulletin #67][news67 static remote key]). La négociation automatique du type de canal exige désormais que les deux pairs prennent en
  charge les [anchor outputs][topic anchor outputs] et échoue sinon, au lieu de retomber sur static remote key. Les canaux static remote key
  existants ne sont pas affectés. L'option de configuration `protocol.no-anchors` n'a désormais plus aucun effet, donc un nœud qui la
  définissait annonce maintenant la prise en charge des anchors. Les notes de version avertissent que les applications utilisant LDK avec la
  négociation anchor désactivée, ce qui est la valeur par défaut dans LDK 0.2.8, ne peuvent pas ouvrir de nouveaux canaux avec un nœud LND
  qui inclut ce changement. LND avait déjà cessé d'ouvrir de nouveaux canaux legacy (voir le [Bulletin #425][news425 lnd legacy]), et Eclair
  a supprimé la prise en charge des deux formats l'an dernier (voir le [Bulletin #378][news378 eclair legacy]).

- [LND #11632][] implémente les règles textuelles ajoutées à [BOLT1][] par [BOLTs #1341][], qui interdisent les caractères de contrôle, les
  caractères de format, et quelques autres catégories Unicode dans les champs texte tels que les alias de nœud et les descriptions de
  facture. LND rejette désormais les factures [BOLT11][] dont les descriptions contiennent de tels caractères, y compris les retours à la
  ligne et les joiners à largeur nulle utilisés dans certains emoji. Un relecteur a noté que certaines autres implémentations créent encore
  des descriptions contenant des retours à la ligne. LND ne crée plus non plus de factures avec des descriptions contenant des retours à la
  ligne, et il échoue au démarrage si l'alias de nœud configuré enfreint les règles. La PR limite également un cache de messages gossip
  prématurés par taille plutôt que par nombre de messages, car tout pair connecté pouvait auparavant le remplir avec des centaines de
  mégaoctets.

- [BTCPay Server #7874][] corrige un bogue qui pouvait permettre à un paiement de retrait d'être payé deux fois sur Lightning (voir le
  [Bulletin #207][news207 pull] pour les paiements de retrait Lightning). Lors de la réconciliation des paiements sortants Lightning en
  cours, BTCPay Server annulait tout paiement sortant qui n'avait pas de [preuve de paiement][topic proof of payment] enregistrée. Si BTCPay
  Server plantait après avoir envoyé un paiement mais avant d'enregistrer sa preuve, le paiement sortant pouvait être annulé bien qu'il ait
  été payé. L'annulation d'un paiement sortant remet son montant à disposition du paiement de retrait, où le destinataire pouvait le
  réclamer à nouveau. BTCPay Server laisse désormais ces paiements sortants en cours pour que le commerçant les résolve.

{% include snippets/recap-ad.md when="2026-12-08 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481,36721,34193,36895,9684,9380,3438,3444,5741,5745,5731,11422,11632,1341,7874" %}
[pq statement]: https://delvingbitcoin.org/t/joint-statement-on-post-quantum-signature-prioritization/3166
[news425 pqout]: /fr/newsletters/2026/10/02/#poursuite-de-la-discussion-sur-les-types-de-sorties-pqc
[lh stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070
[news269 zerosync]: /fr/newsletters/2023/09/20/#demo-du-verificateur-de-chaine-d-en-tetes-stark
[lh stark fix]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/4
[news425 snark]: /fr/newsletters/2026/10/02/#agregation-de-signatures-a-l-echelle-du-bloc-via-des-snarks
[towns stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/3
[towns stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/5
[lh stark hash]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/6
[exposed del]: https://delvingbitcoin.org/t/how-much-btc-sits-behind-keys-or-scripts-already-on-chain-block-975-019/3088
[exposed repo]: https://github.com/duncan0k/btc-exposure-index
[ismail rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123
[news64 rebroadcast]: /en/newsletters/2019/09/18/#bitcoin-core-rebroadcasting-logic
[zumsande rebroadcast]: https://delvingbitcoin.org/t/exploiting-wallet-rebroadcast-to-link-addresses-to-node-ips-and-more/3123/2
[chow rebroadcast]: https://github.com/bitcoin/bitcoin/pull/36398#issuecomment-5936779475
[news148 rebroadcast]: /en/newsletters/2021/05/12/#bitcoin-core-pr-review-club
[news430 bip54]: /fr/newsletters/2026/11/06/#poursuite-de-la-discussion-sur-bip54
[lb delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/95
[time warp seams]: https://www.learnbitcoin.com/downloads/time-warp-seams.csv
[ap delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/96
[ar delving libbitcoin]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/97
[libbitcoin bip54]: https://github.com/libbitcoin/libbitcoin-system/pull/2149
[ar delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101
[lb delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101/2
[ju ml gsr]: https://groups.google.com/g/bitcoindev/c/wTUXHpzpV60
[news399 gsr]: /fr/newsletters/2026/04/03/#le-budget-varops-et-la-feuille-tapscript-0xc2-alias-script-restoration-sont-les-bip-440-et-441
[gsr specs]: https://github.com/jmoik/bips/tree/gsr-full
[gsr macros]: https://github.com/jmoik/bips/blob/gsr-full/bip-unknown-reusable-macros.md
[gsr fork]: https://github.com/bitcoin-gsr/bitcoin/tree/gsr
[az delving eltoo]: https://delvingbitcoin.org/t/eltoo-state-chain-on-signet-third-time-templatehash-csfs-internalkey/3012
[eltoo bolt]: https://github.com/instagibbs/bolts/tree/2026-01-eltoo_th
[news390 eltoo]: /fr/newsletters/2026/01/30/#mise-a-jour-ln-symmetry
[cf ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A
[cd ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/7z91TjbGAAAJ
[ph ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/Os3tLx8IBQAJ
[news395 hourglass]: /fr/newsletters/2026/03/06/#mise-a-jour-hourglass-v2
[td delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099
[d0k delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099/2
[mk ml shrincs]: https://groups.google.com/g/bitcoindev/c/HbVboXIFiG8
[news421 shrincs]: /fr/newsletters/2026/09/04/#bip-preliminaire-shrincs
[shrincs analysis]: https://github.com/SHRINCS/Security-Analysis
[shrincs lean]: https://github.com/SHRINCS/Security-Analysis/pull/1
[c delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128
[shrincs stack bip]: https://github.com/SHRINCS/shrincs-bip/pull/76
[aj delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/2
[ju delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/4
[pw delving stack]: https://delvingbitcoin.org/t/handling-pq-signatures-on-the-stack/3128/7
[nz delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139
[faest spec]: https://faest.info/faest-spec-v3.0.pdf
[c delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/2
[jn delving naest]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/4
[nz delving naest reply]: https://delvingbitcoin.org/t/introducing-naest-watch-only-wallets-and-stealth-addresses-for-post-quantum-bitcoin/3139/5
[Eclair 0.14.7]: https://github.com/ACINQ/eclair/releases/tag/v0.14.7
[Eclair 0.14.8]: https://github.com/ACINQ/eclair/releases/tag/v0.14.8
[eclair 0.14.7 notes]: https://github.com/ACINQ/eclair/blob/v0.14.7/docs/release-notes/eclair-v0.14.7.md
[eclair 0.14.8 notes]: https://github.com/ACINQ/eclair/blob/v0.14.8/docs/release-notes/eclair-v0.14.8.md
[Core Lightning 26.12rc3]: https://github.com/ElementsProject/lightning/releases/tag/v26.12rc3
[LDK #5741]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5741
[news432 cln rc1]: /fr/newsletters/2026/11/20/#core-lightning-26-12rc1
[news387 migration]: /fr/newsletters/2026/01/09/#bug-de-migration-de-portefeuille-bitcoin-core
[news355 storage]: /fr/newsletters/2025/05/23/#core-lightning-8140
[news418 impressions]: /fr/newsletters/2026/08/14/#core-lightning-9150
[news421 eclair]: /fr/newsletters/2026/09/04/#eclair-3366
[news426 ldk stale]: /fr/newsletters/2026/10/09/#ldk-5046
[news316 askrene]: /fr/newsletters/2024/08/16/#core-lightning-7517
[news392 ldk holding]: /fr/newsletters/2026/02/13/#ldk-4303
[LDK #5745]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5745
[LDK #5731]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5731
[news418 lnd fee]: /fr/newsletters/2026/08/14/#lnd-11023
[news162 dust]: /en/newsletters/2021/08/18/#rust-lightning-1009
[news67 static remote key]: /en/newsletters/2019/10/09/#lnd-3365
[news425 lnd legacy]: /fr/newsletters/2026/10/02/#lnd-11212
[news378 eclair legacy]: /fr/newsletters/2025/10/31/#eclair-3173
[news207 pull]: /en/newsletters/2022/07/06/#btcpay-server-3709
