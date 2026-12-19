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

Certains modules ont choisi d'utiliser les _Issues_ sur Github pour faire le suivi des tâches au sein de l'équipe. En effet, celles-ci permettent de gérer simplement tout le cycle de vie de développement. 

=== Assurer l'avancée du projet

- créer des tâches pour chaque version, des sous tâches au besoin, des tâches pour les bugs, notamment si ça vient d'une autre équipe.

- le manager peut facilement avoir en vue l'état d'avancement, et faire des review en comprenant vite de quoi il est question, ex @backlog_main

#figure(
  image("../assets/backlog_main.png", width: 90%),
  caption: "Un exemple de backlog : Main en fin de projet"
) <backlog_main>


=== Permettre le travail de groupe


- répartir les tâches (assignation, voir ce qu'il y a à faire)
- tâches bloquantes

=== Garder une trace du processus de conception

- voir dans les comm la conception
- lien ticket - commit - branche

=== Le résultat de l'équipe Comm

L'équipe comm a mis en place les Issues progressivement au cours de la conception, puis de manière significative au cours du développement. On repère bien sur la @burnup_comm les augmentations du nombre d'Issues ouvertes à chaque version de développement, puis qui se ferment progressivement.

#figure(
  image("../assets/screen_burnup_backlog_comm.png", width: 90%),
  caption: "Courbe de Burnup des Issues de Comm sur 3 mois"
) <burnup_comm>



