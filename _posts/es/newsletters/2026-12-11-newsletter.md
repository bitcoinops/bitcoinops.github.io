---
title: 'Newsletter Bitcoin Optech #435'
permalink: /es/newsletters/2026/12/11/
name: 2026-12-11-newsletter-es
slug: 2026-12-11-newsletter-es
type: newsletter
layout: newsletter
lang: es
---
El newsletter de esta semana resume un diseño propuesto para una actualización
criptográfica de Bitcoin, describe un borrador de BIP que define una forma
canónica para los descriptores de script de salida, enlaza a un borrador de BIP
sobre los mensajes que intercambian las billeteras y los dispositivos de firma
de hardware, y se hace eco de una propuesta de protocolo que permite a los
mineros domésticos minar directamente contra su propio nodo de Bitcoin Core.
También se incluyen nuestras secciones habituales con cambios recientes en
servicios y software cliente, resúmenes de preguntas y respuestas populares de
Bitcoin Stack Exchange, anuncios de nuevos lanzamientos y versiones candidatas,
y descripciones de cambios notables en software popular de infraestructura de
Bitcoin.

## Noticias

- **Diseño para una actualización criptográfica de Bitcoin:** Antoine Poinsot
  [publicó][ap crypto] en Delving Bitcoin un diseño de alto nivel para un nuevo
  tipo de salida, elaborado por un grupo de diez desarrolladores que se
  proponen producir borradores de BIP con código. La publicación sigue a la
  declaración de la semana pasada en la que desarrolladores priorizaron las
  firmas [poscuánticas][topic quantum resistance] (ver el
  [Newsletter #434][news434 statement]), pero la preocupación inmediata no son
  las computadoras cuánticas. Anthropic y OpenAI [afirmaron][ai statement] que,
  al probar modelos de IA aún no lanzados, sus investigadores habían
  encontrado debilidades en las matemáticas que sustentan algunas
  criptografías ampliamente utilizadas. No han publicado detalles y dijeron que
  las debilidades no son una amenaza inmediata para el público. Poinsot
  escribió que la confianza en la seguridad de secp256k1 parece estar
  erosionándose y que el diseño es coherente con las acciones de
  [Google][chrome p256] y [Microsoft][edge p256], que planean dejar de confiar,
  a más tardar el 15 de marzo de 2027, en las claves de autoridades de
  certificación que usan P-256, una curva diferente de 256 bits.

  El tipo de salida se compromete con la raíz de un árbol de Merkle de scripts
  similares a [tapscript][topic tapscript], como en el [BIP360][]
  pay-to-merkle-root (P2MR), y tiene dos versiones de hoja. El diseño las
  llama hojas de criptografía poscuántica (PQC) y hojas de criptografía de
  curva elíptica (ECC). Las hojas PQC requieren una firma de SHRINCS (ver el
  [Newsletter #421][news421 shrincs]), un esquema basado en hashes diseñado
  para depender únicamente de la seguridad de SHA256, ya sea solo o junto con
  una firma para la curva P-521 del NIST. Las hojas ECC verifican firmas P-521
  sin SHRINCS, lo que preserva las firmas pequeñas y la derivación de claves
  públicas al estilo de [BIP32][topic bip32] mientras las curvas elípticas
  sigan siendo seguras.

  En su primera publicación, el diseño no hacía ningún uso de secp256k1. Las
  primeras respuestas objetaron esto: James O'Beirne [dijo][jo secp] que
  muchos usuarios desconfiarían de migrar sin secp256k1. En respuesta, Poinsot
  [agregó][ap crypto update] opciones en ambas versiones de hoja que exigen una
  firma secp256k1 además de la firma P-521. Sigue sin haber una ruta de gasto
  solo con secp256k1, porque el diseño busca ofrecer formas de migrar fuera de
  secp256k1, y una ruta que dependa solo de ella iría en contra de ese
  objetivo. Kevin Loaec y otros [siguieron][kl alone] pidiendo una.

  Las hojas ECC podrían deshabilitarse mediante un soft fork posterior si los
  fondos que protegen corren riesgo inminente de robo, por lo que las
  billeteras deben dar a cada salida una ruta de gasto con SHRINCS. Un
  tripwire (ver el [Newsletter #412][news412 tripwire]) escribiría esa
  expectativa en el consenso al deshabilitar las hojas ECC en cuanto alguien
  produzca una firma para un punto P-521 de «nada bajo la manga» (NUMS, por
  nothing-up-my-sleeve), una clave pública generada de modo que nadie conozca
  su clave privada. La división en versiones de hoja sigue una
  [publicación][pw leaves] de Pieter Wuille un día antes, que sostenía que
  deshabilitar ECC es mucho más fácil de analizar cuando se aplica a hojas
  completas que a opcodes individuales.

  Muchas respuestas objetaron el tripwire obligatorio, que según Brandon Black
  [dijo][bb tripwire] era motivo suficiente para no migrar. Wuille
  [argumentó][pw tripwire] en otro hilo que el tripwire existe para que un soft
  fork posterior que deshabilite P-521 sea esperado y no confiscatorio. Wuille
  agregó que así SHA256 queda como el único supuesto criptográfico de largo
  plazo del diseño, y que un tripwire opcional no se adoptaría lo bastante como
  para preservar esa propiedad. Salvatore Ingala [sugirió][si optin] un
  tripwire opcional que las billeteras adopten por defecto, ya que optar por él
  no costaría nada adicional a los usuarios. Shinobi [objetó][sh consensus] que
  las reglas de consenso nunca se han usado para impedir que los usuarios
  creen scripts inseguros, a lo que Wuille [respondió][pw scale] que tales
  scripts amenazan a todo el ecosistema cuando se adoptan a gran escala.

  Otras respuestas cuestionaron si conviene cambiar el consenso antes de que se
  demuestre una ruptura, la elección de una curva del NIST y el costo de
  verificación de P-521, que Greg Sanders [estimó][gs p521 cost], a partir de
  cifras muy preliminares, en 3,6 veces el de secp256k1 por byte. Ava Chow
  [dudó][chow shrincs] de que una billetera restaurada desde un respaldo
  pudiera usar con seguridad las firmas con estado de SHRINCS, lo que dejaría a
  los usuarios con autocustodia con firmas sin estado unas diez veces más
  grandes. Entre las alternativas ofrecidas, Jesse Posner [sugirió][jp minimal]
  un primer soft fork con solo P2MR y SHRINCS, benthecarman
  [sugirió][btc opcodes] un opcode separado para cada esquema de firma más un
  opcode de tripwire opcional (luego [detallado][ec opcodes] por Erick
  Cestari), y Maxim Orlovsky [propuso][mo simple] conservar secp256k1 y agregar
  opcodes para SHRINCS y la curva decaf448 sin tripwire. La discusión seguía en
  curso al momento de escribir esto.

- **Borrador de BIP para descriptores canónicos:** Craig Raw
  [publicó][raw canon ml] en la lista de correo Bitcoin-Dev un [borrador de
  BIP][raw canon bip] que define una forma canónica para los [descriptores de
  script de salida][topic descriptors]. La forma canónica es una manera
  determinista de escribir un descriptor, de modo que copias que difieren solo
  en cómo están escritas produzcan la misma cadena y el mismo checksum de
  [BIP380][]. Raw señala que con frecuencia se pide a los usuarios comparar
  descriptores para comprobar que una billetera restaurada coincide con la
  original o que cada participante de un multisig tiene la misma billetera.
  Hoy, dos copias válidas de un descriptor pueden diferir en el marcador de
  derivación endurecida (`h` o `'`), en el uso de mayúsculas o minúsculas en el
  hexadecimal (`deadbeef` o `DEADBEEF`), o en el orden de las claves en
  `sortedmulti()` (que no afecta a los scripts producidos).

  La canonicalización cambia solo el texto y no deriva ninguna clave. Sus
  reglas incluyen escribir la derivación endurecida con `h` y el hexadecimal en
  minúsculas, y ordenar según su texto canónico los elementos cuyo orden no
  tiene significado, como las claves de `sortedmulti()` y `musig()`. Los
  parsers deben seguir aceptando descriptores en cualquier forma válida.

- **Borrador de BIP para mensajes de dispositivos de firma:** Pyth
  [publicó][pyth sme ml] en la lista de correo Bitcoin-Dev un [borrador de
  BIP][pyth sme bip] basado en una propuesta anterior para cargas útiles de
  firma por QR (ver el [Newsletter #408][news408 qr]). Define una codificación
  binaria para los mensajes que se intercambian un coordinador de billetera y
  un dispositivo de firma de hardware al obtener xpubs, registrar un
  [descriptor][topic descriptors], verificar direcciones y firmar
  [PSBTs][topic psbt]. Según Pyth, los formatos existentes no cubren
  [miniscript][topic miniscript], las políticas de billetera de [BIP388][],
  [MuSig2][topic musig] ni los [pagos silenciosos][topic silent payments]. La
  codificación ya no es específica de los códigos QR y puede usarse sobre
  cualquier transporte, como USB o NFC. Al borrador se le ha asignado el
  número BIP377, y Pyth busca comentarios y revisión.

- **Borrador de BIP para un protocolo de minería local:** mutatrum
  [publicó][loc stratum del] en Delving Bitcoin una propuesta de protocolo de
  minería local, llamado Stratum Local, para minar directamente a través de la
  interfaz IPC de minería de Bitcoin Core (ver el [Newsletter #310][news310
  ipc]) en una red de área local (LAN). La propuesta viene con un [borrador de
  BIP][loc stratum draft git], que no requiere un cambio de consenso, una
  [implementación de referencia][loc stratum ref git] y clientes para mineros
  [Bitaxe][loc stratum bitaxe git] y [Avalon][loc stratum ava git], estos
  últimos experimentales y sin probar en hardware.

  Según el autor, aunque cada protocolo de minería disponible resuelve un
  problema distinto, operar un minero doméstico en una LAN sigue siendo un
  problema abierto. [Stratum v2][topic pooled mining], al estar construido para
  funcionar con enlaces no confiables, requiere un handshake Noise para
  establecer sesiones entre minero y pool, lo cual, argumentó el autor, es
  innecesario cuando un minero se conecta a su propio nodo.

  La configuración propuesta requiere ejecutar un pequeño binario, llamado
  `sl-server`, que se conecta al IPC de minería de Bitcoin Core y escucha a los
  mineros en el puerto TCP 3332 (texto claro) o 4332 (TLS). El servidor Stratum
  Local decide los límites dentro de los cuales puede operar un minero. El nodo
  de Bitcoin Core, por su parte, fija los parámetros a seguir: punta de la
  cadena, selección de transacciones del mempool, recompensa total del bloque y
  peso reservado de la coinbase.

## Cambios en servicios y software cliente

*En esta sección mensual destacamos actualizaciones interesantes de billeteras
y servicios de Bitcoin.*

- **Ledger Bitcoin app 2.6.0 agrega la firma de mensajes BIP322:** La versión
  [2.6.0][ledger 2.6.0] de la app Bitcoin de Ledger agrega soporte para los
  mensajes firmados genéricos de [BIP322][topic generic signmessage], incluso
  para [pruebas de reservas][topic proof of reserves]. También
  [cambia][ingala nonces] sus sesiones de firma [MuSig2][topic musig] (ver el
  [Newsletter #292][news292 musig2]) para que los nonces puedan generarse antes
  de que se conozca la transacción.

- **Firmware Passport Core 2.4.0 agrega soporte de miniscript:** La
  [versión 2.4.0][passport 2.4.0] del firmware del dispositivo de firma de
  hardware Passport Core agrega soporte para registrar políticas de billetera
  [miniscript][topic miniscript] de segwit nativo, incluidas las que usa Liana,
  mostrando cada ruta de gasto en lenguaje sencillo para su revisión. También
  agrega la firma de mensajes [BIP322][topic generic signmessage] para
  direcciones [taproot][topic taproot].

- **Sparrow 2.5.7 agrega soporte de testnet5:** [Sparrow 2.5.7][sparrow 2.5.7]
  agrega soporte para [testnet5][topic testnet] y comprobaciones adicionales
  para [PSBTs][topic psbt] con salidas de [pagos silenciosos][topic silent
  payments], como rechazarlas cuando una entrada gasta una salida segwit de
  versión 2 o superior y aplicar siempre `SIGHASH_ALL` a sus entradas.

- **Floresta 0.10.0 agrega SwiftSync:** [Floresta v0.10.0][floresta v0.10.0]
  agrega [SwiftSync][topic swiftsync] con construcción del acumulador
  [Utreexo][topic utreexo] (ver el [Newsletter #423][news423 swiftsync]), lo
  que reduce los datos descargados durante la sincronización inicial cuando hay
  un archivo de pistas disponible. La versión también agrega soporte para
  conectarse a direcciones onion, habilita por defecto la autenticación de
  JSON-RPC y agrega comprobaciones de validación, entre ellas la aplicación
  obligatoria de los [timelocks relativos][topic timelocks] de BIP68.

- **Anuncio de Exnode:** Bruno Garcia [anunció][exnode delving] exnode, un nodo
  completo de Bitcoin experimental escrito en Elixir y construido sobre
  libbitcoinkernel de Bitcoin Core v32.1. Garcia lo describió como en su mayor
  parte generado por IA y no apto para producción, con el objetivo de
  experimentar y validar decisiones de arquitectura.

- **Anuncio del protocolo de coordinación multisig RoundTable:**
  [RoundTable][roundtable delving] es un protocolo para configurar billeteras
  multisig y firmar con ellas a través de relays de Nostr sin un servidor
  coordinador. La billetera de cada miembro reconstruye cada gasto a partir de
  su propia vista de la cadena antes de firmar. La [implementación de
  referencia][roundtable repo], una vista previa de investigación para fondos
  de prueba, admite billeteras P2WSH, [MuSig2][topic musig] y
  [FROST][topic threshold signature]. Para MuSig2 y FROST, los miembros
  publican nonces por adelantado para que los firmantes no necesiten estar en
  línea al mismo tiempo, un mecanismo que según el anuncio necesita más
  revisión.

## Preguntas y respuestas seleccionadas de Bitcoin Stack Exchange

*[Bitcoin Stack Exchange][bitcoin.se] es uno de los primeros lugares donde los
colaboradores de Optech buscan respuestas a sus preguntas---o cuando tenemos
unos momentos libres para ayudar a usuarios curiosos o confundidos. En esta
sección mensual destacamos algunas de las preguntas y respuestas más votadas
publicadas desde nuestra última actualización.*

{% comment %}<!-- https://bitcoin.stackexchange.com/search?tab=votes&q=created%3a1m..%20is%3aanswer -->{% endcomment %}
{% assign bse = "https://bitcoin.stackexchange.com/a/" %}

- [¿Debería una política de herencia con miniscript usar un timelock relativo o absoluto?]({{bse}}131127)
  LearnBitcoin recomienda un [timelock][topic timelocks] relativo porque gastar
  un UTXO de vuelta al mismo [descriptor][topic descriptors] reinicia su
  timelock, mientras que extender un timelock absoluto requiere mover todos los
  fondos a un nuevo descriptor y entregárselo a cada heredero. Señalan que
  [BIP68][] limita los timelocks relativos basados en altura a 65 535 bloques,
  unos 455 días, y sugieren usar la clave del titular como clave interna de
  [taproot][topic taproot] para que los gastos ordinarios usen el keypath y no
  revelen el script de herencia.

- [Respaldo de semilla con Shamir: ¿SLIP39 (Trezor) o dividir una semilla BIP39 en partes cifradas?]({{bse}}131155)
  LearnBitcoin señala que [SLIP39][] es un estándar con implementaciones
  independientes, y que cada parte incluye un identificador, un umbral, un
  índice y un checksum, de modo que los errores se detectan antes de combinar
  las partes. Un esquema propio depende de la herramienta que lo creó, y el
  reparto de secretos de Shamir simple sobre la entropía de [BIP39][] devuelve
  una semilla distinta, sin error, cuando se le da una parte incorrecta.

- [¿Es posible aceptar conexiones entrantes solo de nodos completos?]({{bse}}131062)
  LearnBitcoin responde que Bitcoin Core no tiene ninguna opción para rechazar
  pares entrantes según sus bits de servicio o su user agent, ambos elegidos
  por el propio par. Agregan que Bitcoin Core, por defecto, desconecta a
  cualquier par que le envíe un [filtro bloom][topic transaction bloom
  filtering], por lo que los pares con user agents de bitcoinj o Breadwallet
  que siguen conectados probablemente son rastreadores de la red (crawlers).

## Lanzamientos y versiones candidatas

_Nuevos lanzamientos y versiones candidatas de proyectos populares de
infraestructura de Bitcoin. Se recomienda actualizar a los nuevos
lanzamientos o ayudar a probar las versiones candidatas._

- [LDK v0.2.9][] es un lanzamiento de seguridad de la rama 0.2 de esta
  biblioteca para construir billeteras y aplicaciones compatibles con LN.
  Corrige dos vulnerabilidades que podrían permitir que un par de canal
  malicioso robe fondos. Ambas afectan a nodos con pares de canal no
  confiables, y la segunda afecta solo a nodos que aceptan splices iniciados
  por pares. En la primera, un par que transmitió una transacción de
  compromiso revocada podía luego confirmar una de sus [transacciones
  HTLC-timeout][topic htlc] gastando el HTLC con la preimagen del pago en lugar
  de usar la ruta de timeout. La firma de LDK en esa transacción, que LDK debe
  entregar de antemano a su par, también satisface la ruta de preimagen del
  script. LDK no reconocía el resultado como una transacción que debía
  [penalizar][topic ln-penalty], de modo que el par conservaba el valor de los
  HTLCs que había ofrecido. La segunda es la vulnerabilidad de
  [splicing][topic splicing] descrita en la sección de código notable más
  abajo. El lanzamiento también impide que un par queme valor del canal en
  comisiones en nodos que usan la función alfa de firma asíncrona de LDK, y
  corrige varios errores de DoS, incluidas las fallas de reinicio descritas más
  abajo. También corrige las evasiones de límites de HTLC descritas más abajo.

- [Eclair v0.14.9][] es un lanzamiento de seguridad de esta implementación de
  nodo LN. El proyecto recomienda encarecidamente actualizar. Corrige una
  [vulnerabilidad][eclair #3455] que podría permitir que un par de canal
  malicioso robe el valor de [HTLCs][topic htlc] pendientes. Si el par enviaba
  un mensaje `shutdown` mientras Eclair tenía HTLCs salientes sin firmar y
  luego se reconectaba, Eclair podía hacer fallar esos HTLCs de vuelta hacia el
  par aguas arriba y forzar el cierre sin almacenar la revocación por parte del
  par de su compromiso anterior. Si el par entonces transmitía ese compromiso
  revocado, Eclair no podía [penalizarlo][topic ln-penalty], y el par podía
  reclamar los HTLCs con sus preimágenes. El lanzamiento también incluye la
  corrección de [BOLT12][topic offers] descrita en la sección de código notable
  más abajo y corrige varios errores que permitían a un par detener el nodo,
  forzar el cierre de un canal o impedir que el nodo se reiniciara.

- [BTCPay Server 2.5.0][] es un nuevo lanzamiento de este procesador de pagos
  autoalojado. Elimina el soporte de [payjoin][topic payjoin] (ver la sección
  de código notable más abajo) y ahora exige al menos una confirmación antes de
  liquidar una factura pagada onchain, incluso para tiendas que antes aceptaban
  pagos sin confirmar. Elimina los backends de archivos de Amazon S3, Azure
  Blob Storage y Google Cloud Storage, por lo que los operadores que los usan
  deben mover los archivos existentes a almacenamiento local, y exige que los
  servidores anteriores a 2.0.0 actualicen primero a 2.0.x. También agrega
  fechas de vencimiento y restricciones de ruta opcionales para las claves de
  API, y endpoints de API para instalar y administrar plugins. Las notas de la
  versión informan que se cerraron 181 reportes de avisos de seguridad desde el
  lanzamiento anterior.

- [LDK v0.3-rc5][] es la quinta versión candidata de la próxima versión mayor
  de esta biblioteca, tras la candidata descrita en el
  [Newsletter #431][news431 ldk rc]. Incluye las correcciones de seguridad de
  LDK v0.2.9. También corrige dos problemas que impedían iniciar algunos nodos
  actualizados desde LDK 0.2: uno afectaba a nodos con un [splice][topic
  splicing] a la espera de firmas, y el otro, a nodos cuyos monitores de canal
  contenían un fallo de HTLC en cola escrito por LDK 0.2.7 o 0.2.8.

- [Core Lightning 26.12rc4][] es la última versión candidata de la próxima
  versión mayor de esta popular implementación de nodo LN, tras la candidata
  descrita en el [Newsletter #434][news434 cln rc3]. Corrige una regresión en
  Core Lightning 26.06.10: tras descartar un mensaje de gossip demasiado grande
  de un par, el nodo dejaba de leer más mensajes de ese par. La conexión
  entonces expiraba y se restablecía en un bucle, que según un usuario ocurría
  unas 13 veces por hora. Ningún lanzamiento de mantenimiento de 26.06 contiene
  aún la corrección. La candidata también corrige las consultas `fetchbip353`
  de instrucciones de pago [BIP353][] para dominios cuya configuración DNSSEC
  está en pleno cambio de algoritmos de firma.

## Cambios notables de código y documentación

_Cambios notables recientes en [Bitcoin Core][bitcoin core repo], [Core
Lightning][core lightning repo], [Eclair][eclair repo], [LDK][ldk repo],
[LND][lnd repo], [libsecp256k1][libsecp256k1 repo], [Hardware Wallet
Interface (HWI)][hwi repo], [Rust Bitcoin][rust bitcoin repo], [BTCPay
Server][btcpay server repo], [BDK][bdk repo], [Bitcoin Improvement Proposals
(BIPs)][bips repo], [BOLTs de Lightning][bolts repo], [BLIPs de
Lightning][blips repo], [Bitcoin Inquisition][bitcoin inquisition repo] y
[BINANAs][binana repo]._

- [Bitcoin Core #36506][] y [#36328][bitcoin core #36328] corrigen varios casos
  en los que la [retransmisión de un padre y un hijo (1p1c)][topic package
  relay] podía dejar de propagar un aumento de comisión [CPFP][topic cpfp].
  Antes, un nodo asignaba el reintento de un hijo huérfano a uno de los pares
  que lo habían anunciado, y si ese par se desconectaba primero, el hijo nunca
  se reintentaba. Recibir una copia sin witness de un padre que ya estaba en el
  mempool marcaba el txid del padre como rechazado, de modo que si el padre
  salía luego del mempool, sus hijos se descartaban. Si el padre seguía
  faltando, una copia sin witness de él podía en cambio cancelar las
  solicitudes del nodo para obtenerlo. Un paquete que no pasaba la comprobación
  de la tasa de comisión también descartaba al hijo, aunque aún podía tener
  éxito con la versión del padre de otro par. Algunos de estos casos podían ser
  provocados deliberadamente por un par. El segundo PR permite que un paquete
  que es aceptado y luego expulsado de inmediato de un mempool lleno sea
  reconsiderado con un hijo de mayor tasa de comisión antes del siguiente
  bloque.

- [Bitcoin Core #36948][] corrige un error que afecta a Bitcoin Core 32.1 y que
  podía detener un nodo podado que usa [assumeUTXO][topic assumeutxo] con la
  opción `-blockfilterindex` o `-coinstatsindex` habilitada, tras lo cual el
  índice solo podía reconstruirse con una reindexación completa. Desde Bitcoin
  Core #34897 (ver el [Newsletter #414][news414 index]), un índice guarda su
  progreso solo hasta el último volcado del chainstate, y cada volcado informa
  el bloque que realmente volcó. Un volcado hecho mientras se conectaba un
  bloque informaba por tanto ese bloque antes de que el índice lo hubiera
  procesado, y una comprobación más antigua del índice omitía el guardado
  siempre que el bloque informado aún no estuviera en la cadena del índice.
  Mientras se validaba una instantánea en segundo plano, el progreso guardado
  del índice dejaba de avanzar, pero la poda seguía su progreso no guardado y
  borraba bloques que volvería a necesitar. Cuando terminaba la validación en
  segundo plano, el índice reiniciaba desde su progreso guardado y el nodo se
  detenía con un error fatal. Luego se negaba a iniciar con el índice
  habilitado. La corrección elimina la comprobación más antigua.

- [Bitcoin Core #35433][] deja obsoleto el argumento `replaceable` de diez RPC
  de billetera y de transacciones raw, incluidos `createrawtransaction`,
  `createpsbt`, `send`, `sendtoaddress` y `bumpfee`. Pasarlo ahora devuelve un
  error, a menos que el nodo se inicie con `-deprecatedrpc=bip125`. El
  argumento establece la señal de adhesión voluntaria (opt-in) a [RBF][topic
  rbf] de [BIP125][], pero desde que full RBF pasó a ser el comportamiento por
  defecto en Bitcoin Core 28.0, los nodos con la política por defecto
  retransmiten los reemplazos tengan o no las transacciones esa señal. Esto
  continúa la eliminación de campos y opciones relacionados con BIP125 (ver el
  [Newsletter #407][news407 rbf]).

- [Eclair #3452][] corrige un error que podía permitir que un pagador obtuviera
  una factura [BOLT12][topic offers] por mucho menos que el precio de una
  oferta. Una oferta puede permitir que el pagador compre varias unidades de un
  artículo, y la solicitud de factura del pagador indica cuántas. Eclair
  calculaba el monto de la factura multiplicando el precio por unidad por esa
  cantidad, sin comprobar el desbordamiento. Un pagador que solicitara una
  cantidad muy grande podía hacer que el resultado se desbordara y diera un
  número pequeño, y recibir una factura por poco o nada. Un comerciante que
  entregara la cantidad solicitada podía perder casi todo su valor. Eclair
  ahora rechaza tales solicitudes de factura. También rechaza una cantidad de
  cero, que BOLT12 ya prohíbe. Solo se ven afectadas las ofertas creadas por
  plugins de Eclair, porque el RPC `createoffer` de Eclair no puede crear
  ofertas que permitan una cantidad.

- [LDK #5803][] corrige una vulnerabilidad que podía permitir que un par de
  [splicing][topic splicing] malicioso robara el valor de [HTLCs][topic htlc]
  pendientes. Durante un splice, LDK envía su firma de la nueva transacción de
  compromiso antes de que su `ChannelMonitor`, que vigila la cadena y
  [penaliza][topic ln-penalty] los compromisos revocados, registre ese
  compromiso. Antes, si el par abortaba entonces el splice, LDK olvidaba la
  negociación, pero el par conservaba la firma. Después de que ese compromiso
  fuera revocado, el par podía negociar de nuevo la misma transacción de
  splice, hacer que se confirmara y transmitir el compromiso revocado. Sin los
  datos de HTLC de ese compromiso, LDK no podía reclamar sus salidas de HTLC.
  LDK ahora se niega a renegociar una transacción de splice por la que firmó en
  una negociación abandonada. Solo se ven afectados los nodos que aceptan
  splices iniciados por pares, algo que está deshabilitado por defecto. Eclair
  corrigió la semana pasada un error explotable mediante el mismo ataque (ver
  el [Newsletter #434][news434 eclair]).

- [LDK #5800][] y [#5801][ldk #5801] corrigen dos maneras en que un par de
  canal podía eludir los límites de los [HTLCs][topic htlc] que envía a LDK. La
  primera corrige los límites de LDK sobre la cantidad y el valor total de los
  HTLCs entrantes. No contaban los HTLCs que LDK había eliminado pero cuya
  eliminación el par aún no había confirmado con `revoke_and_ack`. Reteniendo
  esa confirmación, un par podía agregar HTLCs más allá de ambos límites. La
  segunda corrige la comprobación de que quien abre el canal puede costear cada
  nuevo HTLC. Cuando quien abría el canal subía la tasa de comisión con un
  mensaje `update_fee` y firmaba un compromiso con la nueva tasa, LDK seguía
  comprobando los nuevos HTLCs con la tasa anterior hasta que quien abría
  confirmaba un compromiso anterior con `revoke_and_ack`. Retrasando esa
  confirmación, quien abría el canal podía agregar HTLCs que dejaban muy poco de
  su saldo para pagar las comisiones más altas y mantener su reserva del canal.
  Ver el [Newsletter #434][news434 ldk fee] para una corrección relacionada de
  actualización de comisión.

- [LDK #5788][], [#5787][ldk #5787], [#5786][ldk #5786], [#5784][ldk #5784] y
  [#5782][ldk #5782] corrigen varias maneras en que un par de canal podía dejar
  a un nodo LDK incapaz de reiniciarse. En cada caso, las acciones del par
  dejaban un estado guardado que hacía que LDK entrara en pánico (panic) o
  fallara al cargar en cada inicio posterior, de modo que el nodo no podía
  vigilar ni hacer cumplir sus canales. En uno, un par abrió un canal cuyo ID
  coincidía con el de un canal que LDK había cerrado y archivado, sin financiar
  nada. LDK entonces confundió el nuevo canal con el archivado al reiniciar
  (ver el [Newsletter #432][news432 ldk id] para colisiones de ID de canal
  relacionadas). En otro, un par retuvo un mensaje `commitment_signed` que
  debía hasta que el nodo se reinició, después de lo cual LDK siguió adelante
  con un [splice][topic splicing] y guardó un HTLC sin registrar de dónde
  provenía. Dos de los otros casos afectan solo a nodos que usan la
  persistencia asíncrona de LDK, que sigue en beta, y el tercero requiere que
  un minero confirme una transacción no estándar.

- [LND #11713][] permite que las compilaciones de lanzamiento de LND reciban
  pagos de [ofertas BOLT12][topic offers], completando una serie que también
  incluye [#11532][lnd #11532], [#11636][lnd #11636], [#11683][lnd #11683],
  [#11696][lnd #11696] y [#11700][lnd #11700]. El trabajo anterior podía crear
  ofertas y responder solicitudes de factura solo en compilaciones de
  desarrollo, y LND no podía liquidar los pagos resultantes (ver el
  [Newsletter #431][news431 lnd]). LND ahora responde una solicitud de factura
  sin almacenar nada: los datos necesarios para liquidar el pago viajan,
  autenticados, dentro de la [ruta cegada][topic rv routing] que usa el pago, y
  la factura se escribe en la base de datos cuando el pago se completa. Las
  ofertas nuevas se ciegan por defecto, ocultando al nodo receptor detrás de
  una ruta que comienza en uno de sus pares de canal. Nuevos RPC permiten
  listar, deshabilitar y volver a habilitar ofertas. La recepción está
  deshabilitada por defecto mientras LND carezca de un límite por par para las
  solicitudes de factura, y requiere el backend de base de datos SQL de LND.
  Las compilaciones de lanzamiento aún no pueden pagar ofertas.

- [BTCPay Server #7899][] elimina el soporte para enviar y recibir pagos
  [payjoin][topic payjoin] mediante [BIP78][], que BTCPay Server agregó en 2020
  (ver el [Newsletter #94][news94 payjoin]). Al recibir, BTCPay Server
  programaba la transmisión de la transacción original del pagador por si la
  transacción payjoin nunca se transmitía. El autor del PR explica que este
  respaldo podía llevar a pagos duplicados: un cliente que creía que un pago
  había fallado podía pagar de nuevo, y la transacción original se transmitiría
  más tarde. El autor consideró que una solución segura era demasiado compleja
  de mantener y señaló que algunas billeteras han pasado al protocolo payjoin
  asíncrono de [BIP77][], que BTCPay Server nunca implementó. Tras actualizar,
  las tiendas que habían habilitado payjoin dejan de ofrecerlo, y se eliminan
  las transacciones de respaldo que aún esperaban ser transmitidas.
  [BIPs #2383][] elimina a BTCPay Server de la lista de implementaciones de
  BIP78.

- [BIPs #2070][] agrega [BIP445][], que especifica el protocolo FROST para
  crear [firmas de umbral][topic threshold signature] que son firmas schnorr
  [BIP340][] válidas (ver el [Newsletter #315][news315 frost]). Tras una
  configuración en la que n participantes reciben cada uno una parte de una
  clave, cualesquiera t de ellos pueden firmar conjuntamente. El resultado es
  indistinguible onchain de un gasto por keypath de taproot de un solo firmante.
  El BIP cubre únicamente la firma: los participantes deben crear primero la
  clave compartida con un protocolo aparte, como ChillDKG (ver el
  [Newsletter #312][news312 chilldkg]), o con un dealer de confianza. Siguiendo
  el diseño de MuSig2 ([BIP327][]), admite [BIP32][] y el ajuste (tweaking) de
  claves de taproot, y permite que los firmantes verifiquen las firmas
  parciales de los demás para identificar a un participante que haga fracasar
  la firma. Los grupos están limitados a 128 participantes. El BIP incluye una
  implementación de referencia y vectores de prueba.

- [BIPs #2388][] revierte un cambio en [BIP360][], la propuesta P2MR, que hacía
  que una salida con un árbol de scripts de una sola hoja pudiera ser gastada
  por cualquiera que revelara esa hoja (ver el [Newsletter #411][news411
  p2mr]). Esa regla pretendía desalentar que las billeteras omitan una hoja de
  respaldo [poscuántica][topic quantum resistance] o de otro tipo. El autor del
  PR señaló que el código de billetera que reutilizara la construcción de
  árboles de taproot podría entonces crear por accidente una salida de una sola
  hoja que los mineros podrían tomar. Ahora se ejecuta el script de la hoja,
  como en tapscript, y el BIP señala que la política de billeteras y de
  retransmisión aún puede desalentar los árboles de una sola hoja sin una regla
  de consenso. Otros dos PR, [BIPs #2232][] y [#2376][bips #2376], agregan los
  primeros vectores de prueba para gastar salidas P2MR y corrigen un vector de
  prueba cuyo script podía gastarse sin firma.

## ¡Felices fiestas!

Este es el último newsletter regular del año de Bitcoin Optech. El viernes 18
de diciembre publicaremos nuestro noveno newsletter anual de resumen del año.
La publicación regular se reanudará el viernes 1 de enero.

{% include snippets/recap-ad.md when="2026-12-15 17:30" %}
{% include references.md %}
{% include linkers/issues.md v=2 issues="36506,36328,36948,35433,3452,3455,5803,5800,5801,5788,5787,5786,5784,5782,11713,11700,11532,11636,11683,11696,7899,2383,2070,2388,2232,2376" %}
[ap crypto]: https://delvingbitcoin.org/t/design-for-a-bitcoin-cryptography-upgrade/3338
[news434 statement]: /en/newsletters/2026/12/04/#joint-statement-on-post-quantum-signature-prioritization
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
[news434 cln rc3]: /en/newsletters/2026/12/04/#core-lightning-26-12rc3
[news414 index]: /en/newsletters/2026/07/17/#bitcoin-core-34897
[news407 rbf]: /en/newsletters/2026/05/29/#bitcoin-core-34917
[news434 eclair]: /en/newsletters/2026/12/04/#eclair-3438
[news434 ldk fee]: /en/newsletters/2026/12/04/#ldk-5731
[news432 ldk id]: /en/newsletters/2026/11/20/#ldk-5562
[news431 lnd]: /en/newsletters/2026/11/13/#lnd-11340
[news94 payjoin]: /en/newsletters/2020/04/22/#btcpay-adds-support-for-sending-and-receiving-payjoined-payments
[news315 frost]: /en/newsletters/2024/08/09/#proposed-bip-for-scriptless-threshold-signatures
[news312 chilldkg]: /en/newsletters/2024/07/19/#distributed-key-generation-protocol-for-frost
[news411 p2mr]: /en/newsletters/2026/06/26/#bips-2198
[Eclair v0.14.9]: https://github.com/ACINQ/eclair/releases/tag/v0.14.9
[BTCPay Server 2.5.0]: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
