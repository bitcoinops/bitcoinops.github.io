---
title: 'Newsletter Bitcoin Optech #437'
permalink: /pt/newsletters/2027/01/01/
name: 2027-01-01-newsletter-pt
slug: 2027-01-01-newsletter-pt
type: newsletter
layout: newsletter
lang: pt
---
A newsletter desta semana anuncia um workshop da Optech sobre suporte de
carteiras a uma atualização criptográfica, descreve um rascunho de BIP com campos
de assinatura FROST em PSBTs, resume um projeto de ecash com saída unilateral para o Bitcoin,
apresenta uma forma de proteger gastos contra computadores quânticos sem soft
fork e traz o link de um rascunho de BIP para provar que uma transação e sua
witness estão em um bloco. Também estão incluídas nossas seções regulares que
resumem propostas e discussões sobre mudanças nas regras de consenso do Bitcoin,
anunciam novos lançamentos e candidatos a lançamento e descrevem mudanças
notáveis em software popular de infraestrutura do Bitcoin.

## Notícias

- **Workshop da Optech sobre suporte de carteiras a uma atualização criptográfica:**
  A Bitcoin Optech fará um [workshop][qr workshop] presencial
  no [Bitcoin Park][] em Nashville, em 26 e 27 de janeiro de 2027. Ele é voltado
  a engenheiros que trabalham em carteiras, dispositivos de assinatura de
  hardware, sistemas de custódia e nas bibliotecas em que as carteiras se
  apoiam. O workshop discutirá um tipo de saída pay-to-merkle-root (P2MR)
  proposto, com suporte a assinaturas secp521r1 (uma curva elíptica maior) e
  SHRINCS (baseadas em hash), e segue a discussão recente de várias propostas
  para uma atualização criptográfica (veja
  [abaixo](#em-busca-de-consenso-sobre-uma-atualizacao-criptografica)). Os
  temas possíveis incluem a recomendação de uma árvore de scripts padrão,
  derivação de chaves e backups, assinatura em dispositivos com recursos
  limitados, mudanças em [PSBTs][topic psbt] e
  [descriptors][topic descriptors], multisig e a migração das moedas dos
  usuários. Por limite de capacidade, só poucos engenheiros de cada empresa ou
  projeto poderão participar, e os materiais serão publicados depois para quem
  não puder ir. Os engenheiros interessados devem preencher o [formulário de
  inscrição][qr workshop form].

- **Rascunho de BIP para campos de assinatura FROST em PSBTs:** Jean Pablo
  [postou][jp frost ml] na mailing list da Bitcoin-Dev e no [Delving
  Bitcoin][jp frost delving] um [rascunho de BIP][jp frost bip] que propõe três
  campos por entrada em [PSBTs][topic psbt] para a [assinatura com
  limite][topic threshold signature] FROST, de modo que implementações
  diferentes possam assinar a mesma PSBT. A [BIP445][] especifica a assinatura
  FROST (veja a [Newsletter #435][news435 frost]), mas não define campos de
  PSBT. O rascunho diz que os campos de [MuSig2][topic musig] da [BIP373][] não
  conseguem transportar uma sessão de assinatura FROST, porque no MuSig2 todos
  os participantes assinam e cada um é identificado por uma chave pública,
  enquanto no FROST um subconjunto dos participantes assina e cada um é
  identificado por um número inteiro.

  Os campos de nonce público e de assinatura parcial seguem a [BIP373][]. O
  terceiro campo lista os assinantes escolhidos para uma entrada, já que a
  [BIP445][] permite que um coordenador colete nonces de mais participantes do que
  os que vão assinar. O rascunho não tem equivalente ao campo da [BIP373][] para as
  chaves públicas dos participantes, porque os assinantes FROST precisam tirar
  o limite, o número de participantes e as partes públicas dos participantes do
  seu próprio armazenamento. Ele especifica a assinatura apenas para gastos por
  keypath do taproot e inclui vetores de teste e uma implementação de
  referência em Python.

- **Ecash com saída unilateral para o Bitcoin:** m0wer [postou][licash del] no
  Delving Bitcoin um [artigo][licash paper] e o [código][licash repo] do
  Licash, um projeto de [ecash][topic ecash] desenvolvido com Adam Gibson. Um
  emissor de ecash, chamado de casa da moeda (mint), entrega aos usuários
  tokens conhecidos como notas em troca de bitcoins. Os usuários podem pagar uns
  aos outros com privacidade usando as notas, mas normalmente precisam confiar
  que a mint vai convertê-las de volta em bitcoins. O Licash pretende permitir
  que os usuários saquem seus bitcoins mesmo que a mint se recuse a cooperar.

  Para ter essa proteção, o usuário trava bitcoins junto com a mint em um
  contrato onchain. O contrato define um limite máximo para o que o usuário pode
  sacar sem a cooperação da mint, e o usuário continua confiando na mint para
  qualquer saldo acima disso. O contrato permite um único saque desse tipo, que
  precisa terminar antes de o contrato expirar.

  Para sacar dessa forma, o usuário publica onchain uma reivindicação que
  identifica as notas e o valor pedido. O contrato paga esse valor, a não ser
  que a mint responda a tempo com um valor menor, por exemplo porque algumas
  notas já foram gastas. O usuário pode aceitar o valor menor ou contestá-lo. Em
  uma contestação, a mint precisa provar onchain que não deve mais, ou o
  contrato paga a reivindicação inteira mais um depósito da mint. A carteira do
  usuário precisa estar online a cada prazo.

  O Licash se baseia no Lichen, de Gibson (veja a [Newsletter #428][news428
  lichen]), e verifica a prova da mint usando o [BABE][babe del], sem soft
  fork. O software roda na [signet][topic signet] Mutinynet, e m0wer pediu
  comentários.

- **Gastos resistentes à computação quântica sem soft fork:** Benedikt Bünz
  [postou][pqsb del] no Delving Bitcoin um [artigo][pqsb paper] e o
  [código][pqsb repo] do _Practical Quantum Safe Bitcoin_ (PQSB), desenvolvido
  com Ben Fisch e o pesquisador pseudônimo gets. Acredita-se que as assinaturas
  baseadas em hash (veja a [Newsletter #386][news386 hash sigs]) continuem
  seguras se a criptografia de curva elíptica for quebrada, por exemplo por um
  [computador quântico][topic quantum resistance]. No entanto, um script não
  consegue ver a transação que autoriza, então um ladrão poderia copiar os
  segredos revelados em um gasto pendente para uma transação diferente.

  Trabalhos anteriores, como o Binohash (veja a [Newsletter #396][news396
  binohash]), mostraram como amarrar esses segredos a uma transação específica
  usando o opcode de verificação de assinatura do Bitcoin, `OP_CHECKSIG`, cujo
  resultado depende do conteúdo da transação. Um script PQSB contém hashes de
  muitos números secretos. Para gastar, o software do dono testa muitas versões
  da transação, mudando detalhes como o locktime e o número de sequência, mas
  não quem recebe o pagamento. Esse processo, chamado de _grinding_ (moagem),
  para quando valores calculados a partir de uma versão caem perto de alguns dos
  números secretos, e apenas esses poucos são publicados. Pela análise dos
  autores, um ladrão que os visse precisaria testar muito mais versões para
  encaixá-los em uma transação diferente.

  Os autores estimam que o grinding leva cerca de 24 segundos em um laptop
  (contra horas ou mais de tempo de GPU nos esquemas anteriores) usando uma
  versão do PQSB que coloca um script de quase 10.000 bytes diretamente em uma
  saída. Por padrão, os nós não retransmitem essas saídas fora do padrão, então
  suas transações precisam ser enviadas diretamente a um minerador. Uma segunda
  versão usa uma saída P2WSH padrão e é retransmitida normalmente, mas é mais
  fácil de falsificar enquanto o gasto não é confirmado.

  Cada endereço deve receber um único pagamento, já que cada gasto revela parte
  dos seus segredos. Os gastos também ocupam mais de 1.000 vbytes. Bünz
  [descreveu][pqsb stopgap] o PQSB como "um tapa-buraco, não uma solução de
  longo prazo".

- **Rascunho de BIP para provas de inclusão de transações com witness:** Jean
  Pablo [postou][witproof ml] na mailing list da Bitcoin-Dev um [rascunho de
  BIP][witproof bip] para provar que uma transação, incluindo sua witness, está
  em um bloco. As provas de merkle comuns verificam apenas o txid, que exclui os
  dados de witness do [segwit][topic segwit], como as assinaturas. Por isso, um
  servidor poderia entregar a um cliente leve uma witness alterada, e a prova
  ainda passaria. Em vez disso, o rascunho prova o identificador da transação
  com witness (wtxid), que muda quando a witness muda. Um desenvolvedor do
  Electrum pediu essas provas para o suporte da carteira à LN, e vários projetos
  já criaram seus próprios formatos.

  Depois, Jean Pablo [propôs][witproof del] manter apenas um dos dois formatos
  do rascunho. Em testes com blocos da mainnet, ele teve praticamente o mesmo
  tamanho do outro para uma transação e, em geral, foi 30% menor para dez.

## Mudanças de consenso

_Uma seção mensal que resume propostas e discussões sobre mudanças nas regras de
consenso do Bitcoin._

_Observação: autores e revisores desta seção podem ter trabalhado em algumas das
propostas que ela descreve._

- **Em busca de consenso sobre uma atualização criptográfica:** Várias
  propostas preparariam o Bitcoin para uma possível quebra da secp256k1 (veja
  *A urgência de abandonar a secp256k1*, abaixo) acrescentando um novo tipo de
  saída segwit versão 2 e novos esquemas de assinatura. Duas delas, a Waystone
  e a Hashstone, usam ambas saídas pay-to-merkle-root (P2MR), acrescentam
  assinaturas da P-521 (uma curva elíptica maior) e do SHRINCS (um esquema
  baseado em hash) e permitem chaves só com secp256k1. No entanto, definem a
  versão de leaf `0xc2` com regras diferentes para como as chaves são tipadas e
  combinadas e como os elementos grandes da pilha são limitados.

  - **Rascunhos de BIPs da Waystone:** Os desenvolvedores por trás da Waystone
    [postaram][waystone updates] os primeiros rascunhos de BIPs para a
    [Waystone][waystone draft], o [Wayscript][wayscript draft] e
    [assinaturas schnorr na secp521r1][p521 draft] (P-521). Por causa da
    discordância sobre evitar ou não a secp256k1 por completo, a proposta agora
    permite chaves que usam apenas a secp256k1, o que sua versão anterior
    excluía. Ela continua recomendando fortemente que todo caminho de gasto
    exija uma assinatura P-521 ou SHRINCS. O rascunho da Waystone propõe
    substituir a [BIP360][], mantendo sua construção de saída P2MR. O Wayscript
    define regras para a versão de leaf `0xc2`, usada apenas no novo tipo de
    saída, e inclui a validação de assinaturas do SHRINCS da [BIP363][bip363] e
    do rascunho da P-521 descrito abaixo. Como são rascunhos iniciais, a
    especificação da P-521 pode mudar de forma incompatível, e os vetores de
    teste, as implementações de referência e os detalhes de implantação da
    Waystone e do Wayscript ainda virão.

    - *Saída P2MR:* A Waystone usa saídas [segwit][topic segwit] versão 2 que se
      comprometem com a raiz de merkle de uma árvore de scripts, sem
      [keypath][topic taproot], de modo que quem quebrar a secp256k1 não possa
      contornar os scripts. O [tapscript][topic tapscript] (versão de leaf
      `0xc0`) não está incluído, porque a funcionalidade do Wayscript é um
      superconjunto da dele. Os tapscripts existentes não podem ser
      reutilizados sem mudanças com segurança: uma leaf `0xc0` pode ser gasta
      sem executar seu script, e as chaves do Wayscript precisam do byte de tipo
      de chave descrito abaixo.

    - *Tipos de chave:* No Wayscript, cada chave pública começa com um byte de
      tipo de chave que diz qual entre secp256k1, P-521 e SHRINCS ela usa,
      sozinha ou em qualquer combinação, de forma semelhante ao proposto no
      [CHECKSIGMUX][checksigmux]. Os valores não definidos ficam reservados para
      que soft forks futuros acrescentem esquemas de assinatura.

    - *Chaves híbridas:* Uma chave híbrida combina duas ou três chaves
      componentes, exige uma assinatura válida para cada uma e ainda conta como
      uma única chave em scripts de limite. As chaves híbridas são pensadas para
      um único assinante.

    - *Elementos grandes da pilha:* Os elementos iniciais da pilha podem ter até
      6.000 bytes, para comportar as assinaturas SHRINCS e híbridas, mas apenas
      o `OP_SIZE` e as verificações de assinatura podem ler elementos acima de
      520 bytes.

    - *Proposta anterior:* Cerca de duas semanas antes dos rascunhos de BIPs,
      Pieter Wuille [postou][waystone post] a proposta original da Waystone, uma
      versão revisada do projeto resumido na
      [Newsletter #435][news435 design], em nome do grupo por trás desse
      projeto. Ela retirou o gatilho (tripwire) obrigatório desse projeto, que
      teria desativado caminhos de gasto só com curva elíptica assim que alguém
      assinasse para uma chave pública nothing-up-my-sleeve (NUMS) (uma cuja
      chave privada ninguém sabe ter), depois de resistência, com o grupo
      [observando][waystone tripwire] que uma migração precisa de consenso e de
      adoção. Ela também não oferecia nenhum tipo de chave que usasse a
      secp256k1 sozinha. Antoine Poinsot, um dos autores, [escreveu][poinsot sham]
      que permitir um tipo assim arriscava uma "migração de fachada", em que os
      usuários passam para o novo tipo de saída mas mantêm um caminho só com
      secp256k1 porque é o mais fácil. Anthony Towns [sugeriu][towns wallets]
      buscar o mesmo objetivo por meio de padrões de carteira, como
      [descriptors][topic descriptors] para verificações de assinatura híbridas,
      mas não para a secp256k1 sozinha. Poinsot também [escreveu][poinsot p521]
      que a crítica mais forte à proposta era que a maior parte da economia
      provavelmente escolheria chaves P-521 sozinhas, tornando a P-521 um risco
      sistêmico, como a secp256k1 é hoje.

  - **Rascunho de BIP da Hashstone:** James O'Beirne e outros já tinham proposto
    a [Hashcover][hashcover del], para acrescentar o P2MR e o SHRINCS, e, dois
    dias depois da proposta original da Waystone, [postaram][hashstone del] a
    Hashstone, acrescentando a P-521 depois de pedidos por uma curva elíptica
    maior. O'Beirne [descreveu][hashstone philosophy] a Hashstone como a mudança
    mínima que responde a uma possível falha da secp256k1, argumentando que uma
    secp256k1 enfraquecida ainda poderia ser útil, que o P2MR era útil por si só
    e que usar o SHRINCS ou uma curva maior não deveria impor ao usuário regras
    sem relação com isso.

    Brandon Black, Eric Voskuil e O'Beirne postaram então um [rascunho][bip c2]
    que unificou a Hashstone com o Post-AI Newly Integrated Crypto
    ([PANIC][panic news]) da libbitcoin, acrescentando uma nova versão de leaf
    (`0xc2`) disponível tanto no P2TR quanto no P2MR. Nesse rascunho, as
    assinaturas secp256k1, P-521 e SHRINCS compartilham um único conjunto de
    opcodes de verificação de assinatura, a leaf `0xc0` continua disponível sem
    modificações no P2MR, o comprimento da chave determina o tipo da chave e um
    script pode exigir qualquer combinação de chaves, sem tipos de chave
    híbridos explícitos, que O'Beirne [chamou][hashstone hybrid] de
    "desnecessariamente complicados e restritos" na proposta original da
    Waystone. O rascunho vem com vetores de teste e uma implementação no Bitcoin
    Core.

    Boa parte da discussão que compara as duas veio antes de a Waystone permitir
    chaves só com secp256k1. 7d5x9 [explicou][fog waystone] a divisão entre as
    propostas, escrevendo que, se uma perda súbita e grande da segurança da
    secp256k1 for plausível o bastante para entrar no planejamento, omitir um
    caminho só com secp256k1 é lógico; a premissa da Hashstone, como 7d5x9 a
    [descreveu][fog hashstone], era que nenhuma fraqueza é conhecida, então
    novos esquemas de assinatura deveriam ser acrescentados, e o esquema em que
    o Bitcoin já confia deveria continuar disponível mesmo nas novas saídas. Tim
    Ruffing, um dos autores do rascunho da P-521, [respondeu][fog reply] a favor
    da Waystone, escrevendo que contar com a ideia de que atacar valores
    pequenos não compensa joga a complexidade sobre os usuários, em vez de
    deixar a criptografia cuidar disso.

    - *secp256k1 sozinha e escolha na hora do gasto:* O'Beirne
      [escreveu][hashstone k1] que manter a secp256k1 sozinha no novo tipo de
      saída permitia que protocolos de segunda camada e carteiras existentes
      passassem para ele, acrescentando leaves de reserva. O modo econômico de
      O'Beirne era uma leaf só com secp256k1 mais outra leaf usando P-521,
      SHRINCS ou as duas. Desde que o endereço não seja reutilizado e suas
      chaves públicas não sejam reveladas de outra forma, os gastos comuns podem
      usar uma assinatura secp256k1 compacta, com a outra leaf disponível se a
      secp256k1 for quebrada. O rascunho da Waystone agora também permite isso,
      mas recomenda não fazê-lo. Greg Maxwell [escreveu][gm risk] que um risco
      que o usuário entende e escolhe não é um risco sistêmico, e que restringir
      o protocolo é a forma errada de resolver um problema de educação. Maxwell
      também [escreveu][gm spend] que as carteiras que não dependem de
      compartilhar uma chave pública estendida poderiam ter vários esquemas e
      escolher um na hora do gasto, conforme o risco e a taxa do momento. Matt
      Corallo, um dos autores dos rascunhos da Waystone, [argumentou][mc keys]
      que os usuários poderiam atualizar e ouvir que estão seguros sem tomar as
      precauções necessárias para manter suas chaves públicas privadas.

    - *Padrões das carteiras:* Hugo Nguyen, fundador do Nunchuk,
      [descreveu][hugo hs] um protótipo inicial com três níveis de segurança. O
      padrão recomendado exigia secp256k1 e P-521 nos gastos do dia a dia, cerca
      de 30% mais caro que um gasto do dia a dia só com secp256k1, com uma
      reserva SHRINCS. Um nível de taxa menor usava apenas a secp256k1 nos
      gastos do dia a dia, também com uma reserva SHRINCS, e um nível de taxa
      maior colocava as três assinaturas em todo gasto, cerca de dez vezes o
      custo. Os dois primeiros dependiam de evitar a reutilização de endereços e
      de manter privada a configuração da carteira. Nguyen observou que a P-521
      continua sendo uma curva elíptica, então uma quebra clássica das curvas
      elípticas, ou um computador quântico prático, quebra tanto a secp256k1
      quanto a P-521.

    - *Chaves públicas ocultas:* Jordi [listou][jordi del] as formas pelas quais
      as chaves públicas de carteiras que ficam sob hash na blockchain ainda
      acabam sendo conhecidas: chaves estendidas de observação (watch-only),
      coordenadores de dispositivos de assinatura de hardware, exportações para
      custódia e contabilidade, [coinjoin][topic coinjoin], Lightning e swaps.
      Protocolos que agregam chaves, combinam chaves compartilhadas ou verificam
      assinaturas com antecedência precisam ser redesenhados para manter as
      chaves públicas em segredo. Shinobi [escreveu][shinobi del] que as
      carteiras precisam de uma forma de conhecer os saldos sem as chaves
      públicas em qualquer uma das propostas, e postou um rascunho gerado por
      LLM, baseado em uma versão anterior da Hashstone, para exportação de
      endereços de observação e assinatura de [PSBTs][topic psbt] indexada por
      endereço. O rascunho da Waystone aponta uma exposição semelhante das
      chaves públicas ao recomendar fortemente não depender do ocultamento das
      chaves públicas como mecanismo principal de segurança.

    - *Limites de elementos da pilha:* O [rascunho da Hashstone][bip c2 assume]
      permite que a maioria dos opcodes use elementos da pilha de até 6.000
      bytes e conta com as implementações para manter isso barato. Em hardware
      sem aceleração de SHA256, um bloco poderia levar cerca de 22 segundos para
      ser validado sem essas otimizações, contra [0,31 segundo][bip c2 ref] com
      elas. Towns [preferiu][towns stack] limitar quais opcodes podem usar
      elementos grandes, como faz o Wayscript. Voskuil [respondeu][ev gh] que é
      mais fácil revisar uma implementação para evitar a lentidão do que manter
      regras de consenso em muitos opcodes.

  - **Gatilhos opcionais (opt-in):** Em vez de um gatilho obrigatório, várias
    propostas deixariam os usuários escolher um. Em
    [Hashcover and beyond][bb beyond], Brandon Black propôs três soft forks
    separados; o terceiro acrescentava um gatilho a que chaves individuais
    podiam aderir. Gastar uma leaf NUMS de um tipo de chave acionava o gatilho
    desse tipo, e depois disso as chaves desse tipo que haviam aderido nunca
    mais seriam verificadas. Miguel Medeiros [postou][freestone del] a
    Freestone, que acrescenta um gatilho opcional à Hashstone, e a
    [Stonehedge][stonehedge del], de shafemtol, acrescentou a secp256k1 sozinha
    à proposta original da Waystone, com um gatilho que podia ser contornado na
    hora do gasto.

    Jeremy Rubin [propôs][utxo del] o `OP_UTXOEXISTS`, que permitiria a um
    script verificar se uma saída específica ainda não foi gasta. Com ele,
    alguém poderia criar uma saída, chamada de _canário_, que só pode ser gasta
    quebrando um esquema de assinatura específico. Os usuários que aderissem
    acrescentariam uma verificação do canário ao seu caminho de gasto
    correspondente, que deixaria de funcionar assim que o canário fosse gasto. O
    [SCRAM][scram del], de Towns, funciona de forma parecida, mas lista as
    saídas na própria transação, tornando as dependências visíveis sem executar
    nenhum script. Com qualquer uma das abordagens, uma transação válida
    [poderia depois se tornar inválida][utxo reply], embora Rubin tenha
    [argumentado][utxo rubin] que, se as dependências forem explicitadas, isso
    não seria pior que uma reorganização (reorg).

  - **Linguagem RegScript:** Jeremy Rubin [postou][reg del] uma versão alfa da
    RegScript, uma linguagem baseada em registradores, com memória de trabalho
    fixa, como uma nova versão de leaf P2MR, e postou o mesmo projeto na
    [mailing list][reg ml]. Rubin citou a
    [Great Script Restoration][news434 gsr] e o [Simplicity][topic simplicity]
    como inspirações e está buscando comentários e revisão.

  - **Soft fork Golditree:** Maxim Orlovsky [postou][gold del] um conjunto de
    rascunhos de BIPs, chamado [Golditree][gold site], para um tipo de saída
    segwit versão 2 alternativo. Como no P2MR, suas saídas se comprometem apenas
    com uma árvore de scripts. Em vez da P-521, ele acrescenta assinaturas
    schnorr na Decaf448, que é construída sobre outra curva elíptica grande. As
    assinaturas baseadas em hash ficam para um soft fork posterior, partindo da
    premissa de que computadores quânticos capazes de quebrar curvas elípticas
    não vão chegar a curto prazo.

- **Assinaturas P-521:** Olaoluwa Osuntokun [postou][p521 del] no
  Delving Bitcoin uma biblioteca experimental, a libp521, para assinaturas
  schnorr, derivação no estilo da [BIP32][topic bip32] e [MuSig2][topic musig]
  na curva secp521r1 (P-521) do NIST. Tim Ruffing, Pieter Wuille e Osuntokun
  postaram agora um [rascunho de BIP][p521 draft] para assinaturas schnorr na
  P-521, junto com os rascunhos da Waystone. Ele especifica chaves públicas de
  66 bytes e assinaturas de 131 bytes, em vez dos 132 bytes do formato usado
  pela libp521 e pelo rascunho da Hashstone. Ao contrário da [BIP340][], não usa
  codificações [x-only][topic x-only public keys]: as chaves públicas e o ponto
  do nonce incluem um bit de paridade para identificar o ponto completo.

  O desafio de assinatura é a saída de 256 bits do SHA256, muito mais curta que
  os escalares de 521 bits. Uma das duas multiplicações escalares da
  verificação pode, portanto, usar um número de 256 bits, e o esquema
  especifica a verificação em lote; as duas coisas melhoram o desempenho. A BIP
  busca 128 bits de segurança clássica,
  como a [BIP340][]; a curva maior oferece uma margem contra avanços na
  criptoanálise de curvas elípticas, e não um nível de segurança mais alto. Ela
  inclui vetores de teste, uma implementação de referência em Python e
  especificações formais que não foram revisadas manualmente.

  O post de Osuntokun observou que, como a saída HMAC de 64 bytes da [BIP32][]
  é pequena demais para conter um escalar de 66 bytes, a derivação no estilo da
  [BIP32][] precisa mudar. O rascunho diz que protocolos
  multipartidários como o MuSig2 e o FROST podem ser adaptados, mas observa que
  suas provas de segurança podem presumir um hash de desafio que mapeia todo o
  grupo de escalares e precisam ser revisitadas; nenhum ataque concreto que
  explore a diferença é conhecido.

  Na mailing list da Bitcoin-Dev, Osuntokun [defendeu][p521 ml] a migração para
  uma curva elíptica maior ao lado de uma assinatura
  [pós-quântica][topic quantum resistance], para que MuSig2,
  [assinatura com limite][topic threshold signature] e
  [assinaturas adaptadoras][topic adaptor signatures] continuem podendo ser
  usados.

  No Wayscript, uma verificação P-521 custa 131 unidades do orçamento de
  operações de assinatura por entrada (contra 50 da secp256k1), igual ao
  tamanho de sua assinatura em bytes. Sem verificação em lote, a verificação de
  assinaturas em um bloco cheio de verificações P-521 leva mais tempo que no
  pior caso de hoje. O rascunho do Wayscript aceita esse aumento para que cada
  assinatura P-521 pague pela própria verificação e observa que a verificação em
  lote pode trazer a verificação de assinaturas no pior caso de volta ao nível
  de hoje sem mudança de consenso.

- **Assinaturas SHRINCS e carteiras:** A discussão sobre o SHRINCS, o esquema
  baseado em hash da [BIP363][bip363] (veja a [Newsletter #421][news421
  shrincs] e a análise de segurança na [Newsletter #434][news434 shrincs]),
  continuou sobre o tamanho das suas assinaturas e sobre se um caminho com
  estado (stateful) deve estar no consenso. Uma assinatura com estado pode ter
  apenas 548 bytes quando o assinante consegue armazenar e atualizar um contador
  de forma confiável. Assinaturas sem estado (stateless) sob a mesma chave
  pública têm 5.777 bytes e não precisam de contador. O caminho com estado pode
  permitir falsificações quando qualquer chave de uso único assina duas
  mensagens diferentes.

  Dustin Ray, da Anchorage, [argumentou][stateful ml] que depender de um
  contador não combina com os assinantes do Bitcoin. Os assinantes copiam e
  restauram estado o tempo todo: uma segunda máquina, uma restauração da nuvem,
  uma máquina virtual clonada, a mesma seed em dois dispositivos ou uma falha
  entre assinar e salvar o contador. A alternativa sem estado só resolve isso
  quando a carteira sabe que seu estado sumiu ou está errado. Uma carteira clonada tem estado,
  mas pode ser o estado errado. Como a assinatura com estado é mais barata, Ray
  espera que as carteiras a usem, inclusive softwares que não deveriam. Ray
  preferiria ver o esforço ir para assinaturas sem estado menores, mas depois
  [escreveu][ray stateful] que os nós LN que já tratam um retrocesso de estado
  como fatal são os usuários certos para a assinatura com estado.
  Em uma discussão anterior, Pieter Wuille [escreveu][wuille backup] que a
  assinatura com estado não serve para a grande maioria das carteiras,
  descreveu o projeto da [Newsletter #435][news435 design] como uma "migração
  para a secp521r1, com backups SHRINCS", e não se opôs a abandonar o caminho
  com estado, mas também considerou defensável mantê-lo.

  Jonas Nick [respondeu][nick stateful] a Ray que o caminho com estado pode
  tornar a [assinatura com limite][topic threshold signature] muito mais
  prática. Um [protótipo][shrincs mpc] de Paul Gerhart produziu uma assinatura
  sem estado em conjunto entre quatro participantes em 152 segundos,
  presumindo que pelo menos três sejam honestos. Nick não conhece nenhum
  protocolo sem estado prático com segurança contra uma maioria desonesta tanto
  na geração de chaves quanto na assinatura.

  arbedout [descreveu][crabs del] o CRABS, um projeto que permite que grupos
  escolhidos de assinantes produzam uma assinatura SHRINCS comum sob uma única
  chave pública, sem mudança na verificação. Ele se baseia em um esquema
  anterior que precisa de um distribuidor confiável (trusted dealer) para
  entregar o material das chaves, e substitui esse distribuidor por computação
  multipartidária durante a configuração das chaves, para que a assinatura com
  estado do dia a dia continue relativamente barata. O trabalho atual presume
  uma maioria honesta durante essa configuração, e o post não considera
  resolvida a recuperação sem estado.
  Um esquema [relacionado][prawns reply] de assinatura com limite para
  assinaturas baseadas em hash, o [PRAWNS][prawns paper], permite que qualquer
  quórum autorizado assine usando o mesmo conjunto de chaves de uso único, em
  vez de preparar chaves separadas para cada grupo, mas exige que quaisquer dois
  quóruns tenham pelo menos um assinante honesto em comum, para evitar a
  reutilização de chaves.

  Faycal [descreveu][faycal del] uma reorganização da estrutura interna das
  assinaturas sem estado do SHRINCS que as deixa cerca de 11% menores (5.131
  bytes em vez de 5.777), reduzindo também um pouco o trabalho necessário para
  gerar chaves, assinar e verificar. Uma análise de segurança completa da
  mudança ainda não foi feita.

  Uma chave SHRINCS restaurada de um backup [só consegue gerar][fruits del] as
  assinaturas sem estado maiores, de 5.777 bytes, já que o contador de
  assinaturas não pode ir para o backup.
  Sjors Provoost [postou][sjors sub] um rascunho de subcontas de recuperação,
  para que uma mesma seed mantenha um caminho com estado depois de uma
  restauração. Um dispositivo restaurado assina com estado apenas em uma nova
  subconta própria e assina sem estado em todas as outras.

- **Descriptors `mr()` para pay-to-merkle-root:** Jean Pablo [postou][mr ml] um
  [rascunho de BIP][mr bip] para um
  [descriptor de script de saída][topic descriptors] `mr()` para o P2MR da
  [BIP360][]. Ele recebe uma árvore de scripts da [BIP386][] e nenhuma chave
  interna, e a raiz de merkle é o programa de witness. Uma árvore pode ter uma
  única folha (leaf), porque a [BIP360][] deixou de tornar gastável por qualquer
  um uma árvore de profundidade zero. A [BIP386][] não tem sintaxe para versões
  de leaf diferentes da padrão (`0xc0`), então descrever as leaves `0xc2` dos
  rascunhos da Waystone ou da Hashstone exigirá uma extensão. José Airosa
  [respondeu][airosa mr] com um
  rascunho em que os tipos de chave em uma leaf determinam sua versão, de modo
  que uma leaf com uma chave SHRINCS usa uma versão diferente de uma com apenas
  chaves secp256k1.

  Jean Pablo também [postou][p2mr psbt del] um [rascunho de BIP][p2mr psbt bip]
  separado que acrescenta campos de [PSBT][topic psbt] para scripts de leaf e
  assinaturas P2MR, depois de descobrir que vários parsers existentes rejeitam
  algumas entradas P2MR transportadas nos campos do taproot. O rascunho cobre
  apenas chaves x-only de 32 bytes.

- **A urgência de abandonar a secp256k1:** Tim Ruffing [postou][ruffing urgent]
  no Delving Bitcoin uma defesa de que o Bitcoin abandone rapidamente a
  secp256k1, depois que dois laboratórios de IA disseram ter encontrado
  fraquezas em criptografia amplamente usada, sem publicar detalhes (veja a
  [Newsletter #435][news435 design]). Ruffing considera plausível que exista um
  ataque grave que não precise de computador quântico, que ele possa melhorar e
  que talvez exija uma grande computação apenas uma vez, depois da qual quebrar
  cada chave seria barato. Se quebrar uma chave também for rápido, esconder uma
  chave pública atrás de um hash pode não ajudar, porque um atacante poderia
  derivar a chave privada antes de o gasto ser confirmado. Ruffing também
  escreveu que a primeira evidência pública de um ataque assim pode ser seu uso
  contra chaves reais.
  Pieter Wuille [concordou][wuille urgent], ressaltando que qualquer ataque mais
  rápido que os melhores ataques genéricos significaria que as curvas elípticas
  têm uma estrutura explorável, então ataques melhores provavelmente viriam em
  seguida. Sjors Provoost [não se convenceu][provoost urgent] de que as
  declarações públicas exijam uma ação rápida.

- **Delegação entre entradas, compressão de script e `SIGHASH_NOFEE`:** Jeremy
  Rubin fez várias propostas adicionais, pensadas para melhorar o gerenciamento
  do espaço em blocos e das taxas com esquemas de assinatura maiores.

  - *Delegação de entradas:* Rubin [propôs][cisa ml], em um [rascunho de
    BIP][cisa bip], permitir que uma entrada P2MR autorize outras na mesma
    transação, para que uma assinatura pós-quântica grande não precise ser
    repetida em cada entrada.
    Depois, Rubin [batizou][rubin cigar] a técnica de Cross Input Grouped
    Authentication Reuse (CIGAR). Entradas sem relação entre si, como as de um
    coinjoin, não podem compartilhar uma assinatura. Abubakar Sadiq Ismail
    [respondeu][ismail cisa] que, na forma mais simples, gastar dessa maneira
    pode permitir que outros liguem as saídas de uma carteira, inclusive as
    ainda não gastas, e Rubin esboçou uma versão especulativa que usaria provas
    de conhecimento zero para esconder qual entrada autoriza a outra.

  - *Compressão:* Rubin [propôs][compress ml] a compressão LZ4 opcional dos
    scripts de tapleaf em uma witness P2MR, e a propôs agora porque ela é mais
    eficiente como parte de uma mudança de tipo de saída do que como uma
    versão de leaf posterior.

  - *NOFEE:* Rubin também [propôs][nofee del] que as assinaturas se
    comprometam explicitamente com a taxa da transação por padrão, com uma flag
    de hash de assinatura (sighash) `SIGHASH_NOFEE` para manter o
    comportamento atual. Rubin argumentou que isso torna mais seguras tanto as
    assinaturas anyone-can-pay quanto o tratamento de taxas pelas carteiras, e
    que funciona com [âncoras efêmeras][topic ephemeral anchors].

## Lançamentos e candidatos a lançamento

_Novos lançamentos e candidatos a lançamento para projetos populares de
infraestrutura do Bitcoin. Considere atualizar para os novos lançamentos ou
ajudar a testar candidatos a lançamento._

- [Bitcoin Core 32.2][], [31.4][Bitcoin Core 31.4] e [30.6][Bitcoin Core 30.6]
  são lançamentos de manutenção da implementação predominante de full node. Os
  três incluem uma continuação da correção da vulnerabilidade de esgotamento de
  memória descrita na [Newsletter #429][news429 tcp]. Em algumas plataformas,
  dados urgentes de TCP de um peer ainda podiam fazer um nó verificar
  repetidamente uma conexão ociosa. A versão 32.2 também corrige um bug que
  podia exigir uma reindexação completa em nós podados (pruned) que usam o
  [assumeUTXO][topic assumeutxo] com `-blockfilterindex` ou `-coinstatsindex`
  (veja a [Newsletter #435][news435 index]). Ela reduz o uso de memória para
  witnesses de transações (veja a [Newsletter #434][news434 witness]) e
  restaura o [PSBT][topic psbt]v0 para transações não assinadas e aumentos de
  taxa exportados da GUI. Softwares de assinatura externos configurados com
  `-signer` ainda precisam dar suporte ao PSBTv2 (veja a
  [Newsletter #430][news430 psbt]).

- [Core Lightning 26.12][] é um lançamento principal (major) desta popular
  implementação de nó LN. Ele acrescenta o comando
  `lightning-hsmtool recoverhtlc` para ajudar os usuários a recuperar saídas
  [HTLC][topic htlc] depois de perder o estado do canal (veja a
  [Newsletter #432][news432 recoverhtlc]). Um novo parâmetro `maxparts` do
  `xpay` limita quantas partes de um
  [pagamento multipath][topic multipath payments] podem estar em trânsito ao
  mesmo tempo. O lançamento também corrige vulnerabilidades em
  [splicing][topic splicing], [dual funding][topic dual funding] e controles de
  acesso. A versão 26.06.11 foi a primeira da série 26.06 a incluir as mesmas
  correções de segurança; a 26.06.12, descrita abaixo, é agora a mais nova. O
  projeto recomenda fortemente a atualização.

- [Core Lightning 26.12.1][] e [26.06.12][Core Lightning 26.06.12] são
  lançamentos de manutenção que corrigem dois problemas ao reiniciar um nó. Se
  um canal fechado ainda estava sendo resolvido onchain, o nó podia consumir
  memória e tempo de CPU excessivos e parar de responder. Um canal aberto com o
  protocolo original de financiamento único (single-funded) podia continuar
  inutilizável se a primeira mensagem `channel_ready` do peer chegasse depois da
  reinicialização e a transação de financiamento fosse antiga demais para a
  nova varredura (rescan) da inicialização. Os dois problemas se resolvem na
  primeira reinicialização depois da atualização, sem alterações manuais no
  banco de dados.

- [Eclair v0.14.10][] é um lançamento de segurança desta implementação de nó
  LN. Um peer responsável por pagar as taxas da transação de commitment podia
  explorar um estouro de inteiro (integer overflow) para fazer o Eclair aceitar
  um HTLC de valor maior que a capacidade do canal. Depois que o Eclair revogava
  seu commitment anterior, ele ficava sem uma transação de commitment válida com
  a qual reivindicar seu saldo onchain. O saldo negativo gravado no banco de
  dados do canal também impedia o Eclair de reiniciar. Um estouro separado
  podia fazer um [nó trampoline][topic trampoline payments] abrir ou fazer
  [splice][topic splicing] de um canal com uma carteira a jusante para um
  pagamento que ele não conseguia encaminhar, deixando os HTLCs de entrada
  pendentes até que o peer a montante fechasse o canal à força. O lançamento
  também corrige um estouro na construção interativa de transações. O projeto
  recomenda fortemente a atualização.

- [LND v0.22.0-beta][] é um lançamento principal desta popular implementação de
  nó LN. Nós que usam o backend SQL nativo do LND agora podem optar por receber
  pagamentos por meio de [ofertas BOLT12][topic offers] (veja a
  [Newsletter #435][news435 offers]). O LND ainda não consegue pagar ofertas.
  Todos os nós SQL nativos precisam de duas novas tabelas, `offers` e
  `bolt12_invoices`, mesmo com as ofertas desativadas. Operadores que pulam as
  migrações automáticas precisam criar as duas tabelas antes de iniciar o LND.
  Nós SQL nativos [não podem fazer downgrade com segurança][lnd 0.22 database]
  para a 0.21.x. Separadamente, novas carteiras onchain podem usar SQLite ou
  PostgreSQL diretamente. O LND não consegue converter automaticamente carteiras
  key-value existentes para esse formato. Agora os dois peers precisam dar
  suporte a [anchor outputs][topic anchor outputs] para abrir um canal (veja a
  [Newsletter #434][news434 anchors]). Os canais existentes com static remote
  key e os legados continuam utilizáveis.

- [Rust Bitcoin 0.32.103][] é um lançamento de manutenção desta biblioteca para
  trabalhar com estruturas de dados do Bitcoin. Quando uma transação coinbase
  inclui um compromisso de witness, a biblioteca agora verifica o valor
  reservado de witness de 32 bytes exigido pela [BIP141][], mesmo que nenhuma
  outra transação do bloco use [segwit][topic segwit] (veja a
  [Newsletter #408][news408 witness]). Ela também corrige o cálculo da
  dificuldade quando o último bloco de um período de ajuste tem um timestamp
  anterior ao do primeiro.

- [BTCPay Server 2.5.1][] é um lançamento de manutenção deste processador de
  pagamentos auto-hospedado. Para executar um relatório embutido, usuários e
  chaves de API agora precisam de permissão para os dados subjacentes, além da
  permissão para ver relatórios. Os comerciantes devem revisar os papéis e as
  chaves de API que usam para relatórios. A Greenfield API retém o preimage de
  cada fatura LN até que ela seja paga. Ao criar faturas, o BTCPay
  Server agora ignora URLs de notificação fornecidas por Pay Buttons ou por
  requisições não autenticadas à sua API compatível com o BitPay. Os
  comerciantes que dependem dessas notificações devem usar webhooks da loja ou
  autenticar suas requisições à API do BitPay.

## Mudanças notáveis em código e documentação

_Mudanças recentes notáveis no [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement
Proposals (BIPs)][bips repo], [Lightning BOLTs][bolts repo],
[Lightning BLIPs][blips repo], [Bitcoin Inquisition][bitcoin inquisition
repo] e [BINANAs][binana repo]._

- [Bitcoin Core #37036][] corrige um bug que podia fazer senhas de carteira e
  chaves privadas serem gravadas no `debug.log`. Desde o Bitcoin Core 32.1, o
  `bitcoin-cli` usa comunicação entre processos (IPC) por padrão quando o nó é
  iniciado com `-ipcbind` (veja a [Newsletter #399][news399 ipc]). Antes,
  ativar o log de trace para IPC registrava o conteúdo de toda requisição e
  resposta, incluindo senhas passadas ao RPC `walletpassphrase` e chaves
  privadas passadas ao RPC `signrawtransactionwithkey`. O Bitcoin Core agora
  registra apenas o tipo de cada chamada IPC. Configurações genéricas de
  diagnóstico como `-debug=1 -loglevel=trace` também ativavam esse log, então
  quem executou o `bitcoin-cli` via IPC com elas deve procurar segredos no
  `debug.log` antes de compartilhá-lo.

- [Bitcoin Core #36481][] adiciona um RPC `rebroadcastwallettx` que permite aos
  usuários retransmitir manualmente uma transação não confirmada da carteira
  informando seu txid. Os usuários também podem clicar com o botão direito em
  uma transação na GUI e selecionar *Rebroadcast transaction*. Antes,
  retransmitir uma transação manualmente exigia obter sua representação
  hexadecimal bruta e passá-la ao RPC `sendrawtransaction`. A retransmissão pode
  [revelar][topic transaction origin privacy] aos peers que o nó pertence ao
  remetente ou ao destinatário da transação (veja a
  [Newsletter #434][news434 rebroadcast]).

- [BIPs #2389][] atualiza a [BIP375][], que especifica como enviar
  [pagamentos silenciosos][topic silent payments] usando [PSBTs][topic psbt]
  (veja a [Newsletter #337][news337 bip375]), para permitir `SIGHASH_DEFAULT` em
  entradas [taproot][topic taproot]. Antes, a BIP375 exigia que todas as
  entradas usassem `SIGHASH_ALL` para impedir alterações posteriores nas
  entradas ou saídas da transação que pudessem invalidar os scripts de saída de
  pagamento silencioso calculados. O `SIGHASH_DEFAULT` do taproot oferece as
  mesmas garantias e economiza um byte por assinatura. A especificação também
  esclarece que os assinantes devem verificar o tipo de sighash das assinaturas
  existentes, além do campo `PSBT_IN_SIGHASH_TYPE`.

- [Core Lightning #9846][] traz dezenas de correções das versões 26.12 e
  26.06.11 para o branch master, incluindo duas relacionadas à aplicação
  onchain. Uma corrige um bug que fazia o CLN fornecer
  [watchtowers][topic watchtowers] com
  [transações de penalidade][topic ln-penalty] inválidas quando as contrapartes
  do canal especificavam valores de `to_self_delay` diferentes. Outra garante
  que o CLN continue monitorando saídas [HTLC][topic htlc] enviadas no
  fechamento unilateral de um peer mesmo quando recuperá-las custaria mais em
  taxas do que valem. Se o peer reivindicar uma dessas saídas, o CLN pode
  extrair o preimage e usá-lo para liquidar o HTLC de entrada correspondente.

- [LDK #5847][] corrige um vazamento de privacidade que permitia a um peer
  determinar se um nó tinha um determinado
  [canal não anunciado][topic unannounced channels]. Antes, quando um peer
  enviava uma mensagem `channel_update` com um ID de canal curto (SCID)
  desconhecido, o LDK a ignorava em silêncio. No entanto, se o SCID
  correspondesse a um canal não anunciado e o remetente não fosse sua
  contraparte, o LDK devolvia uma mensagem de erro contendo o ID completo do
  canal. Agora o LDK ignora os dois casos em silêncio. O LDK já havia corrigido
  um vazamento de privacidade semelhante no encaminhamento de
  [mensagens onion][topic onion messages] (veja a
  [Newsletter #429][news429 ldk5314]).

- [LDK #5248][] e [LND #11778][] melhoram o tratamento de saltos fictícios
  (dummy hops) em [caminhos de pagamento cegos][topic rv routing]. Os
  recebedores podem acrescentar saltos fictícios para ocultar sua distância até
  o nó de introdução (veja a [Newsletter #389][news389 dummy]). O LDK agora
  preenche os payloads de todos os saltos intermediários até o mesmo comprimento
  antes de criptografá-los, impedindo que os pagadores usem diferenças no
  comprimento do payload para distinguir saltos fictícios de reais. O LDK já
  havia corrigido um vazamento de privacidade semelhante que afetava
  [mensagens onion][topic onion messages] (veja a
  [Newsletter #427][news427 dummy]). Separadamente, o LND agora define em zero
  as taxas de encaminhamento dos saltos fictícios. Antes, os pagadores pagavam
  taxas adicionais por esses saltos, que os recebedores retinham como pagamento
  a mais.

- [LND #11739][] adiciona a opção de configuração
  `invoices.usestatuspendingsettle` para expor, pela interface RPC, o novo
  estado `PENDING_SETTLE` de fatura e de [HTLC][topic htlc] e o estado `FAILED`
  de HTLC (veja a [Newsletter #432][news432 settle]). Para manter a
  compatibilidade com aplicações existentes, a opção fica desativada por padrão.
  Em vez disso, o LND informa faturas e HTLCs com liquidação pendente como
  `ACCEPTED` e HTLCs que falharam como `CANCELED`. O RPC
  `SubscribeSingleInvoice` também pula as atualizações intermediárias de
  liquidação pendente, a menos que a opção esteja ativada.

- [LND #10889][] remove a flag `--sat_per_byte` do `lncli`, que foi
  descontinuada na versão 0.13.0 em favor de `--sat_per_vbyte`. Os RPCs
  `SendCoins`, `SendMany`, `OpenChannel`, `OpenChannelSync`, `CloseChannel` e
  `BumpFee` agora retornam um erro se o campo `sat_per_byte` for definido com um
  valor diferente de zero. As aplicações devem usar `sat_per_vbyte`. Os dois
  campos já expressavam taxas em sat/vbyte, então não é necessária nenhuma
  conversão numérica.

- [LND #10584][] e [#11786][lnd #11786] melhoram a interoperabilidade de
  [PSBT][topic psbt]. O primeiro permite que o RPC `FinalizePsbt` use caminhos de
  derivação da [BIP32][] para assinar entradas que gastam saídas não rastreadas
  no banco de dados de UTXOs da carteira, como saídas
  [multisig][topic multisignature] P2WSH. O RPC `SignPsbt` agora verifica todos
  os caminhos de derivação associados a cada entrada e evita adicionar
  assinaturas duplicadas. O segundo corrige um bug no LND v0.22.0-beta em que o
  RPC `FundPsbt` invertia a ordem dos bytes do fingerprint da chave mestra em
  saídas de troco [taproot][topic taproot] recém-criadas, o que podia impedir
  assinantes externos de reconhecê-las como troco.

- [LND #11883][] corrige um bug em que um peer que parava de responder a
  consultas de gossip sem se desconectar podia travar a sincronização inicial de
  [anúncios de canal][topic channel announcements]. Enquanto esperava a
  sincronização terminar, o LND não pedia atualizações de informações de
  roteamento a outros peers até a próxima tentativa de sincronização agendada,
  até uma hora depois por padrão. Agora o LND passa para outro peer elegível se
  uma consulta não progride por cinco minutos. O LND já havia corrigido um
  problema semelhante envolvendo respostas inválidas ou grandes demais (veja a
  [Newsletter #425][news425 gossip]).

{% include snippets/recap-ad.md when="2027-01-05 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="37036,36481,2389,9846,5847,5248,11778,11739,10889,10584,11786,11883" %}
[jp frost ml]: https://groups.google.com/g/bitcoindev/c/oNNtHhP3X58
[jp frost delving]: https://delvingbitcoin.org/t/bip-draft-psbt-fields-for-bip-445-frost-signing/3720
[jp frost bip]: https://github.com/jeanpablojp/bips/blob/frost-psbt/bip-frost-psbt.mediawiki
[news435 frost]: /pt/newsletters/2026/12/11/#bips-2070
[licash del]: https://delvingbitcoin.org/t/licash-ecash-with-a-unilateral-exit-to-bitcoin/3742
[licash paper]: https://github.com/lichenbtc-org/licash/blob/5c81a14307ae131188163e97e212a219792b5b9e/paper/licash.pdf
[licash repo]: https://github.com/lichenbtc-org/licash
[babe del]: https://delvingbitcoin.org/t/variable-payout-amounts-for-babe-as-applied-to-lichen/2963
[news428 lichen]: /en/newsletters/2026/10/23/#trust-minimized-exits-from-a-single-issuer-layer-2
[pqsb del]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228
[pqsb paper]: https://github.com/EspressoSystems/PQSB/blob/main/Paper/introspection-pqsb.pdf
[pqsb repo]: https://github.com/EspressoSystems/PQSB
[pqsb stopgap]: https://delvingbitcoin.org/t/practical-quantum-safe-bitcoin/3228/3
[news386 hash sigs]: /en/newsletters/2026/01/02/#hash-based-signatures-for-bitcoin-s-post-quantum-future
[news396 binohash]: /en/newsletters/2026/03/13/#collision-resistant-hash-function-for-bitcoin-script
[witproof ml]: https://groups.google.com/g/bitcoindev/c/TRghxgpNc94
[witproof bip]: https://github.com/jeanpablojp/bips/blob/witness-inclusion-proofs/bip-witness-inclusion-proofs.md
[witproof del]: https://delvingbitcoin.org/t/witness-transaction-inclusion-proofs-keeping-one-format/3886

[p521 del]: https://delvingbitcoin.org/t/exploring-p-521-for-bitcoin-bip-32-schnorr-and-musig2/3723
[p521 ml]: https://groups.google.com/g/bitcoindev/c/jDDOx4V9ABo/m/5tt6zdJGCQAJ
[bip c2]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md
[waystone draft]: https://github.com/BitcoinWaystone/bips/pull/2
[wayscript draft]: https://github.com/BitcoinWaystone/bips/pull/1
[p521 draft]: https://github.com/BitcoinWaystone/bips/pull/3
[checksigmux]: https://github.com/pqc-workgroup/CHECKSIGMUX/blob/ae38afd094107eb123dd9c947f541d47a7c3be413029e9520d0975c62ff2df18/leaf-version-0xc2.mediawiki
[waystone post]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789#p-10792-proposal-2
[bip c2 assume]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#implementation-assumption
[bip c2 ref]: https://github.com/bitcoin-hashstone/bips/blob/hashstone/bip-tapscript-c2.md#reference-implementation
[news434 gsr]: /pt/newsletters/2026/12/04/#tapleaf-0xc2-e-a-grande-restauracao-do-script
[ev gh]: https://github.com/bitcoin-hashstone/bips/pull/4#discussion_r5104494375
[bip363]: https://github.com/bitcoin/bips/pull/2407
[news421 shrincs]: /en/newsletters/2026/09/04/#shrincs-draft-bip
[news434 shrincs]: /pt/newsletters/2026/12/04/#analise-de-seguranca-do-shrincs
[stateful ml]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/gbqnFpM7AAAJ
[ray stateful]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/P8TpxbtdAAAJ
[wuille backup]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338/225
[nick stateful]: https://groups.google.com/g/bitcoindev/c/4jDUWQndNT8/m/5SllAiroAAAJ
[shrincs mpc]: https://github.com/pGerhart/SHRINCS-MPC
[crabs del]: https://delvingbitcoin.org/t/crabs-an-idea-for-dealerless-coalition-signatures-for-shrincs/3754
[prawns reply]: https://delvingbitcoin.org/t/crabs-an-idea-for-dealerless-coalition-signatures-for-shrincs/3754/4
[prawns paper]: https://eprint.iacr.org/2026/2142
[faycal del]: https://delvingbitcoin.org/t/reducing-the-stateless-shrincs-signature-size-constructions-trade-offs-and-open-research/3454#p-9767-h-11-mixed-layers-646-bytes-smaller-and-lower-across-all-measured-costssup2sup-2
[fruits del]: https://delvingbitcoin.org/t/deriving-shrincs-keys-from-a-bip39-seed-phrase/3583
[sjors sub]: https://delvingbitcoin.org/t/shrincs-subaccounts-for-stateful-signatures-after-a-seed-restore/3666
[mr ml]: https://groups.google.com/g/bitcoindev/c/4SIcEyQyOAM/m/ksuWaKLbCAAJ
[airosa mr]: https://groups.google.com/g/bitcoindev/c/4SIcEyQyOAM/m/xqbaWWmZCQAJ
[mr bip]: https://github.com/jeanpablojp/bips/blob/mr-descriptors/bip-mr.mediawiki
[p2mr psbt del]: https://delvingbitcoin.org/t/bip-draft-p2mr-fields-for-psbt/4051
[p2mr psbt bip]: https://github.com/jeanpablojp/bips/blob/00c46952accbf8228766054ecb7c7bf4f3bf8a46/bip-p2mr-psbt.mediawiki
[ruffing urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588
[wuille urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588/29
[provoost urgent]: https://delvingbitcoin.org/t/why-bitcoin-needs-to-move-off-secp256k1-quickly/3588/85
[news435 design]: /pt/newsletters/2026/12/11/#projeto-para-uma-atualizacao-criptografica-do-bitcoin
[waystone tripwire]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789#p-10792-tripwire-1
[hashstone del]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835
[hashstone philosophy]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-philosophy-1
[hashstone hybrid]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-familiar-verification-opcodes-5
[hashstone k1]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835#p-10999-standalone-secp256k1-4
[fog waystone]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980#p-11595-waystone-1
[fog hashstone]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980#p-11595-hashstone-2
[poinsot p521]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/37
[poinsot sham]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/35
[towns wallets]: https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789/143
[fog reply]: https://delvingbitcoin.org/t/waystone-in-the-fog-of-war/3980/2
[gm risk]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/72
[mc keys]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/103
[gm spend]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/118
[hugo hs]: https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835/178
[jordi del]: https://delvingbitcoin.org/t/is-public-key-confidentiality-desirable-important-or-even-possible/3802
[shinobi del]: https://delvingbitcoin.org/t/querying-for-balances-without-public-keys/3858
[bb beyond]: https://delvingbitcoin.org/t/hashcover-and-beyond-a-three-tier-path-with-shrincs-bigger-curves-and-tripwires/3567
[freestone del]: https://delvingbitcoin.org/t/freestone-opt-in-tripwire-per-leaf-on-top-of-hashstone/3953
[stonehedge del]: https://delvingbitcoin.org/t/stonehedge-secp256k1-on-waystone-with-spend-time-optional-tripwire/3838
[utxo del]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995
[scram del]: https://delvingbitcoin.org/t/the-need-for-an-expectation-of-ecc-disabling-in-new-output-types/3485/100
[utxo reply]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995/8
[utxo rubin]: https://delvingbitcoin.org/t/implementing-opt-in-tripwire-via-utxo-existence-op-utxoexists-canary-outpoints/3995/10
[hashcover del]: https://delvingbitcoin.org/t/hashcover-safeguard-ecc-break-with-mimimal-change/3559
[qr workshop]: /en/workshops/#wallet-workshop
[bitcoin park]: https://bitcoinpark.com/
[qr workshop form]: https://docs.google.com/forms/d/e/1FAIpQLSch2rngo9uDuupxGNVKRrQDpESzTjcipPkNXv5dhk0JeKwGPQ/viewform
[waystone updates]: https://delvingbitcoin.org/t/waystone-updates/4108
[towns stack]: https://github.com/bitcoin-hashstone/bips/pull/4#discussion_r5042112927
[panic news]: https://libbitcoin.org/news/#2026-12-22-panic-and-hashstone-unified
[reg del]: https://delvingbitcoin.org/t/regscript-a-formally-verified-register-based-bitcoin-script-upgrade-for-post-quantum-signatures/4052
[reg ml]: https://groups.google.com/g/bitcoindev/c/KV95p3uu6xY/m/liVW-F8gCgAJ
[cisa ml]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/zOA5RVkgCgAJ
[ismail cisa]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/LoV7-BbpCAAJ
[cisa bip]: https://github.com/bitcoin/bips/pull/2435
[rubin cigar]: https://groups.google.com/g/bitcoindev/c/56J0xa4Ly20/m/boDIHhcWAwAJ
[gold del]: https://delvingbitcoin.org/t/golditree-a-modular-non-coercive-soft-fork-proposal-for-hardening-bitcoin-cryptography-6-draft-bips-bip-54/3663
[gold site]: https://golditree.org/
[compress ml]: https://groups.google.com/g/bitcoindev/c/hA9Jr9Ak2sk/m/1gaRjOunCgAJ
[nofee del]: https://delvingbitcoin.org/t/sighash-nofee-safer-signatures-in-a-pqai-world/3916
[Bitcoin Core 32.2]: https://bitcoincore.org/bin/bitcoin-core-32.2/
[Bitcoin Core 31.4]: https://bitcoincore.org/bin/bitcoin-core-31.4/
[Bitcoin Core 30.6]: https://bitcoincore.org/bin/bitcoin-core-30.6/
[Core Lightning 26.12]: https://github.com/ElementsProject/lightning/releases/tag/v26.12
[Core Lightning 26.12.1]: https://github.com/ElementsProject/lightning/releases/tag/v26.12.1
[Core Lightning 26.06.12]: https://github.com/ElementsProject/lightning/releases/tag/v26.06.12
[Eclair v0.14.10]: https://github.com/ACINQ/eclair/releases/tag/v0.14.10
[LND v0.22.0-beta]: https://github.com/lightningnetwork/lnd/releases/tag/v0.22.0-beta
[lnd 0.22 database]: https://github.com/lightningnetwork/lnd/blob/v0.22.0-beta/docs/release-notes/release-notes-0.22.0.md#database
[Rust Bitcoin 0.32.103]: https://github.com/rust-bitcoin/rust-bitcoin/blob/bitcoin-0.32.103/bitcoin/CHANGELOG.md
[BTCPay Server 2.5.1]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.1
[news408 witness]: /en/newsletters/2026/06/05/#rust-bitcoin-6250
[news429 tcp]: /en/newsletters/2026/10/30/#bitcoin-core-36665
[news430 psbt]: /en/newsletters/2026/11/06/#bitcoin-core-36539
[news432 recoverhtlc]: /en/newsletters/2026/11/20/#core-lightning-9730
[news434 anchors]: /pt/newsletters/2026/12/04/#lnd-11422
[news434 rebroadcast]: /pt/newsletters/2026/12/04/#vinculando-enderecos-a-nos-por-meio-da-retransmissao-da-carteira
[news434 witness]: /pt/newsletters/2026/12/04/#bitcoin-core-36895
[news435 index]: /pt/newsletters/2026/12/11/#bitcoin-core-36948
[news435 offers]: /pt/newsletters/2026/12/11/#lnd-11713
[LDK #5847]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5847
[LDK #5248]: https://git.rust-bitcoin.org/lightningdevkit/rust-lightning/pulls/5248
[news399 ipc]: /en/newsletters/2026/04/03/#bitcoin-core-32297
[news337 bip375]: /en/newsletters/2025/01/17/#bips-1687
[news429 ldk5314]: /en/newsletters/2026/10/30/#ldk-5314
[news389 dummy]: /en/newsletters/2026/01/23/#ldk-4152
[news427 dummy]: /en/newsletters/2026/10/16/#ldk-5087
[news432 settle]: /en/newsletters/2026/11/20/#lnd-11555
[news425 gossip]: /en/newsletters/2026/10/02/#lnd-11173
