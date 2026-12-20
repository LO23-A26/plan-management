#import "tableau_versions.typ": development-tasks-table
#import "risks.typ": matrice-risques, tableau-risques

= Organisation

Dans cette première section, nous détaillons les étapes d'organisation du projet préalables. Les éléments qui ont été modifiés en cours de projet sont mentionnés, mais le détail est disponible dans la section @deroulement.

== Découpage des tâches <decoupage>

Les tâches suivent les versions données par les responsables développeurs. Les durées sont en jours de travail et seront revues à chaque point d’avancement. Les tâches marquées « si temps » ne sont pas obligatoires pour la version.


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
  ("V4", (
    ("N", "Delete vidéo", "Data, IHM Share", "J"),
    ("O", "Importer/exporter profil utilisateur", "Data", "K"),
    ("P", "Contacts : manager list (optionnel)", "Data, IHM Main", "K"),
  )),
  ("Fin", (
    ("Q", "Intégrations et tests globaux", "Tous", "A → P"),
    ("R", "Rédaction du compte rendu", "Tous", "Q"),
    ("S", "Préparation de la soutenance", "Tous", "R"),
  )),
)

#development-tasks-table(taches, couleur)

Ce découpage peut être représenté selon les trois structures arborescentes présentées dans le cours @poly_cours. Le PBS (_Product Breakdown Structure_) décompose le produit final en composants (@fig-pbs) : l'application cliente, le serveur et le code commun aux deux, chacun réparti entre les modules qui en ont la charge.

#figure(
  image("../assets/pbs.png", width: 100%),
  caption: [PBS : découpage du produit UTube],
) <fig-pbs>

Le WBS (_Work Breakdown Structure_) décompose les activités à mener pour obtenir ce produit (@fig-wbs). Il reprend les tâches A à S du tableau, regroupées par version, et les complète par les activités de conception qui les précèdent : cas d'utilisation, diagrammes de séquence et de classes, définition des interfaces entre modules, maquettes et choix de conception.

#figure(
  image("../assets/wbs.png", width: 100%),
  caption: [WBS : découpage des activités du projet],
) <fig-wbs>

Enfin, l'OBS (_Organizational Breakdown Structure_) reprend le WBS en y associant les responsables de chaque activité (@fig-obs). Les activités de conception et de fin de projet concernent les quatre modules, tandis que les fonctionnalités sont confiées à un ou deux modules, d'après la colonne « Module(s) » du tableau.

#figure(
  image("../assets/obs.png", width: 100%),
  caption: [OBS : modules responsables de chaque activité],
) <fig-obs>


== Estimation des charges <charges>

=== Méthode

Les charges ont été estimées par phase, puis tâche par tâche à partir du découpage présenté en @decoupage. Pour chaque fonctionnalité, les responsables du développement des modules concernés ont proposé une durée en jours de travail, en fonction de sa complexité et des échanges entre modules qu'elle implique. Les managers ont ensuite consolidé ces estimations dans le planning, en tenant compte des dépendances entre tâches et des vacances.

Plutôt que d'ajouter une marge à chaque tâche, nous avons concentré la marge dans les semaines d'intégration présentées en @planification.

=== Charges prévues et réalisées

Le projet s'est déroulé en deux grandes phases : une phase d'appropriation du sujet et de conception, de septembre à début octobre, puis une phase de développement en versions successives. Le @tab-charges compare le prévu et le réalisé pour chacune.

#figure(
  table(
    columns: (auto, 1.4fr, 1fr, 1fr),
    stroke: 0.4pt + luma(180),
    inset: 5pt,
    align: left,
    table.header([*Phase*], [*Activités*], [*Prévu*], [*Réalisé*]),
    [Conception], [Appropriation du cahier des charges, cas d'utilisation, diagrammes de séquence et de classes, interfaces entre modules, maquettes], [Dossier de conception relu par l'enseignant le 09/10], [Dossier rendu à temps, interfaces reprises en cours de développement],
    [V1], [Squelette, classes communes, connexion, création de compte, prototype IHM Share], [Fin le 21/10], [Intégrée dans develop le 18/11],
    [V2], [Création de profil, partage, détails d'une vidéo], [Intégration du 10 au 18/11], [Intégration du 21 au 25/11],
    [V3], [Lecture, téléchargement, profil distant, recherche, notes et commentaires, import/export], [Intégration du 25/11 au 02/12], [Intégration du 29/11 au 10/12, corrections jusqu'au 15/12],
    [V4], [Suppression de vidéo, contacts], [Du 02 au 09/12], [Retirée le 18/11],
    [Fin], [Tests globaux, rapports, soutenance], [À partir du 09/12], [Rapports et soutenance le 16/12],
  ),
  caption: [Charges prévues et réalisées par phase],
) <tab-charges>

Pour donner un ordre de grandeur du volume horaire, chaque membre consacrait en moyenne environ 3 heures de TD et 2 heures de travail personnel par semaine au projet. Il s'agit d'une estimation : la charge variait d'une semaine à l'autre (médians, intégrations, rendus) et d'une personne à l'autre, certain·e·s ayant travaillé davantage, d'autres moins. Sur environ 13 semaines, de septembre à la soutenance et hors vacances, cela représente de l'ordre de 65 heures par personne, soit environ 1 560 heures pour les 24 membres du projet.

À l'échelle individuelle, chaque membre a renseigné dans une fiche de travail, fournie séparément de ce rapport, le temps prévu et le temps réel de ses tâches, de la conception au développement. Les totaux de ces fiches sont inférieurs à cette estimation, car elles ne recensent que les tâches identifiées, et non l'ensemble du temps passé en séance (réunions, échanges, aide aux autres membres).

=== Analyse des écarts

La phase de conception a tenu ses délais, grâce à un planning jour par jour avant la relecture du 9 octobre. En revanche, une partie de ce travail a dû être reprise plus tard : les interfaces entre modules ont été retouchées pendant le développement, une charge que nous n'avions pas prévue.

Le retard s'est concentré sur la V1, intégrée avec environ quatre semaines de retard. Il s'explique par la perte de séances pendant le blocage, juste avant les vacances (voir @deroulement). Il ne s'est pas cumulé ensuite : l'intégration de la V2 n'a pris qu'environ une semaine de retard, celle de la V3 environ huit jours.

Avec le recul, nos estimations portaient surtout sur le développement des fonctionnalités. Elles sous-estimaient les charges transverses : l'appropriation du sujet, la reprise de la conception, la coordination entre modules, en particulier à distance, l'intégration et la documentation. Sur un prochain projet, nous estimerions ces activités comme des tâches à part entière.

== Planification <planification>

Au début du semestre, les tâches sont planifiées sur un diagramme de Gantt. Les fonctionnalités sont réparties entre le 7 octobre et le 16 décembre, pour laisser le temps nécessaire à leur développement. Le diagramme est présenté sur la @fig-gantt. En cours de projet, il a fallu revoir certaines dates, comme indiqué dans la section @deroulement. 

#figure(
  image("../assets/gantt.png", width: 100%),
  caption: [Diagramme de Gantt du projet],
) <fig-gantt>

Le chemin critique, en couleur sur la @fig-gantt, correspond à l'enchaînement A → B → C → G → I → J → M → Q → R → S. Ces tâches n'ont aucune marge : un retard sur l'une d'elles repousse directement la date de rendu du 16 décembre. Il découle des dépendances du tableau de découpage. Les classes communes (B) conditionnent tout le reste du développement, puisque les modules échangent ces objets à travers leurs interfaces. La connexion (C) est le préalable à tout échange réseau, donc au partage d'une vidéo (G). Le partage précède la consultation des détails (I), puis la lecture d'une vidéo (J) et enfin les commentaires et notes (M), qui s'affichent sur la vidéo consultée. Les tâches hors du chemin critique, comme la création de profil (F) ou la recherche (L), disposent d'une marge et pouvaient glisser sans menacer le rendu.

Une semaine d'intégration et de corrections est prévue après la V2 (du 10 au 18 novembre), puis après la V3 (du 25 novembre au 2 décembre). Pendant le développement d'une version, chaque module avance de son côté en simulant les autres par des _mocks_ (voir la section @quality-tests). Ce n'est qu'à l'assemblage que les écarts apparaissent : signatures d'interface mal interprétées, messages réseau incomplets, conflits Git sur le code commun. La V2 est la première version où les fonctionnalités traversent plusieurs modules de bout en bout, par exemple le partage d'une vidéo qui mobilise IHM Share, Communication et Data. La V3 précède quant à elle les tests globaux. Ces semaines jouent donc le rôle de zones tampons : elles absorbent les retards et les corrections d'intégration, pour que la version suivante démarre sur une base stable plutôt que sur des bugs hérités.

Quatre points d'avancement, les 21 octobre, 4 novembre, 18 novembre et 2 décembre, permettent de comparer l'avancement réel au planning et de le réajuster si nécessaire.

== Analyse des risques

Les risques identifiés sont évalués sur une échelle de 1 à 3 en probabilité (P) et en impact (I). La criticité est le produit des deux.  Nous suivons la démarche décrite dans le cours de LO23 @poly_cours. Nous présentons chaque risque identifié sur le @tab-risques.

#let risques = (
  (id: "R1", nom: "Difficulté technique (upload, streaming vidéo)", p: 3, i: 3,
   prev: [Upload dès le début de la V2, proto IHM Share en V1],
   plan: [Réunion, on simplifie la fonctionnalité ou on met 2 personnes dessus]),
  (id: "R2", nom: "Retard sur une tâche", p: 2, i: 3,
   prev: [Points toutes les deux semaines, Kanban à jour],
   plan: [Transfert d'une partie de la tâche à un autre membre]),
  (id: "R3", nom: "Mauvaises estimations des durées", p: 2, i: 2,
   prev: [Tâches « si temps » repoussées à la version suivante en priorité],
   plan: [On réajuste le Gantt au point suivant]),
  (id: "R4", nom: "Équipier absent (maladie, autre)", p: 2, i: 2,
   prev: [Code commenté, tâches documentées dans le Kanban],
   plan: [Transfert de la tâche après discussion au préalable]),
  (id: "R5", nom: "Problème d'intégration entre modules", p: 3, i: 2, // ⚠ 6 dans ton tableau
   prev: [Classes communes et méthodes vides dès la V1, test d'intégration IHM Share / IHM Main],
   plan: [Semaine d'intégration après la V2 et la V3]),
  (id: "R6", nom: "Perte de code", p: 1, i: 3,
   prev: [Git avec push régulier, branches par module],
   plan: [Récupération depuis le dépôt]),
  (id: "R7", nom: "Mauvaise communication dans le groupe", p: 1, i: 2,
   prev: [Groupe de discussion, compte rendu à chaque point],
   plan: [Réunion pour remettre les choses à plat]),
)

#figure(
  tableau-risques(risques),
  caption: [Risques, prévention et plans d'action, triés par criticité],
  kind: table,
) <tab-risques>

Plusieurs risques sont identifiés comme critiques (R1, R2 et R5). Nous avons mis en place des mesures de prévention pour chacun d'eux. Un récapitulatif de la criticité de chaque risque est présenté sur la @fig-matrice.

#figure(
  matrice-risques(risques),
  caption: [Matrice des risques (probabilité x impact)],
) <fig-matrice>

=== Suivi des risques au cours du projet

Le @tab-risques-suivi reprend les risques identifiés en début de projet et indique s'ils se sont réalisés et comment nous y avons répondu.

#figure(
  table(
    columns: (auto, 1fr, auto, 1.6fr),
    stroke: 0.4pt + luma(180),
    inset: 5pt,
    align: (center + horizon, left + horizon, center + horizon, left + horizon),
    fill: (_, y) => if y == 0 { luma(235) },
    table.header([*ID*], [*Risque*], [*Réalisé ?*], [*Ce qui s'est passé et réponse apportée*]),
    [R1], [Difficulté technique (upload, streaming vidéo)], [En partie], [Le téléchargement a été décalé de la V2 à la V3 pour laisser le temps de stabiliser le partage et la lecture.],
    [R2], [Retard sur une tâche], [Oui], [La V1 a été intégrée avec environ quatre semaines de retard. Le planning a été revu par les managers le 18 novembre et les tâches réaffectées.],
    [R3], [Mauvaises estimations des durées], [Oui], [Le développement de la V2 a été sous-estimé (voir @charges). La V4 a été retirée pour rééquilibrer la charge.],
    [R4], [Équipier absent], [En partie], [Absences plus nombreuses lors des premières séances à distance et pendant la mobilisation. Le travail a été segmenté pour que chacun·e avance de son côté.],
    [R5], [Problème d'intégration entre modules], [Oui], [Après la fusion de la V2, la branche principale ne compilait plus : interfaces désynchronisées entre modules. Les correctifs ont été regroupés sur une branche d'intégration dédiée avant la fusion.],
    [R6], [Perte de code], [Non], [Le dépôt Git, les branches par module et les pull requests ont évité toute perte.],
    [R7], [Mauvaise communication dans le groupe], [En partie], [La communication s'est dégradée à distance. Elle a été compensée par Discord, les partages d'écran et des réunions physiques hors TD.],
  ),
  caption: [Suivi des risques identifiés],
) <tab-risques-suivi>

Le risque qui a eu le plus d'impact n'avait pas été anticipé : le blocage de l'UTC et le passage des séances à distance (voir @deroulement). Il a déclenché ou aggravé plusieurs des risques prévus, en particulier les retards (R2), les estimations (R3) et la communication (R7). Avec le recul, nous aurions dû prévoir un risque d'indisponibilité des salles ou de passage à distance, avec un plan d'action défini à l'avance : outils de visioconférence, règles de communication écrite entre modules et rythme des points d'avancement.
