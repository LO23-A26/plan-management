#import "tableau_versions.typ": development-tasks-table

= Déroulement <deroulement>

Le management de projet implique bien sûr de suivre de près le déroulement du projet. Loin de nous contenter de notre planification initiale, nous avons dû adapter l'organisation tout le long du projet pour faire face aux imprévus et aux contraintes externes.

== Adaptations en cours de projet

=== Impact des mouvements sociaux

En début d'année scolaire 2026, les lycéen·ne·s français·e·s se mobilisent pour demander des conditions d'éducation décentes face aux politiques d'austérité appliquées notamment par le gouvernement Macron. Certains lycées sont bloqués dès septembre, et les universités suivent rapidement le mouvement. Ce mouvement est réprimé très lourdement par le gouvernement, et la police déchaine une violence inouïe sur les lycéen·ne·s qui bloquent leurs établissements, mutilant plusieurs enfants et blessant des dizaines d'étudiant·e·s. L'UTC est bloquée pour la première fois de son histoire le 8 octobre, en soutien aux étudiant·e·s qui subissent des violences et au mouvement national de contestation. Ce blocage se poursuit jusqu'aux vacances, impactant fortement les étudiant·e·s et le rythme scolaire.

Le projet LO23 est évidemment touché par ce mouvement, puisque l'accès aux salles est impossible et que certains étudiant·e·s du groupe classe sont mobilisé·e·s sur le mouvement.

=== Adaptations du travail

Le blocage nous a obligé·e·s à revoir rapidement notre manière de travailler. Les TD se sont tenus en visioconférence sur Zoom : une réunion commune ouvrait et clôturait chaque séance, et le reste du temps chaque module travaillait dans sa propre salle de discussion. Pour que l'information continue de circuler entre les modules, des réunions entre rôles ont été organisées.

Ce changement a eu un coût. Les absences ont été plus nombreuses lors de la première séance en visio, le temps que chacun·e s'adapte, et parce que certain·e·s membres étaient mobilisé·e·s sur le mouvement. La communication s'est également dégradée : les échanges spontanés d'une salle de TD disparaissent à distance. Nous l'avons compensé par des partages d'écran, davantage d'échanges sur Discord et des réunions physiques en dehors des TD.

Le travail a aussi été segmenté, pour que chacun·e puisse avancer de son côté, avec une salle de discussion toujours ouverte en cas de blocage ou de question sur un autre module. Cette contrainte a eu un effet positif : elle nous a poussé·e·s à mettre en place des moyens d'organisation formels, comme les tickets et les _Issues_ présentées plus loin, et à éprouver nos documents de conception. Quand on dépend entièrement des diagrammes pour travailler, on repère vite les éléments qui manquent et les endroits où la documentation est insuffisante.

Enfin, la période des médians, étalée et incertaine, nous a obligé·e·s à ajuster le temps consacré à LO23 d'une semaine à l'autre.

=== Modifications des objectifs et du calendrier

Avec la baisse du nombre de séances de travail disponible, nous avons fait le choix de revoir à la baisse le nombre de fonctionnalités attendues, et de supprimer la version 4 du projet : la suppression de vidéo et la gestion des contacts sont abandonnées, tandis que l'import/export du profil est intégré à la version 3. Nous obtenons ainsi le plan de versionnage suivant :


#let couleur = (
  V1: rgb("#dbeafe"), V2: rgb("#dcfce7"), V3: rgb("#fef9c3"),
  V4: rgb("#fee2e2"), Fin: rgb("#e5e7eb"),
)

#let taches = (
  ("V1", (
    ("A", "Squelette de l'appli (arborescence, pom.xml, Git…)", "Tous", "—"),
    ("B", "Classes communes + méthodes vides et tests", "Data", "A"),
    ("C", "Connection", "Communication, IHM Main", "B"),
    ("D", "Register (peut être créé en dur)", "Data, IHM Main", "B"),
    ("E", "Proto IHM Share + test d'intégration avec IHM Main", "IHM Share", "B"),
    ("–", "Disconnection (si temps, ne marchera qu'en V2)", "Communication", "C"),
  )),
  ("V2", (
    ("F", "Créer profil", "Data, IHM Main", "D"),
    ("G", "Upload vidéo", "Communication, IHM Share", "C"),
    ("H", "Download vidéo (bouton download)", "Communication, IHM Share", "G"),
    ("I", "Check details", "Data, IHM Share", "G"),
  )),
  ("V3", (
    ("J", "Voir vidéo (si pas fait en V2)", "IHM Share", "I"),
    ("K", "Voir profil autre utilisateur", "IHM Main", "F"),
    ("L", "Search vidéo", "Data, IHM Main", "I"),
    ("M", "Commentaires / notes", "Data, IHM Share", "J"),
    ("O", "Importer/exporter profil utilisateur", "Data, IHM Main", "K"),
  )),
  ("Fin", (
    ("Q", "Intégrations et tests globaux", "Tous", "A → M, O"),
    ("R", "Rédaction du compte rendu", "Tous", "Q"),
    ("S", "Préparation de la soutenance", "Tous", "R"),
  )),
) 

#development-tasks-table(taches, couleur)


Le calendrier de travail final correspond au diagramme de Gantt de la @fig-gantt-final.

#figure(
  image("../assets/gantt_final.png", width: 100%),
  caption: [Diagramme de Gantt réel du projet],
) <fig-gantt-final>

Par rapport au planning initial (@fig-gantt), la V1 et les vacances sont inchangées. La V2 s'est étendue jusqu'au 21 novembre et s'est terminée par deux journées d'intégration, les 21 et 25 novembre, au lieu d'une semaine entière. La V3, lancée le 18 novembre en parallèle de la fin de la V2, a absorbé le téléchargement de vidéo (H) et l'import/export du profil (O). La V4 a été retirée : la suppression de vidéo (N) et les contacts (P) n'ont pas été réalisés. Le chemin critique est resté le même, mais l'intégration et les tests globaux (Q) ont été avancés au 2 décembre, ce qui laisse une semaine complète à la rédaction du rapport avant la soutenance.

== Outil de suivi des tâches : les Issues

Certains modules ont choisi d'utiliser les _Issues_ sur Github pour faire le suivi des tâches au sein de l'équipe. En effet, celles-ci permettent de gérer simplement tout le cycle de vie de développement. Je dresse par la suite un résumé des apports de cette stratégie du point de vue du management de projet. Une page du wiki du projet a également été écrite pour mettre en avant la méthode et la détailler @wiki_issues.

=== Assurer l'avancée du projet

Les issues sont les tâches à effectuer. Elles sont créées avant chaque version, et à chaque fois qu'un besoin apparait pour une fonctionnalité ou la résolution d'un bug. Un _Epic_ est une Issue qui contient plusieurs sous-tâches, par exemple une version ou une grosse fonctionnalité. Ainsi, il est possible de voir tout de suite l'avancée du projet, de chaque version, et le nombre de bugs à résoudre. Le manager peut surveiller que les tâches soient à jour et les créer pour chaque version. Quand un autre module fait remonter un bug, le manager ou le directeur s'assure qu'une issue correspondante soit créée. Un exemple de kanban des tâches est disponible en @backlog_main.

#figure(
  image("../assets/backlog_main.png", width: 90%),
  caption: "Un exemple de backlog : Main en fin de projet"
) <backlog_main>

=== Permettre le travail de groupe

L'affichage des Issues sous forme de Kanban permet à chaque membre de voir tout de suite quelles tâches sont prêtes à être commencées. Les tâches bloquantes peuvent être indiquées comme tel, ce qui permet d'éviter qu'une tâche bloquée par une autre soit assignée avant la fin de cette dernière. Une fois une tâche assignée à un membre, il est facile pour les autres membres de suivre le travail effectué, de la conception à la review.

=== Garder une trace du processus de conception

Une fois une tâche assignée, l'ensemble du processus de conception et de développement peut être indiqué dans l'Issue. Les membres sont invités à dérouler dans les commentaires le processus de conception, de manière à en garder une trace et à permettre la discussion sur le sujet. Une fois une branche créée, elle est liée à l'issue, de même pour la PR, pour laquelle une nouvelle issue est également créée, permettant de clore celle-ci en cas d'échec de la PR sans fermer l'issue originelle. Il est bon d'indiquer le numéro de l'issue dans chaque commit lié à celle-ci, pour permettre de retrouver la documentation du processus de conception plus tard en cas de besoin, même une fois la branche de conception merge dans une autre. La création d'une issue de PR permet également de repérer et assigner rapidement les reviews, essentielles pour assurer des productions de qualité.

=== Le résultat de l'équipe Comm

L'équipe comm a mis en place les Issues progressivement au cours de la conception, puis de manière significative au cours du développement. On repère bien sur la @burnup_comm les augmentations du nombre d'Issues ouvertes à chaque version de développement, puis qui se ferment progressivement.

#figure(
  image("../assets/screen_burnup_backlog_comm.png", width: 90%),
  caption: "Courbe de Burnup des Issues de Comm sur 3 mois"
) <burnup_comm>




=== Le management de l'équipe IHM Main

L'équipe IHM Main est composée de Rayan Barreddine (directeur), Rémi Zongo (responsable Git), Jeanne Collet (responsable qualité), Santiago Avellaneda Rodriguez (concepteur), Killian Debruyne (développeur) et Victoire Antoine (manager).

==== Répartir le travail

Pour le dossier de conception, relu par l'enseignant le 9 octobre, un planning jour par jour a été fixé : diagrammes de classes terminés le mardi, car le reste en dépendait, intégration le mercredi, relecture le jeudi et envoi le vendredi. Une première répartition par spécialité s'est révélée déséquilibrée : certain·e·s membres se retrouvaient sans tâche. Elle a été refaite pour donner deux missions à chaque personne, dont une hors de sa spécialité. La charge est devenue équilibrée, et tout le monde connaissait l'ensemble du dossier.

Pour le développement, chaque membre a porté un écran de la maquette : connexion et composants, navigation et recherche, mise en page et import/export, création du profil, consultation d'un profil distant, modification du profil. Les tâches dépendantes ont été enchaînées : la modification du profil a démarré à partir de la branche de la création du profil, dès que celle-ci a été poussée.

==== Suivre l'avancement

Le suivi s'appuie sur un kanban (@backlog_main), mis en place uniquement pour la phase de développement. Pendant la conception, en début de semestre, nous n'en avions pas encore : il nous a fallu un peu de temps pour trouver notre organisation. Pendant le développement, le kanban était consulté avant chaque séance pour savoir qui travaille sur quoi et ce qui bloque, puis fixer les missions de la séance. Pour la V3, les tickets ont été créés et assignés dès le 25 novembre : profil distant, recherche, import/export, mais aussi des tickets dédiés aux tests et aux reviews de ces fonctionnalités. Lors des séances à distance, ce tableau a remplacé le tour de table en salle : c'était le moyen le plus simple de savoir où en était chacun·e.

Chaque fonctionnalité est relue par un autre membre avant sa fusion. Ces relectures ont permis de corriger le nommage par rapport au dossier de conception, ou de repérer un conflit entre deux branches et de le résoudre en conservant le travail de chacun·e. Au total, plusieurs dizaines de pull requests ont été fusionnées dans la branche de développement du module.

Au-delà des outils, l'objectif était surtout de garder une communication fluide au sein de l'équipe, sur Discord comme en présentiel. Tout le monde a fait preuve de bonne volonté, ce qui nous a permis, à la fin de chaque réunion, de répartir le travail dans une bonne ambiance. Nous savons que ce n'est pas toujours le cas dans un projet de groupe, et nous avons eu de la chance sur ce point.

==== Coordonner avec les autres modules

IHM Main est au centre de l'application : elle affiche ce que produisent Data, Communication et IHM Share. Une part importante du management a donc consisté à coordonner les échanges entre modules, surtout à distance. Deux règles ont été appliquées : chaque interface appartient au module qui la fournit, et on ne modifie pas le code d'une autre équipe sans son accord. Les demandes sont faites par écrit et de manière précise (fichier, ligne, raison). Par exemple, lors de l'intégration de la V2, une ligne côté Data empêchait la compilation : elle n'a été corrigée qu'après l'accord du directeur de Data, tandis que pour un problème côté Communication, nous avons attendu leur propre correctif.

==== Bilan

La principale difficulté a été de coordonner à distance des équipes qui dépendent les unes des autres. Avec le recul, il aurait fallu répartir le travail selon l'équité dès le départ plutôt que selon les spécialités.
