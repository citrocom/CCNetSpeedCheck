# CCNetSpeedCheck – Manuel

Version 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Sommaire

1. [Présentation](#1-présentation)
2. [Installation](#2-installation)
3. [Préparer l'appareil distant (serveur iperf3)](#3-préparer-lappareil-distant-serveur-iperf3)
4. [Utilisation](#4-utilisation)
5. [Paramètres en détail](#5-paramètres-en-détail)
6. [Comprendre les résultats](#6-comprendre-les-résultats)
7. [Export, historique et journal](#7-export-historique-et-journal)
8. [Ligne de commande et automatisation](#8-ligne-de-commande-et-automatisation)
9. [Fichiers et emplacements](#9-fichiers-et-emplacements)
10. [Dépannage](#10-dépannage)
11. [Compilation et tests](#11-compilation-et-tests)

---

## 1. Présentation

CCNetSpeedCheck répond à deux questions typiques du quotidien informatique :

- **« Quelle est la vitesse du réseau entre ce PC et l'appareil ? »**
  Elle est mesurée avec iperf3 et ne dépend d'aucun disque.
- **« À quelle vitesse puis-je écrire sur le partage et y lire ? »**
  Ici, DiskSpd mesure l'ensemble réseau, protocole SMB et stockage du serveur.

La latence est en outre mesurée par ping. Les résultats sont comparés aux débits Ethernet courants et évalués par rapport à la connexion attendue.

> **Conseil :** seules les deux mesures ensemble montrent où se trouve le goulot d'étranglement. Si le réseau est rapide mais le partage lent, le problème vient du serveur, de la configuration SMB ou de l'antivirus. Si les deux sont lents, c'est le réseau.

## 2. Installation

CCNetSpeedCheck ne nécessite pas d'installation :

1. Décompressez le paquet et copiez le dossier où vous voulez, p. ex. `C:\Outils\CCNetSpeedCheck\` ou une clé USB. Pour des raisons de licence, iperf3 et DiskSpd ne sont pas inclus.
2. Téléchargez les outils une fois et placez-les dans les sous-dossiers préparés :

   | Outil | Dossier | Source | Fichiers nécessaires |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | tout le contenu de `iperf-<version>-win64.zip` : `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` du dossier `amd64` (ou `x86`/`ARM64`) ou l'archive complète décompressée |

   **Quelle version d'iperf3 ?** Pour CCNetSpeedCheck, la variante **sans « auth »** (`…-win64.zip`) suffit toujours.
   - Les variantes *auth* contiennent OpenSSL pour l'authentification optionnelle d'iperf3. CCNetSpeedCheck ne l'utilise pas.
   - Avec *static-auth*, OpenSSL est intégré à l'EXE ; avec *dynamic-auth*, il est fourni sous forme de DLL supplémentaires à copier aussi.
   - La variante *win7* est destinée uniquement à Windows 7 / Server 2008 R2.
   - Les versions d'iperf.fr sont obsolètes (3.1.3 de 2016) et ne connaissent p. ex. pas `--connect-timeout`.

   Plus de détails dans [tools/README.md](../tools/README.md).

   **Ordre de recherche :**
   1. chemin indiqué dans *Paramètres → Programmes*
   2. **`tools\iperf3\iperf3.exe`** ou **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (l'architecture adaptée est choisie)
   4. toujours pris en charge : `tools\`, `tools\amd64\`, dossier du programme, `..\tools\`, dossier de travail
   5. tous les dossiers du `PATH`
3. Optionnellement **portable** : placez un fichier `CCNetSpeedCheck.ini` (éventuellement vide) à côté du programme. Paramètres, historique et journal sont alors enregistrés dans le dossier du programme au lieu de `%APPDATA%`.

Avec *Paramètres → Programmes → Vérifier la version*, vous pouvez tester si chaque outil est trouvé et démarre.

## 3. Préparer l'appareil distant (serveur iperf3)

La mesure iperf3 est **facultative** et désactivée par défaut. Elle nécessite un serveur iperf3 sur l'appareil cible, qui écoute par défaut sur le port TCP/UDP 5201. Pour de simples tests de partage, il n'est pas nécessaire : le test DiskSpd mesure le débit sur l'ensemble du chemin. iperf3 est utile pour évaluer séparément le réseau et le stockage.

Si iperf3 est coché mais qu'aucun serveur n'est joignable, ce **n'est pas une erreur**. Les lignes *Envoi/Réception* apparaissent en gris comme « non mesuré », la raison figure sous *Remarques*, et le ping ainsi que les tests de partage s'exécutent normalement. Le code de sortie n'est pas affecté.

| Appareil | Procédure |
|---|---|
| **PC/serveur Windows** | Lancez aussi CCNetSpeedCheck sur cet appareil → bouton *Démarrer ce PC comme serveur iperf3* en haut à droite de l'en-tête. Un nouveau clic arrête le serveur. Sinon, exécutez `iperf3.exe -s` en ligne de commande. |
| **Linux** | `apt install iperf3` ou `dnf install iperf3`, puis `iperf3 -s`. Pour un fonctionnement permanent : `systemctl enable --now iperf3`, si la distribution fournit une unité. |
| **Synology / QNAP** | Via SSH, si iperf3 est disponible (paquet communautaire Synology, Entware), ou comme conteneur Docker, p. ex. `networkstatic/iperf3 -s`. |
| **Routeur / pare-feu** | De nombreux systèmes (OPNsense, pfSense, MikroTik avec conteneurs) proposent iperf3 comme paquet. |

**Pare-feu :** les connexions entrantes sur le port 5201 doivent être autorisées. Lorsque le serveur est démarré avec le bouton, CCNetSpeedCheck vérifie le pare-feu Windows. S'il bloque, le programme propose de créer les règles adaptées (TCP et UDP sur le port iperf3, uniquement pour `iperf3.exe` ; Windows demande les droits d'administrateur via l'UAC). Le serveur s'exécute de façon invisible en arrière-plan ; ses messages (connexions, résultats, erreurs) apparaissent sur la page *Journal*. Les pare-feu d'autres éditeurs ne sont pas vérifiés. Manuellement, en tant qu'administrateur :

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Un serveur iperf3 ne traite qu'**un seul** test à la fois. Si une autre mesure est en cours, il répond « server is busy ».

## 4. Utilisation

### 4.1 Page « Mesure »

**Cible**

| Champ | Signification |
|---|---|
| *Cible* | Nom d'hôte, adresse IPv4 ou IPv6 de l'appareil (p. ex. `wnas`, `192.168.118.118`, `2001:db8::5`, aussi `[fe80::1%12]`). **Ping, iperf3 et le test du partage se rapportent tous à cette cible.** Les cibles récentes figurent dans la liste. |
| *Adresse* | Sélectionnable uniquement pour les noms d'hôte (pour une adresse IP, la famille est fixée) : **Automatique** – Windows choisit l'adresse comme pour une copie normale (par défaut) ; **IPv4 uniquement** ou **IPv6 uniquement** – la mesure utilise cette adresse IP ; **IPv4 puis IPv6** – toutes les mesures sont effectuées une fois par famille d'adresses, les résultats apparaissent côte à côte (marqués « v4 »/« v6 »). Si la cible n'a qu'une famille d'adresses, seule celle-ci est mesurée. |
| *Vérifier* | Contrôle rapide sans mesure : résolution de nom, ping, adaptateur local avec vitesse de liaison, accessibilité du port iperf3 et du chemin. Une boîte d'attente indique l'étape en cours. Pour une cible injoignable, la vérification peut durer jusqu'à environ 30 secondes. *Annuler* prend effet après l'étape en cours. |
| *Débit réseau (iperf3, facultatif)* / *Port* | Active la mesure iperf3. Le port doit correspondre au serveur. |
| *Mesurer le partage sur la cible (DiskSpd)* | Active la mesure DiskSpd. Indiquez seulement le **partage** avec un sous-dossier éventuel, p. ex. `donnees\speedtest` ; la mesure porte sur `\\<cible>\donnees\speedtest` (pour IPv6 dans la notation `…ipv6-literal.net`). Un chemin collé `\\<cible>\…` est décomposé automatiquement ; s'il pointe vers un autre serveur, un message apparaît. Un chemin local comme `D:\Test` mesure à la place un lecteur de ce PC. Le droit d'écriture est requis dans le dossier cible. |
| *Utilisateur / Mot de passe* | Facultatif pour les partages avec leur propre authentification (p. ex. `NAS\admin`). Vide = session Windows actuelle. Le mot de passe n'est **pas** enregistré. |

**Étendue**

- *Ping / latence* : Oui ou Non
- *Profil* :

  | Profil | iperf3 par sens | DiskSpd par test | Fichier test | Pings |
  |---|---|---|---|---|
  | Rapide | 5 s (+1 s ignorée) | 10 s (+2 s de préchauffage) | 1 Go | 5 |
  | Standard | 10 s (+2 s) | 20 s (+5 s) | 4 Go | 10 |
  | Approfondi | 30 s (+3 s) | 60 s (+10 s) | 16 Go | 30 |
  | Personnalisé | valeurs des *Paramètres* | | | |

  Tous les autres paramètres (flux, tailles de bloc, tests …) proviennent toujours des paramètres.

Sous le profil s'affichent l'étendue et la **durée estimée**.

**Exécution**

*Démarrer la mesure* exécute toutes les étapes sélectionnées l'une après l'autre. Le bouton est désactivé immédiatement. Barre de progression, étape en cours, temps écoulé et temps restant sont affichés. Le diagramme se met à jour après chaque étape. *Annuler* arrête immédiatement le test en cours. Le fichier de test est tout de même supprimé et un lecteur connecté temporairement est déconnecté.

Ordre des étapes (avec *IPv4 puis IPv6*, une fois par famille d'adresses) :
1. Résoudre la cible, déterminer l'adaptateur local
2. Ping
3. Envoi iperf3, puis réception iperf3
4. Préparer le partage :
   - connecter un lecteur si nécessaire
   - vérifier le dossier, l'espace libre et le droit d'écriture
5. DiskSpd : écriture séquentielle (crée le fichier de test), lecture séquentielle, écriture aléatoire, lecture aléatoire
6. Supprimer le fichier de test, déconnecter le lecteur

Si la connexion iperf3 échoue, le second sens est ignoré. Si le fichier de test ne peut pas être créé, les autres tests DiskSpd sont abandonnés. Ainsi, aucun temps n'est perdu.

### 4.2 Le diagramme

- **Débit attendu (en haut à droite de l'en-tête du diagramme):** référence pour l'évaluation, par défaut **1 Gbit/s**. Vous pouvez choisir de 10 Mbit/s à 40 Gbit/s ou *Automatique*. *Automatique* utilise la vitesse de liaison de l'adaptateur local par lequel la cible est jointe. Si elle ne peut pas être déterminée, elle est estimée. Il peut être modifié à tout moment – avant, pendant ou après une mesure, y compris pour une mesure chargée depuis l'historique. L'évaluation, le diagramme, les remarques et les exports sont recalculés immédiatement.
- **En-tête :** cible, adresse IP, heure, adaptateur local, débit attendu (avec sa source) et partage.
- **Jauge :** meilleur débit de la mesure. Les valeurs réseau sont prioritaires, sinon la meilleure valeur séquentielle du partage est utilisée. L'échelle est logarithmique (1 M … 10 G). Le triangle bleu marque le débit attendu. Sans valeur, l'aiguille repose grisée au début de l'échelle.
- **Évaluation :**
  - niveau et part de l'attente
  - niveau atteint (p. ex. « Gigabit Ethernet atteint – 40 % de 2,5 Gbit/s »)
  - envoi/réception, ping
  - remarques automatiques
- **Barres de comparaison :** tous les débits sur une échelle logarithmique. Des lignes pointillées marquent 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, optionnellement 2,5/5/7,5 Gbit/s, 10 Gbit/s et – dès que l'échelle atteint 100 Gbit/s – 40 Gbit/s. Si des libellés sont trop proches, l'un passe sur la seconde ligne ou est omis ; la ligne reste. La ligne bleue représente le débit attendu. À droite figurent Mbit/s, MB/s et pourcentage ; pour les accès aléatoires IOPS et latence.

La couleur des barres indique l'évaluation (voir [section 6](#6-comprendre-les-résultats)). Les accès aléatoires sont en bleu neutre. Les résultats DiskSpd sont libellés « Partage : … » (ou « Lecteur : … » pour un chemin local).

## 5. Paramètres en détail

Toutes les modifications s'appliquent immédiatement à la mesure suivante. Elles sont enregistrées automatiquement à la fermeture. *Enregistrer les paramètres* les écrit immédiatement, *Annuler les modifications* recharge l'état enregistré, *Par défaut* réinitialise tout sauf les cibles, les chemins des programmes et la langue.

### 5.1 iperf3

| Paramètre | Défaut | Explication |
|---|---|---|
| Durée par sens | 10 s | `-t` ; effectif uniquement dans le profil *Personnalisé* |
| Ignorer la montée en charge | 2 s | `-O` ; sinon le « slow start » TCP fausse les mesures courtes |
| Flux parallèles | 4 | `-P` ; à partir de 1 Gbit/s, un seul flux ne remplit souvent pas la liaison (CPU, taille de fenêtre). 1 flux donne une impression de « copie d'un fichier ». |
| Sens | Envoi + réception | Envoi = ce PC envoie ; réception = l'appareil envoie (`-R`) |
| Protocole | TCP | UDP envoie à débit fixe et fournit gigue et perte de paquets |
| UDP Mbit/s | 1000 | débit cible **total** ; réparti sur les flux (`-b` par flux) |
| Taille de fenêtre TCP | vide | `-w`, p. ex. `1M` pour des latences élevées (WAN/VPN) |
| Délai de connexion | 3000 ms | `--connect-timeout` (iperf3 3.8 ou plus récent) ; 0 pour les versions plus anciennes |
| Autres paramètres | – | ajoutés tels quels, p. ex. `-Z` (zero copy), `-l 64K` |

La version IP résulte du choix *Adresse* sur la page *Mesure*.

### 5.2 DiskSpd

| Paramètre | Défaut | Explication |
|---|---|---|
| Taille du fichier test | 4096 Mo | profil *Personnalisé*. Doit être nettement **plus grand que la RAM du serveur**. Sinon le test de lecture mesure le cache RAM du serveur. |
| Durée par test | 20 s | `-d` |
| Préchauffage | 5 s | `-W`, non comptabilisé |
| Cache | Pas de cache + écriture immédiate (`-Sh`) | `-Sh` : réaliste, chaque écriture doit être confirmée par le serveur. `-Su` : seul le cache Windows local est désactivé. *Avec cache* : donne souvent des valeurs irréalistes. |
| Séquentiel : bloc / file / threads | 1024 Ko / 8 / 1 | copie typique de gros fichiers (`-s` ; avec plus d'un thread `-si`, pour que les threads se partagent un flux séquentiel) |
| Aléatoire : bloc / file / threads | 4 Ko / 32 / 4 | nombreux petits accès, p. ex. base de données ou PST Outlook (`-r`) |
| Tests | Écriture séq., lecture séq., lecture aléatoire | L'écriture aléatoire est facultative car elle sollicite fortement le stockage |
| Écrire des données aléatoires | activé | `-Z` ; évite des valeurs gonflées avec compression/déduplication |
| Supprimer le fichier de test | activé | À désactiver si plusieurs mesures se suivent. Le fichier est alors recréé la fois suivante. |
| Connecter le chemin UNC comme lecteur | désactivé | Désactivé (par défaut) : DiskSpd mesure directement via le chemin UNC ; avec utilisateur/mot de passe, une connexion sans lettre de lecteur est établie puis supprimée. Activé : `\\serveur\partage` est connecté temporairement à une lettre libre puis déconnecté – normalement inutile. |
| Autres paramètres | – | p. ex. `-D500` (statistiques toutes les 500 ms), `-g100M` (limitation) |

> **Note de sécurité :** le fichier de test s'appelle `CCNSC_<nom de l'ordinateur>_test.dat`. Seul ce fichier est supprimé ; les autres fichiers du dossier cible ne sont pas modifiés. Le dossier cible devrait néanmoins être prévu pour les tests (p. ex. `\\serveur\donnees\_speedtest`).

### 5.3 Ping et général

| Paramètre | Défaut | Explication |
|---|---|---|
| Nombre de pings | 10 | profil *Personnalisé* |
| Délai du ping | 1000 ms | |
| Enregistrer automatiquement les résultats dans l'historique | activé | |
| Ouvrir le rapport HTML après l'enregistrement | activé | |
| Lignes de référence 2,5/5/7,5 Gbit/s | activé | niveaux multi-gig dans le diagramme, le texte de niveau et le tableau de comparaison |
| Échelle du diagramme jusqu'à | Automatique | *Automatique* : jusqu'à 10 Gbit/s, jusqu'à 100 Gbit/s pour des valeurs ou une attente plus élevées. *10 Gbit/s* : échelle fixe. *100 Gbit/s* : ligne 40 Gbit/s toujours visible, plages basses légèrement comprimées. |
| CSV avec virgule décimale | activé | pour Excel en français/allemand ; désactivé = point décimal |
| Langue | Automatique | en bas de la page *Paramètres*, voir 5.5 |

### 5.4 Évaluation

| Paramètre | Défaut |
|---|---|
| « Très bon » à partir de | 85 % de l'attente nette |
| « Bon » à partir de | 60 % |
| « Moyen » à partir de | 35 %, en dessous « Faible » |
| Efficacité TCP nette | 95 % du nominal |

### 5.5 Langue

CCNetSpeedCheck est multilingue. Sont intégrés l'**allemand, l'anglais, le français, l'espagnol, l'italien, le polonais** et le **néerlandais**.

- **Automatique (par défaut) :** la langue d'affichage de Windows est utilisée. Pour les langues sans traduction, l'interface anglaise apparaît.
- **Définir manuellement :** *Paramètres → Langue / Language*. La modification est enregistrée et prend effet après un redémarrage ; CCNetSpeedCheck propose le redémarrage immédiatement.
- **Ligne de commande :** `/lang=de|en|fr|es|it|pl|nl|auto` (également enregistré).
- **INI :** `[General] Language=auto|de|en|fr|es|it|pl|nl`

La langue détermine aussi le format des nombres et des dates dans l'interface, le rapport et le résumé texte (p. ex. français `1 234,5` / `06/12/2026`, anglais `1,234.5` / `2026-12-06`). Le séparateur décimal du CSV reste piloté par *CSV avec virgule décimale*. *Ouvrir le manuel* affiche le manuel dans la langue de l'interface ; si le fichier manque à côté du programme, la version sur GitHub est ouverte.

**Ajouter une autre langue :** copiez `lang\templates\en.lng` sous `lang\<code>.lng` (p. ex. `lang\pt.lng`) à côté du programme et adaptez-le :

```
@Code=pt
@Name=Português
@LangIds=16            identifiant de langue Windows primaire (hex), plusieurs séparés par des virgules
@Decimal=,
@Thousands=.           (les espaces sont autorisés)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … sont des espaces réservés, `\n` est un saut de ligne. Les entrées manquantes s'affichent en anglais. Un fichier `.lng` d'une langue intégrée dans `lang\` remplace certains textes intégrés. Enregistrez le fichier en UTF-8. Les traductions sont les bienvenues dans le projet.

Les entrées d'historique déjà enregistrées conservent les libellés de la langue dans laquelle elles ont été mesurées.

## 6. Comprendre les résultats

### 6.1 Net plutôt que brut

Une liaison gigabit ne transfère jamais 1000 Mbit/s de **données utiles**. Trames Ethernet, préambule, espaces inter-trames ainsi qu'en-têtes IP et TCP coûtent environ 5 % avec une MTU de 1500. Sous Windows (sans horodatage TCP), on obtient donc au maximum environ **950 Mbit/s ≈ 119 Mo/s**. CCNetSpeedCheck évalue par rapport à cette valeur nette (efficacité TCP nette 95 %). Si une mesure atteint 950 Mbit/s, elle affiche « 100 % – Très bon ». Les valeurs jusqu'à 105 % sont considérées comme tolérance de mesure et affichées à 100 % ; au-delà seulement, la part réelle apparaît, avec la remarque que l'attente est probablement trop basse.

| Nominal | TCP net ≈ | ≈ Mo/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1 188 |
| 40 Gbit/s | 38 Gbit/s | 4 750 |

### 6.2 Niveaux d'évaluation

| Couleur | Niveau | Signification |
|---|---|---|
| 🟢 vert | Très bon (≥ 85 %) | La liaison est pratiquement exploitée à fond. |
| 🟢 vert clair | Bon (≥ 60 %) | correct, légères réserves |
| 🟡 jaune | Moyen (≥ 35 %) | nettement en dessous de ses capacités |
| 🔴 rouge | Faible (< 35 %) | problème évident |
| 🔵 bleu | non évalué | accès aléatoires (IOPS) – dépendent du stockage, pas de la liaison |

Le ping est évalué séparément :

| Ping moyen | Niveau |
|---|---|
| ≤ 1 ms sans perte | très bon (LAN) |
| ≤ 5 ms | bon |
| ≤ 30 ms | moyen (WAN/VPN) |
| au-delà ou ≥ 5 % de perte | faible |

### 6.3 Cas typiques

| Observation | Cause possible |
|---|---|
| ≈ 950 Mbit/s avec un adaptateur 10 Gbit/s (« Faible », remarque « correspond presque exactement à 1 Gbit/s ») | Un tronçon du chemin ne fonctionne qu'à 1 Gbit/s : port/liaison montante du commutateur, l'appareil distant (NAS) ou sa carte réseau. Si c'est voulu, choisissez 1 Gbit/s comme *Débit attendu* ; l'évaluation se fait alors par rapport à ce chemin. |
| ≈ 95 Mbit/s au lieu de 950 Mbit/s | Le port ou le câble n'a négocié que 100 Mbit/s (fils cassés, vieux commutateur, économie d'énergie) |
| Envoi ≠ réception (> 30 %) | Incohérence de duplex, pilote/offloading, Wi-Fi, charge CPU d'un côté |
| Nombreuses retransmissions | Perte de paquets : câble, tampons du commutateur, problèmes de MTU, chemin saturé |
| Réseau rapide, partage lent | Stockage (HDD/RAID), signature/chiffrement SMB, antivirus, serveur chargé |
| Lecture plus rapide que possible (p. ex. 3 Gbit/s sur 1 Gbit/s) | Fichier de test plus petit que le cache du serveur – agrandir le fichier de test |
| Écriture bien plus lente que la lecture | Écriture immédiate (`-Sh`) sur un stockage sans cache d'écriture, RAID à parité, disques SMR |
| Valeurs très variables | Wi-Fi, charge parallèle, économie d'énergie – mesurer plusieurs fois, profil *Approfondi* |

Plus d'informations : [Méthodologie](Methodology.fr.md).

## 7. Export, historique et journal

- **Rapport HTML :** un fichier unique avec données clés, diagramme (intégré), tableau des résultats, remarques, tableau de comparaison et paramètres de mesure (uniquement pour les outils réellement utilisés), y compris les lignes de commande. Idéal pour l'archivage, l'impression et l'envoi.
- **Diagramme en PNG :** le diagramme en 980 × 700 pixels
- **Copier le texte :** résumé compact pour tickets/e-mails
- **Exporter en CSV :** toutes les valeurs de la mesure en cours
- **Historique :** chaque mesure terminée est ajoutée à `CCNetSpeedCheck_Verlauf.csv`.
  - *Afficher la mesure* (ou double-clic) recharge une mesure antérieure dans le diagramme. Elle peut ensuite être exportée à nouveau.
  - *Ouvrir le CSV* ouvre le fichier, p. ex. dans Excel pour des comparaisons avant/après.
- **Journal :** chaque étape avec l'heure, les lignes de commande exactes et, en option, les sorties brutes complètes d'iperf3/DiskSpd. Il peut en plus être écrit dans `CCNetSpeedCheck.log`. **Ctrl+A** sélectionne tout le journal, p. ex. pour le copier dans un ticket. Les messages d'un serveur iperf3 en cours d'exécution apparaissent aussi ici.

## 8. Ligne de commande et automatisation

```
CCNetSpeedCheck.exe [options]

/host=<nom|IP>        Cible : nom d'hôte, adresse IPv4 ou IPv6
/share=<chemin>       Partage sur la cible (p. ex. donnees\test) ou chemin local (active DiskSpd)
/ip=<auto|4|6|both>   Adresse pour les noms d'hôte (both = IPv4 puis IPv6)
/user=<utilisateur>   Utilisateur pour le partage
/pass=<mot de passe>  Mot de passe (attention : visible dans la liste des processus)
/port=<n>             Port iperf3
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Débit attendu (0 = automatique)
/lang=<auto|de|en|fr|es|it|pl|nl>   Langue de l'interface (enregistrée)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Démarrer la mesure immédiatement
/report=<fichier.html> Enregistrer le rapport HTML après la mesure
/csv=<fichier.csv>    Ajouter les résultats au fichier CSV (créé si nécessaire)
/exit                 Quitter après la mesure (uniquement avec /run)
/?                    Afficher l'aide
```

**Codes de sortie :**

| Code | Signification |
|---|---|
| 0 | tout est OK |
| 1 | au moins une mesure a échoué (un serveur iperf3 injoignable ne compte pas) |
| 2 | annulé |
| 3 | saisie invalide |

Les valeurs de la ligne de commande sont enregistrées comme « récemment utilisées », comme les saisies dans l'interface.

Exemple de mesure de recette de plusieurs sites par fichier batch :

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-siege nas-agence1 nas-agence2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Recette\%%H.html /csv=C:\Recette\tous.csv /exit
  echo %%H: code de sortie !errorlevel!
)
```

## 9. Fichiers et emplacements

| Fichier | Emplacement (par défaut) | Emplacement (portable) |
|---|---|---|
| Paramètres `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | dossier du programme |
| Historique `CCNetSpeedCheck_Verlauf.csv` | idem | dossier du programme |
| Journal `CCNetSpeedCheck.log` (facultatif) | idem | dossier du programme |
| Fichier de test `CCNSC_<PC>_test.dat` | dans le dossier cible choisi (uniquement pendant la mesure) | |
| Langues supplémentaires `lang\<code>.lng` | dossier du programme | dossier du programme |

`CCNetSpeedCheck.ini.example` présente toutes les clés avec leurs valeurs par défaut.

## 10. Dépannage

| Message / symptôme | Solution |
|---|---|
| *iperf3.exe introuvable* | Copiez les fichiers dans `tools\iperf3\` (ou `diskspd.exe` dans `tools\diskspd\`) ou indiquez le chemin dans les paramètres ; testez avec *Vérifier la version*. |
| *Vérifier la version* n'affiche rien | Une DLL manque à côté de `iperf3.exe` : `cygwin1.dll`, avec *dynamic-auth* aussi les DLL OpenSSL. Copiez tout le contenu de l'archive. |
| Remarque *Aucun serveur iperf3 … joignable* | Pas une erreur : aucun `iperf3 -s` ne tourne sur l'appareil (ou autre port, ou un pare-feu bloque). Lancez iperf3 sur l'appareil ou décochez *Débit réseau (iperf3, facultatif)*. Détails dans le journal. |
| Le serveur iperf3 tourne, toujours pas de connexion | Pare-feu sur l'appareil ou entre les deux ; autoriser le port 5201 TCP (pour UDP aussi UDP). Sur un PC Windows avec le bouton serveur, CCNetSpeedCheck propose de créer les règles. |
| *server is busy* | Un test est déjà en cours sur le serveur – patientez un instant. |
| *unrecognized option --connect-timeout* | iperf3 antérieur à 3.8 : réglez le délai de connexion sur 0 ou mettez iperf3 à jour. |
| Accès au partage par adresse IP refusé (adresse *IPv4/IPv6 uniquement*) | Avec une famille d'adresses fixe, la connexion utilise l'adresse IP ; Kerberos n'est alors pas possible et Windows utilise NTLM. Si NTLM est bloqué sur le réseau, choisissez *Automatique* ou saisissez utilisateur/mot de passe. |
| *Erreur 1219* lors de la connexion du partage | Une connexion au serveur avec un autre utilisateur existe déjà. Mesurez sans utilisateur ou supprimez la connexion existante (`net use \\serveur\partage /delete`). |
| *Erreur 1326 / mot de passe incorrect* | Saisissez le nom d'utilisateur sous la forme `SERVEUR\utilisateur` ou `DOMAINE\utilisateur`. |
| *Pas de droit d'écriture* | Choisissez un dossier cible avec droit d'écriture. |
| *Espace libre insuffisant* | Réduisez le fichier de test (profil *Rapide* ou *Personnalisé*). |
| Adaptateur local « inconnu » | Requête WMI impossible (p. ex. droits restreints, adaptateur VPN). L'attente est alors estimée – ou définissez-la explicitement sous *Débit attendu*. |
| Ping « pas de réponse », iperf3 fonctionne | ICMP est bloqué par le pare-feu de l'appareil – sans gravité. |
| Wi-Fi : attente p. ex. « 866 Mbit/s » | Windows indique le débit radio brut. Le Wi-Fi n'en atteint généralement que 50–70 % en net ; choisissez plutôt une attente fixe. |

Pour tous les problèmes, le **journal** avec les lignes de commande exactes est utile. Elles peuvent aussi être exécutées manuellement dans une invite de commandes pour vérification.

## 11. Compilation et tests

- **Compilation :** ouvrez `CCNetSpeedCheck.au3` dans SciTE et compilez avec F7 (AutoIt3Wrapper). Les directives définissent version de fichier, version de produit, description, copyright, nom du produit, société et langue 1033 dans les propriétés du fichier.
  - Pour une nouvelle version, augmentez `Res_Fileversion` et `Res_ProductVersion` **ensemble** et adaptez `$CCNSC_VERSION_SRC` dans `include\CCNSC_Globals.au3`.
  - `Res_Fileversion_AutoIncrement=y` n'augmenterait que la version de fichier ; la version de produit resterait en retrait.
- **Textes des langues :** la source est constituée des fichiers `lang\*.lng`. Après modification, exécutez `AutoIt3.exe _genlang.au3` ; il génère `include\CCNSC_LangData.au3`, qui intègre toutes les langues dans l'EXE. L'autotest vérifie pour chaque langue les clés manquantes et les espaces réservés, et signale si les données intégrées sont plus anciennes que les fichiers `.lng` (relancer alors `_genlang.au3`).
- **Paquets de version :** `AutoIt3.exe _release.au3` génère les données de langue, vérifie (Au3Check, autotest), compile et emballe dans `release\<version>\` :
  - `CCNetSpeedCheck_<version>.zip` – programme (les outils de mesure ne sont pas inclus)
  - `SHA256SUMS.txt`

  Options : `/nozip`, `/nocompile`, `/notests`, `/sign="<commande avec %1>"`, `/nosign`, `/out=<dossier>`. L'emballage utilise 7-Zip, sinon `tar.exe` de Windows, sinon PowerShell.
  L'EXE est signé **avant** l'emballage, afin que le ZIP et `SHA256SUMS.txt` contiennent le fichier signé. La commande de signature provient de `/sign=`, de la variable d'environnement `CCNSC_SIGN` ou de `_release.local.ini` (`[Release]` `Sign=<commande avec %1>`, hors dépôt). Sans commande, le script s'interrompt pour permettre une signature manuelle ; il vérifie ensuite qu'une signature est présente.
- **Contrôle de syntaxe :** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Autotest :** `AutoIt3.exe tests\CCNSC_Tests.au3` vérifie sans réseau :
  - l'analyse d'iperf3 (TCP/UDP/erreurs) et de DiskSpd (succès/erreurs)
  - le formatage, l'évaluation et les lignes de commande
  - le diagramme, le rapport HTML et le CSV
  - les fonctions d'aide cible/famille d'adresses et pare-feu
  - toutes les langues (complètes, espaces réservés, données intégrées à jour)

  Les résultats se trouvent ensuite dans `tests\output\`.
