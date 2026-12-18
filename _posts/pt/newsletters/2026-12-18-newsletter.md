---
title: 'Newsletter Bitcoin Optech #436: Especial retrospectiva de 2026'
permalink: /pt/newsletters/2026/12/18/
name: 2026-12-18-newsletter-pt
slug: 2026-12-18-newsletter-pt
type: newsletter
layout: newsletter
lang: pt

excerpt: >
  A nona edição especial anual de retrospectiva da Bitcoin Optech resume os
  desenvolvimentos notáveis do Bitcoin ao longo de todo o ano de 2026.
---

{{page.excerpt}} Ela dá sequência aos nossos resumos de [2018][yirs 2018],
[2019][yirs 2019], [2020][yirs 2020], [2021][yirs 2021], [2022][yirs 2022],
[2023][yirs 2023], [2024][yirs 2024] e [2025][yirs 2025].

## Conteúdo

* Janeiro
  * [BIP3 e editores de BIPs](#bipprocess)
  * [Negociação de recursos no P2P](#featurenegotiation)
  * [Cofres e políticas com cossignatários](#cosigners)
  * [Teoria de redes de canais de pagamento](#pcntheory)
  * [Transmissão privada de transações](#privatebroadcast)
* Fevereiro
  * [Hornet Node](#hornet)
  * [Estatísticas de OP_RETURN](#opreturnstats)
  * [Mitigações contra ataques de poeira](#dustdisposal)
  * [Extensões de descritores](#descriptors)
* Março
  * [Espaço de nonce no nVersion](#nversion)
  * [Splicing, canais taproot e compromissos com taxa zero](#lnspecs)
  * [Argo, BLISK, PIPEs v2 e Binohash](#nosoftfork)
* Abril
  * [Payjoin](#payjoinadoption)
  * [Mensagens onion e congestionamento de canais](#lnjamming)
  * [Cluster mempool](#clustermempool)
  * [MuSig2 aninhado para nós LN](#kofnln)
  * [API em C do Bitcoin Kernel](#kernelapi)
* Maio
  * [Filtros de blocos compactos](#filters)
  * [Identificação de nós (fingerprinting)](#fingerprinting)
  * [Compartilhamento do conjunto UTXO pelo P2P](#utxosetsharing)
  * [Mensagens assinadas genéricas da BIP322](#bip322)
  * [TCP hole punching](#holepunching)
* Junho
  * [Testnet5](#bip95)
* Julho
  * [Verificação formal](#formalverification)
  * [Agregação de assinaturas entre entradas](#cisa)
  * [Ofertas BOLT12](#offers)
* Agosto
  * [Retransmissão de pontas obsoletas](#staletiprelay)
  * [Binários estáticos do Bitcoin Core](#staticbinaries)
  * [Proteção opcional contra replay](#replayprotection)
  * [HWI em modo de manutenção](#hwi)
* Setembro
  * [Babilonia (Babilônia) e Shielded Bitcoin](#privacyprotocols)
  * [Utreexo e SwiftSync](#utreexo)
* Outubro
  * [Contratos offchain](#lngap)
  * [Backups e metadados de carteiras](#walletbackups)
* Novembro
  * [Assinatura anti-exfil](#antiexfil)
  * [Reconstrução de blocos compactos](#compactblocks)
  * [Pagamentos de pools de mineração](#miningpayouts)
  * [Stratum v2 e IPC de mineração](#stratumv2)
* Dezembro
  * [Desenho de atualização criptográfica](#cryptoupgrade)
* Resumos em destaque
  * [Divulgação de vulnerabilidades](#vulns)
  * [Pagamentos silenciosos](#silentpayments)
  * [Quantum](#quantum)
  * [Propostas de soft fork](#softforks)
  * [Ark](#ark)
  * [Grandes lançamentos de projetos populares de infraestrutura](#releases)
  * [Bitcoin Optech](#optech)

---

## Janeiro

{:#bipprocess}

- **BIP3 e editores de BIPs:** Depois da discussão que ocorreu [em
  2025][yir25 bip3] sobre a atualização do processo de BIPs, a [BIP3][] foi
  [implantada][news388 bip3] em janeiro, substituindo a BIP2. Entre outras
  mudanças, ela reduz de nove para quatro os status de uma BIP (Draft,
  Complete, Deployed e Closed), cria uma seção de changelog para registrar as
  mudanças significativas de uma BIP e extingue o sistema de comentários. Em
  agosto, Luke Dashjr foi [removido][news418 dashjr removal] da lista de
  editores de BIPs. Em novembro, Mark "Murch" Erhardt [retomou][news433 bip
  editors] uma proposta de renovar a equipe de editores de BIPs, citando uma
  fila de propostas à espera de revisão. Erhardt preferia uma equipe de três
  editores que contribuam regularmente e acrescentou que os voluntários
  poderiam cumprir um mandato limitado. Na mesma discussão, várias pessoas se
  voluntariaram, e o editor de BIPs Olaoluwa Osuntokun indicou que pretende
  deixar a função no fim do ano.

{:#featurenegotiation}

- **Negociação de recursos no P2P:** Anthony Towns [propôs][news386 feature]
  uma única mensagem P2P `feature`, enviada entre `version` e `verack`, para
  anunciar e negociar recursos opcionais. Ela foi desenhada para permitir que
  as implementações estendam o protocolo P2P sem coordenar um aumento de
  versão. A proposta foi publicada como [BIP434][] e
  [implementada][news410 bip434] no Bitcoin Core 32.1, que ainda não anuncia
  nenhum recurso. A [retransmissão de pontas obsoletas](#staletiprelay)
  depende dela, assim como o rascunho de [BIP333][] de Towns, que
  [permite][news426 aliases] que cada peer escolha seus próprios IDs de tipo
  de mensagem de um byte para o [transporte P2P v2][topic v2 p2p transport].

{:#cosigners}

- **Cofres e políticas com cossignatários:** Johan T. Halseth
  [postou][news386 vault] o protótipo de um esquema semelhante a um
  [cofre][topic vaults] (vault) cujos cossignatários usam uma versão cega do
  [MuSig2][topic musig], para saberem o mínimo possível sobre o que assinam.
  Antes de assinar um saque, os cossignatários exigem uma prova de
  conhecimento zero de que a transação cega tem o timelock relativo do cofre.
  A Sigbash [anunciou][news393 sigbash] uma versão do seu serviço de
  cossinatura que usa MuSig2 e provas de conhecimento zero para fazer valer a
  política do usuário sem ver as transações que assina, e a proposta de
  [delegação de chain code][yir25 ccdelegation] do ano passado foi
  [publicada][news392 bip89] como [BIP89][]. Em outubro, Luke Carriere
  [postou][news430 policies] um rascunho que padroniza as políticas aplicadas
  pelos cossignatários, para que carteiras e cossignatários de desenhos
  diferentes funcionem entre si.

{:#pcntheory}

- **Teoria de redes de canais de pagamento:** René Pickhardt
  [publicou][news389 channel theory] um estudo abrangente sobre a Lightning
  Network chamado "A Mathematical Theory of Payment Channel Networks" (Uma
  teoria matemática das redes de canais de pagamento). No trabalho, Pickhardt
  apresenta um arcabouço geométrico para analisar vários fenômenos observáveis
  na Lightning, como o esgotamento de canais e as ineficiências de capital, e
  como eles se interligam. Com base nas conclusões do estudo, Pickhardt abriu
  uma discussão sobre se o [protocolo Ark][topic ark] poderia ser usado mais
  como [fábricas de canais][topic channel factories] (channel factories), para
  melhorar a eficiência da Lightning, do que como solução de pagamento para o
  usuário final (veja a [Newsletter #387][news387 channel factories]). Mais
  tarde, em agosto, 8144225309 publicou uma implementação do SuperScalar, o
  desenho de fábrica de canais de ZmnSCPxj (veja a
  [Newsletter #419][news419 superscalar]).

{:#privatebroadcast}

- **Transmissão privada de transações:** Também em janeiro, o Bitcoin Core
  [adicionou][news388 private] a opção `privatebroadcast`, que envia cada
  transação submetida por `sendrawtransaction` por conexões Tor ou I2P
  próprias e de curta duração. Ela foi desenhada para
  [esconder][topic transaction origin privacy] o endereço IP de quem originou
  a transação e manter transações separadas sem ligação entre si. A opção saiu
  no [Bitcoin Core 31.0][news402 core31], e a [31.1][news413 private] corrigiu
  uma nova tentativa de conexão que podia contornar o Tor. Correções
  posteriores trataram de vazamentos na forma como peers mal comportados eram
  [desconectados][news425 private] e em tentativas de transmissão
  [canceladas][news426 private], e o recurso foi marcado como experimental. Em
  novembro, Abubakar Sadiq Ismail [postou][news434 rebroadcast] sobre um
  ataque que liga um endereço a um nó por meio da retransmissão da carteira do
  Bitcoin Core, que não usa a transmissão privada, e vários PRs propõem
  limitar o que a carteira retransmite.

## Fevereiro

{:#hornet}

- **Hornet Node:** Toby Sharp [anunciou][news391 hornet] um banco de dados de
  UTXOs altamente paralelo para o Hornet Node, o cliente experimental de Sharp
  construído em torno de uma especificação executável das regras de consenso
  do Bitcoin. Nos testes preliminares de Sharp, numa máquina de 32 núcleos com
  128 GB de RAM, o Hornet Node revalidou a cadeia principal em 15 minutos,
  contra 167 minutos do Bitcoin Core 30.0. Os dois pularam as verificações de
  scripts e de assinaturas. Em abril, Sharp [concluiu][news402 hornet] a
  especificação das regras de validação de blocos, exceto a execução de
  scripts, que fica para um trabalho futuro. Naquele momento, eram 34 regras,
  cada uma escrita em inglês e verificada por uma função C++ própria. O
  código, que não era público em fevereiro, agora está
  [disponível][hornet gh]. Sharp espera que uma especificação completa permita,
  no futuro, a [verificação formal](#formalverification) de que os clientes do
  Bitcoin a seguem.

{:#opreturnstats}

- **Estatísticas de OP_RETURN:** Depois que o Bitcoin Core 30.0
  [relaxou][yir25 opreturn] seus limites padrão de retransmissão para saídas
  OP_RETURN, Anthony Towns [postou][news393 opreturn], em fevereiro,
  estatísticas sobre o uso dessas saídas em cerca de 20 mil blocos em torno do
  lançamento. Das 24,4 milhões de transações com esse tipo de saída, 396
  passaram do antigo limite de 83 bytes, o que corresponde a 0,44% dos dados
  em OP_RETURN, e 61 tinham mais de uma. Duas propostas de consenso sobre dados
  embutidos, a BIP110 e a SegData, estão no
  [resumo de soft forks](#softforks).

{:#dustdisposal}

- **Mitigações contra ataques de poeira:** Bubb1es [propôs][news391 dust
  disposal] uma forma de descartar os UTXOs enviados em
  [ataques de poeira][topic output linking] (dust attacks). As carteiras
  costumam lidar com uma saída de poeira rotulando-a ou bloqueando-a, mas essa
  marcação pode se perder quando a carteira é restaurada a partir das chaves.
  Bubb1es propôs, em vez disso, tornar esse UTXO impossível de gastar, criando
  uma transação que gasta todo o valor e tem uma saída OP_RETURN. Mais tarde,
  em maio, uma especificação dedicada, a [BIP451][], foi incorporada para
  definir uma forma padronizada de as carteiras descartarem corretamente essas
  saídas (veja a [Newsletter #404][news404 bip451]). O rascunho de BIP exige
  gastar o UTXO de poeira para uma única saída OP_RETURN de valor zero, com
  todo o valor da entrada pago como taxa da transação.

{:#descriptors}

- **Extensões de descritores:** Várias extensões aos
  [descritores de script de saída][topic descriptors] foram propostas neste
  ano. Craig Raw [propôs][news387 sp desc] uma nova expressão de descritor de
  nível superior, `sp()`, para [pagamentos silenciosos][topic silent payments],
  especificada na [BIP392][]. Ele também [propôs][news394 annot desc], na
  [BIP393][], uma especificação para acrescentar metadados úteis aos
  descritores na forma de anotações. Jean Pablo [propôs][news419 rawtr]
  `rawtr()` para expressar uma saída P2TR diretamente pela sua chave de saída,
  o que foi especificado na [BIP394][]. NTL [propôs][news423 unspend] uma
  especificação para tornar impossível de gastar o keypath do
  [taproot][topic taproot], enquanto João Dias [propôs][news428 hash preim]
  acrescentar ao [miniscript][topic miniscript] uma forma privada para
  fragmentos de hash. Por fim, Raw [propôs][news435 canon] outra BIP que define
  uma forma canônica de escrever um descritor de modo determinístico.

<div markdown="1" class="callout" id="vulns">

## Resumo 2026: Divulgação de vulnerabilidades

Em 2026, a Optech resumiu mais de duas dezenas de divulgações de
vulnerabilidades, e vários projetos mudaram a forma como distribuem e divulgam
correções. Grandes modelos de linguagem (LLMs) também ajudaram a encontrar
alguns dos bugs.

_Nota: a Optech só publica o nome de quem descobriu uma vulnerabilidade se
achar que a pessoa fez um esforço razoável para minimizar o risco de dano aos
usuários. Agradecemos a todas as pessoas citadas nesta seção pela percepção e
pela clara preocupação com a segurança dos usuários._

Em outubro, o Bitcoin Core [alterou][news429 policy] sua política de segurança
para bugs que classifica como fáceis de descobrir, como os encontrados com um
simples prompt a um LLM. Agora ele aplica as correções em todas as versões
mantidas (backport) e publica um alerta junto com os lançamentos de
manutenção, em vez de esperar o fim de um embargo. O Core Lightning seguiu
outro caminho em agosto: [lançou][news420 cln embargo] a versão 26.06.7 em
binários e reteve o código-fonte por 14 dias, contando com as
[compilações reproduzíveis][topic reproducible builds] (reproducible builds)
para a verificação posterior. Seus lançamentos de segurança
[seguintes][news424 cln] publicaram o código-fonte imediatamente, mas retiveram
alguns testes temporariamente.

A revisão com ajuda de IA também gerou muitos relatos. O BTCPay Server 2.4.7
[corrigiu][news430 btcpay] 85 achados do programa OSS Scanner da Anthropic. O
Project Loupe, da Spiral, encontrou bugs no [LDK][news430 loupe] e no
[Bitcoin Core][news433 orphan], e seu scanner foi usado para
[auditar][news415 coinswap] o Coinswap. Os lançamentos de segurança também
ficaram frequentes. De agosto a dezembro, o Eclair lançou oito versões de
manutenção com correções de segurança ([0.14.2][yir eclair 0.14.2],
[0.14.3][yir eclair 0.14.3], [0.14.4 e 0.14.5][yir eclair 0.14.4],
[0.14.6][yir eclair 0.14.6], [0.14.7 e 0.14.8][yir eclair 0.14.7] e
[0.14.9][news435 eclair]), o BTCPay Server seis ([2.4.2][news418 btcpay],
[2.4.3][yir btcpay 2.4.3], [2.4.4][yir btcpay 2.4.4], [2.4.5][yir btcpay 2.4.5],
[2.4.6][yir btcpay 2.4.6] e [2.4.7][news430 btcpay]), o Core Lightning cinco
([26.06.7][yir cln 26.06.7], [26.06.8][news424 cln], [26.06.9][yir cln 26.06.9],
[26.06.10][yir cln 26.06.10] e [26.06.11][yir cln 26.06.11]) e o LDK cinco
([0.2.5][yir ldk 0.2.5], [0.2.6][yir ldk 0.2.6], [0.2.7][yir ldk 0.2.7],
[0.2.8][yir ldk 0.2.8] e [0.2.9][news435 ldk release]). O BTCPay Server 2.5.0
[informou][news435 btcpay release] que 181 relatórios de alertas de segurança
foram fechados desde o lançamento anterior.

Em janeiro, o Bitcoin Core [alertou][news387 migration] que uma migração
malsucedida de uma carteira legada sem nome nas versões 30.0 e 30.1 podia
apagar o diretório de carteiras, com possível perda de fundos. A versão 30.2
[corrigiu][news388 core] o bug.

Em maio, Niklas Gögge [divulgou][news405 uaf] a CVE-2024-52911, um bug de uso
após liberação (use-after-free) na validação paralela de scripts do Bitcoin
Core, descoberto por Cory Fields e corrigido na 29.0. Um minerador podia
derrubar nós com um bloco inválido especialmente construído, embora ao custo
da prova de trabalho. Também em maio, Chandra Pratap [divulgou][news407 cln]
que uma mensagem de abertura de canal com um txid de financiamento todo em
zeros derrubava o Core Lightning. Em junho, Nishant Bansal
[divulgou][news411 lnd] que mensagens de [gossip][topic channel announcements]
com timestamp zero derrubavam o LND. Os dois bugs da LN foram encontrados por
fuzzing.

No fim de julho, atacantes roubaram fundos de carteiras cujas seeds tinham
sido [geradas por dispositivos COLDCARD][news416 coldcard] de assinatura de
hardware. A Galaxy Research depois [atribuiu][galaxy coldcard] ao bug o roubo
de pelo menos 1.778 BTC. Uma mudança de firmware de 2021 tinha trocado, sem
querer, a geração de seeds do gerador de números aleatórios de hardware para
um gerador de software previsível. Com isso, as seeds geradas sem rolagens de
dados adicionais em dispositivos Mk2 e Mk3 com firmware de 4.0.1 a 4.1.9
ficaram com cerca de 40 bits de entropia em vez de 128. As seeds geradas em
dispositivos Mk4, Mk5 e Q antes do firmware corrigido, lançado em 31 de julho,
eram mais difíceis de atacar, mas ainda ficavam bem abaixo do nível de
segurança pretendido. Vários desenvolvedores reproduziram rapidamente o ataque
com a ajuda de modelos de IA. Atualizar o firmware não conserta uma seed já
existente, então os usuários afetados precisam mover seus fundos para uma
carteira nova.

Também em julho, Pratap [divulgou][news416 cln] dois bugs de esgotamento de
memória na forma como o Core Lightning trata o gossip. Em agosto, o BTCPay
Server 2.4.2 [corrigiu][news418 btcpay] uma vulnerabilidade crítica que expunha
arquivos de credenciais do LND a atacantes remotos não autenticados, que a
usaram para roubar fundos. Mais tarde no mesmo mês, Bastien Teinturier
[divulgou][news419 lnd] que as versões do LND anteriores à 0.21.0 esqueciam um
canal fechado de forma cooperativa depois de uma confirmação. Se uma
reorganização de blocos (reorg) removesse depois a transação de fechamento, um
peer podia confirmar uma transação de compromisso revogada e esvaziar o canal
sem ser punido. A divulgação e a nossa cobertura original diziam que a 0.20.0
incluía a correção, mas um backport foi [revertido][lnd 10523] antes da
0.20.1, e a correção só saiu na 0.21.0. Os usuários das versões 0.20 devem
atualizar.

Do fim de agosto a novembro, várias divulgações descreveram formas de um peer
derrubar um nó LN, muitas delas sem precisar de um canal:

- *Core Lightning:* Erick Cestari [descreveu][news421 cln] uma enxurrada de
  mensagens `ping` cujas respostas nunca eram lidas. Bansal
  [relatou][news429 cln] uma queda causada por um anúncio de canal que
  apontava o mesmo nó nas duas pontas e, depois, [outra][news433 cln] causada
  por dois canais com o mesmo `channel_id`, uma de cujas variantes foi
  encontrada por Eugene Siegel.

- *Eclair:* Matt Morehouse [divulgou][news425 eclair] dois bugs: o primeiro
  ele encontrou com seu fuzzer smite, e o segundo pedindo a um LLM que
  procurasse problemas parecidos no código. Cestari [divulgou][news427 eclair]
  mais dois na abertura de canais, o primeiro encontrado por Morehouse com o
  smite, e rorp [divulgou][news432 eclair] um esgotamento de memória por meio
  da mensagem `start_batch`.

Outras correções na LN trataram de roubo por um peer ou pagador malicioso. Em
outubro, o LDK [corrigiu][news426 ldk] um bug em que um peer que se
reconectava podia alegar falsamente ter perdido um compromisso e, em seguida,
roubar um [HTLC][topic htlc] encaminhado. O Eclair corrigiu um bug de
[pagamentos trampoline][topic trampoline payments] que
[permitia][news428 trampoline] que um HTLC de saída expirasse depois do de
entrada, e um bug de [splicing][topic splicing] em que ele
[assinava][news428 splice] uma transação inválida com base em dados não
verificados do peer. Também em outubro, a [BOLT11][] foi
[atualizada][news428 bolt11] para exigir exatamente um hash de pagamento por
fatura, depois que atacantes exploraram o LNP2PBot, cujo leitor de faturas e o
nó LN escolhiam hashes diferentes da mesma fatura. O bot tratava pagamentos
concluídos como não pagos, e os atacantes recebiam duas vezes.

Em dezembro, primeiro o [Eclair][news434 eclair] e depois o [LDK][news435 ldk]
corrigiram o mesmo ataque de splicing: um peer podia abortar um splice,
negociar de novo a mesma transação e depois transmitir um compromisso revogado
da primeira tentativa, cujos HTLCs o nó já não conseguia reivindicar. O
[Eclair 0.14.9][news435 eclair] e o [LDK 0.2.9][news435 ldk release]
corrigiram, cada um, outro bug que podia permitir a um peer de canal usar um
compromisso revogado para roubar o valor de HTLCs.

O Bitcoin Core publicou sete alertas em outubro e novembro. Os
[três primeiros][news429 core] seguiram a nova política, foram todos
encontrados pelo Project Loupe e trataram de dois bugs de esgotamento de
memória e de um estouro em arquivo de desfazer (undo file), considerado
impraticável de explorar. Antoine Poinsot depois [anunciou][news431 core] mais
três, para bugs corrigidos na 29.2 e na 30.0: um bug de alta gravidade que
podia impedir mineradores de criar modelos de bloco depois de uma reorg, um
que, em alguns nós, dava permissões de whitelist a todo peer de entrada via
[Tor][topic anonymity networks], e um que permitia a um peer travar o
processamento de um [bloco compacto][topic compact block relay]. Por fim, Greg
Sanders [divulgou][news433 orphan] um bug, relatado pelo Project Loupe e, de
forma independente, por stutxo, que permitia a um peer impedir
temporariamente um nó de processar blocos e transações.

No fim de outubro, o LND [mitigou][news430 lnd] uma vulnerabilidade do kernel
do Linux desativando por padrão os listeners de Multipath TCP, dos quais o
exploit remoto demonstrado depende. Os operadores ainda precisam de um kernel
corrigido.

</div>

## Março

{:#nversion}

- **Espaço de nonce no nVersion:** Matt Corallo [propôs][news395 nversion]
  reservar 24 bits do campo `nVersion` do cabeçalho do bloco como espaço extra
  de nonce para os mineradores, em vez de 16. Isso permite que o hardware de
  mineração teste 256 vezes mais cabeçalhos antes de precisar de trabalho novo
  do seu controlador. Alguns dispositivos já tinham começado a usar bits do
  `nTime` com o mesmo objetivo, o que pode distorcer os timestamps dos blocos.
  A proposta foi publicada como [BIP323][], que substituiria a [BIP320][] e
  deixa 5 bits para a [sinalização de soft forks][topic soft fork activation].
  O Bitcoin Core agora [exclui][news409 bip323] os bits reservados do seu
  alerta sobre soft forks desconhecidos.

{:#lnspecs}

- **Splicing, canais taproot e compromissos com taxa zero:** O
  [splicing][topic splicing], que permite aos peers acrescentar ou retirar
  fundos de um canal sem fechá-lo, foi [incorporado][news398 splicing] à
  especificação da LN em março, depois do
  [avanço das implementações][yir25 lnsplicing] no ano passado. Em maio, a
  especificação acrescentou os [canais taproot simples][news404 taproot], que
  usam MuSig2 para tornar os fechamentos cooperativos menores e mais privados,
  mas precisam continuar [não anunciados][topic unannounced channels] até uma
  [atualização do gossip][news429 gossip], e os
  [compromissos com taxa zero][news404 0fc], que deixam o pagamento da taxa
  para uma transação filha, de modo que os peers não precisam mais concordar
  sobre um feerate. O Core Lightning 26.04 [ativou][news402 cln] o splicing por
  padrão, o LND 0.21.0-beta [adicionou][news409 lnd] canais taproot simples
  prontos para produção, e o Eclair 0.14.0 [passou a suportar][news407 eclair]
  os três, com os compromissos com taxa zero em caráter experimental.

{:#nosoftfork}

- **Argo, BLISK, PIPEs v2 e Binohash:** Quatro propostas no começo do ano
  descreveram formas de impor condições de gasto mais ricas com as regras de
  consenso atuais. Depois das [garbled locks][yir25 garbled] do ano passado,
  Liam Eagen e Ying Tong Lai [publicaram][news390 argo] o Argo, uma técnica de
  garbling sobre circuitos aritméticos que, segundo eles, permite
  verificadores de SNARK garbled mais de mil vezes mais eficientes para
  contratos no estilo [BitVM][topic acc], embora a construção desses
  verificadores fique para trabalhos futuros. Oleksandr Kurbatov
  [apresentou][news392 blisk] o BLISK, que compila uma política de autorização
  E/OU numa única chave pública, usando [MuSig2][topic musig] para as portas E
  e troca de chaves Diffie-Hellman para as portas OU. Um gasto precisa de uma
  única [assinatura schnorr][topic schnorr signatures], e só os signatários
  veem a política. Misha Komarov [descreveu][news393 pipes] o PIPEs v2, que usa
  criptografia de testemunha (witness encryption) para liberar uma chave
  privada só quando uma condição é cumprida, como a existência de uma prova de
  conhecimento zero válida. A chave vem de uma configuração distribuída
  desenhada para mantê-la secreta se qualquer participante for honesto.
  Komarov chamou o resultado de [covenant][topic covenants] binário, porque ele
  controla se uma saída pode ser gasta, mas não como, e
  [estimou][pipes cost] um custo de cerca de US$ 100 a US$ 200 em computação
  alugada por uso. Robin Linus [apresentou][news396 binohash] o Binohash, uma
  função de hash para o Bitcoin Script com cerca de 84 bits de resistência a
  colisões. Ele combina a moagem (grinding) de assinaturas por prova de
  trabalho com o comportamento `FindAndDelete` do `OP_CHECKMULTISIG` legado e,
  segundo o artigo, permite uma introspecção limitada de transações.

<div markdown="1" class="callout" id="silentpayments">

## Resumo 2026: Pagamentos silenciosos

Os [pagamentos silenciosos][topic silent payments] (silent payments),
especificados na [BIP352][], permitem que um recebedor publique um único
endereço reutilizável sem que os pagamentos feitos a ele fiquem ligados
onchain. Várias carteiras já conseguiam enviar para esses endereços. Em 2026,
novas especificações, um módulo da libsecp256k1 e servidores de varredura mais
rápidos atacaram a parte mais difícil: receber, o que exige verificar toda
transação elegível em busca de um pagamento.

A própria BIP352 recebeu uma mudança de protocolo. Em fevereiro, Sebastian
Falbesoner [descreveu][news392 kmax] como um bloco cheio de saídas para um
único recebedor poderia levar vários minutos para ser varrido por esse
recebedor. A BIP agora [limita][news395 kmax] uma transação a 2.323 saídas por
grupo de recebedores, o máximo de saídas taproot que cabem numa transação
padrão, o que reduz o pior caso a dezenas de segundos. O limite é, em teoria,
incompatível com versões anteriores, mas não se esperava que afetasse
nenhuma carteira existente. A BIP agora também [alerta][news400 filter] as
carteiras para continuarem a varredura depois de encontrar uma saída que
decidam ignorar, como uma de poeira, porque, do contrário, poderiam perder
saídas seguintes na mesma transação.

Três novas BIPs tratam de backups de carteiras e de gastos. A
[BIP392][news396 descriptor], de Craig Raw, define os
[descritores][topic descriptors] `sp()`, e a sua [BIP393][news400 annotations]
permite que qualquer descritor carregue dicas de recuperação, como a altura de
bloco em que a varredura deve começar. A [BIP376][news401 psbt], de nymius,
acrescenta os campos [PSBT][topic psbt] necessários para gastar saídas de
pagamentos silenciosos, complementando os campos da [BIP375][] para criá-las.

Em julho, a biblioteca `libbitcoinkernel` do Bitcoin Core
[passou a expor][news414 kernel] os dados de entrada de que programas externos
precisam para varrer pagamentos silenciosos, poupando-os de ler as transações
brutas por conta própria. Mais tarde no mesmo mês, a libsecp256k1
[incorporou][news415 libsecp] um módulo de pagamentos silenciosos para envio e
para varredura por nós completos, que foi [lançado][news417 libsecp] na versão
0.8.0. O Bitcoin Core então o [usou][news425 core] para começar sua própria
implementação da BIP352 e logo [corrigiu][news426 core] um bug que poderia
fazê-lo perder pagamentos. Os usuários ainda não conseguem enviar nem receber
pagamentos silenciosos com o Bitcoin Core: os PRs para
[enviar][core sp send] e [receber][core sp receive] continuavam abertos em
meados de dezembro.

O suporte nas carteiras cresceu ao longo do ano:

- *Envio:* o [Nunchuk][news393 nunchuk], um
  [plugin do Electrum][news419 electrum] e o [Breez SDK][news432 breez]
  passaram a suportar pagamentos para endereços de pagamentos silenciosos.

- *Recebimento:* o Sparrow [adicionou][news410 sparrow] carteiras de
  recebimento, inclusive para dispositivos de assinatura de hardware isolados
  (airgapped), depois de [adicionar][news397 sparrow] o suporte à BIP375 no
  começo do ano. A [Ibis Wallet][news428 ibis sp] também passou a receber, e a
  Bull Bitcoin Mobile [adicionou][news432 bull sp] envio e recebimento
  experimentais.

- *Varredura:* o servidor Frigate, [apresentado][news389 frigate] em janeiro,
  faz a varredura em nome das carteiras e [ganhou][news401 frigate] suporte a
  mais tipos de GPU. As carteiras de recebimento do Sparrow dependem dele. O
  servidor precisa receber a chave de varredura da carteira, então seu
  operador consegue ver os pagamentos que chegam, mas não consegue gastá-los.
  Um varredor separado, o [spscand][news432 spscand], permite que o plugin do
  Electrum também receba pagamentos e pode varrer usando o nó do próprio
  usuário.

A pesquisa continuou nos casos mais difíceis. Rob Segers [mediu][news422 light]
quantos dados os clientes leves precisam baixar para fazer a varredura por
conta própria. Com o desenho atual do servidor BlindBit, eles baixam mais que o
dobro do que baixariam usando [filtros de blocos compactos][topic compact block
filters] que cobrissem só saídas taproot. Em troca, não têm falsos positivos e
não precisam baixar um bloco inteiro a cada correspondência encontrada.
average_gary [propôs][news421 coinbase] pagar os mineradores em endereços de
pagamentos silenciosos diretamente da transação coinbase. Oleksandr Kurbatov
[descreveu][news429 multiparty] como signatários usando [MuSig2][topic musig]
ou [FROST][topic threshold signature] poderiam enviar juntos um pagamento
silencioso, o que a BIP352 não recomenda por falta de uma prova de segurança.
Um artigo com provas está em revisão interna.

</div>

## Abril

{:#payjoinadoption}

- **Payjoin:** Armin Sabouri [analisou][news399 payjoin] como diferenças entre
  as carteiras de quem paga e de quem recebe podem permitir a um observador
  separar por dono as entradas e saídas de uma transação
  [payjoin][topic payjoin] e, possivelmente, descobrir o valor do pagamento. A
  [BIP77][], a versão assíncrona do protocolo, foi
  [atualizada][news409 bip77] para especificar como um recebedor responde a
  quem paga com suporte apenas à [BIP78][] original. O Payjoin Dev Kit
  [lançou][news419 pdk] sua primeira versão estável com os dois protocolos, e
  a Bull Bitcoin [tornou][news432 bull] o payjoin o padrão para as ordens de
  câmbio feitas pela sua carteira móvel. O BTCPay Server
  [removeu][news435 btcpay] o suporte à BIP78, citando o risco de pagamentos
  duplicados e a migração das carteiras para a BIP77.

{:#lnjamming}

- **Mensagens onion e congestionamento de canais:** Em abril, Erick Cestari
  [descreveu][news402 jamming] como atacantes poderiam congestionar
  (jam) as [mensagens onion][topic onion messages], que os nós retransmitem de
  graça, inundando a rede até que os peers atinjam seus limites de taxa e
  descartem mensagens legítimas. Cestari levantou quatro mitigações, de taxas
  antecipadas (upfront fees) a limites de taxa que rastreiam o spam até a
  origem. A especificação da LN depois [acrescentou][news416 bit] um bit de
  recurso para nós que só aceitam mensagens onion de peers de canal. Quanto ao
  [congestionamento de canais][topic channel jamming attacks] (channel
  jamming), o LND [implementou][news428 lnd] uma versão experimental, apenas
  de registro em log, do esquema de reputação [simulado][yir25 channeljamming]
  no ano passado, e Antoine Riard [propôs][news418 cmtc] um contrato que
  cobraria taxas conforme o tempo em que um pagamento fica retido.

{:#clustermempool}

- **Cluster mempool:** Abril também viu o [lançamento][news402 core31] do
  Bitcoin Core 31.0 com o desenho de [cluster mempool][topic cluster mempool],
  cuja implementação foi concluída [no ano passado][yir25 clustermempool]. A
  versão troca os limites de ancestrais e descendentes por limites padrão de
  64 transações e 101 mil vbytes por cluster de transações ligadas, remove o
  [CPFP carve out][topic cpfp carve out], aceita substituições só se elas
  melhorarem o diagrama de feerate da mempool e [estende][news386 1p1c] a
  retransmissão de pacotes de um pai e um filho, para pais que pagam abaixo do
  feerate mínimo de retransmissão, a transações que não são
  [TRUC][topic v3 transaction relay]. Cada cluster é ordenado pelo algoritmo
  de [linearização por floresta geradora][news386 sfl] (spanning-forest
  linearization) de Pieter Wuille, com um [modelo de custo][news395 cost] que
  limita o tempo de CPU gasto. No Bitcoin Core 32.1, Anthony Towns
  [trocou][news418 ratelimit] os limites de taxa por peer para anúncios de
  transações por um limite global cuja fila é ordenada pelas regras do cluster
  mempool, e Abubakar Sadiq Ismail [adicionou][news420 estimator] um estimador
  de taxas baseado na mempool que usa os feerates dos chunks e, por padrão, só
  pode reduzir as estimativas existentes.

{:#kofnln}

- **MuSig2 aninhado para nós LN:** ZmnSCPxj [propôs][news401 musigln] usar o
  [MuSig2][topic musig] aninhado para criar nós Lightning multiassinatura k de
  n. A proposta modificaria as especificações BOLT para permitir que os nós
  criem chaves de revogação sem usar uma shachain, que não serve para esquemas
  multiassinatura k de n. ZmnSCPxj observou a contrapartida: os peers de canal
  do nó precisariam guardar chaves de revogação individuais em vez da
  representação compacta da shachain, triplicando o espaço em disco
  necessário para o histórico do canal. Como o MuSig2 aninhado é um protocolo
  n de n, ZmnSCPxj acrescentou que o limiar k de n poderia vir do FROST,
  especificado na [BIP445][news435 FROST] em dezembro, cujo protocolo de
  assinatura é parecido com o do MuSig2.

{:#kernelapi}

- **API em C do Bitcoin Kernel:** Depois da introdução das APIs do
  `bitcoinkernel` [em 2025][yir2025 c api], várias adições foram feitas à
  biblioteca. Um PR [adicionou][news390 header api] métodos para manipular e
  validar cabeçalhos de blocos, e um PR seguinte [estendeu][news401 header ser]
  a API para a serialização de cabeçalhos. Os desenvolvedores
  [adicionaram][news398 timelock api] interfaces para acessar os campos de
  [timelock][topic timelocks] e para verificações sem contexto de
  [blocos][news400 cont free blocks] e de
  [transações][news404 cont free trans]. As APIs foram estendidas para
  suportar a [busca de ancestrais pela altura do bloco][news403 ancestor] e
  para expor a [pilha de witness e o `scriptSig`][news414 witness] de cada
  entrada de transação. Vale destacar que o
  [Floresta 0.9.0][news401 floresta] trocou a libbitcoinconsensus pelo Bitcoin
  Kernel e ganhou uma validação de scripts cerca de 15 vezes mais rápida.

## Maio

{:#filters}

- **Filtros de blocos compactos:** Csaba Purszki [propôs][news403 fuse] os
  filtros binary fuse, que respondem a cada consulta em tempo constante, como
  alternativa aos conjuntos codificados em Golomb-Rice que a [BIP158][]
  especifica para os
  [filtros de blocos compactos][topic compact block filters]. Testes
  preliminares com blocos da rede principal mostraram consultas de 6 a 80
  vezes mais rápidas, ao custo de um pouco mais de banda. Optout depois
  [pediu opiniões][news420 range] sobre filtros por faixa de blocos, cada um
  construído a partir dos scripts de uma faixa de blocos, para que o cliente
  só busque os filtros de blocos individuais das faixas que corresponderem. Em
  simulações preliminares, faixas de 256 blocos reduziram o download total em
  cerca de 70% a 80% para scripts com poucas transações.

{:#fingerprinting}

- **Identificação de nós (fingerprinting):** Naiyoma
  [postou][news404 fingerprinting] correções candidatas para o
  [ataque][yir25 fingerprinting] que identifica o mesmo nó em várias redes,
  como IPv4 e [Tor][topic anonymity networks], comparando os timestamps das
  suas mensagens `addr`. O Bitcoin Core deixa de compartilhar endereços com
  timestamps de mais de 30 dias, então tornar os timestamps mais novos poderia
  manter em circulação endereços de nós que já saíram, e torná-los mais
  antigos poderia descartar endereços cedo demais. Daniela Brozzoni
  [sugeriu][fingerprinting reply] manter os timestamps reais para endereços da
  rede de quem pede e envelhecer os demais de forma aleatória, o que Naiyoma
  apoiou. O Bitcoin Core depois [corrigiu][news432 port] um vazamento separado
  que podia revelar a porta de escuta de um nó na internet aberta (clearnet) a
  um peer malicioso via Tor ou I2P.

{:#utxosetsharing}

- **Compartilhamento do conjunto UTXO pelo P2P:** Em maio, Fabian Jahr
  [propôs][news405 utxoshare] um rascunho de BIP que permite a um nó novo
  usando [assumeUTXO][topic assumeutxo] baixar o snapshot do conjunto UTXO dos
  peers, em vez de uma fonte externa. O snapshot é dividido em pedaços cujos
  hashes o nó confere com uma raiz merkle que ele conhece, então os pedaços
  podem ser buscados de vários peers e verificados à medida que chegam. O
  rascunho agora negocia suas mensagens usando a
  [BIP434](#featurenegotiation). Separadamente, l-henri [postou][news434
  stark] uma prova STARK sucinta que pretende mostrar que um snapshot mais
  novo resulta de reprocessar blocos sobre um snapshot cujo hash o Bitcoin
  Core traz fixo no código, sem verificar scripts nem assinaturas.

{:#bip322}

- **Mensagens assinadas genéricas da BIP322:** Oliver Gugger
  [propôs][news406 bip322] mudanças na
  [BIP322][topic generic signmessage], o rascunho de 2018 que permite a uma
  carteira assinar uma mensagem para qualquer script que ela possa gastar. A
  atualização [incorporada][news405 bip322] traz mudanças incompatíveis:
  prefixa cada assinatura com sua variante e inclui informações de UTXO nas
  [provas de fundos][topic proof of reserves], para que suas witnesses possam
  ser validadas offline. Ela também especifica a assinatura baseada em PSBT,
  com um campo que permite aos dispositivos de assinatura exibir a mensagem. A
  BIP passou para Complete, e o [app Bitcoin da Ledger][news435 ledger] e o
  [Passport Core][news435 passport] depois adicionaram suporte.

{:#holepunching}

- **TCP hole punching:** 0xB10C [sugeriu][news406 holepunch] o TCP hole
  punching, em que dois nós atrás de roteadores domésticos abrem conexões um
  com o outro no mesmo instante, para que cada roteador deixe passar o tráfego
  do outro. A sugestão veio depois de dados indicando que
  [ativar][news365 natpmp] por padrão o redirecionamento automático de portas
  no Bitcoin Core 30.0 não tinha tornado muito mais nós domésticos
  alcançáveis. Mais nós honestos alcançáveis poderiam dificultar que
  atacantes [isolem][topic eclipse attacks] um nó (ataque eclipse). 0xB10C
  depois [explorou][news430 holepunch] um desenho que dispensa um coordenador
  externo.

<div markdown="1" class="callout" id="quantum">

## Resumo 2026: Quantum

As assinaturas do Bitcoin só são seguras enquanto ninguém consegue calcular
uma chave privada a partir da sua chave pública. Um computador quântico
suficientemente poderoso conseguiria fazer isso, permitindo o roubo de
quaisquer moedas cuja chave pública seja conhecida. O trabalho de
[resistência quântica][topic quantum resistance] neste ano
[continuou][yir25 quantum] a tratar de quais esquemas de assinatura
pós-quânticos o Bitcoin poderia usar, quais tipos de saída os carregariam e o
que deveria acontecer com as moedas que não forem migradas. Em dezembro, a
preocupação de que avanços na criptoanálise pudessem enfraquecer as
assinaturas atuais do Bitcoin sem um computador quântico levou nove
desenvolvedores, que disseram não conhecer nenhum ataque concreto, a tornar as
assinaturas pós-quânticas sua prioridade máxima.

- *Esquemas de assinatura:* Boa parte do trabalho se concentrou em assinaturas
  baseadas em hash, cuja segurança depende apenas de uma função de hash como o
  SHA256. A [avaliação][news386 hash] de Mikhail Kudinov e Jonas Nick,
  publicada no fim do ano passado, encontrou formas de reduzi-las, mas nenhuma
  forma eficiente de derivar chaves públicas filhas a partir de chaves
  públicas mães e nenhum esquema prático de multiassinatura ou de limiar
  (threshold). As menores assinaturas baseadas em hash são com estado
  (stateful), e um signatário que perde o estado, por exemplo ao restaurar um
  backup, pode reutilizar uma chave de uso único e permitir que um observador
  forje assinaturas. O [SHRINCS][news391 shrincs], de Nick, assina com estado
  na operação normal e recorre a assinaturas sem estado (stateless) maiores
  quando o estado pode ter sido perdido. Seu [rascunho de BIP][news421 shrincs]
  (que depois recebeu o número BIP363) especifica assinaturas com estado a
  partir de 548 bytes e uma alternativa sem estado de 5.777 bytes, contra 64
  bytes de uma assinatura schnorr. O SHRINCS também ganhou uma
  [biblioteca][news419 libshrincs] com provas verificadas por máquina do seu
  componente de assinatura de uso único e uma primeira
  [análise de segurança][news434 shrincs]. O [SHRIMPS][news399 shrimps] é um
  desenho relacionado para chaves usadas em vários dispositivos.

  Conduition [relatou][news391 slhdsa] que a verificação otimizada de
  assinaturas baseadas em hash SLH-DSA teve, sob carga, desempenho parecido
  com o da verificação schnorr em uma única thread. Os desenvolvedores
  [compararam][news412 lattice] os esquemas baseados em hash com os esquemas
  baseados em reticulados (lattices), menores, como o
  [Falcon][news391 falcon], e Conduition [escreveu][news399 isogeny] que os
  esquemas baseados em isogenias são menores ainda e poderiam preservar a
  derivação no estilo da BIP32. Pieter Wuille [descreveu][news412 bop2] o
  BoP-2, que combina a schnorr com um esquema pós-quântico de modo que quem
  quebrar qualquer um dos dois não consiga alterar a assinatura combinada.
  Conduition [listou][news434 stack] opções para assinaturas acima do limite
  de 520 bytes por elemento da pilha do Script, que até a menor assinatura
  SHRINCS ultrapassa. Para compensar o tamanho das assinaturas, remix7531
  [testou][news412 stark] a agregação de muitas verificações de assinatura
  numa única prova STARK, e Conduition [esboçou][news425 snark] a compressão
  das assinaturas pós-quânticas de um bloco numa única SNARK. Conduition
  também [desenhou][news403 hd] carteiras no estilo da BIP32 que derivam
  chaves SPHINCS de reserva junto com as chaves secp256k1.

- *Tipos de saída:* A [BIP360][] foi [publicada][news393 p2mr], especificando
  o pay-to-merkle-root (P2MR), um tipo de saída como o taproot, mas sem o
  gasto pelo keypath. Suas saídas se comprometem com a raiz merkle de uma
  árvore de scripts, e não com uma chave pública, então a saída em si não
  revela nenhuma chave pública. Proteger as chaves reveladas no momento do
  gasto ainda exige um esquema de assinatura pós-quântico. Ethan Heilman
  [propôs][news395 agility] que os scripts P2MR incluam um algoritmo de
  assinatura de reserva, mais caro, para o caso de o principal ser quebrado.
  Wuille [respondeu][news395 limits] que o Bitcoin como um todo depende de
  todo esquema de assinatura adotado em escala, então migrar para um novo
  acaba exigindo desativar o antigo. Antoine Poinsot
  [defendeu][news403 pqout] um tipo de saída simplesmente pós-quântico, para
  que permitir a migração dos usuários não dependesse de decidir se os gastos
  vulneráveis à computação quântica serão desativados.

  Wuille [argumentou][news412 trigger] que um tipo de saída que mantém gastos
  baratos por curva elíptica oferece uma resistência quântica pouco clara, a
  menos que os usuários confiem que esses gastos serão desativados, e propôs
  escrever essa expectativa no consenso com um gatilho (tripwire). O gatilho
  desativa os gastos por curva elíptica do tipo assim que alguém gastar a
  partir de uma chave pública gerada de modo que ninguém conheça a chave
  privada. Wuille escreveu que não se espera que o gatilho dispare e que,
  como os usuários sempre precisam estar preparados para a desativação, um
  soft fork posterior que desative esses gastos não poderia ser considerado
  confiscatório. Um segundo mecanismo permitiria que a maioria do hashrate
  disparasse a desativação.

  A [comparação][news417 pqout] de Wuille entre os tipos de saída candidatos
  favoreceu implantar dois. O P2TRv2, um tipo semelhante ao taproot com esses
  gatilhos, manteria os custos de transação atuais para facilitar a migração
  antes que exista um computador quântico suficientemente poderoso. Um tipo
  de longo prazo baseado em P2MR, com um [novo estilo de witness][news417
  pqwit], permitiria precificar de forma independente os gastos por curva
  elíptica e os pós-quânticos. Conduition [argumentou][news421 pqout] que
  combinar o P2TRv2 com a
  [agregação de assinaturas entre entradas](#cisa) daria aos usuários um
  incentivo de taxa para migrar, mas vários desenvolvedores
  [preferiram][news425 pqout] não juntar as duas coisas.

- *Moedas não migradas:* Um levantamento de duncan0k [encontrou][news434
  census] 35,6% do valor do conjunto UTXO em saídas cuja chave pública ou
  script já está onchain. Tadge Dryja [descreveu][news434 framework] um
  dilema na recuperação de moedas cujos donos não se prepararam. Exigir a
  prova de um segredo que, sozinho, controla as moedas, como uma seed BIP32,
  destrói as moedas que não foram derivadas de uma seed, incluindo todas as
  saídas anteriores à existência da BIP32. Aceitar uma informação que apenas
  não foi publicada, como a chave pública por trás de um endereço em hash,
  permite o roubo por qualquer pessoa com quem o dono a tenha compartilhado.

  Jameson Lopp [examinou][news408 game] os incentivos dos participantes do
  mercado se um atacante passasse a ter, de repente, grandes quantidades de
  bitcoin, e a proposta [Hourglass][news395 hourglass] atualizada busca
  limitar esse impacto permitindo um gasto P2PK por bloco que retire no
  máximo um bitcoin da sua saída. A [BIP361][] foi
  [publicada][news402 bip361], descrevendo uma primeira fase que proíbe
  enviar para endereços vulneráveis à computação quântica e uma segunda em
  que os gastos ECDSA e schnorr também precisam cumprir um protocolo de
  resgate seguro contra a computação quântica. Olaoluwa Osuntokun
  [implementou][news403 recovery] um mecanismo discutido havia muito tempo
  para esse resgate: uma prova zk-STARK de que uma chave foi derivada de uma
  seed BIP32, que um atacante que tivesse calculado apenas a chave privada não
  conseguiria produzir.

  Shinobi [propôs][news417 layered] aceitar qualquer um de vários métodos de
  recuperação para endereços em hash, já que nenhum método sozinho cobre todas
  as formas pelas quais as chaves foram geradas. O
  [DropKick][news421 dropkick], de Conduition, faz os usuários se
  comprometerem com uma chave pós-quântica antes de revelar a prova de posse,
  e o [QSAVE][news430 qsave], de James Tagg, enviaria as moedas não migradas
  gastas sem um segundo fator para saídas de recuperação, em vez de
  destruí-las. Outras ideias incluíram a
  [proof-of-decay][news430 decay] de bitKingAE, que reduz aos poucos o valor
  das saídas expostas que não forem movidas, e o
  [experimento mental][news434 landmines] de Cory Fields, em que quem gastar
  uma saída legada precisa depositar uma garantia que um dono preparado
  poderia reivindicar.

- *Outros protocolos:* Osuntokun [esboçou][news408 bip324] opções para uma
  atualização pós-quântica do transporte criptografado da [BIP324][], que não
  precisaria de mudança de consenso, e [analisou][news408 ln] a LN camada por
  camada, concluindo que ela provavelmente teria de abrir mão da sua chave
  única de nó. Ahmet Kurt [propôs][news424 pqln] o PQLN, que atualiza as
  camadas offchain da LN e deixa as partes onchain para uma mudança de
  consenso.

Em dezembro, nove desenvolvedores [declararam][news434 statement] que tornar
as assinaturas pós-quânticas disponíveis no Bitcoin era sua prioridade máxima.
A declaração atribuiu o prazo mais curto a acontecimentos recentes, incluindo
descobertas que laboratórios de IA descreveram como fraquezas na matemática
por trás de parte da criptografia mais usada e que agências de governo
citaram ao pedir uma migração mais rápida para a criptografia pós-quântica. Os
signatários escreveram que não conheciam nenhum ataque concreto e não tinham
informação que não fosse pública. Eles pretendem redigir, até o fim de janeiro
de 2027, propostas para um esquema de assinatura, sua integração ao Script e
pelo menos um novo tipo de saída.

Quatro dias depois da declaração, seus signatários e mais um desenvolvedor
postaram um desenho de alto nível (veja
[Desenho de atualização criptográfica](#cryptoupgrade)) cuja preocupação
imediata não é um computador quântico, mas a confiança cada vez menor na
secp256k1 depois desses relatos. Na primeira versão, ele usava um tipo de
saída semelhante ao P2MR, o SHRINCS como esquema de assinatura de longo prazo
e um gatilho nos seus gastos por curva elíptica, que usam a curva maior P-521.
O gatilho valeria apenas para o novo tipo de saída, e os autores escreveram
que, como grupo, não tomam posição sobre congelar ou queimar moedas
vulneráveis. Depois de muitas objeções, o grupo abandonou o gatilho numa
[revisão][waystone] postada em 17 de dezembro. O desenho e muitas propostas
alternativas continuavam em discussão ativa no momento em que este texto foi
escrito.

</div>

## Junho

{:#bip95}

- **Testnet5:** Em junho, Pol Espinasa e Fabian Jahr [propuseram][news409
  testnet5] a testnet5 para substituir a [testnet4][topic testnet]. A
  exploração persistente da exceção da testnet4 que permite blocos de
  dificuldade mínima depois de longos intervalos causava pequenas reorgs
  frequentes. A [BIP95][] resultante remove a exceção, aumenta a dificuldade
  mínima cerca de um milhão de vezes e aplica, desde o bloco 1, as regras
  propostas de [limpeza do consenso][topic consensus cleanup] (consensus
  cleanup) da BIP54, para que os mineradores possam testar seus softwares com
  elas. Anthony Towns [montou][news431 testnet5] uma pool pública para minerar
  o bloco gênese, que se compromete com o hash de um bloco da rede principal
  para que ninguém pudesse minerar blocos com antecedência. O bloco foi
  [minerado][news432 testnet5] em novembro, e o
  [Rust Bitcoin][news433 rust] e o [Sparrow][news435 sparrow] depois
  adicionaram suporte.

<div markdown="1" class="callout" id="softforks">

## Resumo 2026: Propostas de soft fork

Este resumo cobre as propostas de mudança de consenso do ano, exceto as
propostas pós-quânticas, que estão no [resumo de quantum](#quantum), e a
agregação de assinaturas entre entradas, que tem [um item próprio](#cisa).

- *Limpeza do consenso:* A proposta de
  [limpeza do consenso][topic consensus cleanup] ([BIP54][]) foi
  [implementada][news392 inquisition] no Bitcoin Inquisition e é aplicada
  desde o bloco 1 na [testnet5](#bip95). Antoine Poinsot
  [demonstrou][news403 slow], na [signet][topic signet], o tipo de bloco lento
  de validar que ela impede. Os modelos de bloco do Bitcoin Core agora
  [seguem][news422 template] suas duas regras de timestamp, e a libbitcoin
  [implementou][news434 bip54] o conjunto completo de regras.

  A discussão [continuou][news391 bip54] sobre a regra que fixa o `nLockTime`
  da transação coinbase, que alguns temiam tirar espaço potencial de nonce dos
  mineradores, e sobre a regra que invalida transações cujo tamanho sem a
  witness é de 64 bytes. Jeremy Rubin [descreveu][news408 64byte] possíveis
  usos para essas transações e [propôs][news412 merkle], em vez disso,
  invalidar blocos cuja árvore merkle contenha um nó interno com uma
  pré-imagem que pudesse ser lida como uma delas. Várias respostas preferiram a
  regra mais simples da BIP54, e sua justificativa foi
  [atualizada][news414 rationale] para descrever a alternativa. Josh Doman
  [perguntou][news386 relax] se as regras de timestamp da BIP54 deveriam ser
  relaxadas para que o estouro dos timestamps de blocos em 2106 pudesse ser
  corrigido com um soft fork.

- *Modelos de transação:* O `OP_TEMPLATEHASH` foi [publicado][news397 bip448]
  como rascunho de [BIP446][], junto com a [BIP448][], que o agrupa com o
  `OP_CHECKSIGFROMSTACK` ([CSFS][topic op_checksigfromstack]) e o
  `OP_INTERNALKEY`. Antoine Poinsot [descreveu][news395 tooling] um trabalho
  preliminar para acrescentar o pacote ao [miniscript][topic miniscript] e
  aos [PSBTs][topic psbt], e o Bitcoin Inquisition [ativou][news415
  inquisition] o `OP_TEMPLATEHASH` na signet. Greg Sanders
  [migrou][news390 symmetry] uma prova de conceito de
  [LN-Symmetry][topic eltoo] para o pacote. AaronZhang [rodou][news434
  symmetry] na signet um canal LN-Symmetry de brinquedo em que um estado mais
  novo substituiu um estado antigo publicado de propósito. Steven Roose
  [demonstrou][news419 ark] uma implementação de [Ark](#ark) usando o opcode.

  Ademan [lançou][news408 vault] um [cofre][topic vaults] construído apenas
  com o `OP_CHECKTEMPLATEVERIFY` ([CTV][topic op_checktemplateverify]), e
  Lillian Wang [comparou][news425 vaults] construções de cofres sob várias
  propostas de covenant. John Law [descreveu][news425 depots] os depots, em
  que os canais LN de muitos usuários compartilham uma saída e cada pequena
  reivindicação é trocada por uma chance de uma grande. Os depots precisam do
  CTV e do CSFS.

- *Outras propostas de opcode:* Foram publicados rascunhos de BIP para o
  [`OP_TXHASH`][news390 txhash] (BIP346), o
  [`OP_PAIRCOMMIT`][news395 paircommit] (BIP442) e o
  [`OP_TWEAKADD`][news407 tweakadd] (BIP449). billymcbip
  [propôs][news386 cc] o `OP_CHECKCONSOLIDATION` para baratear a consolidação
  de saídas que compartilham um `scriptPubKey`.

- *Restauração do Script:* O orçamento varops, que limita o custo de validação
  dos scripts, e a versão do [tapscript][topic tapscript] que restaura os
  opcodes desativados em 2010 foram [publicados][news400 gsr] como rascunhos
  de [BIP440][] e [BIP441][]. Em novembro, Julian Moik e Rusty Russell
  [postaram][news434 gsr] uma visão geral dos cinco documentos que agora
  especificam essa versão do tapscript, que também acrescentam um opcode de
  introspecção `OP_TX`, o CSFS, o `OP_TWEAKADD` e macros reutilizáveis. Eles
  propuseram ativar os cinco juntos, como um único soft fork.

- *Dados embutidos:* A [BIP110][], uma restrição proposta por um ano a alguns
  tipos de técnicas de transporte de dados dentro das transações, foi
  [publicada][news392 bip110] e depois [marcada][news418 bip110] como Closed,
  depois que os nós que a aplicavam se separaram, em agosto, numa cadeia que
  parou de avançar. MrHash [redigiu][news417 segdata] o Segregated Data, uma
  região podável (prunable) do bloco para dados arbitrários.

- *Outras propostas:* Asher Haim [pediu][news386 2106] aos desenvolvedores que
  se preparem para migrar os timestamps de blocos de 32 para 64 bits antes do
  estouro em 2106. Josh Doman [propôs][news417 expiry] permitir que um gasto
  expire se a transação mãe tiver sido confirmada tarde demais, o que evita o
  problema de [retransmissão gratuita][topic free relay] (free relay) das
  propostas anteriores de expiração de transações. Ori Newman
  [argumentou][news430 bip300] que um minerador com 26% do hashrate poderia
  censurar indefinidamente um saque na proposta de
  [drivechains][topic sidechains] (BIP300).

</div>

## Julho

{:#formalverification}

- **Verificação formal:** Uma prova em Rocq verificada por máquina, feita por
  remix7531, [mostrou][news401 secp] que um código C tirado da libsecp256k1
  multiplica corretamente escalares módulo a ordem da curva. Com Jonas Nick,
  remix7531 depois [publicou][news419 libshrincs] a libshrincs, uma
  implementação em C do esquema de assinatura de uso único usado pela proposta
  [pós-quântica][topic quantum resistance] SHRINCS, com provas verificadas por
  máquina de correção funcional e um limite de infalsificabilidade. Keagan
  McClelland [anunciou][news414 btcverified] o btc-verified, que especifica
  partes do protocolo Bitcoin em Lean, e provou que, no seu modelo, duas
  listas de transações que passem pela verificação de mutação da raiz merkle
  do Bitcoin Core não podem ter a mesma raiz sem uma colisão de SHA256. Pieter
  Wuille [postou][news425 bounds] uma prova em Lean de que as duas regras de
  timestamp da proposta de [limpeza do consenso][topic consensus cleanup]
  limitam o comprimento de uma cadeia para um dado tempo decorrido e um dado
  trabalho total. Hyunhum Cho [apresentou][news391 bithoven] o Bithoven, uma
  linguagem imperativa que compila para Bitcoin Script, com semântica definida
  formalmente e provas de propriedades de segurança.

{:#cisa}

- **Agregação de assinaturas entre entradas:** Em julho, Fabian Jahr
  [postou][news415 dahlias] um rascunho de BIP para o
  [DahLIAS][yir25 dahlias], um protocolo interativo que produz uma única
  assinatura de 64 bytes para várias chaves e mensagens. Jahr depois
  [propôs][news417 cisa] a BIP460, um soft fork que acrescenta a
  [agregação de assinaturas entre entradas][topic cisa] (CISA) para reduzir o
  tamanho de transações com várias entradas. Os gastos pelo keypath de saídas
  com uma nova versão de witness poderiam compartilhar uma assinatura DahLIAS,
  usar a meia agregação não interativa (half aggregation) para reduzir os
  dados de assinatura a cerca da metade, ou ficar de fora. Os gastos pelo
  scriptpath não seriam agregados. A BIP460 e os dois esquemas de agregação
  que ela usa foram [publicados][news430 cisa] como rascunhos de BIP em
  novembro.

{:#offers}

- **Ofertas BOLT12:** Em julho, as [provas do pagador][topic proof of payment]
  (payer proofs) foram [adicionadas][news416 proofs] à especificação BOLT12
  de [ofertas][topic offers], que foi [incorporada][yir24 offers] em 2024. Uma
  pré-imagem de pagamento prova que uma fatura foi paga, mas não por quem.
  Uma prova do pagador também prova que quem pagou pediu a fatura e pode
  omitir campos escolhidos da fatura. Antes, a BLIP42
  [especificou][news406 contacts] como uma solicitação de fatura pode levar
  um segredo de contato e a oferta do próprio pagador, permitindo que o
  recebedor reconheça contatos conhecidos e pague de volta. O LND
  [começou][news410 lnd] a implementar ofertas e, em dezembro, já tinha
  [incorporado][news435 lnd] o suporte ao recebimento de pagamentos de
  ofertas, desativado por padrão, mas não o pagamento de ofertas.

## Agosto

{:#staletiprelay}

- **Retransmissão de pontas obsoletas:** Ram e w0xlt [propuseram][news417
  staletip] uma mensagem P2P opcional, `staletip`, negociada pela
  [BIP434](#featurenegotiation), para anunciar pontas de cadeia obsoletas
  (stale chain tips) recentes. A taxa de blocos obsoletos
  [indica][yir25 stalerates] o quanto os blocos se propagam bem, mas é difícil
  de medir, porque um bloco deixa de ser retransmitido quando um bloco
  concorrente vence. Cada anúncio traz os cabeçalhos do ramo obsoleto e diz se
  quem envia vai servir os dados do bloco. A proposta foi
  [publicada][news423 staletip] como rascunho de [BIP332][]. Antoine Poinsot
  [sugeriu][news432 staletip] retransmitir só os cabeçalhos no começo, porque
  retransmitir os dados do bloco poderia mudar os incentivos de mineração, um
  efeito que Poinsot e o coautor da BIP Anthony Towns esperavam ser pequeno.

{:#staticbinaries}

- **Binários estáticos do Bitcoin Core:** Em agosto, Michael Ford (fanquake)
  [anunciou][news418 static bin] compilações de teste dos binários estáticos
  de lançamento do Bitcoin Core para Linux, usando a
  [infraestrutura Guix][topic reproducible builds] existente e eliminando as
  últimas dependências de execução que restavam. Os binários atuais de
  lançamento para Linux carregam a biblioteca C (glibc) do sistema
  operacional do usuário, então só rodam em sistemas com uma versão
  compatível e executam parte do código fora do binário que as compilações
  reproduzíveis permitem ao usuário verificar. Ford lançou binários de teste
  do `bitcoind` e dos outros utilitários de linha de comando. O trabalho,
  começado em 2022, exigiu várias mudanças em dependências externas, como o
  compilador GCC e a própria glibc.

{:#replayprotection}

- **Proteção opcional contra replay:** Depois da tentativa malsucedida de
  ativação da [BIP110](#softforks), Moonsettler [propôs][news420 replay] uma
  proteção opcional contra replay, uma forma de tornar uma transação válida
  em apenas um dos lados de uma divisão da cadeia. A transação se
  comprometeria com o hash de um bloco anterior no seu
  [annex taproot][topic annex] e só seria válida numa cadeia que contivesse
  esse bloco. Sjors Provoost depois [prototipou][news430 replay] uma variante
  usando uma nova versão de witness. O annex dela indica um bloco pela altura,
  e as assinaturas se comprometem com o hash desse bloco sem incluí-lo.
  Anthony Towns respondeu que uma codificação de chave pública no estilo da
  [BIP118][] dispensaria a nova versão de witness, mas Provoost achava que ela
  não funcionaria para gastos pelo keypath.

{:#hwi}

- **HWI em modo de manutenção:** Também em agosto, Ava Chow
  [anunciou][news420 hwi] que a Hardware Wallet Interface ([HWI][topic hwi]),
  que permite ao Bitcoin Core e a outros programas conversar com dispositivos
  de assinatura de hardware, não vai receber novos recursos nem dispositivos,
  além de concluir o suporte ao [MuSig2][topic musig] começado na
  [HWI 3.2.0][news392 hwi]. Uma versão com MuSig2 provavelmente será a última,
  e o repositório será arquivado quando houver um substituto pronto. Chow
  disse que o código em Python da HWI impede que ela seja
  [compilada de forma reproduzível][topic reproducible builds] e distribuída
  com o Bitcoin Core, e apontou a [BHWI][bhwi], uma implementação em Rust em
  desenvolvimento, como uma sucessora promissora.

<div markdown="1" class="callout" id="ark">

## Resumo 2026: Ark

O [Ark][topic ark] é um protocolo em que muitos usuários compartilham saídas
onchain por meio de árvores de transações pré-assinadas coordenadas por um
servidor. A parte de cada usuário, chamada de UTXO virtual (VTXO), pode ser
transferida offchain com a cooperação do servidor ou sacada onchain sem ela.

Em janeiro, a implementação Bark, da Second, [migrou][news393 hark] para o Ark
com hashlock (hArk), que permite aos usuários offline durante uma rodada
delegar a assinatura dos seus novos VTXOs a um conjunto de cossignatários,
confiando que nem todos os cossignatários vão conspirar entre si. A Second
[abriu][news410 bark] um servidor Bark público na rede principal em junho,
depois do [lançamento][news381 arkade] do Arkade, outra implementação, no ano
passado. A Lightning Labs [lançou][news415 wavelength] em julho, nas redes de
teste, uma versão alfa do Wavelength, um kit de pagamentos que usa uma camada
de liquidação parecida com o Ark, e o tornou [disponível][news432 wavelength]
para todos na rede principal em outubro. As novas carteiras
[Arké][news410 arke] e [Noah][news410 noah] foram construídas sobre o Bark, a
[Ibis Wallet][news428 ibis] passou a suportar Ark usando-o, e o Alby Hub
[lançou][news410 alby] um backend Ark experimental. Como as implementações
constroem VTXOs de formas diferentes, Jgmcalpine [propôs][news395 vpack] o
V-PACK, um formato comum e um verificador que buscam permitir que os
assinadores de hardware confiram o caminho de saída unilateral de um VTXO.

René Pickhardt [perguntou][news387 channel factories] se o melhor uso do Ark
não seria como uma [fábrica de canais][topic channel factories] da LN,
agrupando aberturas, fechamentos e [splices][topic splicing] de canais nas
suas árvores de transações para reduzir os custos onchain, ao custo de
liquidez adicional. Greg Sanders respondeu que o hArk poderia ser usado para
mover o estado de um canal de uma árvore para a seguinte.

A Second [escreveu][hark explained] que a maioria das propostas de
[covenant][topic covenants] permitiria impor a estrutura de árvore do Ark sem
transações pré-assinadas, de modo que os usuários offline durante uma rodada
não precisariam de cossignatários. Steven Roose [demonstrou][news419 ark] o
Bark usando o `OP_TEMPLATEHASH` na signet (veja o
[resumo de soft forks](#softforks)). Ademan [descreveu][news421 bond] uma
garantia (bond) que poderia ser confiscada com a prova de que um servidor Ark
atribuiu o mesmo VTXO pré-alocado a mais de um
[canal just-in-time][topic jit channels]. O desenho precisa do
`OP_CHECKSIGFROMSTACK` e de um opcode de modelo, como o `OP_TEMPLATEHASH`.
Numa discussão sobre [pagamentos de pools de mineração](#miningpayouts), Roose
[escreveu][news432 payouts] que um covenant permitiria que uma saída da
transação coinbase se comprometesse com uma árvore de transações Ark que
pague a todos os mineradores que usem o mesmo servidor Ark.

</div>

## Setembro

{:#privacyprotocols}

- **Babilonia (Babilônia) e Shielded Bitcoin:** Adam Gibson [propôs][news422 babilonia] o
  Babilonia, um [coinjoin][topic coinjoin] probabilístico em que dois
  usuários fazem uma aposta justa usando transações parecidas com
  [payjoin][topic payjoin], feitas para se parecer com pagamentos comuns.
  Gibson depois [relatou][babilonia fingerprint] que as apostas eram
  identificáveis porque o prêmio de quem ganhava era um múltiplo inteiro da
  sua contribuição, e publicou uma versão que divide cada aposta em
  subapostas com chances desiguais. Separadamente, Misha Komarov, Clara
  Shikhelman e Aleksei Moskvin [descreveram][news426 shielded] o Shielded
  Bitcoin, um metaprotocolo que busca esconder os valores das transferências
  e as contrapartes sem mudanças de consenso nem operadores de confiança. Os
  usuários publicam, em transações Bitcoin, notas criptografadas no estilo da
  Zcash e provas de conhecimento zero, e qualquer pessoa pode rodar um
  indexador para verificá-las. O sistema de provas de referência precisa de
  uma configuração confiável feita uma única vez (trusted setup), e as
  entradas e saídas (peg-ins e peg-outs) baseadas em [PIPEs](#nosoftfork)
  ficam para um artigo complementar.

{:#utreexo}

- **Utreexo e SwiftSync:** Em setembro, Davidson Souza [descreveu][news423
  utreexo] como os nós [Utreexo][topic utreexo], que guardam apenas as raízes
  de uma floresta merkle comprometida com o conjunto UTXO, podem concluir o
  download inicial de blocos (IBD) sem as provas de inclusão que, pela
  estimativa de Souza, acrescentam cerca de 200 GB ao download, mesmo com
  cache. Um arquivo de dicas do [SwiftSync][topic swiftsync], verificado pelo
  nó no fim da sincronização, identifica as saídas gastas durante a
  sincronização, para que cada uma possa ser tratada como apagada quando for
  acrescentada à floresta. As provas ainda são necessárias depois do IBD. O
  Utreexod 0.5 tinha [introduzido][news401 utreexod] o IBD baseado em
  SwiftSync em abril, e o Floresta 0.10.0 depois o
  [adicionou][news435 floresta].

<div markdown="1" class="callout" id="releases">

## Resumo 2026: Grandes lançamentos de projetos populares de infraestrutura

- O [BTCPay Server 2.3.0][] adicionou o recurso de Assinaturas à interface e
  à API e melhorou as solicitações de pagamento.

- O [Bitcoin Inquisition 29.2][] implementou o soft fork proposto de
  [limpeza do consenso][topic consensus cleanup] (BIP54) para testes na
  [signet][topic signet] e desativou a [testnet4][topic testnet].

- O [Rust Bitcoin 0.33.0-beta][] introduziu o crate
  `bitcoin-consensus-encoding`, adicionou traits de codificação para as
  mensagens da rede P2P e passou a rejeitar, na decodificação, transações com
  entradas duplicadas ou com soma de saídas acima de `MAX_MONEY`.

- O [BDK wallet 3.0.0][] adicionou o bloqueio de UTXOs que persiste entre
  reinicializações, eventos estruturados da carteira e importação e
  exportação no formato de carteira do Caravan.

- O [Bitcoin Core 31.0][] implementou o desenho de
  [cluster mempool](#clustermempool), adicionou a opção `-privatebroadcast`
  para a [transmissão privada de transações](#privatebroadcast), passou a vir
  com dados `asmap` embutidos que os usuários podem ativar para se proteger
  contra [ataques eclipse][topic eclipse attacks] e aumentou o `-dbcache`
  padrão para 1024 MiB em sistemas com pelo menos 4096 MiB de RAM.

- O [Core Lightning 26.04][] ativou o [splicing][topic splicing] por padrão,
  adicionou os comandos `splicein` e `spliceout` e a busca de rotas em
  paralelo no `askrene`, e removeu o suporte ao formato onion legado.

- O [Eclair v0.14.0][] adicionou o splicing e os canais taproot simples, como
  [especificados](#lnspecs) nas BOLTs, adicionou compromissos com taxa zero e
  pontuação de peers em caráter experimental e removeu o suporte a canais sem
  [saídas âncora][topic anchor outputs] (anchor outputs).

- O [Core Lightning 26.06][] começou a descontinuar o `pay` em favor do
  `xpay` e adicionou várias novas RPCs e suporte experimental a provas de
  pagamento [BOLT12][topic offers].

- O [LND 0.21.0-beta][] adicionou o encaminhamento básico de
  [mensagens onion][topic onion messages], canais taproot simples prontos para
  produção com aumento de taxa por [RBF][topic rbf] nos fechamentos
  cooperativos, proteção contra reorg nos fechamentos de canais e
  sincronização inicial mais rápida para nós com Neutrino.

- O [BTCPay Server 2.4.0][] adicionou busca global, autenticação por passkey,
  configuração guiada de carteiras multisig e permissões de carteira mais
  detalhadas.

- O [Bitcoin Inquisition 29.4][] ativou na signet o opcode proposto
  `OP_TEMPLATEHASH` ([BIP446][]), que coloca na pilha um hash da transação que
  está gastando.

- A [Libsecp256k1 0.8.0][] adicionou um módulo de
  [pagamentos silenciosos][topic silent payments], permitiu que as aplicações
  forneçam implementações da compressão SHA256 otimizadas para o hardware e
  acelerou a verificação de assinaturas em até cerca de 11% em algumas
  compilações.

- O [Bitcoin Core 32.1][], lançado depois que a 32.0 foi marcada (tagged), mas
  nunca lançada por completo, adicionou a
  [estimativa de taxas][topic fee estimation] baseada na mempool, tornou os
  [PSBTs][topic psbt] versão 2 o padrão, adicionou a exportação de carteiras
  apenas de observação (watch-only) e acelerou a validação de blocos.

- O [BTCPay Server 2.5.0][] removeu o suporte ao [payjoin][topic payjoin],
  passou a exigir uma confirmação antes de liquidar faturas pagas onchain,
  removeu os backends de armazenamento em nuvem e adicionou datas de
  expiração e restrições de caminho opcionais para as chaves de API.

</div>

## Outubro

{:#lngap}

- **Contratos offchain:** Em outubro, Adam Gibson [propôs][news427 lngap] o
  LN-GAP, um protocolo para rodar contratos entre duas partes, como uma
  partida de xadrez, dentro de um canal LN, com as disputas resolvidas onchain
  num número constante de transações. Um comitê atesta se cada jogada
  assinada foi publicada a tempo, para que um jogador que enrola possa ser
  punido, mas a maioria dos seus membros, conspirando com um jogador, poderia
  roubar fundos. O [Lichen][news428 lichen], de Gibson, substitui o comitê por
  uma disputa onchain em [BitVMX][topic acc]. Ele permite que os usuários de
  uma camada 2 resgatem em bitcoin os tokens de um único emissor sem confiar
  no emissor, até o valor travado no contrato com ele. Gibson depois
  [relatou][lichen update] que trocou a disputa pelo BABE, que usa circuitos
  garbled e leva cerca de cinco transações, em vez de mais de 20.

{:#walletbackups}

- **Backups e metadados de carteiras:** Várias propostas trataram dos dados
  de carteira que um backup da seed sozinho não consegue restaurar. Pyth
  [propôs][news399 metadata] um formato JSON, depois
  [publicado][news429 bip139] como rascunho de [BIP139][], para exportar para
  outra carteira os [descritores][topic descriptors], as transações, os
  [rótulos][topic wallet labels] e os PSBTs de uma carteira. A [BIP138][],
  também de Pyth, [especifica][news424 bip138] a criptografia de backups de
  descritores e das exportações da BIP139 de modo que uma das xpubs do
  descritor baste para descriptografá-los, permitindo que um cossignatário
  restaure um descritor multisig a partir da própria seed. A Liana
  [adotou][news432 liana] o esquema. A [BIP128][] agora
  [define][news395 bip128] um formato para guardar transações de recuperação
  com timelock pré-assinadas. Jakub [propôs][news425 labels] sincronizar
  rótulos da [BIP329][], por meio de um armazenamento não confiável, entre
  carteiras que compartilham um descritor.

## Novembro

{:#antiexfil}

- **Assinatura anti-exfil:** Um dispositivo de assinatura de hardware
  comprometido pode vazar sua seed pelos nonces que escolhe para assinaturas
  que, fora isso, são válidas. Em novembro, Connor Avila
  [postou][news431 antiexfil] dois rascunhos de BIP para padronizar a
  [assinatura resistente a exfiltração][topic exfiltration-resistant signing],
  que alguns dispositivos já suportam. O primeiro especifica um protocolo de
  duas rodadas para [schnorr][topic schnorr signatures] e ECDSA em que o
  software do computador contribui com aleatoriedade para cada nonce e
  confere se o dispositivo a usou. O segundo acrescenta campos
  [PSBT][topic psbt] para executá-lo. A [BIP461][news424 bip461], incorporada
  em setembro, especifica em vez disso a assinatura ECDSA determinística, de
  modo que uma diferença entre dois signatários independentes que recebem a
  mesma chave e a mesma mensagem revela um desvio.

{:#compactblocks}

- **Reconstrução de blocos compactos:** [Continuando][yir25
  compactblockstats] as medições da
  [retransmissão de blocos compactos][topic compact block relay], 0xB10C
  [relatou][news431 compact] que, a partir de meados de julho, os nós
  monitorados reconstruíram só de 1% a 5% dos blocos sem pedir transações. Os
  investigadores rastrearam as transações faltantes até cadeias de emissões
  (mints) de tokens com feerate baixo, empurradas aos nós sem anúncio, cada
  uma gastando a saída [pay-to-anchor][topic ephemeral anchors] da transação
  anterior. Outras transações gastavam essas saídas que qualquer um pode
  gastar no meio da cadeia, substituindo o resto da cadeia nos nós que as
  aceitavam. 0xB10C suspeitou que a combinação causava boa parte da diferença
  entre as mempools. A reconstrução melhorou no dia em que as cadeias pararam,
  em meados de outubro. No começo do ano, a Localhost Research
  [relançou][news397 fibre] a rede de retransmissão de blocos FIBRE.

{:#miningpayouts}

- **Pagamentos de pools de mineração:** 7d5x9 [analisou][news432 payouts] como
  [pools de mineração][topic pooled mining] descentralizadas podem pagar os
  mineradores diretamente nas transações coinbase. Quando uma pool tem mais
  mineradores do que saídas na coinbase, argumentou o post, qualquer regra
  que classifique os mineradores pelo trabalho permite a um minerador grande
  dividir seu hashrate entre várias identidades para tirar espaço dos
  menores. Os mineradores variam a transação coinbase para ganhar espaço
  extra de nonce, então as saídas unilaterais de uma saída compartilhada por
  todos os mineradores não podem ser pré-assinadas. 7d5x9 acredita que isso
  deixa a saída controlada por uma chave ou por um limiar de chaves, na falta
  de um soft fork como a [BIP448](#softforks). Antes, average_gary
  [propôs][news421 spc] pagamentos da coinbase para endereços de
  [pagamentos silenciosos][topic silent payments], e a carteira de prova de
  conceito Landfall [mostrou][news428 landfall] como receber pela LN os
  pagamentos da pool OCEAN.

{:#stratumv2}

- **Stratum v2 e IPC de mineração:** A MARA Foundation
  [anunciou][news432 sv2] o primeiro bloco da MARA minerado usando o
  [Stratum v2][topic pooled mining], e a Foundry disse ter começado a testar o
  protocolo na sua pool. No começo do ano, a interface de mineração por
  comunicação entre processos ([IPC][yir25 stratumv2]) do Bitcoin Core ganhou
  métodos para [enviar][news408 ipc] blocos completos e para
  [consultar][news413 ipc] transações da mempool, ambos úteis quando os
  mineradores propõem seus próprios modelos de bloco. A implementação de
  referência do Stratum v2 depois passou a usar o método de envio. Eric Price
  [analisou][news423 vardiff] como um software de pool que ajusta a
  dificuldade das shares de um minerador só quando as shares chegam pode
  manter alta demais a dificuldade de um minerador que está desacelerando. Em
  dezembro, mutatrum [postou][news435 local] um rascunho de BIP para o
  Stratum Local, um protocolo para minerar contra o próprio nó, numa rede
  local de confiança, por meio dessa interface.

<div markdown="1" class="callout" id="optech">

## Resumo 2026: Bitcoin Optech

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

No nono ano da Optech, publicamos 50 [newsletters][] semanais e esta edição
especial de retrospectiva. No total, a Optech publicou neste ano mais de 105
mil palavras em inglês sobre pesquisa e desenvolvimento de software para o
Bitcoin, o equivalente aproximado a um livro de 300 páginas.

Cada newsletter foi traduzida para chinês, francês e japonês, e outros idiomas
também receberam traduções, num total de mais de 170 traduções em 2026.

Além disso, toda newsletter deste ano foi acompanhada de um episódio de
[podcast][], somando mais de 70 horas em áudio e mais de 550 mil palavras em
transcrição. Muitos dos principais colaboradores do Bitcoin participaram do
programa, alguns em mais de um episódio, num total de 83 convidados diferentes
em 2026:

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

## Dezembro

{:#cryptoupgrade}

- **Desenho de atualização criptográfica:** Em dezembro, quatro dias depois
  de nove desenvolvedores tornarem as assinaturas pós-quânticas sua
  [prioridade máxima](#quantum), Antoine Poinsot [postou][news435 design] um
  desenho de alto nível, feito pelos mesmos nove e por mais um desenvolvedor,
  para um tipo de saída que permite aos usuários migrar para longe da
  secp256k1. Como o P2MR da [BIP360][], ele se compromete com uma árvore
  merkle de scripts. Na primeira versão, as leaves de uma versão exigiam uma
  assinatura do esquema baseado em hash SHRINCS, sozinha ou junto com uma da
  curva elíptica maior P-521. As leaves da outra versão aceitavam assinaturas
  P-521 sem SHRINCS, preservando assinaturas pequenas e a derivação de chaves
  públicas no estilo da BIP32 enquanto as curvas elípticas continuarem
  seguras. Essas leaves poderiam ser desativadas depois, então se esperava que
  as carteiras, por convenção e não por regra de consenso, dessem a toda
  saída um caminho SHRINCS. Um gatilho (tripwire) desativaria essas leaves
  assim que alguém assinasse para uma chave pública P-521 gerada de modo que
  ninguém conheça a chave privada.

  Depois de objeções de que o desenho não usava a secp256k1, as duas versões
  de leaf ganharam opções que exigem uma assinatura secp256k1 além da
  assinatura P-521, mas nenhum caminho depende só da secp256k1. Muitas
  respostas se opuseram a tornar o gatilho obrigatório. Pieter Wuille
  argumentou que um gatilho opcional não seria adotado amplamente o bastante
  para evitar a dependência de longo prazo da P-521, e Salvatore Ingala
  sugeriu um que as carteiras adotassem por padrão, já que aderir não custa
  nada aos usuários. Entre as alternativas apresentadas, Jesse Posner sugeriu
  um primeiro soft fork só com P2MR e SHRINCS. Em 17 de dezembro, o grupo
  [postou][waystone] uma proposta revisada, chamada Waystone, que abandona o
  gatilho e a expectativa de que toda saída tenha um caminho SHRINCS. A
  discussão continuava no momento em que este texto foi escrito, e os
  rascunhos de propostas dos desenvolvedores são esperados até o fim de
  janeiro de 2027.

*Agradecemos a todos os colaboradores do Bitcoin citados acima, e aos muitos
outros cujo trabalho foi igualmente importante, por mais um ano incrível de
desenvolvimento do Bitcoin. A newsletter da Optech volta ao seu calendário
regular de publicação às sextas-feiras em 1º de janeiro.*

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

## Quer mais?

Para mais discussão sobre os temas desta newsletter, participe do Bitcoin
Optech Recap no [X/Twitter Spaces][recap space] às 17:30 UTC de 22 de
dezembro. A discussão também é gravada e ficará disponível na nossa página de
[podcasts][podcast].

</div>
{% endif %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="" %}
[yirs 2018]: /en/newsletters/2018/12/28/
[yirs 2019]: /en/newsletters/2019/12/28/
[yirs 2020]: /en/newsletters/2020/12/23/
[yirs 2021]: /en/newsletters/2021/12/22/
[yirs 2022]: /en/newsletters/2022/12/21/
[yirs 2023]: /en/newsletters/2023/12/20/
[yirs 2024]: /en/newsletters/2024/12/20/
[yirs 2025]: /en/newsletters/2025/12/19/
[yir25 bip3]: /en/newsletters/2025/12/19/#bip3
[news388 bip3]: /en/newsletters/2026/01/16/#bip-process-updated
[news433 bip editors]: /en/newsletters/2026/11/27/#discussion-on-refreshing-bip-editors
[news418 dashjr removal]: /en/newsletters/2026/08/14/#bips-2248
[news386 feature]: /en/newsletters/2026/01/02/#peer-feature-negotiation
[news410 bip434]: /en/newsletters/2026/06/19/#bitcoin-core-35221
[news426 aliases]: /en/newsletters/2026/10/09/#dynamic-one-byte-message-type-ids-for-bip324
[news386 vault]: /en/newsletters/2026/01/02/#building-a-vault-using-blinded-co-signers
[news393 sigbash]: /en/newsletters/2026/02/20/#sigbash-v2-announced
[yir25 ccdelegation]: /en/newsletters/2025/12/19/#ccdelegation
[news392 bip89]: /en/newsletters/2026/02/13/#bips-2004
[news430 policies]: /en/newsletters/2026/11/06/#bip-draft-for-standardized-co-signer-spending-policies
[news389 channel theory]: /en/newsletters/2026/01/23/#a-mathematical-theory-of-payment-channel-networks
[news387 channel factories]: /en/newsletters/2026/01/09/#using-ark-as-a-channel-factory
[news419 superscalar]: /en/newsletters/2026/08/21/#superscalar-implementation-announced
[news388 private]: /en/newsletters/2026/01/16/#bitcoin-core-29415
[news402 core31]: /en/newsletters/2026/04/24/#bitcoin-core-31-0
[news413 private]: /en/newsletters/2026/07/10/#bitcoin-core-31-1
[news425 private]: /en/newsletters/2026/10/02/#bitcoin-core-36312
[news426 private]: /en/newsletters/2026/10/09/#bitcoin-core-36277
[news434 rebroadcast]: /pt/newsletters/2026/12/04/#vinculando-enderecos-a-nos-por-meio-da-retransmissao-da-carteira
[yir25 opreturn]: /en/newsletters/2025/12/19/#opreturn
[news393 opreturn]: /en/newsletters/2026/02/20/#recent-op-return-output-statistics
[news391 dust disposal]: /en/newsletters/2026/02/06/#discussion-of-dust-attack-mitigations
[news404 bip451]: /en/newsletters/2026/05/08/#bips-2150
[news387 sp desc]: /en/newsletters/2026/01/09/#draft-bip-for-silent-payment-descriptors
[news394 annot desc]: /en/newsletters/2026/02/27/#draft-bip-for-output-script-descriptor-annotations
[news419 rawtr]: /en/newsletters/2026/08/21/#draft-bip-for-rawtr-output-script-descriptor
[news423 unspend]: /en/newsletters/2026/09/18/#new-bip-draft-for-unspendable-internal-keys
[news428 hash preim]: /en/newsletters/2026/10/23/#descriptor-syntax-for-hash-preimages
[news435 canon]: /pt/newsletters/2026/12/11/#rascunho-de-bip-para-descriptors-canonicos
[news395 nversion]: /en/newsletters/2026/03/06/#draft-bip-for-expanded-nversion-nonce-space-for-miners
[news409 bip323]: /en/newsletters/2026/06/12/#bitcoin-core-34779
[news398 splicing]: /en/newsletters/2026/03/27/#bolts-1160
[yir25 lnsplicing]: /en/newsletters/2025/12/19/#lnsplicing
[news404 taproot]: /en/newsletters/2026/05/08/#bolts-995
[news429 gossip]: /en/newsletters/2026/10/30/#lnd-11164
[news404 0fc]: /en/newsletters/2026/05/08/#bolts-1228
[news402 cln]: /en/newsletters/2026/04/24/#core-lightning-26-04
[news409 lnd]: /en/newsletters/2026/06/12/#lnd-0-21-0-beta
[news407 eclair]: /en/newsletters/2026/05/29/#eclair-v0-14-0
[yir25 garbled]: /en/newsletters/2025/12/19/#garbledlocks
[news390 argo]: /en/newsletters/2026/01/30/#argo-a-garbled-circuits-scheme-with-more-efficient-off-chain-computation
[news392 blisk]: /en/newsletters/2026/02/13/#blisk-boolean-circuit-logic-integrated-into-the-single-key
[news393 pipes]: /en/newsletters/2026/02/20/#bitcoin-pipes-v2
[pipes cost]: https://delvingbitcoin.org/t/bitcoin-pipes-v2/2249
[news396 binohash]: /en/newsletters/2026/03/13/#collision-resistant-hash-function-for-bitcoin-script
[news399 payjoin]: /en/newsletters/2026/04/03/#wallet-fingerprinting-risks-for-payjoin-privacy
[news409 bip77]: /en/newsletters/2026/06/12/#bips-2186
[news419 pdk]: /en/newsletters/2026/08/21/#payjoin-dev-kit-rust-payjoin-1-0-0-released
[news432 bull]: /en/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news435 btcpay]: /pt/newsletters/2026/12/11/#btcpay-server-7899
[news402 jamming]: /en/newsletters/2026/04/24/#onion-message-jamming-in-the-lightning-network
[news416 bit]: /en/newsletters/2026/07/31/#bolts-1343
[news428 lnd]: /en/newsletters/2026/10/23/#lnd-10919
[yir25 channeljamming]: /en/newsletters/2025/12/19/#channeljamming
[news418 cmtc]: /en/newsletters/2026/08/14/#conditional-message-transfer-contract-to-solve-jamming
[yir25 clustermempool]: /en/newsletters/2025/12/19/#clustermempool
[news386 1p1c]: /en/newsletters/2026/01/02/#bitcoin-core-33892
[news386 sfl]: /en/newsletters/2026/01/02/#bitcoin-core-32545
[news395 cost]: /en/newsletters/2026/03/06/#bitcoin-core-34616
[news418 ratelimit]: /en/newsletters/2026/08/14/#replacing-per-peer-transaction-rate-limiting-with-global-rate-limits
[news420 estimator]: /en/newsletters/2026/08/28/#bitcoin-core-34075
[news401 musigln]: /en/newsletters/2026/04/17/#discussion-of-using-nested-musig2-in-the-lightning-network
[news435 FROST]: /pt/newsletters/2026/12/11/#bips-2070
[yir2025 c api]: /en/newsletters/2025/12/19/#bitcoin-kernel-c-api-introduced
[news390 header api]: /en/newsletters/2026/01/30/#bitcoin-core-33822
[news401 header ser]: /en/newsletters/2026/04/17/#bitcoin-core-34401
[news398 timelock api]: /en/newsletters/2026/03/27/#bitcoin-core-34846
[news400 cont free blocks]: /en/newsletters/2026/04/10/#bitcoin-core-33908
[news404 cont free trans]: /en/newsletters/2026/05/08/#bitcoin-core-33796
[news403 ancestor]: /en/newsletters/2026/05/01/#bitcoin-core-34885
[news414 witness]: /en/newsletters/2026/07/17/#bitcoin-core-35380
[news401 floresta]: /en/newsletters/2026/04/17/#floresta-0-9-0-released
[news403 fuse]: /en/newsletters/2026/05/01/#binary-fuse-filters-as-an-alternative-to-bip158-s-gcs
[news420 range]: /en/newsletters/2026/08/28/#request-for-comments-on-using-block-range-filters
[news404 fingerprinting]: /en/newsletters/2026/05/08/#possible-solutions-to-node-fingerprinting
[yir25 fingerprinting]: /en/newsletters/2025/12/19/#fingerprinting
[fingerprinting reply]: https://delvingbitcoin.org/t/fingerprinting-nodes-possible-solutions/2466/2
[news432 port]: /en/newsletters/2026/11/20/#bitcoin-core-36757
[news405 utxoshare]: /en/newsletters/2026/05/15/#bip-proposal-for-utxo-set-sharing-over-p2p-network
[news434 stark]: /pt/newsletters/2026/12/04/#prova-stark-do-conjunto-de-utxos-no-bloco-972-500
[news406 bip322]: /en/newsletters/2026/05/22/#significant-updates-to-bip322-generic-signed-message-format
[news405 bip322]: /en/newsletters/2026/05/15/#bips-2141
[news435 ledger]: /pt/newsletters/2026/12/11/#app-bitcoin-da-ledger-2-6-0-adiciona-assinatura-de-mensagens-bip322
[news435 passport]: /pt/newsletters/2026/12/11/#firmware-passport-core-2-4-0-adiciona-suporte-a-miniscript
[news406 holepunch]: /en/newsletters/2026/05/22/#tcp-hole-punching-for-bitcoin-nodes-behind-nats
[news365 natpmp]: /en/newsletters/2025/08/01/#bitcoin-core-33004
[news430 holepunch]: /en/newsletters/2026/11/06/#continued-discussion-of-tcp-hole-punching-for-home-nodes
[yir25 quantum]: /en/newsletters/2025/12/19/#quantum
[news386 hash]: /en/newsletters/2026/01/02/#hash-based-signatures-for-bitcoin-s-post-quantum-future
[news391 shrincs]: /en/newsletters/2026/02/06/#shrincs-324-byte-stateful-post-quantum-signatures-with-static-backups
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[news434 shrincs]: /pt/newsletters/2026/12/04/#analise-de-seguranca-do-shrincs
[news399 shrimps]: /en/newsletters/2026/04/03/#shrimps-2-5-kb-post-quantum-signatures-across-multiple-stateful-devices
[news391 slhdsa]: /en/newsletters/2026/02/06/#slh-dsa-verification-can-compete-with-ecc
[news412 lattice]: /en/newsletters/2026/07/03/#lattice-based-signatures
[news391 falcon]: /en/newsletters/2026/02/06/#falcon-post-quantum-signature-scheme-proposal
[news399 isogeny]: /en/newsletters/2026/04/03/#compact-isogeny-pqc-can-replace-hd-wallets-key-tweaking-silent-payments
[news412 bop2]: /en/newsletters/2026/07/03/#bird-of-prey-2-bop-2-non-malleable-schnorr-and-pq-signatures
[news434 stack]: /pt/newsletters/2026/12/04/#assinaturas-pos-quanticas-na-pilha
[news412 stark]: /en/newsletters/2026/07/03/#benchmarking-slh-dsa-stark-aggregation
[news425 snark]: /en/newsletters/2026/10/02/#block-wide-signature-aggregation-via-snarks
[news403 hd]: /en/newsletters/2026/05/01/#post-quantum-hd-wallets-with-fallback-sphincs-keys
[news393 p2mr]: /en/newsletters/2026/02/20/#bips-1670
[news395 agility]: /en/newsletters/2026/03/06/#algorithm-agility-for-bitcoin
[news395 limits]: /en/newsletters/2026/03/06/#the-limitations-of-cryptographic-agility-in-bitcoin
[news403 pqout]: /en/newsletters/2026/05/01/#discussion-of-a-post-quantum-output-type
[news412 trigger]: /en/newsletters/2026/07/03/#triggering-ec-disabling-with-a-nums-point-spend-or-hashrate-majority
[news417 pqout]: /en/newsletters/2026/08/07/#pqc-output-type-discussion
[news417 pqwit]: /en/newsletters/2026/08/07/#segwit-commitment-to-post-quantum-witness-data
[news421 pqout]: /en/newsletters/2026/09/04/#continued-discussion-of-pqc-output-types
[news425 pqout]: /en/newsletters/2026/10/02/#continued-discussion-of-pqc-output-types
[news434 census]: /pt/newsletters/2026/12/04/#censo-de-saidas-expostas
[news434 framework]: /pt/newsletters/2026/12/04/#estrutura-de-recuperacao-pos-quantica
[news408 game]: /en/newsletters/2026/06/05/#quantum-attack-game-theory
[news395 hourglass]: /en/newsletters/2026/03/06/#hourglass-v2-update
[news402 bip361]: /en/newsletters/2026/04/24/#bips-1895
[news403 recovery]: /en/newsletters/2026/05/01/#post-quantum-bip86-recovery-using-zk-stark-proofs-of-bip32-seeds
[news417 layered]: /en/newsletters/2026/08/07/#layered-quantum-recovery-of-hashed-addresses
[news421 dropkick]: /en/newsletters/2026/09/04/#dropkick-commit-reveal-pqc-rescue
[news430 qsave]: /en/newsletters/2026/11/06/#qsave-for-unmigrated-coins
[news430 decay]: /en/newsletters/2026/11/06/#proof-of-decay-for-unmigrated-outputs
[news434 landmines]: /pt/newsletters/2026/12/04/#minas-terrestres-quanticas-e-leiloes-de-moedas-vulneraveis
[news408 bip324]: /en/newsletters/2026/06/05/#a-post-quantum-path-for-bip324
[news408 ln]: /en/newsletters/2026/06/05/#post-quantum-lightning-discussion
[news424 pqln]: /en/newsletters/2026/09/25/#proposal-for-a-post-quantum-lightning-network
[news434 statement]: /pt/newsletters/2026/12/04/#declaracao-conjunta-sobre-a-priorizacao-de-assinaturas-pos-quanticas
[waystone]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789
[news409 testnet5]: /en/newsletters/2026/06/12/#draft-bip-for-testnet5
[news431 testnet5]: /en/newsletters/2026/11/13/#testnet5-genesis-block-to-be-mined
[news432 testnet5]: /en/newsletters/2026/11/20/#bips-2356
[news433 rust]: /en/newsletters/2026/11/27/#rust-bitcoin-7160
[news435 sparrow]: /pt/newsletters/2026/12/11/#sparrow-2-5-7-adiciona-suporte-a-testnet5
[news392 inquisition]: /en/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[news403 slow]: /en/newsletters/2026/05/01/#bip54-demonstration-of-slow-blocks-on-signet
[news422 template]: /en/newsletters/2026/09/11/#bitcoin-core-35949
[news434 bip54]: /pt/newsletters/2026/12/04/#continuacao-da-discussao-sobre-a-bip54
[news391 bip54]: /en/newsletters/2026/02/06/#addressing-remaining-points-on-bip54
[news408 64byte]: /en/newsletters/2026/06/05/#bip54-64-byte-transactions-and-potential-legitimate-uses
[news412 merkle]: /en/newsletters/2026/07/03/#prohibit-merkle-internal-node-preimages-that-encode-minimal-64-byte-transactions
[news414 rationale]: /en/newsletters/2026/07/17/#bips-2208
[news386 relax]: /en/newsletters/2026/01/02/#relax-bip54-timestamp-restriction-for-2106-soft-fork
[news397 bip448]: /en/newsletters/2026/03/20/#bips-1974
[news395 tooling]: /en/newsletters/2026/03/06/#extensions-to-standard-tooling-for-templatehash-csfs-ik-support
[news415 inquisition]: /en/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[news390 symmetry]: /en/newsletters/2026/01/30/#ln-symmetry-update
[news434 symmetry]: /pt/newsletters/2026/12/04/#canal-ln-symmetry-na-signet
[news419 ark]: /en/newsletters/2026/08/21/#op-templatehash-ark-demonstration
[news408 vault]: /en/newsletters/2026/06/05/#ctv-only-vault-proof-of-concept
[news425 vaults]: /en/newsletters/2026/10/02/#comparing-covenant-proposals-for-vaults
[news425 depots]: /en/newsletters/2026/10/02/#depots-for-probabilistic-lightning-channels
[news390 txhash]: /en/newsletters/2026/01/30/#bips-1500
[news395 paircommit]: /en/newsletters/2026/03/06/#bips-1699
[news407 tweakadd]: /en/newsletters/2026/05/29/#bips-1944
[news386 cc]: /en/newsletters/2026/01/02/#op-checkconsolidation-to-enable-cheaper-consolidations
[news400 gsr]: /en/newsletters/2026/04/10/#bips-2118
[news434 gsr]: /pt/newsletters/2026/12/04/#tapleaf-0xc2-e-a-grande-restauracao-do-script
[news392 bip110]: /en/newsletters/2026/02/13/#bips-2017
[news418 bip110]: /en/newsletters/2026/08/14/#bips-2225
[news417 segdata]: /en/newsletters/2026/08/07/#segregated-data-segdata-bip-draft
[news386 2106]: /en/newsletters/2026/01/02/#year-2106-timestamp-overflow-uint64-migration
[news417 expiry]: /en/newsletters/2026/08/07/#input-triggered-transaction-expiry
[news430 bip300]: /en/newsletters/2026/11/06/#bip300-bundle-censorship
[news401 secp]: /en/newsletters/2026/04/17/#formal-verification-of-secp256k1-modular-scalar-multiplication
[news419 libshrincs]: /en/newsletters/2026/08/21/#libshrincs-formally-verified-hash-based-signatures
[news414 btcverified]: /en/newsletters/2026/07/17/#formal-verification-of-the-bitcoin-protocol
[news425 bounds]: /en/newsletters/2026/10/02/#bounds-on-chain-length-with-bip54-time-warp-fixes
[news391 bithoven]: /en/newsletters/2026/02/06/#bithoven-a-formally-verified-imperative-language-for-bitcoin-script
[news415 dahlias]: /en/newsletters/2026/07/24/#draft-bip-for-full-aggregation-of-bip340-signatures
[yir25 dahlias]: /en/newsletters/2025/12/19/#dahlias
[news417 cisa]: /en/newsletters/2026/08/07/#cisa-for-taproot-keypath-spends-bip460
[news430 cisa]: /en/newsletters/2026/11/06/#bips-2205
[news416 proofs]: /en/newsletters/2026/07/31/#bolts-1346
[yir24 offers]: /en/newsletters/2024/12/20/#offers
[news406 contacts]: /en/newsletters/2026/05/22/#blips-42
[news410 lnd]: /en/newsletters/2026/06/19/#lnd-10789
[news435 lnd]: /pt/newsletters/2026/12/11/#lnd-11713
[news417 staletip]: /en/newsletters/2026/08/07/#draft-bip-for-stale-tip-relay
[yir25 stalerates]: /en/newsletters/2025/12/19/#stalerates
[news423 staletip]: /en/newsletters/2026/09/18/#bips-2241
[news432 staletip]: /en/newsletters/2026/11/20/#continued-discussion-of-stale-tip-relay
[news418 static bin]: /en/newsletters/2026/08/14/#static-bitcoin-core-binaries-available-for-testing
[news420 replay]: /en/newsletters/2026/08/28/#discussion-on-universal-opt-in-replay-protection
[news430 replay]: /en/newsletters/2026/11/06/#opt-in-replay-protection-prototype
[news420 hwi]: /en/newsletters/2026/08/28/#hwi-repository-to-enter-maintenance-mode
[bhwi]: https://github.com/wizardsardine/bhwi
[news392 hwi]: /en/newsletters/2026/02/13/#hwi-3-2-0
[news393 hark]: /en/newsletters/2026/02/20/#second-releases-hark-based-ark-software
[news410 bark]: /en/newsletters/2026/06/19/#bark-live-on-bitcoin-mainnet
[news381 arkade]: /en/newsletters/2025/11/21/#arkade-launches
[news415 wavelength]: /en/newsletters/2026/07/24/#wavelength-alpha-released
[news432 wavelength]: /en/newsletters/2026/11/20/#wavelength-released-on-mainnet
[news410 arke]: /en/newsletters/2026/06/19/#arke-ark-wallet-announced
[news410 noah]: /en/newsletters/2026/06/19/#noah-ark-wallet-announced
[news428 ibis]: /en/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news410 alby]: /en/newsletters/2026/06/19/#alby-hub-v1-23-0-released
[news395 vpack]: /en/newsletters/2026/03/06/#a-standard-for-stateless-vtxo-verification
[hark explained]: https://second.tech/blog/hark-explained/
[news421 bond]: /en/newsletters/2026/09/04/#bip448-and-csfs-ctv-demos-and-applications
[news432 payouts]: /en/newsletters/2026/11/20/#framework-for-decentralized-mining-pool-payouts
[news422 babilonia]: /en/newsletters/2026/09/11/#a-protocol-for-probabilistic-coinjoin-and-covert-betting
[babilonia fingerprint]: https://delvingbitcoin.org/t/babilonia-probabilistic-coinjoin-and-covert-betting/2704/6
[news426 shielded]: /en/newsletters/2026/10/09/#proposal-for-onchain-private-bitcoin-transfers-with-no-consensus-changes
[news423 utreexo]: /en/newsletters/2026/09/18/#improvements-in-utreexo-initial-block-download
[news401 utreexod]: /en/newsletters/2026/04/17/#utreexod-0-5-released
[news435 floresta]: /pt/newsletters/2026/12/11/#floresta-0-10-0-adiciona-swiftsync
[BTCPay Server 2.3.0]: /en/newsletters/2026/01/02/#btcpay-server-2-3-0
[Bitcoin Inquisition 29.2]: /en/newsletters/2026/02/13/#bitcoin-inquisition-29-2
[Rust Bitcoin 0.33.0-beta]: /en/newsletters/2026/02/27/#rust-bitcoin-0-33-0-beta
[BDK wallet 3.0.0]: /en/newsletters/2026/03/13/#bdk-wallet-3-0-0-rc-1
[Bitcoin Core 31.0]: /en/newsletters/2026/04/24/#bitcoin-core-31-0
[Core Lightning 26.04]: /en/newsletters/2026/04/24/#core-lightning-26-04
[Eclair v0.14.0]: /en/newsletters/2026/05/29/#eclair-v0-14-0
[Core Lightning 26.06]: /en/newsletters/2026/06/05/#core-lightning-26-06
[LND 0.21.0-beta]: /en/newsletters/2026/06/12/#lnd-0-21-0-beta
[BTCPay Server 2.4.0]: /en/newsletters/2026/06/26/#btcpay-server-2-4-0
[Bitcoin Inquisition 29.4]: /en/newsletters/2026/07/24/#bitcoin-inquisition-29-4
[Libsecp256k1 0.8.0]: /en/newsletters/2026/08/07/#libsecp256k1-0-8-0
[Bitcoin Core 32.1]: /en/newsletters/2026/10/30/#bitcoin-core-32-1
[BTCPay Server 2.5.0]: /pt/newsletters/2026/12/11/#btcpay-server-2-5-0
[news427 lngap]: /en/newsletters/2026/10/16/#offchain-contracts-in-lightning-channels
[news428 lichen]: /en/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2
[lichen update]: https://gnusha.org/pi/bitcoindev/eed59d04-8620-4b04-b97e-48d2432e74fbn@googlegroups.com/
[news399 metadata]: /en/newsletters/2026/04/03/#draft-bip-for-a-wallet-backup-metadata-format
[news429 bip139]: /en/newsletters/2026/10/30/#bips-2130
[news424 bip138]: /en/newsletters/2026/09/25/#bips-1951
[news432 liana]: /en/newsletters/2026/11/20/#liana-v16-0-released
[news395 bip128]: /en/newsletters/2026/03/06/#bips-2068
[news425 labels]: /en/newsletters/2026/10/02/#proposal-for-wallet-label-synchronization
[news431 antiexfil]: /en/newsletters/2026/11/13/#draft-bips-for-anti-exfil-signing
[news424 bip461]: /en/newsletters/2026/09/25/#bips-2224
[yir25 compactblockstats]: /en/newsletters/2025/12/19/#compactblockstats
[news431 compact]: /en/newsletters/2026/11/13/#continued-discussion-of-compact-block-reconstruction-stats
[news397 fibre]: /en/newsletters/2026/03/20/#fibre-network-relaunched
[news421 spc]: /en/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news428 landfall]: /en/newsletters/2026/10/23/#landfall-wallet-for-lightning-mining-payouts
[news432 sv2]: /en/newsletters/2026/11/20/#stratum-v2-releases-and-pool-adoption
[yir25 stratumv2]: /en/newsletters/2025/12/19/#stratumv2
[news408 ipc]: /en/newsletters/2026/06/05/#bitcoin-core-34644
[news413 ipc]: /en/newsletters/2026/07/10/#bitcoin-core-34020
[news423 vardiff]: /en/newsletters/2026/09/18/#vardiff-controllers-that-strand-slowing-miners
[news435 local]: /pt/newsletters/2026/12/11/#rascunho-de-bip-para-um-protocolo-de-mineracao-local
[news435 design]: /pt/newsletters/2026/12/11/#projeto-para-uma-atualizacao-criptografica-do-bitcoin
[newsletters]: /en/newsletters/
[news429 policy]: /en/newsletters/2026/10/30/#bitcoin-core-security-policy-update
[news420 cln embargo]: /en/newsletters/2026/08/28/#prepare-for-an-upcoming-core-lightning-security-release
[news424 cln]: /en/newsletters/2026/09/25/#core-lightning-26-06-8
[news430 btcpay]: /en/newsletters/2026/11/06/#btcpay-server-2-4-7
[news435 btcpay release]: /pt/newsletters/2026/12/11/#btcpay-server-2-5-0
[news430 loupe]: /en/newsletters/2026/11/06/#ldk-5089
[news433 orphan]: /en/newsletters/2026/11/27/#disclosure-of-a-medium-severity-vulnerability-in-bitcoin-core
[news415 coinswap]: /en/newsletters/2026/07/24/#coinswap-v0-2-2-released
[news435 eclair]: /pt/newsletters/2026/12/11/#eclair-v0-14-9
[news387 migration]: /en/newsletters/2026/01/09/#bitcoin-core-wallet-migration-bug
[news388 core]: /en/newsletters/2026/01/16/#bitcoin-core-30-2
[news405 uaf]: /en/newsletters/2026/05/15/#bitcoin-core-script-interpreter-remote-crash-disclosure
[news407 cln]: /en/newsletters/2026/05/29/#core-lightning-assertion-dos-disclosure
[news411 lnd]: /en/newsletters/2026/06/26/#lnd-zero-timestamp-gossip-dos-disclosure
[news416 coldcard]: /en/newsletters/2026/07/31/#wallets-generated-by-coldcard-at-risk-of-theft
[news416 cln]: /en/newsletters/2026/07/31/#disclosure-of-two-dos-vulnerabilities-in-core-lightning
[news418 btcpay]: /en/newsletters/2026/08/14/#btcpay-server-2-4-2
[news419 lnd]: /en/newsletters/2026/08/21/#reorg-vulnerability-in-lnd-channel-closes
[news421 cln]: /en/newsletters/2026/09/04/#responsible-disclosure-of-a-denial-of-service-vulnerability-in-cln
[news425 eclair]: /en/newsletters/2026/10/02/#disclosure-of-two-dos-vulnerabilities-in-eclair
[news426 ldk]: /en/newsletters/2026/10/09/#ldk-5057
[news427 eclair]: /en/newsletters/2026/10/16/#disclosure-of-two-dos-vulnerabilities-fixed-in-eclair-v0-14-1
[news428 trampoline]: /en/newsletters/2026/10/23/#eclair-3409
[news428 splice]: /en/newsletters/2026/10/23/#eclair-3411
[news429 cln]: /en/newsletters/2026/10/30/#cln-self-referential-channel-announcement-dos-disclosure
[news429 core]: /en/newsletters/2026/10/30/#bitcoin-core-36665
[news430 lnd]: /en/newsletters/2026/11/06/#lnd-v0-21-6-beta
[news431 core]: /en/newsletters/2026/11/13/#disclosure-of-three-vulnerabilities-in-bitcoin-core
[news432 eclair]: /en/newsletters/2026/11/20/#disclosure-of-a-dos-vulnerability-in-eclair
[news433 cln]: /en/newsletters/2026/11/27/#disclosure-of-a-dos-vulnerability-in-cln
[news434 eclair]: /pt/newsletters/2026/12/04/#eclair-3438
[news435 ldk]: /pt/newsletters/2026/12/11/#ldk-5803
[news435 ldk release]: /pt/newsletters/2026/12/11/#ldk-v0-2-9
[galaxy coldcard]: https://www.galaxy.com/insights/research/coldcard-exploit-abates-as-total-losses-climb-to-at-least-1700-btc
[news428 bolt11]: /en/newsletters/2026/10/23/#bolts-1357
[lnd 10523]: https://github.com/lightningnetwork/lnd/pull/10523
[yir eclair 0.14.2]: /en/newsletters/2026/08/28/#eclair-0-14-2
[yir eclair 0.14.3]: /en/newsletters/2026/09/18/#eclair-0-14-3
[yir eclair 0.14.4]: /en/newsletters/2026/10/23/#eclair-0-14-4
[yir eclair 0.14.6]: /en/newsletters/2026/10/30/#eclair-0-14-6
[yir eclair 0.14.7]: /pt/newsletters/2026/12/04/#eclair-0-14-7
[yir btcpay 2.4.3]: /en/newsletters/2026/08/28/#btcpay-server-2-4-3
[yir btcpay 2.4.4]: /en/newsletters/2026/09/11/#btcpay-server-2-4-4
[yir btcpay 2.4.5]: /en/newsletters/2026/10/09/#btcpay-server-2-4-5
[yir btcpay 2.4.6]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.6
[yir cln 26.06.7]: /en/newsletters/2026/09/04/#core-lightning-26-06-7
[yir cln 26.06.9]: /en/newsletters/2026/10/09/#core-lightning-26-06-9
[yir cln 26.06.10]: /en/newsletters/2026/11/06/#core-lightning-26-06-10
[yir cln 26.06.11]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.11
[yir ldk 0.2.5]: https://github.com/lightningdevkit/rust-lightning/releases/tag/v0.2.5
[yir ldk 0.2.6]: /en/newsletters/2026/09/11/#ldk-v0-2-6
[yir ldk 0.2.7]: /en/newsletters/2026/10/09/#ldk-v0-2-7
[yir ldk 0.2.8]: /en/newsletters/2026/11/13/#ldk-v0-2-8
[news389 frigate]: /en/newsletters/2026/01/23/#electrum-server-for-testing-silent-payments
[news392 kmax]: /en/newsletters/2026/02/13/#proposal-to-limit-the-number-of-per-group-silent-payment-recipients
[news393 nunchuk]: /en/newsletters/2026/02/20/#nunchuk-adds-silent-payment-support
[news395 kmax]: /en/newsletters/2026/03/06/#bips-2106
[news396 descriptor]: /en/newsletters/2026/03/13/#bips-2047
[news397 sparrow]: /en/newsletters/2026/03/20/#sparrow-2-4-0-and-2-4-2-released
[news400 annotations]: /en/newsletters/2026/04/10/#bips-2099
[news400 filter]: /en/newsletters/2026/04/10/#bips-2134
[news401 frigate]: /en/newsletters/2026/04/17/#frigate-1-4-0-released
[news401 psbt]: /en/newsletters/2026/04/17/#bips-2089
[news410 sparrow]: /en/newsletters/2026/06/19/#sparrow-wallet-2-5-0-adds-silent-payments-receiving
[news414 kernel]: /en/newsletters/2026/07/17/#bitcoin-core-35380
[news415 libsecp]: /en/newsletters/2026/07/24/#libsecp256k1-1765
[news417 libsecp]: /en/newsletters/2026/08/07/#libsecp256k1-0-8-0
[news419 electrum]: /en/newsletters/2026/08/21/#silent-payments-sender-plugin-for-electrum
[news421 coinbase]: /en/newsletters/2026/09/04/#using-silent-payments-for-miner-payouts-in-coinbase-transaction
[news422 light]: /en/newsletters/2026/09/11/#update-on-silent-payments-light-clients
[news425 core]: /en/newsletters/2026/10/02/#bitcoin-core-35301
[news426 core]: /en/newsletters/2026/10/09/#bitcoin-core-36338
[news428 ibis sp]: /en/newsletters/2026/10/23/#ibis-wallet-v5-0-beta-released
[news429 multiparty]: /en/newsletters/2026/10/30/#silent-payments-for-multiparty-wallets
[news432 breez]: /en/newsletters/2026/11/20/#breez-sdk-adds-silent-payment-sending
[news432 bull sp]: /en/newsletters/2026/11/20/#bull-bitcoin-makes-payjoin-the-default-for-exchange-orders
[news432 spscand]: /en/newsletters/2026/11/20/#silent-payments-scanner-for-electrum-plugin
[core sp send]: https://github.com/bitcoin/bitcoin/pull/35302
[core sp receive]: https://github.com/bitcoin/bitcoin/pull/32966
[news391 hornet]: /en/newsletters/2026/02/06/#a-constant-time-parallelized-utxo-database
[news402 hornet]: /en/newsletters/2026/04/24/#hornet-node-s-declarative-executable-specification-of-bitcoin-consensus-rules
[hornet gh]: https://github.com/tobysharp/hornet
[recap space]: https://x.com/i/spaces/1brXeKNLoyoaWR
