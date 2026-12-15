Que changent les propositions bip-taproot et bip-tapscript pour ceux qui ont déjà pris en charge l’envoi vers bech32 ou prévoient de le faire ? Si vous n’avez pas encore implémenté l’envoi vers segwit, faut-il attendre l’activation de ces nouveautés ? Cette semaine, nous expliquons pourquoi vous pouvez vous y mettre dès maintenant sans vous imposer de travail supplémentaire par la suite.

Les concepteurs de segwit et de bech32 avaient une idée générale des améliorations futures du protocole. Ils ont donc conçu les scriptPubKey segwit et le format bech32 de façon à prendre en charge ces améliorations. Ainsi, une adresse prenant en charge Taproot pourrait ressembler à ceci :

```text
bc1pqzkqvpm76ewe20lcacq740p054at9sv7vxs0jn2u0r90af0k63332hva8pt
```

Elle a le même aspect que les autres adresses bech32 parce qu’elle utilise le même format. Vous pouvez la décoder à l’aide du code Python et de la bibliothèque de référence bech32 présentés dans le [bulletin nº 40][bech32 week 3].

```python
>> import segwit_addr
>> address='bc1pqzkqvpm76ewe20lcacq740p054at9sv7vxs0jn2u0r90af0k63332hva8pt'
>> witver, witprog = segwit_addr.decode('bc', address)
>> witver
1
>> bytes(witprog).hex()
'00ac06077ed65d953ff8ee01eabc2fa57ab2c19e61a0f94d5c78cafea5f6d46315'
```

Par rapport aux adresses bech32 décodées dans les bulletins précédents, cette adresse Taproot hypothétique utilise la version de témoin `1` au lieu de `0`. Son scriptPubKey commence donc par `OP_1` au lieu de `OP_0`. Son programme témoin compte aussi un octet de plus qu’un programme P2WSH. Si votre logiciel se limite à envoyer des fonds, ces différences sont sans effet. Vous pouvez utiliser le même [exemple de code][news40 bech32] du bulletin nº 40 pour créer le scriptPubKey du paiement :

```python
>> bytes([witver + 0x50 if witver else 0, len(witprog)] + witprog).hex()
'512100ac06077ed65d953ff8ee01eabc2fa57ab2c19e61a0f94d5c78cafea5f6d46315'
```

En implémentant la prise en charge générique de bech32 décrite dans le bulletin nº 40, vous devriez pouvoir prendre en charge les futures évolutions des scripts sans adaptation particulière. Le travail réalisé aujourd’hui pour envoyer vers bech32 restera donc valable lors du déploiement des évolutions prévues du protocole Bitcoin.

[bech32 week 3]: /fr/newsletters/2019/04/02/#prise-en-charge-de-lenvoi-vers-bech32
[news40 bech32]: /fr/newsletters/2019/04/02/#bitcoin-core-planifie-le-passage-aux-adresses-de-reception-bech32-par-defaut
