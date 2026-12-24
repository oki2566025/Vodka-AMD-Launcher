Écriture

GUIDE-MISE-A-JOUR-ET-MAINTENANCE-VODKA-AMD-LAUNCHER.md

GUIDE DE MISE À JOUR, MAINTENANCE ET INTÉGRATION DES MODIFICATIONS

Projet : Vodka-AMD-Launcher

Document de référence pour les futures mises à jour, la maintenance et la préservation des modifications apportées au projet.

1. OBJECTIF DE CE DOCUMENT

Ce document a pour objectif d'expliquer précisément comment effectuer les futures mises à jour de Vodka-AMD-Launcher sans perdre les modifications importantes apportées personnellement au dépôt.

Attention : le dépôt actuel n'est plus une copie intacte du projet original.

Dépôt original : https://github.com/ihateturtles41sigma/larp-rdna1

Le projet a été repris à partir du travail d'un développeur tiers. Les modifications apportées ont notamment permis de corriger un problème important concernant l'activation automatique des éditions du jeu et de leurs extensions.

À l'origine, les correctifs de compatibilité graphique fonctionnaient, mais l'activation des contenus Ultimate Edition et Vice City n'était pas correctement assurée.

Les fichiers nécessaires à la reconnaissance des extensions n'étaient donc pas transmis correctement au jeu.

Des modifications ont été réalisées pour résoudre ce problème et assurer la transmission des informations d'édition au moment du lancement.

Ces changements font désormais partie intégrante du fonctionnement attendu de Vodka-AMD-Launcher.

Une mise à jour effectuée sans tenir compte de ces adaptations pourrait :

- Supprimer les corrections apportées à l'activation des extensions.
- Désactiver à nouveau l'Ultimate Edition.
- Empêcher l'activation automatique du pack Vice City.
- Casser la transmission des identifiants DLC.
- Réintroduire les problèmes précédemment corrigés dans les scripts.
- Supprimer des diagnostics nécessaires.
- Modifier le comportement des lanceurs AMD et NVIDIA.
- Réintroduire des erreurs dans les arguments transmis aux exécutables.
- Supprimer des fichiers ajoutés personnellement.
- Rendre certaines configurations incompatibles avec les nouvelles versions.

La priorité absolue est de conserver le fonctionnement de l'activation automatique des éditions et des DLC, en plus de préserver les correctifs graphiques existants.

2. DIFFÉRENCE ENTRE LE PROJET ORIGINAL ET VODKA-AMD-LAUNCHER

Vodka-AMD-Launcher repose sur un logiciel développé initialement par un autre développeur.

Le propriétaire actuel du dépôt n'est pas l'auteur original du logiciel. Il a repris son travail, l'a adapté et a apporté des modifications afin de corriger certains problèmes de fonctionnement.

Il faut donc distinguer trois catégories :

1. Les fonctionnalités et correctifs provenant du développeur original.
2. Les adaptations communautaires et les correctifs de compatibilité GPU.
3. Les modifications personnelles apportées au dépôt pour corriger l'activation des éditions, les DLC et le fonctionnement des lanceurs.

Il est particulièrement important de comprendre que les correctifs graphiques et l'activation des extensions sont deux fonctionnalités distinctes.

Les correctifs No-Mesh et les adaptations GPU pouvaient fonctionner sans que le jeu reconnaisse correctement les extensions Ultimate Edition et Vice City.

Le travail effectué a précisément pour objectif de résoudre cette seconde partie.

Il ne faut donc jamais remplacer aveuglément le dépôt actuel par une nouvelle version du projet original.

Une nouvelle version du développeur pourrait réintroduire le problème d'activation des extensions si les modifications personnelles ne sont pas réintégrées.

3. RÈGLE ABSOLUE : NE RIEN ÉCRASER AVANT ANALYSE

Avant toute mise à jour :

- Examiner la structure complète du dépôt.
- Identifier les fichiers modifiés personnellement.
- Identifier les fichiers ajoutés.
- Comparer les fichiers avec la nouvelle version originale.
- Vérifier les dépendances entre les scripts.
- Contrôler les arguments transmis aux exécutables.
- Vérifier les variables d'environnement.
- Vérifier la transmission des identifiants DLC.
- Préserver les configurations existantes.
- Sauvegarder intégralement le dépôt actuel.
- Préparer un plan d'intégration avant toute modification.

Aucun fichier ne doit être remplacé simplement parce qu'une version plus récente existe.

Les modifications doivent être intégrées sélectivement.

4. HISTORIQUE COMPLET DES MODIFICATIONS PERSONNELLES

Les modifications documentées ci-dessous ont été réalisées dans :

C:\Users\OKI\Downloads\larp-rdna1

Elles doivent être considérées comme des adaptations spécifiques à Vodka-AMD-Launcher.

4.1 Fichiers existants modifiés

Fichier | Modification effectuée et raison
larp\Launch-LARP-NoMesh.ps1 | Ajout de la lecture de l'édition du jeu, correction de l'ordre des arguments avec transmission de l'exécutable puis de -- -skipToIIS, et ajout de diagnostics dans le journal. Cette modification permet de préserver le fonctionnement du lanceur No-Mesh tout en intégrant la transmission de l'édition.
larp\Launch-LARP-GTXps1 | Ajout de la lecture de l'édition du jeu, suppression d'un argument $resolvedGame qui n'existait pas et ajout de diagnostics. Cette adaptation permet de conserver le fonctionnement du lanceur GTX tout en prenant en compte l'édition du jeu.
examples\Launch-LARP-NoMesh.ps1 | Ajout de -- -skipToIIS et du diagnostic de l'édition. Cette modification permet d'aligner l'exemple de lancement sur le fonctionnement attendu.
Play-LARP-gtx.cmd | Correction du guillemet fermant manquant dans l'argument -File "...ps1" %*. Cette correction permet au script CMD d'appeler correctement le script PowerShell.
Luncher-vodka.cmd | Ajout d'une ligne de diagnostic avant le lancement du launcher.
luncher-Mode-Wide.cmd | Ajout de la même ligne de diagnostic avant le lancement, sans modifier les options Wide existantes.

Ces six fichiers doivent impérativement être comparés et leurs modifications préservées lors de chaque mise à jour.

4.2 Fichiers ajoutés personnellement

Les fichiers suivants ont été ajoutés au dépôt :

Fichier | Fonction et importance
larp\Resolve-LarpEdition.ps1 | Nouveau script chargé de lire launcher-config.json et de préparer la variable LARP_OWNED avant le lancement de vodka.exe. Élément central de la transmission de l'édition et des DLC.
tests\edition-transmission-matrix.ps1 | Test automatisé permettant de vérifier la transmission de l'édition avec un faux exécutable, sans lancer réellement le jeu.
docs\rapport-edition-ultime-larp-owned.md | Rapport technique détaillant le fonctionnement de la transmission de l'édition Ultimate et des identifiants DLC.

Ces trois fichiers ne doivent pas être supprimés lors d'une synchronisation avec le projet original.

Ils doivent être conservés et réintégrés dans toute nouvelle version, sauf si une solution équivalente est développée, vérifiée et testée.

5. PROBLÈME INITIAL : ACTIVATION INCORRECTE DES EXTENSIONS

5.1 Situation avant les modifications

Le projet original possédait déjà plusieurs fonctionnalités de compatibilité graphique.

Les lanceurs et les correctifs destinés aux GPU concernés pouvaient fonctionner.

Cependant, l'activation des extensions du jeu n'était pas correctement assurée.

Le problème concernait notamment :

- La reconnaissance de l'édition Ultimate.
- L'activation automatique du pack Vice City.
- La transmission des identifiants correspondant aux contenus possédés.
- La prise en compte effective de ces informations au lancement du jeu.

Le fichier de configuration contenait déjà des paramètres d'activation, mais leur présence ne garantissait pas leur transmission effective à l'exécutable.

Il fallait donc corriger le mécanisme de lancement.

5.2 Configuration existante

Le fichier concerné est :

larp\launcher-config.json

Il contient notamment les paramètres suivants :

json

{
  "ultimateEdition": true,
  "viceCityPack": true
}


Ces valeurs étaient déjà présentes dans la configuration.

Il ne faut donc pas présenter leur création comme une modification personnelle.

Le problème concernait leur prise en compte et la transmission effective des informations d'édition.

5.3 Solution ajoutée

Le script personnel ajouté est :

larp\Resolve-LarpEdition.ps1

Son rôle est de lire la configuration et de préparer la variable d'environnement suivante :

powershell

LARP_OWNED=9PN4LLBR8RCH,9PLVSSH8849X


Cette variable permet de transmettre les identifiants d'édition et de contenu au processus de lancement.

La transmission intervient avant le lancement de vodka.exe.

L'objectif est de faire reconnaître correctement les contenus activés au jeu, sans demander à l'utilisateur de refaire manuellement cette opération.

5.4 Pourquoi cette modification est indispensable

Sans cette adaptation, une mise à jour pourrait conserver les correctifs graphiques tout en supprimant le fonctionnement de l'activation des extensions.

Il serait alors possible de retrouver un jeu fonctionnant avec les correctifs GPU, mais sans la reconnaissance correcte de l'Ultimate Edition et du pack Vice City.

Il est donc indispensable de tester séparément :

- Le fonctionnement des correctifs graphiques.
- La lecture de la configuration.
- La résolution de l'édition.
- La transmission de LARP_OWNED.
- La reconnaissance effective des contenus au lancement.

La présence de ultimateEdition: true et de viceCityPack: true dans le fichier JSON ne suffit pas à elle seule à valider le fonctionnement.

6. INTÉGRATION DE LA TRANSMISSION DANS LES LANCEURS

La transmission de l'édition doit rester compatible avec les différents scripts de lancement.

Les lanceurs AMD et NVIDIA ne doivent pas perdre cette fonctionnalité à la suite d'une mise à jour.

Il faut notamment vérifier :

- Luncher-vodka.cmd
- luncher-Mode-Wide.cmd
- Play-LARP-gtx.cmd
- larp\Launch-LARP-NoMesh.ps1
- larp\Launch-LARP-GTX.ps1
- examples\Launch-LARP-NoMesh.ps1

Chaque lanceur doit continuer à appeler correctement ses scripts et à transmettre les paramètres nécessaires.

La transmission de l'édition doit intervenir avant le lancement de l'exécutable concerné.

Il ne faut pas supposer qu'une correction apportée à un seul lanceur suffit à corriger automatiquement tous les autres.

Chaque chemin de lancement doit être examiné.

7. FICHIERS LAISSÉS INTACTS LORS DES MODIFICATIONS PRÉCÉDENTES

Les fichiers suivants n'ont pas été modifiés lors de l'intervention documentée :

- Play-LARP-NoMesh-fix-rx-5000.cmd
- larp\launcher-config.json
- larp\vodka.exe
- larp\vodka-launcher.exe
- larp\data\7952987A\saves
- larp\data\7952987A\storage
- patches\

Cette distinction doit être conservée.

En particulier, les paramètres ultimateEdition et viceCityPack étaient déjà présents dans launcher-config.json.

La modification personnelle porte sur leur prise en compte et la transmission de l'information d'édition.

Lors des futures mises à jour, il faudra également comparer ces fichiers avec leurs nouvelles versions.

Ne pas considérer qu'un fichier laissé intact lors de l'intervention précédente doit nécessairement rester identique dans toutes les versions futures.

8. PROTECTION DES FICHIERS DU JEU

Les modifications précédentes ont été réalisées exclusivement dans :

C:\Users\OKI\Downloads\larp-rdna1

Aucune modification directe du dossier du jeu n'a été effectuée lors de cette intervention.

Dossier examiné :

C:\Grand Theft Auto VI\game

Les vérifications précédentes ont notamment établi que :

- game_scarlett_master.exe n'avait pas été modifié.
- Les fichiers .dll du jeu n'avaient pas été modifiés.
- Les fichiers .rpf n'avaient pas été modifiés.
- MicrosoftGame.Config n'avait pas été modifié.
- appxmanifest.xml n'avait pas été modifié.
- Les shaders et le code Rust du jeu n'avaient pas été modifiés.

Le fichier le plus récent identifié lors de cette vérification était bindings.ini, daté du 18/12/2026 à 18:13.

Les autres fichiers examinés dataient du 7/12/2026 ou du 20/11/2026.

Ces constatations correspondent uniquement à l'état examiné lors de l'intervention précédente.

Pour les futures opérations, le principe reste de travailler sur le dépôt Vodka et de ne pas modifier inutilement les fichiers du jeu.

9. SAUVEGARDER LE PROJET AVANT UNE MISE À JOUR

Avant toute opération, créer une copie complète du dépôt actuel.

La sauvegarde doit inclure :

- Les scripts .cmd.
- Les scripts .ps1.
- Les fichiers Rust.
- Les configurations.
- Les dossiers docs.
- Les dossiers tests.
- Les correctifs.
- Les fichiers de sauvegarde.
- Les fichiers de diagnostic.
- Les modifications personnelles.
- Les fichiers nécessaires à la transmission des éditions.

Ne pas se contenter de sauvegarder uniquement les six scripts modifiés.

Les trois nouveaux fichiers ajoutés doivent également être conservés.

Ne jamais effectuer une mise à jour directement sur l'unique copie de travail.

10. PROCÉDURE DE MISE À JOUR DU PROJET

Étape 1 — Récupérer la nouvelle version originale

Télécharger la nouvelle version du projet du développeur dans un dossier séparé.

Ne jamais extraire cette version directement par-dessus le dépôt Vodka-AMD-Launcher.

Conserver l'ancienne version comme référence.

Étape 2 — Examiner les changements

Comparer la nouvelle version avec le dépôt actuel.

Identifier :

- Les fichiers ajoutés.
- Les fichiers supprimés.
- Les fichiers modifiés.
- Les changements dans les scripts de lancement.
- Les modifications concernant les arguments.
- Les changements dans les configurations.
- Les évolutions du moteur.
- Les changements dans la gestion des éditions.
- Les éventuelles nouvelles méthodes de transmission des DLC.

Une attention particulière doit être portée aux modifications susceptibles de remplacer le mécanisme LARP_OWNED.

Étape 3 — Identifier les conflits

Comparer prioritairement les fichiers suivants :

text

larp\Launch-LARP-NoMesh.ps1
larp\Launch-LARP-GTX.ps1
examples\Launch-LARP-NoMesh.ps1
Play-LARP-gtx.cmd
Luncher-vodka.cmd
luncher-Mode-Wide.cmd


Ces fichiers contiennent des adaptations spécifiques à Vodka-AMD-Launcher.

Si le développeur original a modifié les mêmes parties du code, il faut fusionner les changements intelligemment.

Il ne faut pas remplacer arbitrairement les fichiers.

Étape 4 — Préserver l'activation Ultimate et Vice City

Cette étape est prioritaire.

Vérifier que :

- launcher-config.json conserve les paramètres d'édition.
- ultimateEdition est correctement interprété.
- viceCityPack est correctement interprété.
- Resolve-LarpEdition.ps1 fonctionne toujours.
- LARP_OWNED est correctement préparée.
- Les identifiants DLC sont transmis avant le lancement.
- Les lanceurs AMD et NVIDIA conservent cette transmission.
- L'édition et les extensions sont toujours reconnues après le lancement.

Il ne faut pas considérer cette fonctionnalité comme opérationnelle simplement parce que les fichiers existent.

Elle doit être testée.

Étape 5 — Préserver les correctifs graphiques

Vérifier que les adaptations graphiques existantes continuent de fonctionner.

En particulier :

- Les correctifs No-Mesh.
- L'émulation des Mesh Shaders.
- Les adaptations AMD RDNA 1.
- Les configurations NVIDIA.
- Les options Wide.
- Les scripts de lancement spécifiques aux GPU.

L'objectif est de préserver simultanément les correctifs graphiques et l'activation des extensions.

Étape 6 — Préserver les fichiers ajoutés

Conserver :

text

larp\Resolve-LarpEdition.ps1
tests\edition-transmission-matrix.ps1
docs\rapport-edition-ultime-larp-owned.md


Si le projet original introduit une fonctionnalité équivalente, comparer les deux solutions.

Ne supprimer l'ancienne implémentation qu'après avoir démontré que la nouvelle assure exactement les fonctions nécessaires.

Étape 7 — Effectuer les tests

Exécuter le test automatisé existant :

powershell

powershell -ExecutionPolicy Bypass -File .\tests\edition-transmission-matrix.ps1


Vérifier également :

- La syntaxe PowerShell.
- La syntaxe des scripts CMD.
- La présence des fichiers nécessaires.
- La transmission des variables d'environnement.
- L'ordre des arguments.
- Le comportement des différents lanceurs.
- La création des journaux de diagnostic.
- La lecture correcte de la configuration.
- La transmission des identifiants DLC.

Les tests automatisés de transmission ne remplacent pas une vérification du fonctionnement réel de l'édition et des extensions.

Étape 8 — Valider la mise à jour

La mise à jour ne doit être considérée comme terminée qu'après vérification des fonctionnalités existantes.

Il faut notamment confirmer que :

- Les lanceurs démarrent correctement.
- Les correctifs graphiques fonctionnent.
- L'édition Ultimate est correctement reconnue.
- Le pack Vice City est correctement pris en compte.
- Les paramètres DLC sont transmis.
- Les diagnostics sont toujours disponibles.

Conserver un rapport des changements effectués.

En cas d'échec, pouvoir revenir à la sauvegarde précédente.

11. PROTECTION DES SAUVEGARDES ET DES DONNÉES UTILISATEUR

Le projet utilise notamment :

text

larp\data\7952987A\saves
larp\data\7952987A\storage


Ces dossiers peuvent contenir des données importantes.

Ils ne doivent pas être remplacés aveuglément lors d'une mise à jour.

Le programme peut également générer automatiquement des fichiers de sauvegarde, de cache et de journaux pendant son fonctionnement normal.

Il faut distinguer :

- Les fichiers présents avant la mise à jour.
- Les fichiers générés automatiquement.
- Les fichiers créés pendant les tests.
- Les fichiers réellement modifiés par une opération de maintenance.

Ne jamais supprimer ces dossiers sans avoir vérifié leur contenu et effectué une sauvegarde.

12. DIAGNOSTIC ET JOURNAUX

En cas de plantage ou de blocage du périphérique graphique, notamment avec l'erreur :

0x887A0006

La commande de collecte des journaux est :

powershell

larp.exe zip-logs


Les diagnostics D3D12 peuvent être activés avec :

powershell

$env:LARP_D3D12_DEBUG='1'
$env:LARP_D3D12_DRED='1'


Ces informations peuvent être utilisées pour analyser :

- Les problèmes de synchronisation GPU.
- Les erreurs Direct3D 12.
- Les suppressions du périphérique graphique.
- Les problèmes de compatibilité des shaders.
- Les différences de comportement entre les GPU.

Les journaux doivent être conservés et joints aux rapports de problèmes lorsque cela est nécessaire.

13. COMPATIBILITÉ AMD ET NVIDIA

Les futures mises à jour doivent conserver l'objectif de compatibilité étendue du projet.

AMD Radeon

Accorder une attention particulière aux GPU RDNA 1 :

- RX 5500.
- RX 5600.
- RX 5700.
- RX 5700 XT.

Les correctifs No-Mesh, l'émulation des Mesh Shaders et les ajustements de synchronisation sont particulièrement importants pour cette génération.

Les autres générations AMD doivent également être prises en compte.

NVIDIA GeForce

Préserver les configurations de lancement destinées aux anciennes cartes NVIDIA, notamment :

- GTX 1060 3 Go.
- GTX 1060 6 Go.
- GTX 1070.
- GTX 1080.
- GTX 1080 Ti.

Toute modification des options de lancement doit être testée avec les configurations concernées.

L'activation des extensions Ultimate et Vice City ne doit pas dépendre du modèle de GPU utilisé.

Les adaptations graphiques peuvent être différentes selon le matériel, mais la transmission des informations d'édition doit rester opérationnelle pour les lanceurs concernés.

14. RÈGLES À RESPECTER POUR LES ASSISTANTS IA ET LES DÉVELOPPEURS

Toute personne ou intelligence artificielle intervenant sur ce dépôt doit respecter les consignes suivantes :

- Lire intégralement ce document avant de modifier le projet.
- Examiner la structure actuelle du dépôt.
- Ne pas supposer que le dépôt correspond encore au projet original.
- Ne pas attribuer les modifications personnelles au développeur original.
- Ne pas inventer de fichiers, de fonctions ou de paramètres.
- Ne pas supprimer les modifications personnelles.
- Ne pas remplacer des scripts sans comparaison préalable.
- Ne pas modifier les exécutables du jeu.
- Ne pas modifier les sauvegardes sans autorisation.
- Ne pas supprimer les diagnostics existants.
- Préserver la transmission de LARP_OWNED.
- Préserver la lecture de launcher-config.json.
- Préserver l'activation Ultimate et Vice City.
- Vérifier les arguments des scripts de lancement.
- Vérifier les lanceurs AMD et NVIDIA.
- Effectuer des tests avant de valider les changements.
- Documenter précisément chaque modification.
- Signaler les conflits au lieu de les résoudre arbitrairement.

En cas de doute, demander une validation avant de remplacer un fichier.

Aucune mise à jour ne doit être considérée comme réussie si elle conserve les correctifs graphiques mais casse l'activation automatique des extensions.

15. CONTACTER LE DÉVELOPPEUR ORIGINAL

Il serait souhaitable de faire connaître ces modifications au développeur original du logiciel.

L'objectif n'est pas de présenter Vodka-AMD-Launcher comme un logiciel créé entièrement par une nouvelle personne.

Il s'agit de faire remonter des corrections et des améliorations apportées à son projet initial.

Le problème identifié concernait la transmission et l'activation des éditions du jeu, notamment :

- L'Ultimate Edition.
- Le pack d'extension Vice City.
- Les identifiants DLC nécessaires à leur reconnaissance.

Les modifications réalisées pourraient être utiles à d'autres utilisateurs du projet original.

Il serait donc intéressant de proposer au développeur d'intégrer ces corrections dans son dépôt officiel.

15.1 Méthode de contact recommandée

Si aucune adresse électronique n'est disponible, rechercher les possibilités de contact directement sur GitHub :

- La section Discussions du dépôt.
- La section Issues, si les propositions de modifications y sont acceptées.
- Le profil GitHub du développeur.
- Une Pull Request contenant les corrections documentées.

Une Pull Request permettrait de présenter les modifications au développeur afin qu'il puisse les examiner et décider de leur intégration.

15.2 Proposition de message au développeur

Objet : Corrections de l'activation Ultimate Edition et Vice City dans votre projet

Bonjour,

J'ai repris votre projet et travaillé sur plusieurs adaptations destinées à améliorer son fonctionnement.

J'ai notamment identifié un problème concernant l'activation automatique de l'Ultimate Edition et du pack d'extension Vice City.

Les correctifs graphiques et les adaptations GPU fonctionnaient, mais les informations nécessaires à la reconnaissance des éditions et des DLC n'étaient pas correctement transmises au jeu.

J'ai donc apporté plusieurs modifications aux scripts de lancement et ajouté un mécanisme de résolution de l'édition utilisant launcher-config.json et la variable LARP_OWNED.

J'ai également ajouté des diagnostics et un test automatisé pour vérifier la transmission de l'édition.

Ces modifications sont désormais intégrées dans mon dépôt Vodka-AMD-Launcher.

Je souhaiterais savoir s'il serait possible de prendre en compte ces adaptations dans votre projet original afin que les prochaines versions puissent conserver l'activation correcte des extensions.

Je tiens à préciser que je respecte le travail initial réalisé sur le logiciel. Mon objectif est simplement de contribuer à sa compatibilité et de partager les corrections effectuées.

Merci pour votre travail et pour votre attention.

Cordialement.

16. OBJECTIF FINAL

Vodka-AMD-Launcher est un projet qui a évolué à partir du logiciel original.

Les modifications personnelles apportées ne concernent pas uniquement des ajustements graphiques.

Elles corrigent également un problème important de transmission des informations d'édition et d'activation des extensions.

L'objectif des futures mises à jour est donc de conserver simultanément :

- Le travail original du développeur.
- Les correctifs de compatibilité AMD et NVIDIA.
- Les adaptations No-Mesh.
- Les scripts de lancement corrigés.
- Les outils de diagnostic.
- La transmission de l'édition.
- L'activation automatique de l'Ultimate Edition.
- L'activation du pack Vice City.
- La reconnaissance des DLC.

Il ne faut pas repartir de zéro à chaque nouvelle version.

Il faut intégrer les améliorations du développeur original tout en conservant les corrections et les adaptations spécifiques à Vodka-AMD-Launcher.

La priorité est de faire évoluer le projet sans perdre le fonctionnement des extensions qui a été corrigé personnellement.

Fin du document

Nom du fichier : GUIDE-MISE-A-JOUR-ET-MAINTENANCE-VODKA-AMD-LAUNCHER.md