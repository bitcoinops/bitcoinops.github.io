Des fournisseurs de portefeuilles nous ont expliqué qu’ils hésitaient à recevoir par défaut sur des adresses bech32 par crainte d’une forte augmentation des demandes d’assistance. Certains portefeuilles utilisent déjà ces adresses par défaut, et d’autres, dont [Bitcoin Core][core bech32 plan], prévoient de le faire bientôt.

Nous avons interrogé plusieurs services, dont BitGo, BRD, Conio, Electrum et Gemini, sur la charge d’assistance liée aux adresses bech32. La plupart signalent très peu de difficultés, avec des réponses telles que « aucune demande d’assistance » et « assez peu de confusion ».

Un service a répondu : « Les demandes d’assistance liées aux adresses Bitcoin ont augmenté de 50 %, mais leur nombre absolu est si faible que je ne suis pas sûr qu’on puisse y attacher beaucoup d’importance. Nous avons toujours reçu peu de demandes à ce sujet, avant comme après bech32. Ce n’est donc pas nécessairement un argument de poids pour inciter les plateformes d’échange à faire la transition. Je conseillerais de mettre l’accent sur les frais, qui peuvent vraiment s’accumuler avec un ancien portefeuille. »

Electrum a reçu quelques signalements publics, par exemple [« Adresses étranges »]["strange addresses"] et [« LocalBitcoins ne permet pas l’envoi vers bech32 »]["localbitcoins does not support sending to bech32"].

Ces résultats ne suffisent pas à tirer des conclusions définitives. Il est néanmoins encourageant de voir que la réception sur des adresses bech32 n’a pas pesé sur les équipes d’assistance des services qui l’ont adoptée. Les économies potentielles sur les frais l’emportent probablement sur ces préoccupations, conformément aux [conseils de Bitcoin Optech][save money with bech32]. Avec peu de retours négatifs et des économies significatives à la clé, il est peut-être temps que davantage de portefeuilles utilisent les adresses bech32 par défaut. Si c’est le cas, il deviendra encore plus important que les autres portefeuilles et services prennent en charge l’envoi vers bech32.

[core bech32 plan]: /fr/newsletters/2019/04/02/#nouvelles
["strange addresses"]: https://github.com/spesmilo/electrum/issues/5382
["localbitcoins does not support sending to bech32"]: https://github.com/spesmilo/electrum/issues/5371
[save money with bech32]: /fr/bech32-sending-support/#fee-savings-with-native-segwit
