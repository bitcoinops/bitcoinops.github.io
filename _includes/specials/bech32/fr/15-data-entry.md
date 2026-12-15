{% assign input_base58check_address = "1B6FkNg199ZbPJWG5zjEiDekrCc2P7MVyC" %}
{% assign input_bech32_address = "bc1qd6h6vp99qwstk3z668md42q0zc44vpwkk824zh" %}

Avant l’activation de segwit, les développeurs ont discuté du format à adopter pour les adresses segwit natives. Certains ont vu dans ce nouveau format l’occasion de rendre les adresses plus faciles à lire et à transcrire. Gregory Maxwell a fait passer le message en [demandant][maxwell phone] à d’autres développeurs de lui téléphoner et d’essayer de lui dicter correctement une ancienne adresse base58check qui mêlait majuscules et minuscules. À la moindre erreur sur un caractère, même s’il ne s’agissait que de sa casse, les deux interlocuteurs devaient reprendre la dictée et chercher l’erreur avec soin.

Les adresses bech32 du [BIP173][] répondent à ces deux difficultés. Elles n’utilisent qu’une seule casse, généralement les minuscules, avec la possibilité d’utiliser les majuscules dans les QR codes [pour gagner en efficacité][bech32 qr code section]. Leur somme de contrôle utilise un code correcteur d’erreurs qui peut [aider les utilisateurs à localiser les erreurs][bech32 ecc section] tout en détectant la très grande majorité des fautes de frappe.

Alors que les portefeuilles et services envisagent de prendre en charge l’envoi et la réception en bech32, nous souhaitons rappeler cet avantage aux développeurs qui hésitent. Nous avons automatisé une partie du test téléphonique de Maxwell pour vous permettre de comparer, en privé, la difficulté de transcrire une ancienne adresse et une adresse segwit native.

Ouvrez le lien ci-dessous dans un nouvel onglet pour écouter un enregistrement de deux adresses qui paient la même valeur de hachage. Saisissez les adresses dans les champs correspondants. Chaque champ passe au rouge dès que vous entrez un caractère incorrect, y compris si la casse diffère. Pour faciliter la transcription et éviter les différences régionales de prononciation, l’enregistrement utilise un alphabet phonétique, avec par exemple `Alfa` pour *A* et `Bravo` pour *B*.

<noscript><p><b>Remarque.</b> Activez JavaScript si vous souhaitez que les champs passent automatiquement au rouge en cas d’erreur. Si JavaScript est désactivé, saisissez les adresses comme prévu, puis sélectionnez tout ce paragraphe avec votre souris. Les deux adresses figurent à la fin de la phrase, en blanc sur fond blanc. La sélection les rend visibles pour que vous puissiez les comparer à votre saisie : <span class="spoiler">{{input_base58check_address}} et {{input_bech32_address}}.</span></p></noscript>

[Lecture des adresses base58check et bech32 (1 minute et 33 secondes)][bech32 audio]

**Ancienne adresse base58check :**

<input type="text" class="addrInput" id="{{input_base58check_address}}" oninput="validateAddress('{{input_base58check_address}}')">

**Adresse segwit native bech32 :**

<input type="text" class="addrInput" id="{{input_bech32_address}}" oninput="validateAddress('{{input_bech32_address}}')">

Si vous avez trouvé l’adresse bech32 beaucoup plus facile à transcrire correctement, ses concepteurs ont atteint l’un de leurs objectifs. Les utilisateurs qui découvrent cet avantage auront davantage envie d’utiliser des adresses bech32 lorsqu’ils doivent lire ou transcrire des adresses. Ils seront donc plus enclins à utiliser votre logiciel ou service s’il prend en charge les envois vers bech32.

[bech32 audio]: /img/posts/2019-06-base58-vs-bech32-audio.ogg
[maxwell phone]: http://www.erisian.com.au/meetbot/bitcoin-core-dev/2016/bitcoin-core-dev.2016-03-10-18.59.log.html#l-59
[bech32 qr code section]: /fr/bech32-sending-support/#creating-more-efficient-qr-codes-with-bech32-addresses
[bech32 ecc section]: /fr/bech32-sending-support/#locating-typos-in-bech32-addresses

<script>
function validateAddress(instance) {
  // Prefix the input field's current value with a ^ for a regex
  var userAddress = '^' + document.getElementById(instance).value;
  // Compile it into a regex
  var matchRegex = new RegExp(userAddress);
  // Clear the old style
  document.getElementById(instance).classList.remove("redbg")
  // If wrong, set red background
  if (! instance.match(matchRegex)) {
    document.getElementById(instance).classList.add("redbg");
  }
}
</script>

<style>
.addrInput {
  min-width: 30em;
  min-height: 1.5em;
}

.redbg { background-color: pink; }
.spoiler { color: white; }
</style>
