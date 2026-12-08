#import "tableau_versions.typ": development-tasks-table

= Organisation

Dans cette première section, nous détaillons les étapes d'organisation du projet préalables. Les éléments qui ont été modifiés en cours de projet sont mentionnés, mais le détail est disponible dans la section @deroulement.

== Découpage des tâches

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

== Analyse des risques