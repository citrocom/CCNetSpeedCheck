# Méthodologie de mesure

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Ce document explique **ce que** CCNetSpeedCheck mesure, **comment** les valeurs affichées sont obtenues et **où se situent les limites** de la mesure.

## 1. Unités

| Unité | Définition | Utilisation |
|---|---|---|
| Mbit/s | 1 000 000 bits par seconde (décimal) | valeur principale, comme pour les débits réseau |
| Gbit/s | 1 000 Mbit/s | à partir de 1 000 Mbit/s |
| Mo/s (MB/s) | 1 000 000 octets/s = Mbit/s ÷ 8 | valeur secondaire, correspond à l'affichage lors d'une copie |
| Mio/s (MiB/s) | 1 048 576 octets/s | valeur brute de DiskSpd ; conversion : MiB/s × 8,388608 = Mbit/s |
| IOPS | opérations d'entrée/sortie par seconde | accès aléatoires |

> L'Explorateur Windows affiche « Mo/s » en unités binaires (Mio/s). Ses valeurs sont donc environ 5 % plus basses que les MB/s de CCNetSpeedCheck.

## 2. Débit réseau (iperf3)

Appel (exemple, profil *Standard*) :

```
iperf3 -c <cible> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10` : mesurer pendant 10 secondes.
- `-O 2` : les 2 premières secondes sont ignorées. Pendant le « slow start » TCP, le débit n'est pas encore stabilisé.
- `-P 4` : quatre connexions TCP parallèles. À partir d'environ 1 Gbit/s, un seul flux n'atteint souvent pas la limite de la ligne. Les causes sont la charge d'un cœur CPU, la taille de fenêtre ou la latence. Pour la question « À quelle vitesse se copie *un* fichier ? », réglez 1 flux.
- `-R` : sens inverse. Le serveur envoie, ce PC reçoit (**téléchargement**).
- `-J` : sortie JSON, analysable de façon fiable.

Avec le choix d'adresse *IPv4 uniquement*, *IPv6 uniquement* ou *IPv4 puis IPv6*, iperf3 reçoit directement l'adresse IP correspondante ; en mode *Automatique*, le nom d'hôte est transmis et Windows choisit l'adresse.

**Valeur évaluée :** `end.sum_received.bits_per_second`, c'est-à-dire le débit utile arrivé chez le récepteur. Le débit d'envoi (`sum_sent`) et les retransmissions TCP sont enregistrés en plus.

**Mode UDP** (`-u -b <débit>`) : l'émetteur envoie à un débit fixe, sans contrôle de flux. On obtient :
- le débit reçu
- la **gigue** : variation du temps de transit des paquets
- la **perte de paquets** en %

UDP convient pour mettre en évidence des pertes à une charge donnée, par exemple pour la VoIP ou la vidéo. Si le débit visé dépasse la capacité du lien, les pertes augmentent inévitablement. Le débit total configuré est réparti uniformément sur les flux, car iperf3 interprète `-b` par flux.

## 3. Débit du partage / lecteur (DiskSpd)

Quatre types de tests :

| Test | Paramètres (par défaut) | Équivalent au quotidien |
|---|---|---|
| Écriture séquentielle | `-b1024K -o8 -t1 -s -w100` | copier de gros fichiers, écrire des sauvegardes |
| Lecture séquentielle | `-b1024K -o8 -t1 -s -w0` | ouvrir de gros fichiers, restauration |
| Écriture aléatoire | `-b4K -o32 -t4 -r -w100` | bases de données, nombreux petits fichiers |
| Lecture aléatoire | `-b4K -o32 -t4 -r -w0` | lancer des programmes depuis le réseau, PST Outlook, bases de données |

Paramètres communs :

- `-c<taille>M` (premier test uniquement) : le fichier de test est créé. DiskSpd écrit le fichier entièrement une fois ; sur le réseau, cela prend un temps proportionnel pour les gros fichiers.
- `-d` / `-W` : durée et temps de préchauffage non comptabilisé.
- `-Sh` : pas de cache de fichiers Windows et écriture immédiate (write-through). Une écriture n'est considérée comme terminée que lorsque le serveur la confirme. C'est la mesure la plus honnête. Sans cette option, la lecture mesure en partie la RAM du client.
- `-Z<n>K` : le tampon d'écriture est rempli de données aléatoires. Sinon, un stockage avec compression ou déduplication (p. ex. ZFS, déduplication Windows, certains NAS) n'écrirait pratiquement pas les zéros.
- `-s` / `-si` : accès séquentiel. Avec plus d'un thread, `-si` est utilisé (décalage partagé), afin que tous les threads se partagent un flux séquentiel au lieu de lire chacun le fichier depuis le début.
- `-L` : enregistrer les latences (moyenne et écart type).

**Valeurs évaluées :** la première ligne `total:` du tableau « Total IO » est évaluée :

- MiB/s (converti en Mbit/s)
- E/S par seconde
- latence moyenne et écart type

### Ce que DiskSpd mesure sur un partage

La valeur est la **performance de bout en bout** des maillons suivants :

1. Client : CPU, carte réseau, client SMB
2. Réseau : câbles, commutateurs, routeurs, VPN
3. Serveur : serveur SMB y compris signature/chiffrement, antivirus
4. Stockage : système de fichiers, RAID, disques/SSD, cache

Le maillon le plus lent détermine le résultat. La comparaison avec iperf3 montre si le réseau (maillon 2) ou le reste de la chaîne constitue le goulot d'étranglement.

Avec un choix d'adresse fixe, le partage est adressé par l'adresse IP (pour IPv6 dans la notation `…ipv6-literal.net`). Windows utilise alors NTLM au lieu de Kerberos.

### Limites

- **Cache du serveur :** si le fichier de test est plus petit que la RAM libre du serveur, DiskSpd lit en partie depuis son cache après l'écriture. La valeur de lecture est alors trop élevée. Remède : profil *Approfondi* (16 Go) ou taille de fichier de test personnalisée.
- **Les accès aléatoires** mesurent le stockage (IOPS, latence), pas le lien. Ils ne sont donc pas évalués par rapport à la connexion attendue et sont affichés en bleu neutre.
- **Les lecteurs locaux** (`D:\`) peuvent aussi être mesurés. La comparaison avec les débits réseau n'est alors qu'une indication.

## 4. Ping

Pour IPv4, AutoIt envoie des requêtes d'écho ICMP à 200 ms d'intervalle ; pour IPv6, `ping.exe -6` de Windows est utilisé pour chaque requête (le ping d'AutoIt ne gère que IPv4). Le temps aller-retour est fourni en millisecondes entières, d'où l'affichage « < 1 ms » pour les valeurs LAN typiques. Si l'appareil cible bloque ICMP, le ping échoue sans que la connexion soit perturbée.

## 5. Connexion attendue

Ordre de détermination :

1. **Préréglage** sur la page *Mesure* (10 Mbit/s … 40 Gbit/s), **par défaut 1 Gbit/s**
2. **Adaptateur local** (uniquement avec *Automatique*) : Windows détermine avec `GetBestInterfaceEx` l'interface par laquelle l'adresse cible (IPv4 ou IPv6) est routée. Sa vitesse négociée provient de WMI (`Win32_NetworkAdapter.Speed`).
3. **Estimation :** le plus petit débit standard dont la valeur nette couvre le meilleur résultat

L'adaptateur local ne renseigne que sur le **premier tronçon** du chemin. Si un tronçon plus lent suit (commutateur 100 Mbit, pont Wi-Fi, VPN), l'évaluation « Faible » est exactement l'indication recherchée.

## 6. Évaluation et niveau

```
attente nette = connexion attendue × efficacité TCP (par défaut 95 %)
part          = résultat ÷ attente nette
```

| Part | Niveau |
|---|---|
| ≥ 85 % | Très bon |
| ≥ 60 % | Bon |
| ≥ 35 % | Moyen |
| en dessous | Faible |

Les seuils sont configurables.

**Niveau :** un débit standard est considéré comme « atteint » si le résultat atteint au moins 85 % de sa valeur nette. En outre, le pourcentage du niveau supérieur suivant est indiqué, p. ex. « Gigabit Ethernet atteint – 40 % de 2,5 Gbit/s ».

### Origine des 95 %

Avec une MTU de 1500, une trame Ethernet transporte 1460 octets de charge utile TCP (1500 − 20 IP − 20 TCP). Windows n'utilise pas d'horodatage TCP par défaut. Sur le câble, la trame occupe 1538 octets :

- préambule 8 octets
- en-tête 14 octets
- charge utile 1500 octets
- FCS 4 octets
- espace inter-trames 12 octets

1460 / 1538 ≈ 94,9 % – soit environ 949 Mbit/s pour 1 Gbit/s. C'est la valeur la plus élevée qu'un partage Windows ou iperf3 sous Windows puisse atteindre en gigabit. Avec horodatage TCP (p. ex. Linux ↔ Linux), on a 1448 octets, soit ≈ 94,1 % ou 941 Mbit/s. Les résultats qui dépassent légèrement le maximum calculé en raison des tolérances de mesure sont affichés à 100 % jusqu'à 105 %. Avec des trames jumbo (MTU 9000), la valeur monte à environ 99 %. Il faut alors adapter l'efficacité TCP dans les paramètres.

## 7. Remarques automatiques

| Remarque | Déclencheur |
|---|---|
| Goulot d'étranglement détecté (affiché en premier) | meilleure valeur < 85 % de l'attente nette, mais entre 85 et 108 % de la valeur nette d'un niveau standard inférieur – p. ex. adaptateur 10 Gbit/s, mais port de commutateur ou appareil distant à 1 Gbit/s. « Nettement inférieur à l'attente » est alors omis. |
| iperf3 non mesuré | aucun serveur iperf3 joignable ou iperf3.exe absent – une remarque, pas une erreur |
| Échec de mesure | au moins un test sans résultat (hors « non mesuré ») |
| Adaptateur plus lent que le préréglage | attente fixe > vitesse négociée de l'adaptateur |
| Nettement inférieur à l'attente | meilleure valeur < seuil « Moyen » |
| Supérieur à l'attente | meilleure valeur > 110 % (attente probablement trop basse) |
| Asymétrie | envoi et réception diffèrent de plus de 30 % |
| Retransmissions | > 1 000 retransmissions TCP en un passage |
| Perte UDP | > 1 % |
| Perte ping | > 0 % |
| Partage lent | meilleure valeur de partage < 50 % de la meilleure valeur réseau |
