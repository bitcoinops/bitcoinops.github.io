---
title: 'Newsletter Bitcoin Optech #434'
permalink: /pt/newsletters/2026/12/04/
name: 2026-12-04-newsletter-pt
slug: 2026-12-04-newsletter-pt
type: newsletter
layout: newsletter
lang: pt
---
A newsletter desta semana repercute uma declaração conjunta de nove
desenvolvedores que priorizam assinaturas pós-quânticas para o Bitcoin, descreve
uma prova STARK do conjunto de UTXOs, resume um censo de saídas cujas chaves ou
scripts já estão onchain e examina um ataque que vincula endereços a nós por
meio da retransmissão da carteira. Também estão incluídas nossas seções
regulares com resumos de propostas e discussões sobre mudanças nas regras de
consenso do Bitcoin, anúncios de novos lançamentos e candidatos a lançamento, e
descrições de mudanças notáveis em software popular de infraestrutura do
Bitcoin.

## Notícias

- **Declaração conjunta sobre a priorização de assinaturas pós-quânticas:**
  Pieter Wuille [postou][pq statement] no Delving Bitcoin uma declaração
  assinada por nove desenvolvedores afirmando que estão tornando a
  disponibilidade de assinaturas [pós-quânticas][topic quantum resistance] no
  Bitcoin sua principal prioridade. Os signatários são Antoine Poinsot, Cory
  Fields, Greg Sanders, Jonas Nick, Matt Corallo, Michael Ford, Mark "Murch"
  Erhardt, Pieter Wuille e Tim Ruffing. Eles assinaram como indivíduos e
  escreveram que não falam em nome de nenhuma organização ou projeto.

  Os signatários pretendem redigir, até o fim de janeiro de 2027, um conjunto de
  propostas que permitiria aos usuários transacionar com segurança no Bitcoin
  sem depender apenas de criptografia de curvas elípticas. As propostas
  incluirão um esquema de assinatura pós-quântica, sua integração ao Bitcoin
  Script e pelo menos um novo tipo de saída. A declaração diz que isso se baseia
  em rascunhos de BIPs existentes para assinaturas pós-quânticas e em extensa
  discussão sobre caminhos de atualização (veja as Newsletters
  [#421][news421 shrincs] e [#425][news425 pqout]).

  A declaração atribui a maior prioridade e o cronograma acelerado a eventos
  recentes, incluindo "as descobertas mencionadas pelo governo dos EUA em 2 de
  dezembro". Os signatários escreveram que não têm conhecimento de nenhum ataque
  concreto e não possuem nenhuma informação não pública.

- **Prova STARK do conjunto de UTXOs no bloco 972.500:** l-henri
  [postou][lh stark] no Delving Bitcoin sobre uma prova STARK de 1,6 MB do
  conjunto de UTXOs após o bloco 972.500 que um navegador verifica em cerca de
  meio segundo. Uma STARK é uma prova sucinta de que uma computação foi
  executada corretamente. Segundo l-henri, esta prova mostra que uma cadeia de
  cabeçalhos a partir do bloco gênese tem o chainwork declarado e segue as
  regras de cabeçalho do Bitcoin Core, exceto a regra contra timestamps muito
  distantes no futuro, e que reprocessar os blocos 935.001 a 972.500 sobre o
  snapshot [assumeUTXO][topic assumeutxo] cujo hash o Bitcoin Core fixa no
  código para a altura 935.000 produz um conjunto de UTXOs cujo
  `hash_serialized` corresponde ao que o Bitcoin Core calcula. Como o
  reprocessamento parte desse snapshot, o resultado depende da mesma confiança
  que carregá-lo e não é uma prova a partir do gênese. O ZeroSync já havia
  demonstrado uma prova STARK da cadeia de cabeçalhos (veja a
  [Newsletter #269][news269 zerosync]).

  Assim como a configuração `assumevalid` do Bitcoin Core, a prova não verifica
  scripts nem assinaturas. l-henri depois [acrescentou][lh stark fix] que,
  diferentemente de `assumevalid`, ela também não aplica os timelocks relativos
  da [BIP68][] nem contabiliza as operações de assinatura P2SH e de witness no
  limite do bloco. Provas em Lean 4 verificadas por máquina mostram que suas
  restrições aplicam uma especificação em Lean das regras, mas essa
  especificação foi submetida a fuzzing diferencial contra o código do Bitcoin
  Core, em vez de ter sua equivalência com ele provada. A prova também pressupõe
  a solidez (soundness) do sistema de prova subjacente, inclusive quando usado
  de forma recursiva (veja a [Newsletter #425][news425 snark]), e o trabalho não
  passou por nenhuma revisão externa.

  l-henri planeja testar um patch que permita ao Bitcoin Core carregar um
  snapshot atestado por uma prova desse tipo e pular a validação em segundo
  plano, mas espera que isso seja controverso e pediu opiniões antes. Anthony
  Towns [argumentou][towns stark] que provas de atualizações do conjunto de
  UTXOs continuariam úteis por mais tempo do que provas de validação completa de
  blocos, já que soft forks geralmente mudam apenas a segunda. Towns também
  [perguntou][towns stark hash] se o Bitcoin Core deveria gerar um hash
  merklizado do conjunto de UTXOs, o que, segundo a [resposta][lh stark hash] de
  l-henri, permitiria provas de inclusão e de exclusão por moeda e a verificação
  de um snapshot em partes.

- **Censo de saídas expostas:** duncan0k [postou][exposed del] no Delving
  Bitcoin um censo do conjunto de UTXOs no bloco 975.019 que contabiliza o valor
  mantido em saídas cuja chave pública ou script já foi publicado onchain. Esse
  censo dá sequência à proposta do autor para um rascunho da BIP362 ([BIPs
  #2294][]), que define uma classificação de saídas expostas em quatro níveis:
  `EXPOSED_AT_REST`, que identifica exposição longa conforme descrita na
  [BIP360][], `EXPOSED_ON_SPEND`, que identifica exposição curta conforme
  descrita na mesma BIP, `NOT_EXPOSED`, que identifica saídas que exigem uma
  assinatura pós-quântica válida em todos os caminhos de gasto, e
  `UNDETERMINED`, que identifica as saídas para as quais não foi possível
  inferir a semântica do script.

  O censo levou em consideração todos os UTXOs até a altura de bloco 975.019.
  Segundo a pesquisa, 35,6% do valor do conjunto de UTXOs está em saídas cuja
  chave pública ou script já é público, num total de 7.164.754,12 BTC. Desse
  total, 1.937.232,46 BTC estão em saídas P2TR, P2PK e multisig simples (bare
  multisig), cujas chaves públicas aparecem em claro nas próprias saídas,
  enquanto o restante está em saídas P2PKH, P2WPKH, P2SH e P2WSH, que entram na
  conta porque suas chaves ou scripts foram publicados onchain. Esses números
  foram obtidos tomando os diversos hashes do conjunto de UTXOs e comparando-os
  com cada script ou chave publicado onchain, até a altura de bloco
  especificada. Para mais informações sobre os métodos adotados, os leitores
  podem consultar o [repositório][exposed repo].

  duncan0k observou que a contagem do censo difere da classificação
  `EXPOSED_AT_REST`, conforme expressa na BIP362. Ele também afirmou que a
  contagem das saídas não contabilizadas não corresponde às classificações
  `EXPOSED_ON_SPEND` do rascunho, já que algumas saídas não contabilizadas são
  classificadas como `UNDETERMINED`.

- **Vinculando endereços a nós por meio da retransmissão da carteira:** Abubakar
  Sadiq Ismail [postou][ismail rebroadcast] no Delving Bitcoin sobre um ataque,
  concebido em conjunto com Pol Espinasa, que usa a retransmissão da carteira do
  Bitcoin Core para vincular um endereço ao endereço IP do nó cuja carteira o
  monitora. Normalmente, um nó não anuncia a um peer recém-conectado uma
  transação que já está em sua mempool, mas a carteira do Bitcoin Core reanuncia
  as transações não confirmadas que enviou ou recebeu a cada 12 a 36 horas. Um
  atacante paga uma pequena quantia a um endereço-alvo com uma taxa (feerate)
  que torna improvável uma confirmação rápida, de modo que a carteira que
  monitora esse endereço depois retransmita o pagamento. Em seguida, o atacante
  conecta um novo peer a cada nó candidato e observa qual deles o anuncia. Esse
  vazamento é conhecido desde 2014 (veja o [Bitcoin Core #3828][] e a
  [Newsletter #64][news64 rebroadcast]). A simulação de Ismail em regtest
  identificou o nó correto em 30 de 30 tentativas, e ele estimou o custo em
  cerca de 300 a 570 sat por transação.

  Ismail observou que o ataque funciona contra qualquer carteira do Bitcoin
  Core, incluindo carteiras watch-only e as usadas por softwares como Sparrow,
  Specter Desktop, Liana, JoinMarket e Eclair. Ele também observou que a
  retransmissão não usa [transmissão privada][topic transaction origin privacy],
  mesmo para uma transação enviada originalmente dessa forma, e que um nó com
  peers tanto via [Tor][topic anonymity networks] quanto via clearnet revela seu
  endereço IP de clearnet.

  Definir `-walletbroadcast=0` interrompe a retransmissão, mas também desativa a
  transmissão inicial que a carteira faz de suas próprias transações. Três PRs
  abertos propõem mudanças mais restritas. Elas não são mutuamente exclusivas,
  mas os desenvolvedores discordam sobre se a carteira deveria parar de
  retransmitir as transações que recebe. O [Bitcoin Core #36482][], de Ava Chow,
  só retransmite uma transação que ainda não estava na mempool do nó. Martin
  Zumsande [respondeu][zumsande rebroadcast] que um atacante ainda poderia usar
  [substituições][topic rbf] para remover a transação plantada das mempools,
  deixando-a válida para a carteira retransmitir. Zumsande sugeriu acrescentar
  seu [Bitcoin Core #36398][], que impede a carteira de retransmitir transações
  que não gastam suas próprias entradas ou de readicioná-las à mempool do nó, e
  o [Bitcoin Core #36481][], de Chow, que adiciona um RPC `rebroadcastwallettx`
  e uma ação na GUI para que os destinatários possam retransmitir manualmente.
  Antes, Chow havia [contestado][chow rebroadcast] o PR de Zumsande,
  argumentando que retransmitir transações recebidas ajuda a confirmá-las e que
  o aumento de taxa via [CPFP][topic cpfp] exige que a transação pai esteja na
  mempool do nó. Em vez disso, Chow sugeriu que os nós também retransmitam
  transações não relacionadas às suas carteiras (veja a [Newsletter
  #148][news148 rebroadcast]).

## Mudanças de consenso

_Uma seção mensal que resume propostas e discussões sobre mudanças nas regras de
consenso do Bitcoin._

- **Continuação da discussão sobre a BIP54:** Após o [resumo][news430 bip54] do
  mês passado sobre o soft fork de [limpeza de consenso][topic consensus
  cleanup] ([BIP54][]), a LearnBitcoin.com [postou][lb delving grace] medições
  na mainnet das descontinuidades (seams) de timestamp de bloco relacionadas ao
  [time warp][topic time warp] que a BIP54 limitaria. Em todos os ajustes de
  dificuldade até o bloco 973.728, o primeiro bloco de um período teve
  timestamp anterior ao do último bloco do período anterior apenas dez vezes. O
  pior caso foi de 1.127 segundos, no bloco 203.616, em outubro de 2012. Desde
  2015, o pior caso é de 43 segundos, no bloco 812.448. Nada se aproxima da
  margem de 7.200 segundos. A lista de descontinuidades está publicada como um
  [arquivo CSV][time warp seams]. Antoine Poinsot [reproduziu][ap delving grace]
  o valor do pior caso com uma sincronização de cabeçalhos da mainnet
  modificada para aplicar a regra de time warp da BIP54 em todos os blocos. O
  bloco 203.616 passou.

  Antoine Riard [observou][ar delving libbitcoin] que o libbitcoin-system agora
  implementa a lista completa de mudanças da BIP54
  ([libbitcoin-system #2149][libbitcoin bip54], incorporado em 3 de novembro).
  Ele ainda planeja revisá-lo comparando com o Bitcoin Core. Riard
  [ponderou][ar delving mtp] se a regra do bloco de reajuste (retarget), que
  admite no máximo 7.200 segundos antes do bloco anterior, permite que quem
  define aquele timestamp anterior invalide os próximos blocos de alguns
  mineradores. Ele escreveu que o pinning que descreveu exigiria a maioria do
  hashrate, que poderia ser combinado com mineração egoísta (selfish mining) e
  que não acredita que isso mude os argumentos a favor da BIP54. A
  LearnBitcoin.com [respondeu][lb delving mtp] que a regra é medida a partir do
  timestamp do bloco anterior, não do tempo mediano passado (median time past),
  e que um nó já rejeita um bloco com mais de duas horas no futuro, a mesma
  margem. Um próximo bloco com timestamp honesto ainda passa pela regra para
  qualquer bloco anterior que esse nó tenha aceitado, desde que os dois
  relógios estejam de acordo. O template de bloco do Bitcoin Core também já é
  mais rígido: o tempo mínimo de um bloco de reajuste é o tempo do bloco
  anterior menos 600 segundos, o valor da [BIP94][].

- **Tapleaf 0xc2 e a Grande Restauração do Script:** Julian Moik e Rusty
  Russell [postaram][ju ml gsr] na mailing list da Bitcoin-Dev uma visão geral
  de cinco documentos que especificam uma segunda leaf version do [taproot][topic taproot], a leaf 0xc2. A proposta não modifica scripts
  legados, segwit v0 nem os de tapleaf 0xc0. Esta é a versão atualizada, em cinco
  documentos, do trabalho da [BIP440][] e da [BIP441][] abordado na
  [Newsletter #399][news399 gsr]. A BIP440 generaliza para todas as operações o
  orçamento de operações de assinatura da [BIP342][]: um orçamento para toda a
  transação, financiado pelo peso. No rascunho mais recente, o peso de entradas
  que já têm seus próprios limites de assinatura deixa de financiar o orçamento
  varops, e cada opcode executado e cada push de dados paga um custo fixo.
  [Macros reutilizáveis][gsr macros] permitem que um script declare uma única
  vez uma sequência de instruções repetida. Cada referência é substituída antes
  da execução, de modo que o script roda como se essas instruções tivessem sido
  escritas diretamente no lugar. O custo fixo por operação, descontado desse
  orçamento para toda a transação, é o que mantém seguro um script comprimido
  por macros: ele continua pagando por cada operação que contém, e seu custo de
  validação permanece dentro do pior caso que os scripts existentes, incluindo
  os da leaf 0xc0, já permitem.

  A BIP441 restaura os quinze opcodes desativados no Bitcoin 0.3.1, transforma
  os números em inteiros sem sinal de comprimento arbitrário e eleva os limites
  da pilha. `OP_TX` coloca na pilha campos selecionados da transação que gasta,
  das saídas gastas e do contexto taproot. As primitivas estendidas não
  acrescentam nenhuma criptografia nova. `OP_CHECKSIGFROMSTACK` ([CSFS][topic
  op_checksigfromstack]) e `OP_TWEAKADD` mantêm os nomes, valores e semânticas
  da [BIP348][] e da [BIP449][], e `OP_BYTEREV` inverte os bytes de um elemento
  da pilha. Eles escreveram que o conjunto pode expressar [covenants][topic
  covenants] gerais, inclusive recursivos, e verificações em script de
  assinaturas baseadas em hash como alternativa pós-quântica, embora os gastos
  por keypath ainda precisassem ser desativados para esse uso. Eles propuseram
  ativar os cinco documentos juntos como um único soft fork. A proposta
  atualizada de restauração do script continua compatível com a ativação de
  [`OP_CHECKTEMPLATEVERIFY`][topic op_checktemplateverify], [CSFS][topic
  op_checksigfromstack] ou `OP_TEMPLATEHASH` ([BIP446][]) na leaf 0xc0. As
  especificações estão no [branch gsr-full][gsr specs], e um fork que as
  implementa é o [bitcoin-gsr][gsr fork].

  Eles listaram o valor extraível pelo minerador (MEV) entre os riscos em
  aberto. Se o resultado de um contrato compartilhado depender da ordem das
  transações, como em uma exchange ou um leilão onchain, os mineradores
  poderiam lucrar escolhendo essa ordem, o que favoreceria mineradores grandes e
  sofisticados. Eles também perguntaram se um opcode deveria permitir que a
  validação verifique os valores que várias entradas reivindicam, como propõem
  a [BIP443][] e a [BIP345][]. Uma iteração anterior propôs `OP_MULTI`, que
  faria o opcode seguinte receber um número variável de itens da pilha. Um
  script poderia somar os valores das entradas sem um loop e sem uma
  verificação adiada no estilo de `OP_VAULT`. Esta visão geral deixa esse opcode
  como uma questão em aberto.

- **Canal LN-Symmetry na signet:** AaronZhang [postou][az delving eltoo] no
  Delving Bitcoin uma terceira execução do mesmo canal
  [LN-Symmetry][topic eltoo] de brinquedo entre Alice, Bob e Carol, agora que o
  Bitcoin Inquisition 29.4 habilita `OP_TEMPLATEHASH`. Ele usou os scripts do
  [rascunho de BOLT][eltoo bolt] de Greg Sanders (veja a
  [Newsletter #390][news390 eltoo]) na [signet][topic signet]:
  `OP_TEMPLATEHASH` ([BIP446][]), `OP_CHECKSIGFROMSTACK` ([CSFS][topic
  op_checksigfromstack]) e `OP_INTERNALKEY` ([BIP349][]). A leaf de atualização
  tem 10 bytes, e o witness de atualização se mantém constante em 143 bytes. Ele
  publicou propositalmente um estado antigo, e uma atualização mais recente o
  substituiu, pulando o estado intermediário. Como `OP_TEMPLATEHASH` coloca na
  pilha o hash de template da transação, o CSFS pode verificar uma assinatura
  sobre ele sem que o witness forneça o hash. Ele observou que se trata apenas
  de um canal de brinquedo: uma chave e nenhum HTLC.

- **Minas terrestres quânticas e leilões de moedas vulneráveis:** Cory Fields
  [postou][cf ml landmines] na mailing list da Bitcoin-Dev sobre seus
  experimentos mentais para regras [pós-quânticas][topic quantum resistance]
  aplicadas a saídas legadas, deixando a mecânica do soft fork para um texto
  posterior. Depois do Q-day, um gasto legado teria de trazer uma garantia
  (collateral) equivalente e segura contra ataques quânticos. Antes do Q-day, o
  dono esconde uma prova de conhecimento da chave legada dentro de uma saída
  segura contra ataques quânticos, no restante comum, que guarda uma quantia
  irrisória. Um atacante que gasta a saída legada precisa adicionar sua própria
  garantia e, sem essa prova, aguardar um tempo limite (seu exemplo foi de 30
  dias). Se o dono revelar a prova durante esse prazo, ele fica com as moedas
  legadas e com a garantia do atacante. Ele observou que isso recompensa quem
  planta iscas e torna impossível observar a quantidade de moedas vulneráveis.
  Ele também esboçou leilões para moedas legadas que um atacante gasta depois
  desse prazo, incluindo um leilão do dólar (dollar auction) que atribuiu a Neha
  Narula, e deixou em aberto a escolha do modelo.

  Conduition [respondeu][cd ml landmines] que quem consegue plantar uma mina
  terrestre poderia ter movido as moedas, então a isca é o incentivo errado.
  Phlebas [respondeu][ph ml landmines] que um leilão sem o consentimento do dono
  equivale a confiscar as moedas. Phlebas escreveu que a abordagem de Fields é
  preferível ao [Hourglass][news395 hourglass], mas acrescenta complexidade
  desnecessária e pode forçar os donos de moedas legadas a se revelarem.

- **Estrutura de recuperação pós-quântica:** Tadge Dryja [postou][td delving
  recovery] no Delving Bitcoin uma estrutura para mudanças de consenso que
  acrescentam condições de gasto a saídas existentes caso a segurança das curvas
  elípticas seja quebrada. Seu maior interesse estava em esquemas sem
  preparação, nos quais o usuário não fez nada antes do Q-day e a recuperação
  não depende do tipo de saída pós-quântica escolhido. Um segredo acidental
  (accidental secret), como uma chave ou um script oculto em uma saída com hash,
  uma xpub da [BIP32][] ou uma chave interna taproot, é um dado que poderia ser
  tornado público sem perder o controle das moedas enquanto a segurança das
  curvas elípticas se mantém, mas que, muitas vezes, não foi tornado público. Um
  segredo essencial (essential secret), como uma seed, confere controle por si
  só. Exigir uma derivação BIP32 para saídas P2PK de 2009 a 2011 tornaria essas
  saídas impossíveis de gastar, porque a BIP32 é de 2012. Ele descreveu um
  dilema. Exigir segredos essenciais destrói algumas moedas, e aceitar segredos
  acidentais permite que algumas moedas sejam roubadas. Aceitar qualquer um dos
  dois tipos (um OU lógico) fica sujeito a roubo e equivale a aceitar só os
  acidentais, e exigir ambos (um E lógico) fica sujeito a destruição e equivale
  a exigir só os essenciais. Uma mitigação que ele descreveu é a divisão em
  eras: provas de segredo essencial desde o Q-day até dois anos depois e, em
  seguida, segredos acidentais. Com segredos acidentais, um P2WSH 2-de-3 vira um
  1-de-3 se todos os signatários tiverem um computador quântico
  criptograficamente relevante.

  duncan0k [respondeu][d0k delving recovery] com um recorte de seu censo do
  bloco 975.019 (veja o item acima). Deixando o P2TR de fora do número de
  destaque de 35,6% daquele censo, ele contou 6.942.209 BTC, 34,5% dos
  20.109.207 BTC não gastos, em 47.351.492 saídas cuja chave ou script já está
  onchain. Ele contou o P2TR separadamente: a chave da saída está onchain, mas a
  chave interna ou a árvore de scripts só fica onchain após um gasto por
  scriptpath.

- **Análise de segurança do SHRINCS:** Mikhail Kudinov [postou][mk ml shrincs]
  na mailing list da Bitcoin-Dev, no tópico que trouxe o rascunho do SHRINCS
  (veja a [Newsletter #421][news421 shrincs]), uma primeira [análise de
  segurança][shrincs analysis] desse esquema. O artigo principal argumenta que
  quem consegue forjar uma assinatura também consegue quebrar a função de hash
  sobre a qual o esquema é construído (SHA256, neste caso). Uma assinatura com
  estado (stateful) e uma alternativa sem estado (stateless) compartilham uma
  chave pública e esse mesmo hash, então as duas metades não podem ser
  verificadas separadamente e depois somadas. Como o signatário escolhe o
  formato da árvore com estado, o argumento precisa cobrir todos os formatos de
  árvore. Para os parâmetros propostos, ele situa a segurança comprovada entre
  121,4 e 122,7 bits contra um computador clássico. Ele escreveu que um limite
  mais apertado (tighter bound) em uma etapa compartilhada pelas duas metades
  acrescenta 34 bits ao valor clássico do caminho sem estado, em comparação com
  limites genéricos. Contra um computador quântico, a prova deixa de oferecer
  garantia por volta de 2^58,0 a 2^59,2 cálculos de hash. Esses números se
  apoiam em três suposições não comprovadas, e ele escreveu que os rascunhos não
  tiveram revisão externa suficiente. Kev está escrevendo uma versão da prova
  verificada por máquina, [Security-Analysis #1][shrincs lean].

- **Assinaturas pós-quânticas na pilha:** Conduition [postou][c delving stack]
  no Delving Bitcoin sobre o limite de 520 bytes por elemento da pilha e as
  assinaturas pós-quânticas. Nenhum esquema disponível hoje, exceto os baseados
  em isogenias, cabe em 520 bytes. Um [rascunho de BIP][shrincs stack bip], que
  segundo ele está sendo reescrito, acrescentaria uma versão de
  [tapscript][topic tapscript] que redefine os opcodes `CHECKSIG` e eleva o
  limite para 6 kB. A preocupação é com negação de serviço: um script pode
  duplicar e aplicar hash a um elemento grande, o que eleva o custo de validação
  além de qualquer coisa possível sob o limite de 520 bytes. Ele descreveu as
  opções disponíveis: dividir as assinaturas em partes (chunks) abaixo do limite
  atual, fazer alguns opcodes rejeitarem elementos grandes demais, otimizar o
  interpretador (por exemplo, [Bitcoin Core #36721][]), usar o orçamento varops
  da [BIP440][] ou manter as assinaturas em uma pilha separada. Anthony Towns
  [respondeu][aj delving stack] que a divisão em partes é uma solução paliativa
  desnecessária, porque os limites do tapscript podem ser elevados, e que
  prefere o varops quando os scripts precisarem lidar com dados não triviais.
  Julian Moik [escreveu][ju delving stack] que, se a restauração completa for
  grande demais, uma leaf pós-quântica poderia depender apenas da BIP440:
  introduzir a leaf 0xc2, elevar os limites da pilha e deixar os opcodes
  restaurados para depois. Pieter Wuille [distinguiu][pw delving stack] uma fase
  de curto prazo, que deveria mudar o mínimo possível o consenso, as carteiras e
  o fluxo de trabalho, de uma migração posterior. Para essa fase inicial, ele
  considerou a divisão em partes uma tolice e considerou suficiente colocar
  opcodes em uma lista de bloqueio, porque políticas realistas não precisam
  duplicar, aplicar hash ou verificar a igualdade de assinaturas.

- **NAEST para carteiras watch-only e endereços stealth:** nazirk [postou][nz
  delving naest] no Delving Bitcoin uma introdução ao NAEST, uma forma de
  executar mais de uma vez a etapa AES da assinatura FAEST. Ele o propôs como
  substituto da assinatura sem estado do [SHRINCS][news421 shrincs], o que
  também significaria mudar a forma como esse esquema formata sua chave pública.
  Ele não definiu uma codificação para scripts do Bitcoin que usem a nova chave.
  Na [especificação FAEST v3][faest spec] que ele citou, o signatário prova
  conhecer uma chave AES. O esquema é sem estado: uma mesma chave pode assinar
  repetidamente sem controlar um contador. Para uma carteira watch-only, o
  esquema executa o AES duas vezes e compartilha o resultado intermediário como
  chave de visualização (viewing key). Outro dispositivo pode então reconhecer
  os pagamentos recebidos, enquanto o gasto continua exigindo o segredo
  subjacente. Ele estimou essa assinatura em cerca de 7.210 bytes, cerca de 39%
  maior que a assinatura FAEST de 5.170 bytes com a qual a comparou. Qualquer
  pessoa que obtenha a chave de visualização pode reconhecer os endereços da
  carteira. Ele comparou a configuração de um nível com a [BIP32][], observando
  que ela tem menos capacidade: uma chave de visualização enxerga todos os
  endereços sob sua raiz e não cria subárvores que possam visualizar ou gastar
  por conta própria. Um nível adicional de aninhamento, descrito de forma vaga,
  permitiria que um ramo tivesse seus próprios filhos. Uma versão stealth usa
  uma chave nova para cada pagamento, de forma um pouco parecida com os silent
  payments da [BIP352][], exceto que quem paga inclui dados em cada pagamento
  para que o destinatário saiba qual chave foi usada. As assinaturas da variante
  stealth teriam cerca de 8.570 bytes. Esses dados são um texto cifrado cujo
  tamanho depende do mecanismo de encapsulamento de chave escolhido, e
  acompanham cada nova saída em vez de fazer parte da assinatura.

  Conduition [respondeu][c delving naest] que entregar a chave de visualização a
  alguém permite que essa pessoa assine como se tivesse uma chave FAEST normal.
  Ele escreveu que isso é seguro se a codificação da chave pública registrar
  quantas vezes a etapa AES foi repetida. Jonas Nick [respondeu][jn delving
  naest] que o NAEST deveria ser uma proposta própria. A assinatura sem estado
  do SHRINCS tem 5.777 bytes e já conta com rascunhos de provas. Pelas contas
  dele, as assinaturas NAEST são 25% e 48% maiores, e cada pagamento stealth
  acrescenta um texto cifrado (1.088 bytes com ML-KEM-768) para que o
  destinatário possa recuperar a chave daquela saída. Ele também escreveu que
  nenhum dos dois recursos funciona junto com a pequena assinatura com estado do
  SHRINCS, então os usuários abririam mão de suas assinaturas de 548 bytes. Ele
  comparou o NAEST a um projeto de prazo mais longo que chamou de SHRINCS+, com
  cerca de 3,3 kB e cerca de 1,3 vez o custo de assinatura e verificação da
  assinatura sem estado do SHRINCS. nazirk [concordou][nz delving naest reply]
  que os recursos watch-only e stealth do NAEST não se aplicam à assinatura com
  estado do SHRINCS e escreveu que um NAEST maduro justificaria uma proposta
  própria.

## Lançamentos e candidatos a lançamento

_Novos lançamentos e candidatos a lançamento para projetos populares de
infraestrutura do Bitcoin. Considere atualizar para os novos lançamentos ou
ajudar a testar candidatos a lançamento._

- [Eclair 0.14.7][] e [0.14.8][Eclair 0.14.8] são lançamentos de segurança
  desta implementação de nó LN. A versão 0.14.7 corrige os bugs de
  [splicing][topic splicing] descritos na seção de código notável abaixo. Ela
  também corrige bugs em que dados inválidos enviados por outro nó podiam
  deixar um [HTLC][topic htlc] de entrada sem resposta até que o peer upstream
  fechasse o canal à força, ou fazer o próprio Eclair fechar um canal à força.
  Outras correções limitam a memória usada por mensagens
  `announcement_signatures` antecipadas e impedem que um pagador use um
  [caminho cego][topic rv routing] com taxas negativas para fazer um nó Eclair
  que paga por esse caminho enviar downstream mais do que recebeu. A versão
  0.14.8 corrige uma falha (crash) no processo de limpeza de HTLCs que o Eclair
  executa após uma reinicialização e uma exceção ao descriptografar [dados de
  atribuição][topic attributable failures] para caminhos com mais de 20 saltos.
  Ela também exige o Bitcoin Core 32.x, que deve ser atualizado antes do
  Eclair. Os lançamentos dão crédito a Erick Cestari, Matt Corallo e tcp-raw
  pelas [divulgações responsáveis][topic responsible disclosures] e recomendam
  fortemente a atualização, porque nós maliciosos poderiam explorar alguns dos
  bugs corrigidos. Veja as notas de lançamento da [0.14.7][eclair 0.14.7 notes]
  e da [0.14.8][eclair 0.14.8 notes] para mais detalhes.

- [Core Lightning 26.12rc3][] é o candidato a lançamento mais recente para a
  próxima versão principal desta implementação popular de nó LN, depois do
  candidato descrito na [Newsletter #432][news432 cln rc1]. A partir desta
  versão, o projeto publica um único binário estático e com [compilação
  reproduzível][topic reproducible builds] por arquitetura, em vez de binários
  separados para cada distribuição Linux. Ela também inclui as duas mudanças do
  Core Lightning descritas na seção de código notável abaixo.

## Alterações importantes de código e documentação

_Mudanças recentes notáveis no [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement
Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition
repo] e [BINANAs][binana repo]._

- [Bitcoin Core #34193][] corrige um bug em que uma migração malsucedida de uma
  carteira legada para uma carteira de [descritores][topic descriptors] podia
  parar o nó e deixar uma carteira parcialmente migrada. Antes, a migração
  apagava o arquivo original da carteira Berkeley DB (BDB) antes de gravar o
  novo banco de dados SQLite. Se uma gravação falhasse, disparava uma asserção
  que parava o Bitcoin Core. O usuário então precisava restaurar a carteira
  manualmente a partir do backup que a migração cria automaticamente. Agora o
  Bitcoin Core grava o novo banco de dados em um diretório temporário e só
  substitui o arquivo original depois que o novo banco de dados está completo.
  Se a gravação falhar, o arquivo original permanece intacto e a migração
  retorna um erro em vez de parar o nó. Se uma etapa posterior falhar, o
  Bitcoin Core restaura o backup automaticamente. Um bug anterior de migração
  podia apagar o diretório da carteira quando uma migração falhava (veja a
  [Newsletter #387][news387 migration]).

- [Bitcoin Core #36895][] reduz a memória usada pelos [witnesses][topic segwit]
  das transações, armazenando cada pilha de witness como uma única alocação
  serializada em vez de uma alocação separada para cada elemento da pilha.
  Antes, cada elemento carregava seu próprio overhead de alocação, de modo que
  uma transação construída com muitos elementos de witness minúsculos podia
  ocupar muito mais memória do que seu peso sugere. Transações comuns têm apenas
  alguns elementos por entrada e se beneficiam menos. O autor relata que a
  memória usada no pior caso pelas transações mantidas em memória cai de cerca
  de 28 para 1,6 byte por unidade de peso. Isso permite que a mempool mantenha
  mais transações dentro do seu limite `-maxmempool`. Acessar um elemento
  individual agora exige analisar o witness desde o início, e o autor relata que
  blocos de pior caso levam de 50 a 70 ms a mais para serem validados.

- [Core Lightning #9684][] corrige um bug em que nós com mais de dois peers
  elegíveis para [armazenamento em peers][topic peer storage] paravam de
  atualizar os backups de canais armazenados com esses peers. O Core Lightning
  envia um backup criptografado de todos os seus canais a cada peer quando ele
  se conecta. Após aberturas e fechamentos de canais e revogações de
  compromissos (commitments), ele também envia uma cópia atualizada a dois
  peers selecionados aleatoriamente (veja a [Newsletter #355][news355
  storage]). Antes, o loop de seleção testava o número de peers elegíveis em
  vez do número de peers já selecionados, então não selecionava nenhum peer
  quando havia mais de dois elegíveis, e essas atualizações nunca eram
  enviadas. Assim, o backup de cada peer só era tão recente quanto a última
  conexão daquele peer, e os canais abertos desde então ficavam de fora. Agora o
  Core Lightning seleciona aleatoriamente dois dos peers elegíveis. O bug
  afetava os lançamentos desde a versão 25.05.

- [Core Lightning #9380][] adiciona dois RPCs que fornecem ao plugin de busca de
  rotas `askrene` (veja a [Newsletter #316][news316 askrene]) informações sobre
  a liquidez dos canais. `askrene-channel-observation` registra se uma
  tentativa de pagamento de determinado valor por um canal falhou, foi aceita
  ou teve sucesso. Diferentemente dos limites fixos registrados anteriormente
  com `askrene-inform-channel`, os limites aprendidos a partir de observações
  são relaxados quando observações mais recentes os contradizem. O segundo RPC,
  `askrene-constrain-channel`, define limites rígidos que nunca são relaxados.
  O `xpay` agora informa as observações automaticamente, e
  `askrene-inform-channel` foi descontinuado. Isso amplia o uso de pagamentos
  bem-sucedidos descrito na [Newsletter #418][news418 impressions].

- [Eclair #3438][] e [#3444][eclair #3444] corrigem dois bugs de
  [splicing][topic splicing] que um peer de canal malicioso poderia explorar. O
  primeiro corrige o tratamento de uma mensagem `splice_init` ou `tx_init_rbf`
  enviada sem antes solicitar [quiescência][topic channel commitment upgrades].
  O Eclair respondia com `tx_abort`, mas depois tratava o canal como quiescente
  sem um tempo limite, então parava de assinar, deixando um [HTLC][topic htlc]
  recém-repassado sem assinatura até que o peer confirmasse o cancelamento.
  Atrasando essa confirmação, o peer podia manter o HTLC sem assinatura além do
  vencimento upstream e depois concluí-lo (fulfill) após o HTLC upstream ter
  sido reembolsado onchain. Agora o Eclair desconecta esse tipo de peer, o que
  lhe permite falhar o HTLC de volta upstream (veja a [Newsletter #421][news421
  eclair] para um reforço relacionado). O segundo corrige um caso em que um peer
  cancelava um splice e depois renegociava a mesma transação de splice. Um
  compromisso assinado durante a primeira tentativa, embora revogado depois,
  ainda podia ser transmitido assim que essa transação confirmasse, mas o Eclair
  apagava seus dados de HTLC na confirmação. Ele precisa desses dados para
  reivindicar as saídas de HTLC ao [penalizar][topic ln-penalty] um compromisso
  revogado. Agora o Eclair apaga apenas os dados de HTLC dos compromissos
  anteriores à transação de financiamento que o splice gasta.

- [LDK #5741][] corrige outro caso em que um nó de encaminhamento podia perder
  fundos ao reiniciar com um estado de `ChannelManager` mais antigo que o do seu
  `ChannelMonitor` (veja as Newsletters [#392][news392 ldk holding] e
  [#426][news426 ldk stale]). Isso acontece quando o nó para depois que o
  monitor salvou novas atualizações do canal, mas antes que o manager seja salvo
  novamente. Ao reiniciar, o LDK fecha à força os canais afetados. Antes, ele
  também falhava de volta upstream todos os [HTLCs][topic htlc] que o manager
  mais antigo mantinha em sua holding cell, a fila de atualizações ainda não
  enviadas ao peer downstream. No entanto, o monitor mais novo podia mostrar que
  alguns desses HTLCs já tinham sido comprometidos downstream. O peer downstream
  podia então reivindicá-los onchain depois que o LDK já tinha reembolsado o
  peer upstream. Para pagamentos enviados pelo próprio nó, o LDK podia relatar
  uma falha, o que podia levar a uma nova tentativa que pagasse duas vezes.
  Agora o LDK deixa os HTLCs conhecidos pelo monitor para o monitor resolver.

- [LDK #5745][] corrige um bug em que uma reorganização (reorg) de um bloco
  podia fazer o LDK parar de retransmitir e de [aumentar a taxa][topic rbf] de
  dois tipos de transações onchain. O LDK acompanha cada transação que precisa
  ser confirmada, marcada com a altura do bloco que contém a saída que ela
  gasta. Se uma reorg remove esse bloco, o LDK descarta a transação porque a
  saída pode não existir mais. Antes, duas transações eram marcadas, em vez
  disso, com a ponta da cadeia no momento em que foram criadas. A primeira é a
  transação de compromisso que o LDK transmite ao fechar um canal à força, que
  gasta a saída de financiamento. A segunda é uma reivindicação de HTLC usando
  uma [pré-imagem][topic htlc] obtida depois que o compromisso confirmou, que
  gasta uma saída do compromisso. Uma reorg apenas do bloco da ponta podia
  então fazer o LDK descartar qualquer uma das duas transações, mesmo que a
  saída que ela gasta continuasse confirmada. Agora o LDK marca ambas com a
  altura em que essa saída confirmou.

- [LDK #5731][] corrige um bug em que uma mensagem `update_fee` do abridor do
  canal podia fazer o LDK esquecer a taxa (feerate) de uma atualização de taxa
  já incluída em um compromisso. O [BOLT2][] permite que o abridor envie uma
  nova atualização de taxa antes que uma anterior tenha sido totalmente
  comprometida (veja a [Newsletter #418][news418 lnd fee] para uma mudança
  relacionada no LND). Antes, o LDK armazenava apenas uma atualização de taxa
  pendente, então a mais nova substituía a já comprometida antes que o LDK
  terminasse de aplicá-la. O LDK então continuava usando a taxa anterior às
  duas atualizações e podia produzir assinaturas que um peer honesto rejeita,
  fazendo o canal falhar. Em canais sem [âncoras][topic anchor outputs], um
  abridor malicioso também podia usar a divergência para levar a exposição do
  LDK a [HTLCs aparados][topic trimmed htlc] além do limite configurado (veja a
  [Newsletter #162][news162 dust]). Agora o LDK acompanha separadamente as
  atualizações de taxa anunciadas e as comprometidas.

- [LND #11422][] impede o LND de abrir ou aceitar novos canais que usam o
  formato de compromisso static remote key (veja a [Newsletter #67][news67
  static remote key]). A negociação automática do tipo de canal agora exige que
  ambos os peers suportem [saídas âncora][topic anchor outputs] e falha caso
  contrário, em vez de recorrer ao static remote key. Os canais static remote
  key existentes não são afetados. A opção de configuração
  `protocol.no-anchors` não tem mais nenhum efeito, então um nó que a definiu
  agora anuncia suporte a âncoras. As notas de lançamento alertam que
  aplicações que usam o LDK com a negociação de âncoras desativada, o padrão no
  LDK 0.2.8, não conseguem abrir novos canais com um nó LND que inclua esta
  mudança. O LND já havia deixado de abrir novos canais legados (veja a
  [Newsletter #425][news425 lnd legacy]), e o Eclair removeu o suporte a ambos
  os formatos no ano passado (veja a [Newsletter #378][news378 eclair legacy]).

- [LND #11632][] implementa as regras de texto acrescentadas ao [BOLT1][] pelo
  [BOLTs #1341][], que proíbem caracteres de controle, caracteres de formatação
  e algumas outras categorias Unicode em campos de texto como aliases de nós e
  descrições de faturas. O LND agora rejeita faturas [BOLT11][] cujas
  descrições contenham esses caracteres, incluindo quebras de linha e os
  zero-width joiners usados em alguns emojis. Um revisor observou que algumas
  outras implementações ainda criam descrições com quebras de linha. O LND
  também deixa de criar faturas com descrições que contenham quebras de linha,
  e não inicia se o alias de nó configurado violar as regras. O PR também
  limita um cache de mensagens de gossip prematuras pelo tamanho em vez da
  quantidade de mensagens, já que qualquer peer conectado podia antes enchê-lo
  com centenas de megabytes.

- [BTCPay Server #7874][] corrige um bug que podia permitir que um pull payment
  fosse pago duas vezes pela Lightning (veja a [Newsletter #207][news207 pull]
  sobre pull payments na Lightning). Ao reconciliar pagamentos (payouts)
  Lightning em andamento, o BTCPay Server cancelava qualquer payout que não
  tivesse uma [prova de pagamento][topic proof of payment] registrada. Se o
  BTCPay Server travasse depois de enviar um pagamento, mas antes de salvar sua
  prova, o payout podia ser cancelado mesmo já tendo sido pago. Cancelar um
  payout devolve seu valor ao pull payment, onde o destinatário podia
  reivindicá-lo novamente. Agora o BTCPay Server deixa esses payouts em
  andamento para que o comerciante os resolva.

{% include snippets/recap-ad.md when="2026-12-08 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="2294,3828,36482,36398,36481,36721,34193,36895,9684,9380,3438,3444,5741,5745,5731,11422,11632,1341,7874" %}
[pq statement]: https://delvingbitcoin.org/t/joint-statement-on-post-quantum-signature-prioritization/3166
[news425 pqout]: /en/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types
[lh stark]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070
[news269 zerosync]: /en/newsletters/2023/09/20/#stark-header-chain-verifier-demo
[lh stark fix]: https://delvingbitcoin.org/t/a-stark-proof-of-bitcoins-utxo-set-at-block-972-500-with-circuits-proven-in-lean/3070/4
[news425 snark]: /en/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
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
[news430 bip54]: /en/newsletters/2026/11/06/#continued-discussion-of-bip54
[lb delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/95
[time warp seams]: https://www.learnbitcoin.com/downloads/time-warp-seams.csv
[ap delving grace]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/96
[ar delving libbitcoin]: https://delvingbitcoin.org/t/great-consensus-cleanup-revival/710/97
[libbitcoin bip54]: https://github.com/libbitcoin/libbitcoin-system/pull/2149
[ar delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101
[lb delving mtp]: https://delvingbitcoin.org/t/open-question-on-a-hypothetical-minor-slow-sliding-mtp-attack-introduced-by-bip-54/3101/2
[ju ml gsr]: https://groups.google.com/g/bitcoindev/c/wTUXHpzpV60
[news399 gsr]: /en/newsletters/2026/04/03/#varops-budget-and-tapscript-leaf-0xc2-aka-script-restoration-are-bips-440-and-441
[gsr specs]: https://github.com/jmoik/bips/tree/gsr-full
[gsr macros]: https://github.com/jmoik/bips/blob/gsr-full/bip-unknown-reusable-macros.md
[gsr fork]: https://github.com/bitcoin-gsr/bitcoin/tree/gsr
[az delving eltoo]: https://delvingbitcoin.org/t/eltoo-state-chain-on-signet-third-time-templatehash-csfs-internalkey/3012
[eltoo bolt]: https://github.com/instagibbs/bolts/tree/2026-01-eltoo_th
[news390 eltoo]: /en/newsletters/2026/01/30/#ln-symmetry-update
[cf ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A
[cd ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/7z91TjbGAAAJ
[ph ml landmines]: https://groups.google.com/g/bitcoindev/c/ARMwWdWcz9A/m/Os3tLx8IBQAJ
[news395 hourglass]: /en/newsletters/2026/03/06/#hourglass-v2-update
[td delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099
[d0k delving recovery]: https://delvingbitcoin.org/t/post-quantum-recovery-framework/3099/2
[mk ml shrincs]: https://groups.google.com/g/bitcoindev/c/HbVboXIFiG8
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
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
[news432 cln rc1]: /en/newsletters/2026/11/20/#core-lightning-26-12rc1
[news387 migration]: /en/newsletters/2026/01/09/#bitcoin-core-wallet-migration-bug
[news355 storage]: /en/newsletters/2025/05/23/#core-lightning-8140
[news418 impressions]: /en/newsletters/2026/08/14/#core-lightning-9150
[news421 eclair]: /en/newsletters/2026/09/04/#eclair-3366
[news426 ldk stale]: /en/newsletters/2026/10/09/#ldk-5046
[news316 askrene]: /en/newsletters/2024/08/16/#core-lightning-7517
[news392 ldk holding]: /en/newsletters/2026/02/13/#ldk-4303
[LDK #5745]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5745
[LDK #5731]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5731
[news418 lnd fee]: /en/newsletters/2026/08/14/#lnd-11023
[news162 dust]: /en/newsletters/2021/08/18/#rust-lightning-1009
[news67 static remote key]: /en/newsletters/2019/10/09/#lnd-3365
[news425 lnd legacy]: /en/newsletters/2026/10/02/#lnd-11212
[news378 eclair legacy]: /en/newsletters/2025/10/31/#eclair-3173
[news207 pull]: /en/newsletters/2022/07/06/#btcpay-server-3709
