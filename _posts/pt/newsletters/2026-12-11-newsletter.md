---
title: 'Newsletter Bitcoin Optech #435'
permalink: /pt/newsletters/2026/12/11/
name: 2026-12-11-newsletter-pt
slug: 2026-12-11-newsletter-pt
type: newsletter
layout: newsletter
lang: pt
---
A newsletter desta semana resume um projeto proposto para uma atualização
criptográfica do Bitcoin, descreve um rascunho de BIP que define uma forma
canônica para descriptors de script de saída, traz o link de um rascunho de BIP
para as mensagens trocadas entre carteiras e dispositivos de assinatura de
hardware e repercute a proposta de um protocolo que permite a mineradores
domésticos minerar diretamente contra o próprio nó Bitcoin Core. Também estão
incluídas nossas seções regulares com alterações recentes nos serviços e
software do cliente, resumos de perguntas e respostas populares do Bitcoin Stack
Exchange, anúncios de novos lançamentos e candidatos a lançamento, e descrições
de mudanças notáveis em software popular de infraestrutura do Bitcoin.

## Notícias

- **Projeto para uma atualização criptográfica do Bitcoin:** Antoine Poinsot
  [postou][ap crypto] no Delving Bitcoin um projeto de alto nível para um novo
  tipo de saída, elaborado por um grupo de dez desenvolvedores que pretendem
  produzir rascunhos de BIPs com código. O post vem depois da declaração da
  semana passada em que desenvolvedores priorizaram assinaturas
  [pós-quânticas][topic quantum resistance] (veja a [Newsletter #434][news434
  statement]), mas a preocupação imediata não são os computadores quânticos. A
  Anthropic e a OpenAI [alegaram][ai statement] que, ao testar modelos de IA
  ainda não lançados, seus pesquisadores encontraram fraquezas na matemática que
  sustenta parte da criptografia amplamente usada. Elas não publicaram detalhes
  e disseram que as fraquezas não são uma ameaça imediata ao público. Poinsot
  escreveu que a confiança na segurança da secp256k1 parece estar se desgastando
  e que o projeto é coerente com as ações do [Google][chrome p256] e da
  [Microsoft][edge p256], que planejam, cada um, deixar de confiar em chaves de
  autoridades certificadoras que usam a P-256, uma outra curva de 256 bits, até
  15 de março de 2027.

  O tipo de saída se compromete com a raiz de uma árvore merkle de scripts
  semelhantes a [tapscript][topic tapscript], como na [BIP360][]
  pay-to-merkle-root (P2MR), e tem duas versões de leaf. O projeto as chama de
  leaves de criptografia pós-quântica (PQC) e leaves de criptografia de curvas
  elípticas (ECC). As leaves PQC exigem uma assinatura SHRINCS (veja a
  [Newsletter #421][news421 shrincs]), um esquema baseado em hash projetado para
  depender apenas da segurança do SHA256, sozinha ou acompanhada de uma
  assinatura na curva P-521 do NIST. As leaves ECC verificam assinaturas P-521
  sem SHRINCS, o que preserva assinaturas pequenas e a derivação de chaves
  públicas no estilo da [BIP32][topic bip32] enquanto as curvas elípticas
  continuarem seguras.

  Na primeira versão do post, o projeto não usava a secp256k1. As primeiras
  respostas fizeram objeções, e James O'Beirne [disse][jo secp] que muitos
  usuários hesitariam em migrar sem ela. Em resposta, Poinsot [acrescentou][ap
  crypto update] às duas versões de leaf opções que exigem uma assinatura
  secp256k1 além da assinatura P-521. Continua não havendo um caminho de gasto
  só com secp256k1, porque o projeto busca oferecer formas de migrar para longe
  da secp256k1, e um caminho que dependesse apenas dela iria contra esse
  objetivo. Kevin Loaec e outros [continuaram][kl alone] a pedir um.

  As leaves ECC podem ser desativadas por um soft fork posterior se os fundos
  que protegem estiverem em risco iminente de roubo, então as carteiras precisam
  dar a toda saída um caminho de gasto SHRINCS. Um gatilho (tripwire, veja a
  [Newsletter #412][news412 tripwire]) colocaria essa expectativa no consenso,
  desativando as leaves ECC assim que alguém produzisse uma assinatura para um
  ponto P-521 nothing-up-my-sleeve (NUMS), uma chave pública gerada de modo que
  ninguém conheça a chave privada correspondente. A divisão em versões de leaf
  segue um [post][pw leaves] de Pieter Wuille, publicado um dia antes, que
  argumentava ser muito mais fácil raciocinar sobre a desativação de ECC quando
  ela se aplica a leaves inteiras do que a opcodes individuais.

  Muitas respostas se opuseram ao gatilho obrigatório, que Brandon Black
  [disse][bb tripwire] ser motivo suficiente para não migrar. Wuille
  [argumentou][pw tripwire], em outro tópico da discussão, que o gatilho existe
  para que um soft fork posterior que desative a P-521 seja esperado, e não
  confiscatório. Wuille acrescentou que isso deixa o SHA256 como a única
  premissa criptográfica de longo prazo do projeto e que um gatilho opcional
  (opt-in) não seria adotado amplamente o bastante para preservar essa
  propriedade. Salvatore Ingala [sugeriu][si optin] um gatilho opcional que as
  carteiras adotassem por padrão, já que aderir não custaria nada a mais aos
  usuários. Shinobi [discordou][sh consensus], afirmando que as regras de
  consenso nunca foram usadas para impedir usuários de criar scripts inseguros,
  e Wuille [respondeu][pw scale] que esses scripts ameaçam todo o ecossistema
  quando adotados em escala.

  Outras respostas questionaram se é o caso de mudar o consenso antes que uma
  quebra seja demonstrada, a escolha de uma curva do NIST e o custo de
  verificação da P-521, que Greg Sanders [estimou][gs p521 cost], com números
  ainda muito preliminares, em 3,6 vezes o da secp256k1 por byte. Ava Chow
  [duvidou][chow shrincs] que uma carteira restaurada de um backup pudesse usar
  com segurança as assinaturas com estado (stateful) do SHRINCS, o que deixaria
  os usuários em autocustódia com assinaturas sem estado (stateless) cerca de
  dez vezes maiores. Entre as alternativas apresentadas, Jesse Posner
  [sugeriu][jp minimal] um primeiro soft fork apenas com P2MR e SHRINCS,
  benthecarman [sugeriu][btc opcodes] um opcode separado para cada esquema de
  assinatura mais um opcode de gatilho opcional (depois [detalhado][ec opcodes]
  por Erick Cestari), e Maxim Orlovsky [propôs][mo simple] manter a secp256k1 e
  acrescentar opcodes para o SHRINCS e a curva decaf448, sem gatilho. A
  discussão continuava no momento em que esta newsletter foi escrita.

- **Rascunho de BIP para descriptors canônicos:** Craig Raw [postou][raw canon
  ml] na mailing list da Bitcoin-Dev um [rascunho de BIP][raw canon bip] que
  define uma forma canônica para [descriptors de script de saída][topic
  descriptors]. A forma canônica é um modo determinístico de escrever um
  descriptor, de maneira que cópias que diferem apenas na forma como foram
  escritas produzam a mesma string e o mesmo checksum da [BIP380][]. Raw observa
  que os usuários são rotineiramente solicitados a comparar descriptors para
  conferir se uma carteira restaurada corresponde à original ou se cada
  participante de um multisig tem a mesma carteira. Hoje, duas cópias válidas de
  um descriptor podem diferir no marcador de derivação hardened (`h` ou `'`), no
  uso de maiúsculas ou minúsculas no hexadecimal (`deadbeef` ou `DEADBEEF`) ou
  na ordem das chaves em `sortedmulti()` (que não afeta os scripts produzidos).

  A canonicalização muda apenas o texto e não deriva nenhuma chave. Entre suas
  regras estão escrever a derivação hardened com `h` e o hexadecimal em
  minúsculas, e ordenar pelo texto canônico os elementos cuja ordem não tem
  significado, como as chaves de `sortedmulti()` e `musig()`. Os parsers devem
  continuar aceitando descriptors em qualquer forma válida.

- **Rascunho de BIP para mensagens de dispositivos de assinatura:** Pyth
  [postou][pyth sme ml] na mailing list da Bitcoin-Dev um [rascunho de BIP][pyth
  sme bip] baseado em uma proposta anterior de payloads de assinatura por QR
  (veja a [Newsletter #408][news408 qr]). Ele define uma codificação binária
  para as mensagens trocadas entre um coordenador de carteira e um dispositivo
  de assinatura de hardware ao obter xpubs, registrar um [descriptor][topic
  descriptors], verificar endereços e assinar [PSBTs][topic psbt]. Segundo Pyth,
  os formatos existentes não cobrem [miniscript][topic miniscript], políticas de
  carteira da [BIP388][], [MuSig2][topic musig] nem [pagamentos
  silenciosos][topic silent payments]. A codificação deixou de ser específica
  para QR codes e pode ser usada sobre qualquer meio de transporte, como USB ou
  NFC. O rascunho recebeu o número BIP377, e Pyth busca feedback e revisão.

- **Rascunho de BIP para um protocolo de mineração local:** mutatrum
  [postou][loc stratum del] no Delving Bitcoin a proposta de um protocolo de
  mineração local, chamado Stratum Local, para minerar diretamente pela
  interface IPC de mineração do Bitcoin Core (veja a [Newsletter #310][news310
  ipc]) em uma rede local (LAN). A proposta vem acompanhada de um [rascunho de
  BIP][loc stratum draft git], que não exige mudança de consenso, de uma
  [implementação de referência][loc stratum ref git] e de clientes para
  mineradores [Bitaxe][loc stratum bitaxe git] e [Avalon][loc stratum ava git],
  este último experimental e não testado em hardware.

  Segundo o autor, embora cada protocolo de mineração disponível resolva um
  problema diferente, rodar um minerador doméstico em uma LAN continua sendo uma
  questão em aberto. O [Stratum v2][topic pooled mining], por ser feito para
  funcionar com conexões não confiáveis, exige um handshake Noise para
  estabelecer as sessões entre minerador e pool, o que o autor argumentou ser
  desnecessário quando um minerador se conecta ao próprio nó.

  A configuração proposta exige rodar um pequeno binário, chamado `sl-server`,
  que se conecta ao IPC de mineração do Bitcoin Core e aguarda mineradores na
  porta TCP 3332 (texto em claro) ou 4332 (TLS). O servidor Stratum Local define
  os limites dentro dos quais um minerador pode operar. Já o nó Bitcoin Core
  define os parâmetros que devem ser seguidos: a ponta da cadeia (chain tip), a
  seleção de transações da mempool, a recompensa total do bloco e o peso
  reservado para a coinbase.

## Alterações nos serviços e software do cliente

*Nesta seção mensal, destacamos atualizações interessantes em carteiras e
serviços de Bitcoin.*

- **App Bitcoin da Ledger 2.6.0 adiciona assinatura de mensagens BIP322:** A
  versão [2.6.0][ledger 2.6.0] do app Bitcoin da Ledger adiciona suporte a
  mensagens assinadas genéricas da [BIP322][topic generic signmessage],
  inclusive para [prova de reservas][topic proof of reserves]. Ela também
  [muda][ingala nonces] suas sessões de assinatura [MuSig2][topic musig] (veja a
  [Newsletter #292][news292 musig2]) para que os nonces possam ser gerados antes
  de a transação ser conhecida.

- **Firmware Passport Core 2.4.0 adiciona suporte a miniscript:** A [versão
  2.4.0][passport 2.4.0] do firmware do dispositivo de assinatura de hardware
  Passport Core adiciona suporte ao registro de políticas de carteira
  [miniscript][topic miniscript] segwit nativas, incluindo as usadas pelo Liana,
  com cada caminho de gasto exibido em linguagem simples para revisão. Ela
  também adiciona assinatura de mensagens [BIP322][topic generic signmessage]
  para endereços [taproot][topic taproot].

- **Sparrow 2.5.7 adiciona suporte à testnet5:** O [Sparrow 2.5.7][sparrow
  2.5.7] adiciona suporte à [testnet5][topic testnet] e verificações adicionais
  para [PSBTs][topic psbt] com saídas de [pagamento silencioso][topic silent
  payments], como recusá-las quando uma entrada gasta uma saída segwit de versão
  2 ou superior e sempre aplicar `SIGHASH_ALL` às suas entradas.

- **Floresta 0.10.0 adiciona SwiftSync:** O [Floresta v0.10.0][floresta v0.10.0]
  adiciona o [SwiftSync][topic swiftsync] com construção do acumulador
  [Utreexo][topic utreexo] (veja a [Newsletter #423][news423 swiftsync]), o que
  reduz os dados baixados durante a sincronização inicial quando há um arquivo
  de dicas (hints) disponível. O lançamento também adiciona suporte à conexão
  com endereços onion, ativa por padrão a autenticação JSON-RPC e adiciona
  verificações de validação, incluindo a aplicação dos [timelocks
  relativos][topic timelocks] da BIP68.

- **Anunciado o exnode:** Bruno Garcia [anunciou][exnode delving] o exnode, um
  full node experimental de Bitcoin escrito em Elixir e compilado com a
  libbitcoinkernel do Bitcoin Core v32.1. Garcia o descreveu como gerado em
  grande parte por IA e ainda não pronto para produção, com o objetivo de
  experimentar e validar decisões de arquitetura.

- **Anunciado o RoundTable, protocolo de coordenação de multisig:** O
  [RoundTable][roundtable delving] é um protocolo para configurar carteiras
  multisig e assinar com elas por meio de relays Nostr, sem um servidor
  coordenador. A carteira de cada membro reconstrói cada gasto a partir da
  própria visão da cadeia antes de assinar. A [implementação de
  referência][roundtable repo], uma prévia de pesquisa para fundos de teste,
  suporta carteiras P2WSH, [MuSig2][topic musig] e [FROST][topic threshold
  signature]. Para MuSig2 e FROST, os membros publicam nonces com antecedência
  para que os signatários não precisem estar online ao mesmo tempo, um mecanismo
  que, segundo o anúncio, precisa de mais revisão.

## Perguntas e respostas selecionadas do Bitcoin Stack Exchange

*O [Bitcoin Stack Exchange][bitcoin.se] é um dos primeiros lugares onde os
colaboradores da Optech procuram respostas para suas perguntas, ou onde, quando
temos alguns momentos livres, ajudamos usuários curiosos ou confusos. Nesta
seção mensal, destacamos algumas das perguntas e respostas mais votadas desde a
nossa última atualização.*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [Uma política de herança em miniscript deve usar um timelock relativo ou absoluto?]({{bse}}131127)
  LearnBitcoin recomenda um [timelock][topic timelocks] relativo, porque gastar
  um UTXO de volta para o mesmo [descriptor][topic descriptors] reinicia seu
  timelock, enquanto estender um timelock absoluto exige mover todos os fundos
  para um novo descriptor e entregá-lo a cada herdeiro. A resposta observa que a
  [BIP68][] limita os timelocks relativos baseados em altura a 65.535 blocos,
  cerca de 455 dias, e sugere usar a chave do titular como chave interna
  [taproot][topic taproot], para que os gastos comuns usem o keypath e não
  revelem o script de herança.

- [Backup de seed com Shamir: SLIP39 (Trezor) ou dividir uma seed BIP39 em partes criptografadas?]({{bse}}131155)
  LearnBitcoin observa que a [SLIP39][] é um padrão com implementações
  independentes, e cada parte inclui um identificador, o limiar (threshold), o
  índice e um checksum, de modo que os erros são detectados antes de as partes
  serem combinadas. Um esquema próprio depende da ferramenta que o criou, e o
  compartilhamento de segredo de Shamir simples aplicado à entropia da [BIP39][]
  devolve uma seed diferente, sem erro, quando recebe uma parte errada.

- [É possível aceitar conexões de entrada apenas de full nodes?]({{bse}}131062)
  LearnBitcoin responde que o Bitcoin Core não tem opção para recusar peers de
  entrada pelos seus service bits ou user agent, ambos escolhidos pelo próprio
  peer. A resposta acrescenta que, por padrão, o Bitcoin Core desconecta
  qualquer peer que lhe envie um [filtro bloom][topic transaction bloom
  filtering], então peers com user agent do bitcoinj ou do Breadwallet que
  permanecem conectados provavelmente são crawlers da rede.

## Lançamentos e candidatos a lançamento

_Novos lançamentos e candidatos a lançamento para projetos populares de
infraestrutura do Bitcoin. Considere atualizar para os novos lançamentos ou
ajudar a testar candidatos a lançamento._

- [LDK v0.2.9][] é um lançamento de segurança do ramo 0.2 desta biblioteca para
  criar carteiras e aplicações com LN. Ele corrige duas vulnerabilidades que
  poderiam permitir a um peer de canal malicioso roubar fundos. Ambas afetam nós
  com peers de canal não confiáveis, e a segunda afeta apenas nós que aceitam
  splices iniciados por peers. Na primeira, um peer que transmitisse uma
  transação de compromisso (commitment transaction) revogada poderia depois
  confirmar uma de suas [transações HTLC-timeout][topic htlc] gastando o HTLC
  com a pré-imagem do pagamento, em vez de pelo caminho do timeout. A assinatura
  do LDK nessa transação, que o LDK precisa entregar ao peer com antecedência,
  também satisfaz o caminho de pré-imagem do script. O LDK não reconhecia o
  resultado como uma transação que precisava [punir][topic ln-penalty], e assim
  o peer ficava com o valor dos HTLCs que havia oferecido. A segunda é a
  vulnerabilidade de [splicing][topic splicing] descrita na seção de código
  notável abaixo. O lançamento também impede que um peer queime valor do canal
  em taxas em nós que usam o recurso alfa de assinatura assíncrona do LDK e
  corrige vários bugs de DoS (negação de serviço), incluindo as falhas de
  reinicialização descritas abaixo. Ele também corrige as formas de contornar os
  limites de HTLC descritas abaixo.

- [Eclair v0.14.9][] é um lançamento de segurança desta implementação de nó LN.
  O projeto recomenda fortemente a atualização. Ele corrige uma
  [vulnerabilidade][eclair #3455] que poderia permitir a um peer de canal
  malicioso roubar o valor de [HTLCs][topic htlc] pendentes. Se o peer enviasse
  uma mensagem `shutdown` enquanto o Eclair tinha HTLCs de saída não assinados e
  depois se reconectasse, o Eclair poderia falhar esses HTLCs de volta ao peer
  upstream e forçar o fechamento sem armazenar a revogação, pelo peer, do seu
  compromisso anterior. Se o peer então transmitisse esse compromisso revogado,
  o Eclair não conseguiria [puni-lo][topic ln-penalty], e o peer poderia
  reivindicar os HTLCs com suas pré-imagens. O lançamento também inclui a
  correção de [BOLT12][topic offers] descrita na seção de código notável abaixo
  e corrige vários bugs que permitiam a um peer parar o nó, forçar o fechamento
  de um canal ou impedir o nó de reiniciar.

- [BTCPay Server 2.5.0][] é um novo lançamento deste processador de pagamentos
  auto-hospedado. Ele remove o suporte a [payjoin][topic payjoin] (veja a seção
  de código notável abaixo) e passa a exigir pelo menos uma confirmação antes de
  liquidar uma fatura paga onchain, inclusive para lojas que antes aceitavam
  pagamentos não confirmados. Ele remove os backends de arquivos Amazon S3,
  Azure Blob Storage e Google Cloud Storage, então os operadores que os usam
  precisam mover os arquivos existentes para armazenamento local, e exige que
  servidores anteriores à 2.0.0 atualizem primeiro para a 2.0.x. Ele também
  adiciona datas de expiração opcionais e restrições de caminho para chaves de
  API, além de endpoints de API para instalar e gerenciar plugins. As notas de
  lançamento informam que 181 relatórios de avisos de segurança foram fechados
  desde o lançamento anterior.

- [LDK v0.3-rc5][] é o quinto candidato a lançamento para a próxima versão
  principal desta biblioteca, depois do candidato descrito na [Newsletter
  #431][news431 ldk rc]. Ele inclui as correções de segurança do LDK v0.2.9.
  Também corrige dois problemas que impediam alguns nós atualizados do LDK 0.2
  de iniciar: um afetava nós com um [splice][topic splicing] aguardando
  assinaturas, e o outro afetava nós cujos channel monitors guardavam uma falha
  de HTLC enfileirada gravada pelo LDK 0.2.7 ou 0.2.8.

- [Core Lightning 26.12rc4][] é o candidato a lançamento mais recente para a
  próxima versão principal desta implementação popular de nó LN, depois do
  candidato descrito na [Newsletter #434][news434 cln rc3]. Ele corrige uma
  regressão no Core Lightning 26.06.10: depois de descartar uma mensagem de
  gossip grande demais vinda de um peer, o nó parava de ler outras mensagens
  desse peer. A conexão então expirava e era restabelecida em loop, o que um
  usuário relatou acontecer cerca de 13 vezes por hora. Nenhum lançamento de
  manutenção da 26.06 traz a correção ainda. O candidato também corrige as
  consultas `fetchbip353` de instruções de pagamento da [BIP353][] para domínios
  cuja configuração DNSSEC está no meio de uma troca de algoritmos de
  assinatura.

## Alterações importantes de código e documentação

_Mudanças recentes notáveis no [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet Interface
(HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay Server][btcpay
server repo], [BDK][bdk repo], [Bitcoin Improvement Proposals (BIPs)][bips
repo], [Lightning BOLTs][bolts repo], [Lightning BLIPs][blips repo], [Bitcoin
Inquisition][bitcoin inquisition repo] e [BINANAs][binana repo]._

- [Bitcoin Core #36506][] e [#36328][bitcoin core #36328] corrigem vários casos
  em que a [retransmissão um-pai-um-filho (1p1c)][topic package relay] podia
  deixar de propagar um aumento de taxa por [CPFP][topic cpfp]. Antes, um nó
  atribuía a nova tentativa de um filho órfão a um dos peers que o anunciaram,
  e, se esse peer se desconectasse primeiro, o filho nunca era tentado de novo.
  Receber uma cópia sem witness de um pai que já estava na mempool marcava o
  txid do pai como rejeitado, então, se o pai saísse depois da mempool, seus
  filhos eram descartados. Se o pai ainda estivesse faltando, uma cópia sem
  witness dele podia, em vez disso, cancelar os pedidos do nó para buscá-lo. Um
  pacote que falhava na verificação de feerate também descartava o filho, embora
  ele ainda pudesse ter sucesso com a versão do pai de outro peer. Alguns desses
  casos podiam ser provocados de propósito por um peer. O segundo PR (pull
  request) permite que um pacote aceito e logo em seguida removido de uma
  mempool cheia seja reconsiderado com um filho de feerate maior antes do
  próximo bloco.

- [Bitcoin Core #36948][] corrige um bug do Bitcoin Core 32.1 que podia parar um
  nó podado (pruned) usando [assumeUTXO][topic assumeutxo] com a opção
  `-blockfilterindex` ou `-coinstatsindex` ativada, depois do que o índice só
  podia ser reconstruído com uma reindexação completa. Desde o Bitcoin Core
  #34897 (veja a [Newsletter #414][news414 index]), um índice salva seu
  progresso apenas até o último flush do chainstate, e cada flush informa o
  bloco que de fato gravou. Um flush feito durante a conexão de um bloco,
  portanto, informava esse bloco antes de o índice processá-lo, e uma
  verificação mais antiga do índice pulava o salvamento sempre que o bloco
  informado ainda não estava na cadeia do índice. Enquanto um snapshot era
  validado em segundo plano, o progresso salvo do índice parava de avançar, mas
  o pruning seguia o progresso não salvo e apagava blocos de que o índice
  voltaria a precisar. Quando a validação em segundo plano terminava, o índice
  recomeçava do progresso salvo, e o nó parava com um erro fatal. Depois disso,
  ele se recusava a iniciar com o índice ativado. A correção remove a
  verificação mais antiga.

- [Bitcoin Core #35433][] descontinua o argumento `replaceable` de dez RPCs de
  carteira e de transações brutas, incluindo `createrawtransaction`,
  `createpsbt`, `send`, `sendtoaddress` e `bumpfee`. Passá-lo agora retorna um
  erro, a menos que o nó seja iniciado com `-deprecatedrpc=bip125`. O argumento
  define o sinal opcional de [RBF][topic rbf] da [BIP125][], mas, desde que o
  full RBF se tornou o padrão no Bitcoin Core 28.0, os nós com a política padrão
  retransmitem substituições quer a transação sinalize, quer não. Isso dá
  sequência à remoção de campos e opções ligados à BIP125 (veja a [Newsletter
  #407][news407 rbf]).

- [Eclair #3452][] corrige um bug que podia permitir a um pagador obter uma
  fatura [BOLT12][topic offers] por muito menos do que o preço de uma oferta.
  Uma oferta pode permitir que o pagador compre várias unidades de um item, e a
  solicitação de fatura do pagador informa quantas. O Eclair calculava o valor
  da fatura multiplicando o preço por unidade por essa quantidade, sem verificar
  overflow. Um pagador que pedisse uma quantidade muito grande podia fazer o
  resultado dar a volta para um número pequeno e receber uma fatura de quase
  nada ou de nada. Um comerciante que entregasse a quantidade pedida podia
  perder quase todo o seu valor. O Eclair agora rejeita essas solicitações de
  fatura. Também rejeita a quantidade zero, que a BOLT12 já proíbe. Apenas
  ofertas criadas por plugins do Eclair são afetadas, porque o RPC `createoffer`
  do Eclair não consegue criar ofertas que permitam uma quantidade.

- [LDK #5803][] corrige uma vulnerabilidade que podia permitir a um peer de
  [splicing][topic splicing] malicioso roubar o valor de [HTLCs][topic htlc]
  pendentes. Durante um splice, o LDK envia sua assinatura para a nova transação
  de compromisso antes que seu `ChannelMonitor`, que vigia a cadeia e
  [pune][topic ln-penalty] compromissos revogados, registre esse compromisso.
  Antes, se o peer então abortasse o splice, o LDK esquecia a negociação, mas o
  peer ficava com a assinatura. Depois que esse compromisso fosse revogado, o
  peer podia negociar de novo a mesma transação de splice, fazê-la ser
  confirmada e transmitir o compromisso revogado. Sem os dados de HTLC desse
  compromisso, o LDK não conseguia reivindicar suas saídas HTLC. O LDK agora se
  recusa a renegociar uma transação de splice que assinou em uma negociação
  abandonada. Apenas nós que aceitam splices iniciados por peers são afetados,
  recurso que vem desativado por padrão. O Eclair corrigiu na semana passada um
  bug explorável pelo mesmo ataque (veja a [Newsletter #434][news434 eclair]).

- [LDK #5800][] e [#5801][ldk #5801] corrigem duas formas de um peer de canal
  contornar os limites dos [HTLCs][topic htlc] que envia ao LDK. O primeiro PR
  corrige os limites do LDK para o número e o valor total de HTLCs de entrada.
  Eles não contavam os HTLCs que o LDK havia removido, mas cuja remoção o peer
  ainda não tinha confirmado com `revoke_and_ack`. Retendo essa confirmação, um
  peer podia adicionar HTLCs além dos dois limites. O segundo PR corrige a
  verificação de que quem abriu o canal pode pagar cada novo HTLC. Quando quem
  abriu o canal aumentava o feerate com uma mensagem `update_fee` e assinava um
  compromisso com a nova taxa, o LDK continuava verificando os novos HTLCs com a
  taxa antiga até que essa parte confirmasse um compromisso anterior com
  `revoke_and_ack`. Atrasando essa confirmação, quem abriu o canal podia
  adicionar HTLCs que deixavam saldo insuficiente para pagar as taxas mais altas
  e manter sua reserva de canal. Veja a [Newsletter #434][news434 ldk fee] para
  uma correção relacionada de atualização de taxas.

- [LDK #5788][], [#5787][ldk #5787], [#5786][ldk #5786], [#5784][ldk #5784] e
  [#5782][ldk #5782] corrigem várias formas de um peer de canal deixar um nó LDK
  incapaz de reiniciar. Em cada caso, as ações do peer deixavam um estado salvo
  que fazia o LDK entrar em pânico (panic) ou falhar ao carregar em toda
  inicialização seguinte, de modo que o nó não podia monitorar nem fazer valer
  seus canais. Em um deles, um peer abria um canal cujo ID coincidia com o de um
  canal que o LDK havia fechado e arquivado, sem financiar nada. O LDK então
  confundia o novo canal com o arquivado ao reiniciar (veja a [Newsletter
  #432][news432 ldk id] sobre colisões de ID de canal relacionadas). Em outro,
  um peer retinha uma mensagem `commitment_signed` que devia até o nó reiniciar,
  depois do que o LDK seguia com um [splice][topic splicing] e salvava um HTLC
  sem registrar de onde ele veio. Dois dos outros casos afetam apenas nós que
  usam a persistência assíncrona do LDK, ainda em beta, e o terceiro exige que
  um minerador confirme uma transação não padrão.

- [LND #11713][] permite que as versões de lançamento do LND recebam pagamentos
  de [ofertas BOLT12][topic offers], completando uma série que também inclui
  [#11532][lnd #11532], [#11636][lnd #11636], [#11683][lnd #11683], [#11696][lnd
  #11696] e [#11700][lnd #11700]. O trabalho anterior só conseguia criar ofertas
  e responder a solicitações de fatura em versões de desenvolvimento, e o LND
  não conseguia liquidar os pagamentos resultantes (veja a [Newsletter
  #431][news431 lnd]). O LND agora responde a uma solicitação de fatura sem
  armazenar nada: os dados necessários para liquidar o pagamento viajam,
  autenticados, dentro do [caminho cego][topic rv routing] usado pelo pagamento,
  e a fatura é gravada no banco de dados quando o pagamento se completa. As
  novas ofertas são cegas por padrão, escondendo o nó recebedor atrás de um
  caminho que começa em um dos seus peers de canal. Novos RPCs listam, desativam
  e reativam ofertas. O recebimento vem desativado por padrão enquanto o LND não
  tiver um limite por peer para solicitações de fatura, e ele exige o backend de
  banco de dados SQL do LND. As versões de lançamento ainda não conseguem pagar
  ofertas.

- [BTCPay Server #7899][] remove o suporte ao envio e ao recebimento de
  pagamentos [payjoin][topic payjoin] pela [BIP78][], que o BTCPay Server havia
  adicionado em 2020 (veja a [Newsletter #94][news94 payjoin]). Ao receber, o
  BTCPay Server agendava a transmissão da transação original de quem pagava,
  para o caso de a transação payjoin nunca ser transmitida. O autor do PR
  explica que essa alternativa (fallback) podia levar a pagamentos duplicados:
  um cliente que achasse que o pagamento tinha falhado podia pagar de novo, e a
  transação original seria transmitida depois. O autor julgou uma correção
  segura complexa demais para manter e observou que algumas carteiras migraram
  para o protocolo de payjoin assíncrono da [BIP77][], que o BTCPay Server nunca
  implementou. Depois da atualização, as lojas que tinham ativado o payjoin
  deixam de oferecê-lo, e as transações de fallback que ainda aguardavam
  transmissão são apagadas. [BIPs #2383][] remove o BTCPay Server da lista de
  implementações da BIP78.

- [BIPs #2070][] adiciona a [BIP445][], que especifica o protocolo FROST para
  criar [assinaturas de limiar][topic threshold signature] (threshold
  signatures) que são assinaturas schnorr válidas segundo a [BIP340][] (veja a
  [Newsletter #315][news315 frost]). Depois de uma configuração em que n
  participantes recebem, cada um, uma parte de uma chave, quaisquer t deles
  podem assinar em conjunto. O resultado é indistinguível, onchain, de um gasto
  taproot pelo keypath com um único signatário. A BIP cobre apenas a assinatura:
  os participantes precisam antes criar a chave compartilhada com um protocolo
  separado, como o ChillDKG (veja a [Newsletter #312][news312 chilldkg]), ou com
  um distribuidor confiável (trusted dealer). Seguindo o projeto do MuSig2
  ([BIP327][]), ela suporta a [BIP32][] e o ajuste (tweaking) de chaves taproot,
  e permite que os signatários verifiquem as assinaturas parciais uns dos outros
  para identificar o participante que faz a assinatura falhar. Os grupos são
  limitados a 128 participantes. A BIP inclui uma implementação de referência e
  vetores de teste.

- [BIPs #2388][] reverte uma mudança na [BIP360][], a proposta P2MR, que tornava
  uma saída com árvore de scripts de uma única leaf gastável por qualquer pessoa
  que revelasse essa leaf (veja a [Newsletter #411][news411 p2mr]). Essa regra
  pretendia desencorajar as carteiras de omitir uma leaf de reserva
  [pós-quântica][topic quantum resistance] ou de outro tipo. O autor do PR
  observou que um código de carteira que reaproveitasse a construção de árvore
  do taproot poderia então criar por acidente uma saída de uma única leaf que os
  mineradores poderiam tomar. O script da leaf agora é executado, como no
  tapscript, e a BIP observa que a política de carteira e de retransmissão ainda
  pode desencorajar árvores de uma única leaf sem uma regra de consenso. Outros
  dois PRs, [BIPs #2232][] e [#2376][bips #2376], adicionam os primeiros vetores
  de teste para gastar saídas P2MR e corrigem um vetor de teste cujo script
  podia ser gasto sem assinatura.

## Boas festas!

Esta é a última newsletter regular da Bitcoin Optech no ano. Na sexta-feira, 18
de dezembro, publicaremos nossa nona newsletter anual de retrospectiva do ano. A
publicação regular será retomada na sexta-feira, 1º de janeiro.

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /pt/newsletters/2026/12/04/#declaracao-conjunta-sobre-a-priorizacao-de-assinaturas-pos-quanticas
[ai statement]: https://www.anthropic.com/news/joint-statement-cryptography
[chrome p256]: https://blog.google/security/keeping-https-connections-safe-in-chrome/
[edge p256]: https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[jo secp]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/6
[ap crypto update]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/65
[kl alone]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/73
[news412 tripwire]: /en/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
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
[news408 qr]: /en/newsletters/2026/06/05/#discussion-of-qr-signing-payloads-for-miniscript-wallets
[ledger 2.6.0]: https://github.com/LedgerHQ/app-bitcoin-new/blob/master/CHANGELOG.md
[ingala nonces]: https://delvingbitcoin.org/t/state-minimization-in-musig2-signing-sessions/626/11
[news292 musig2]: /en/newsletters/2024/03/06/#psbts-for-multiple-concurrent-musig2-signing-sessions
[passport 2.4.0]: https://github.com/Foundation-Devices/passport2/releases/tag/v2.4.0
[sparrow 2.5.7]: https://github.com/sparrowwallet/sparrow/releases/tag/2.5.7
[floresta v0.10.0]: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0
[news423 swiftsync]: /en/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[exnode delving]: https://delvingbitcoin.org/t/exnode-a-bitcoin-full-node-in-elixir-otp/3144
[roundtable delving]: https://delvingbitcoin.org/t/roundtable-a-protocol-for-multisig-coordination-over-public-nostr-relays/3451
[roundtable repo]: https://github.com/cofund-org/roundtable
[slip39]: https://github.com/satoshilabs/slips/blob/master/slip-0039.md
[loc stratum del]: https://delvingbitcoin.org/t/stratum-local-a-binary-local-mining-protocol-for-home-miners-and-lans/3146
[news310 ipc]: /en/newsletters/2024/07/05/#bitcoin-core-30200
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
[news431 ldk rc]: /en/newsletters/2026/11/13/#ldk-v0-3-rc4
[news434 cln rc3]: /pt/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /en/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /en/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /pt/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /pt/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /en/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /en/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /en/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /en/newsletters/2024/08/09/#proposed-bip-for-scriptless-threshold-signatures
[news312 chilldkg]: /en/newsletters/2024/07/19/#distributed-key-generation-protocol-for-frost
[news411 p2mr]: /en/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
