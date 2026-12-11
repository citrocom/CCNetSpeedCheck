# CCNetSpeedCheck

🌐 [Deutsch](README.de.md) · [English](README.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Nederlands](README.nl.md)

**Quelle est la vitesse réelle de la connexion vers un appareil ?**
CCNetSpeedCheck mesure le débit réseau avec **iperf3** et la vitesse de lecture/écriture sur des partages ou des lecteurs avec **Microsoft DiskSpd**. Il vérifie aussi la latence par ping. Tous les résultats sont comparés graphiquement aux débits réseau courants **10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2,5/5/7,5 Gbit/s), 10 Gbit/s et 40 Gbit/s**, puis évalués.

![Interface](docs/images/gui_fr.png)

## Fonctionnalités

- **Débit réseau (iperf3, facultatif) :** envoi et réception séparés, TCP ou UDP (avec gigue et perte de paquets), plusieurs flux parallèles. La phase de montée en charge est ignorée ; c'est le débit réellement reçu qui est évalué. La mesure nécessite un serveur iperf3 sur l'appareil et est donc désactivée par défaut. Si aucun serveur n'est joignable, une simple remarque apparaît, pas une erreur.
- **Une seule cible pour tout :** nom d'hôte, adresse IPv4 ou IPv6 ; ping, iperf3 et le test du partage s'y rapportent tous. Pour un nom d'hôte, au choix automatique, IPv4 uniquement, IPv6 uniquement ou les deux successivement pour une comparaison directe.
- **Test du partage/lecteur (DiskSpd) :** écriture/lecture séquentielle (gros fichiers) et écriture/lecture aléatoire (IOPS 4K). Le test s'exécute sans cache Windows et avec des données aléatoires contre la compression/déduplication. Les chemins UNC peuvent être connectés temporairement comme lecteur, si besoin avec utilisateur et mot de passe. Le fichier de test est supprimé automatiquement ensuite.
- **Ping :** moyenne/min/max et perte de paquets.
- **Évaluation graphique :**
  - jauge à échelle logarithmique (1 Mbit/s à 10 Gbit/s, jusqu'à 100 Gbit/s si nécessaire ou selon le réglage)
  - diagramme en barres de tous les résultats avec lignes de référence pour les débits courants
  - repère pour la connexion attendue
- **Évaluation :** par rapport au *débit attendu*. Par défaut 1 Gbit/s ; sinon une valeur fixe de 10 Mbit/s à 40 Gbit/s ou automatiquement via la carte réseau utilisée pour joindre la cible. Les valeurs nettes s'appliquent : 1 Gbit/s ≈ 950 Mbit/s de données utiles TCP. Le débit attendu peut être modifié à tout moment – aussi pendant ou après la mesure – et l'évaluation s'actualise immédiatement.
- **Remarques automatiques :** p. ex. forte asymétrie envoi/réception, nombreuses retransmissions TCP, perte de paquets, partage nettement plus lent que le réseau, carte plus lente que prévu, goulot d'étranglement à un débit standard inférieur.
- **Profils :** Rapide, Standard, Approfondi ou Personnalisé. La durée estimée est affichée à l'avance.
- **Export :** rapport HTML (un seul fichier avec diagramme intégré), diagramme PNG, CSV et résumé texte pour tickets/e-mails.
- **Historique :** chaque mesure est enregistrée dans un fichier CSV et peut être réaffichée à tout moment.
- **Mode serveur iperf3 :** un clic fait de ce PC l'appareil distant pour d'autres ordinateurs. Le serveur s'exécute de façon invisible en arrière-plan, ses messages apparaissent dans le journal. Le pare-feu Windows est vérifié au préalable ; s'il bloque, CCNetSpeedCheck propose de créer les règles adaptées.
- **Ligne de commande :** automatisable, p. ex. pour des mesures de recette ou avant/après, avec rapport et code de sortie.
- **Multilingue :** allemand, anglais, français, espagnol, italien, polonais et néerlandais intégrés. La langue suit automatiquement Windows et peut être définie dans *Paramètres → Langue* ou avec `/lang=`. D'autres langues via `lang\<code>.lng`.
- Fonctionne en mode **portable** (INI à côté du programme) ou avec les données sous `%APPDATA%`.

## Démarrage rapide

Téléchargez `CCNetSpeedCheck_<version>.zip` depuis la [page des versions](https://github.com/citrocom/CCNetSpeedCheck/releases) et décompressez-le où vous voulez, p. ex. dans `C:\Outils\CCNetSpeedCheck\` ou sur une clé USB. Pour des raisons de licence, iperf3 et DiskSpd **ne sont pas inclus** – ils sont gratuits et ne doivent être copiés qu'une seule fois (étape 1).

1. **Fournir les outils** : les dossiers sont déjà préparés (détails dans [tools/README.md](tools/README.md)).
   - `tools\iperf3\` : contenu de `iperf-<version>-win64.zip` (`iperf3.exe` + `cygwin1.dll`) depuis <https://github.com/ar51an/iperf3-win-builds/releases>. La variante **sans** « auth » suffit.
   - `tools\diskspd\` : `diskspd.exe` de `DiskSpd.zip` (dossier `amd64`) depuis <https://github.com/microsoft/diskspd/releases>
2. **Mesurer :** lancez CCNetSpeedCheck, saisissez la cible (nom d'hôte, adresse IPv4 ou IPv6) et le partage sur celle-ci (p. ex. `donnees\test`), puis cliquez sur *Démarrer la mesure*. Par défaut, le ping et le test du partage sont exécutés.
3. **Facultatif – débit réseau pur :** lancez `iperf3 -s` sur l'appareil (NAS, serveur Linux ou second PC ; sur un PC, le bouton *Démarrer ce PC comme serveur iperf3* suffit) et cochez *Débit réseau (iperf3, facultatif)* dans CCNetSpeedCheck.

Le [manuel](docs/Manual.fr.md) détaillé décrit tous les paramètres, la ligne de commande et le dépannage. Les explications sur la mesure et l'évaluation se trouvent dans la [Méthodologie](docs/Methodology.fr.md).

## Ligne de commande (exemple)

```bat
CCNetSpeedCheck.exe /host=nas01 /share=donnees\test /profile=quick /run /report=C:\Rapports\nas01.html /exit
```

Codes de sortie : `0` = OK (même si aucun serveur iperf3 n'était joignable), `1` = au moins une mesure a échoué, `2` = annulé, `3` = saisie invalide.

## Structure du projet et compilation

Voir la [version anglaise](README.md#project-structure) et le chapitre 11 du [manuel](docs/Manual.fr.md#11-compilation-et-tests).

## Configuration requise

- Windows 10/11 ou Windows Server 2016 ou plus récent
- Pour mesurer : iperf3 (3.8 ou plus récent recommandé) et DiskSpd (2.0.21 ou plus récent)
- Pour compiler : AutoIt 3.3.16 ou plus récent avec SciTE4AutoIt3 (AutoIt3Wrapper)

## Licence

Copyright © 2026 Markus Debus, CITRO Computer

Ce programme est un logiciel libre sous **GNU General Public License v3.0 ou ultérieure** (`GPL-3.0-or-later`). Selon le §7(b), une condition supplémentaire s'applique : le projet et son auteur doivent être mentionnés. Détails dans [LICENSE](LICENSE) et [NOTICE](NOTICE).

iperf3 (BSD-3-Clause, ESnet/LBNL), la DLL Cygwin (LGPL-3.0-or-later) et DiskSpd (Microsoft ; code source MIT, binaires sous les termes de licence Microsoft) sont des programmes indépendants. Ils ne font pas partie de ce dépôt et ne sont exécutés que comme processus séparés. Ils ne sont pas inclus dans le paquet de version et sont téléchargés par l'utilisateur depuis leurs sources officielles.
