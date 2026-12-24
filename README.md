VODKA AMD & NVIDIA — LANCEUR UNIVERSEL
LARP — Édition Compatibilité GPU Étendue

Une mise à jour majeure de compatibilité pour les cartes graphiques AMD Radeon et NVIDIA GeForce.

Vodka Launcher a bénéficié d'importantes modifications du code, d'améliorations des lanceurs et d'un élargissement du travail de compatibilité GPU afin de rendre LARP accessible à un plus grand nombre de configurations matérielles.

Le projet vise à améliorer la compatibilité avec les anciennes cartes graphiques NVIDIA, à étendre la prise en charge des GPU AMD et à simplifier considérablement le processus de lancement.

CLAUDE THEFT AUTO — LARP-RDNA1-Vodka-AMD-Launcher
Édition AMD RDNA 1 (série RX 5000 / GFX1010) — Développée à partir de larp-nomesh-patch, avec une solution de repli Mesh Shader pour D3D12 et des outils de diagnostic de synchronisation validés sur du matériel physique pour les GPU RX 5500 / RX 5600 / RX 5700 XT.

Permet d'exécuter LARP sur des GPU D3D12 SM 6.6 plus anciens qui ne disposent pas des fonctionnalités matérielles suivantes :

Les Mesh Shaders matériels.
SV_Barycentrics.
Le Ray Tracing matériel (DXR Tier 1.1).

Cette édition est spécifiquement optimisée et testée sur un véritable GPU AMD RDNA 1 (RX 5700 XT).

Nouveautés
1. Compatibilité NVIDIA étendue

De nouveaux travaux de compatibilité et des configurations de lancement supplémentaires sont destinés aux cartes graphiques NVIDIA, notamment :

GeForce GTX 1060 6 Go.
GeForce GTX 1060 3 Go.
GeForce GTX 1070.
GeForce GTX 1080.
GeForce GTX 1080 Ti.
Autres configurations NVIDIA, sous réserve de tests.

La nouvelle configuration de lancement dédiée aux GTX facilite les essais et l'utilisation de LARP sur des cartes graphiques NVIDIA plus anciennes.

2. Compatibilité AMD Radeon étendue

Le projet intègre désormais des travaux de compatibilité AMD étendus, couvrant plusieurs générations de cartes Radeon.

AMD Radeon RDNA 1 — Série RX 5000
RX 5500.
RX 5600.
RX 5700.
RX 5700 XT.

Cette génération bénéficie notamment :

Des correctifs No-Mesh.
De l'émulation des Mesh Shaders par calcul (Compute).
D'ajustements spécifiques à l'architecture RDNA 1.
AMD Radeon RDNA 2 — Série RX 6000
RX 6400.
RX 6500 XT.
RX 6600.
RX 6700 XT.
RX 6800.
RX 6900 XT.
AMD Radeon RDNA 3 — Série RX 7000
RX 7600.
RX 7700 XT.
RX 7800 XT.
RX 7900 XT.
RX 7900 XTX.
AMD Radeon RDNA 4 — Série RX 9000
RX 9060 XT.
RX 9070.
RX 9070 XT.

Des tests complémentaires restent nécessaires pour valider chaque modèle, chaque pilote et chaque configuration matérielle.

3. Amélioration des lanceurs

Nous avons modifié le code des lanceurs et amélioré leur fonctionnement général.

Nos objectifs :

Rendre les options de lancement plus accessibles.
Simplifier les configurations adaptées aux différents GPU.
Étendre la compatibilité à davantage de générations de cartes graphiques.
Faciliter le passage d'une configuration de lancement à une autre.
Améliorer les outils de diagnostic et de dépannage.
Proposer des scripts de démarrage plus simples et plus pratiques.

L'objectif est de permettre à davantage d'utilisateurs de profiter de LARP sans devoir effectuer de nombreuses manipulations techniques.

4. Configuration GTA VI Ultimate Edition

Le projet intègre une configuration communautaire orientée vers GTA VI Ultimate Edition dans le cadre de l'environnement LARP.

Il s'agit d'une configuration communautaire et non d'une édition officielle de Rockstar Games ni d'une certification officielle de compatibilité.

Lanceurs inclus dans le projet
Fichier  Fonction
Luncher-vodka.cmd Lanceur principal Vodka
luncher-Mode-Wide.cmd   Mode de lancement à compatibilité étendue
Play-LARP-gtx-1060.cmd  Lanceur adapté aux GTX 1060
Play-LARP-NoMesh-fix-rx-5000.cmd Lanceur avec correctifs No-Mesh pour RX 5000
Améliorations techniques

Le projet comprend différents travaux portant sur :

La compatibilité Direct3D 12 (D3D12).
L'émulation des Mesh Shaders par calcul.
Les diagnostics de synchronisation GPU.
La compatibilité des pipelines de shaders.
Les ajustements spécifiques à AMD RDNA 1.
L'amélioration des configurations de lancement.
Le diagnostic des problèmes liés au matériel.
Informations importantes sur la compatibilité

Toutes les cartes graphiques n'ont pas encore été testées physiquement.

La compatibilité dépend notamment :

De l'architecture du GPU.
De la version du pilote graphique.
Des fonctionnalités DirectX 12 disponibles.
De la prise en charge de Shader Model.
De la quantité de mémoire vidéo disponible.
De la configuration du jeu et du système.

Les travaux de compatibilité RX 5000 constituent le principal axe de développement RDNA 1.

La compatibilité des séries RX 6000, RX 7000 et RX 9000 reste soumise à une validation sur les différents modèles.

Avis concernant le développement par intelligence artificielle et procédure d'installation
Déclaration de développement 100 % IA : Ce dépôt, l'intégration de l'émulation des Mesh Shaders par calcul, les outils de diagnostic de synchronisation D3D12 ainsi que la préparation des versions distribuables ont été développés entièrement par intelligence artificielle, sous direction humaine et avec une implémentation réalisée par IA via Claude et Gemini.

Besoin d'aide pour l'installation ou le diagnostic d'un plantage ?

N'hésitez pas à utiliser un assistant IA (Claude, ChatGPT, Gemini ou Codex) avec le résultat de la commande larp.exe zip-logs.

Vous pouvez également ouvrir un ticket dans la section Issues et joindre vos fichiers journaux.

Dernière version disponible — v0.5.0-rdna1
Téléchargement : récupérez immédiatement le fichier larp-rdna1-v0.5.0.zip dans la section Releases.
Version de prépublication — v0.5.5-rdna1
Essai anticipé : récupérez le fichier larp-rdna1-v0.5.5.zip dans la section Releases.

Les versions de prépublication peuvent être moins stables. En cas de problème, privilégiez la version v0.5.0.

Limitations actuelles et attentes réalistes
Version expérimentale / en cours de développement : Cette version n'a pas encore été testée sur une partie complète du jeu. Merci de signaler les plantages, les anomalies graphiques et les résultats de FPS dans l'onglet Issues !
Signalement des bugs

Si vous rencontrez un plantage ou un blocage du périphérique graphique (0x887A0006) :

Ouvrez PowerShell.
Exécutez la commande suivante :

larp.exe zip-logs

Récupérez le fichier .zip généré.
Glissez-déposez ce fichier dans un nouveau ticket GitHub.
Ajoutez le modèle de votre carte graphique ainsi que la version de votre pilote AMD Adrenalin.
Limites de performances matérielles

L'architecture RDNA 1 ne disposant pas de Mesh Shaders matériels ni du DXR Tier 1.1, tous les Mesh Shaders sont exécutés via une émulation par calcul (cs_6_6 + VS décompressé).

Sur des cartes de classe RX 5700 / RX 5700 XT, les performances attendues sont d'environ 15 à 25 FPS natifs.

Il est recommandé de laisser la génération d'images (Frame Generation) désactivée au départ, jusqu'à ce que les performances de base soient stables.

Démarrage rapide (aucune compilation nécessaire)
Étape 1 — Télécharger le projet

Récupérez le fichier larp-rdna1-v0.5.0.zip depuis la page Releases.

Étape 2 — Extraire les fichiers

Décompressez l'archive dans un dossier propre, par exemple :

D:\larp-rdna1\

Conservez impérativement larp.exe et le sous-dossier D3D12\ côte à côte dans la même arborescence.

Étape 3 — Installer les composants nécessaires

Installez le package Microsoft Visual C++ 2015–2022 Redistributable (x64) si celui-ci n'est pas déjà présent sur votre système.

Étape 4 — Lancer LARP

Ouvrez PowerShell et exécutez le programme en indiquant le chemin du fichier exécutable du jeu :

powershell
.\larp.exe run --execute --console series-s "D:\Games\Title\game_scarlett_master.exe"

Raccourcis utiles en jeu
Touche   Fonction
F10 / F1 / Insert Afficher ou masquer le menu des paramètres
F9 Afficher ou masquer l'interface de performances
F7 Changer la vue de la caméra
Paramètres par défaut RDNA 1 et compatibilité
Matériel ciblé

Développé et testé sur une véritable carte AMD Radeon RX 5700 XT (gfx1010).

La compatibilité cible également les cartes des séries RX 5500, RX 5600 et RX 5700, ainsi que les anciens GPU D3D12 ne disposant pas du DXR.

Protections AMD automatiques

Sur les systèmes Windows équipés de GPU RDNA 1, le programme active automatiquement les paramètres suivants :

LARP_HEAP_FIRST_LANE=1
LARP_COHERENT_VIEWS=1
LARP_LOOP_EXIT=1
LARP_JOIN_EDGES=1
Émulation des Mesh Shaders par calcul : LARP_MESH_EMULATION

Ces paramètres permettent d'appliquer les ajustements de compatibilité prévus pour l'architecture AMD RDNA 1.

Paramètres de diagnostic

Pour activer les diagnostics D3D12 et capturer les informations relatives aux suppressions du périphérique graphique, définissez les variables suivantes avant de lancer larp.exe :

powershell
$env:LARP_D3D12_DEBUG='1'
$env:LARP_D3D12_DRED='1'


Vous pouvez également exécuter :

powershell
larp.exe zip-logs


Cette commande regroupe les journaux dans une archive ZIP destinée au signalement d'un problème.

Compilation à partir des sources
1. Installer les outils nécessaires

Installez les composants suivants :

La chaîne d'outils Rust (rustup).
Les outils de compilation Visual Studio C++ x64.
Le Windows SDK.
Le compilateur dxc.exe.
2. Récupérer le dépôt et compiler

Clonez le dépôt, puis exécutez Cargo dans le dossier larp\ :

powershell
cd larp
cargo build --release


Cette commande lance la compilation en mode Release.

3. Exécuter le test de diagnostic Mesh Fallback sur RX 5700 XT

Pour effectuer le test de diagnostic de synchronisation sur une véritable RX 5700 XT, utilisez :

powershell
$env:LARP_D3D12_DEBUG='1'; $env:LARP_D3D12_DRED='1'; $env:LARP_ALLOW_NO_RT='1'
cargo test -p larp-gpu --lib --features diagnostics host::sync_repro -- --ignored --nocapture --test-threads=1


Ce test permet d'examiner le comportement de synchronisation GPU dans le cadre des diagnostics RDNA 1.

Licence et crédits

Le projet est distribué sous licence GPL-3.0-or-later.

Consultez les fichiers suivants :

larp/LICENSE
THIRD-PARTY-NOTICES.md
Projets d'origine

Le développement repose sur plusieurs projets et travaux communautaires :

LARP : https://gtahub.st
larp-nomesh-patch : https://github.com/cgz12345/larp-nomesh-patch
VIctory-RDNA1-Hybrid : https://github.com/frojo2211-ctrl/VIctory-RDNA1-Hybrid

Les méthodes de diagnostic et certains correctifs ont été adaptés à partir de ces projets.

Contributeurs de la communauté

Le projet intègre notamment :

Des correctifs de shaders et de barrières de synchronisation RDNA 1.
La conversion des opérations Ray Query pour les GPU ne disposant pas du DXR.
Des améliorations générales de compatibilité matérielle.
Des contributions issues des projets en amont et de la communauté LARP.

Contributeurs mentionnés :

@itszzshotz
cicicitroen
@1titcharito-ops
@Ithec ytoutube
La communauté LARP.
OBJECTIFS DU PROJET

Notre objectif est simple :

Rendre LARP accessible au plus grand nombre, y compris aux utilisateurs disposant d'anciennes cartes graphiques NVIDIA et AMD Radeon.

Plus de cartes graphiques compatibles. Plus de possibilités de lancement. Une meilleure accessibilité. Des améliorations continues.

🎮 IMPORTER LES PARAMÈTRES GTA VI — VODKA AMD & NVIDIA LAUNCHER
⚙️ Évitez de tout reconfigurer dans le jeu !

Pour vous éviter de devoir reprendre tous les réglages de GTA VI depuis le début, j'ai préparé une configuration que vous pouvez directement importer dans votre installation de LARP.

J'ai regroupé les paramètres dans le dépôt Vodka-AMD-Launcher afin que vous puissiez les récupérer facilement et les installer sans devoir refaire manuellement toute la configuration du jeu.

L'objectif est simple : vous faire gagner du temps et vous permettre de profiter directement du jeu avec les réglages que j'ai préparés.

📁 Où trouver les paramètres que j'ai préparés ?

Les fichiers de configuration sont directement disponibles dans le dépôt GitHub, à cet emplacement :

text
Vodka-AMD-Launcher\larp\config-gta6-par-defaut


Ce dossier contient les deux répertoires de configuration à importer :

text
Player~333dc56ddffd8ea0
SettingsProfileSettings~0b4e25fca06268d


C'est à cet emplacement que j'ai regroupé les paramètres prêts à être utilisés. Il vous suffit de récupérer ces deux dossiers pour importer ma configuration.

📁 Où faut-il installer les paramètres ?

Dans votre installation de LARP, rendez-vous dans le répertoire suivant :

text
C:\Users\OKI\Downloads\Vodka-AMD-Launcher\larp\data\7952987A\saves\0009000000000001\00000000-0000-0000-0000-00007952987a


C'est dans ce dossier que doivent être ajoutés les paramètres.

Vous devez y retrouver les deux répertoires suivants :

Player~333dc56ddffd8ea0 : données du profil joueur.
SettingsProfileSettings~0b4e25fca06268d : paramètres et configurations du jeu.
📥 Comment importer ma configuration ?
Ouvrez le dossier du dépôt GitHub :

Vodka-AMD-Launcher\larp\config-gta6-par-defaut

Copiez les deux dossiers :
Player~333dc56ddffd8ea0
SettingsProfileSettings~0b4e25fca06268d
Ouvrez ensuite le dossier de destination de LARP indiqué précédemment :

larp\data\7952987A\saves\0009000000000001\00000000-0000-0000-0000-00007952987a

Collez les deux dossiers à cet emplacement.
Si Windows demande de remplacer des fichiers existants, confirmez uniquement après avoir effectué une sauvegarde de vos anciens paramètres.
Lancez LARP avec le lanceur Vodka AMD & NVIDIA.
🚀 Pourquoi importer cette configuration ?
Plus besoin de refaire tous les réglages depuis zéro.
Récupération directe des paramètres que j'ai préparés.
Configuration déjà regroupée dans le dépôt GitHub.
Installation simplifiée et rapide.
Gain de temps après une nouvelle installation.
Possibilité de retrouver rapidement les réglages préparés.
⚠️ IMPORTANT

Avant toute modification, pensez à sauvegarder vos anciens dossiers Player et SettingsProfileSettings.

Veillez à copier les deux dossiers dans le bon répertoire de destination et non à placer le dossier config-gta6-par-defaut directement dans le dossier saves.

Le chemin indiqué avec C:\Users\OKI\ est un exemple : remplacez OKI par votre nom de session Windows si nécessaire.

VODKA AMD & NVIDIA — LANCEUR UNIVERSEL

J'ai déjà préparé les réglages pour vous. Téléchargez-les, importez-les et évitez de perdre du temps à tout reconfigurer !