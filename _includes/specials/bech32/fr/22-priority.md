Nous avons souvent évoqué les économies de frais que permet la dépense d’entrées segwit. Il est également possible de conserver les mêmes frais que sans segwit pour que la transaction soit éventuellement confirmée plus vite, toutes choses égales par ailleurs. Pour certains utilisateurs, par exemple ceux qui font de l’arbitrage entre plateformes, une confirmation plus rapide à prix égal peut compter davantage que l’économie réalisée.

Pour examiner cette possibilité, utilisons d’abord les estimations de frais de Bitcoin Core pour illustrer les économies réalisables sur des transactions types à signature unique, une entrée et deux sorties :

![Frais estimés en dollars sur l’axe vertical et délai de confirmation visé sur l’axe horizontal](/img/posts/2019-08-rate-over-time.png)

En général, plus vous payez peu, plus la confirmation demande du temps. Avec segwit, il est souvent possible de payer moins pour le même délai d’attente. Inversons maintenant les axes en gardant les mêmes données :

![Délai de confirmation visé sur l’axe vertical et frais estimés en dollars sur l’axe horizontal](/img/posts/2019-08-time-over-rate.png)

À frais égaux, les utilisateurs de segwit peuvent parfois attendre moins longtemps que les utilisateurs d’anciennes adresses. L’avantage est le plus marqué avec segwit natif. D’après ces estimations, le délai de confirmation de différents types de transactions payant les mêmes frais peut varier de plus de six blocs, soit environ une heure en moyenne.

Pour les utilisateurs et organisations qui fixent un plafond de frais par transaction, segwit pourrait réduire sensiblement le délai de confirmation pendant les périodes de forte activité. Cet avantage revient aux personnes qui dépensent depuis des adresses bech32 ou d’autres adresses segwit. Il constitue une raison supplémentaire de s’attendre à ce que les utilisateurs et les organisations demandent de plus en plus à vos logiciels et services d’envoyer vers bech32.
