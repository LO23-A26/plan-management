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


== Estimation des charges

== Planification

Au début du semestre, les tâches sont planifiées sur un diagramme de Gantt. Les fonctionnalités sont réparties entre le 7 octobre et le 16 décembre, pour laisser le temps nécessaire à leur développement. Le diagramme est présenté sur la @fig-gantt. En cours de projet, il a fallu revoir certaines dates, comme indiqué dans la section @deroulement. 

#figure(
  image("../assets/gantt.png", width: 100%),
  caption: [Diagramme de Gantt du projet],
) <fig-gantt>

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