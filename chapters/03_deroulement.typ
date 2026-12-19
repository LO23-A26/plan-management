#import "tableau_versions.typ": development-tasks-table

= Déroulement <deroulement>

Le management de projet implique bien sûr de suivre de près le déroulement du projet. Loin de nous contenter de notre planification initiale, nous avons dû adapter l'organisation tout le long du projet pour faire face aux imprévus et aux contraintes externes.

== Adaptations en cours de projet

=== Impacte des mouvements sociaux

En début d'année scolaire 2026, les lycéen·ne·s français·e·s se mobilisent pour demander des conditions d'éducation décentes face aux politiques d'austérité appliquées notamment par le gouvernement Macron. Certains lycées sont bloqués dès septembre, et les universités suivent rapidement le mouvement. Ce mouvement est réprimé très lourdement par le gouvernement, et la police déchaine une violence inouïe sur les lycéen·ne·s qui bloquent leurs établissements, mutilant plusieurs enfants et blessant des dizaines d'étudiant·e·s. L'UTC est bloquée pour la première fois de son histoire le 8 octobre, en soutient aux étudiant·e·s qui subissent des violences et au mouvement national de contestation. Ce blocage se poursuit jusqu'aux vacances, impactant fortement les étudiant·e·s et le rythme scolaire.

Le projet LO23 est évidemment touché par ce mouvement, puisque l'accès aux salles est impossible et que certains étudiant·e·s du groupe classe sont mobilisé·e·s sur le mouvement.

=== Adaptations du travail


-TDs en visio sur ZOOM avec réunion de début et de fin en salle commune et séparation en salles de discussion pour le travail intra module, Réunion entre rôles pour échanges d’informations extramodules

-Taux d'absence plus conséquents sur la première séance en visio (temps d’adaptation, certains membres sont mobilisés sur le mouvement)

-Communication altérée (adaptation avec des partages d’écran, plus d’échanges discord, réu physiques extra TDs)

-Travail segmenté pour pouvoir avancer chacun de notre côté, et salle de discussion ouverte en cas de blocage, d’interrogation concernant d’autres modules. => c’est l’occasion de mettre en place les moyens d’organisation formels : tickets, issues… et de tester les formalisations déjà établies : quand on dépends à 100% des diagrammes on trouve les endroits où il manque des éléments, les endroits où ils manquent de la documentation…

-Période des médians étalée et incertaine, adaptation nécessaire des temps de travail dédié à LO23



=== Modifications des objectifs et du calendrier

Avec la baisse du nombre de séances de travail disponible, nous avons fait le choix de revoir à la baisse le nombre de fonctionnalités attendues, et de retirer entièrement la version 4 du projet. Nous obtenons ainsi le plan de versionnage suivant :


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
  )),
  ("Fin", (
    ("Q", "Intégrations et tests globaux", "Tous", "A → P"),
    ("R", "Rédaction du compte rendu", "Tous", "Q"),
    ("S", "Préparation de la soutenance", "Tous", "R"),
  )),
) 

#development-tasks-table(taches, couleur)


Le calendrier de travail final correspond au diagramme de Gantt suivant :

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



