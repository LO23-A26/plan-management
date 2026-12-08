= Introduction

== Cadrage du projet

/* Exemple d'image
#figure(
  image("../assets/distributed_game.png", width: 80%),
  caption: [Schématisation de l'architecture avec 5 joueurs],
) <archi-init>
*/

Le projet de ce semestre est une application de partage de vidéo, sur un modèle spécifique qui apporte des contraintes inhabituelles. Le réseau se fera avec un serveur central mais aussi des connexions directes entre clients. Une série de fonctionnalités a été requise par le client, avec des niveaux de priorités différents que nous utiliserons pour réguler les attentes en fonction des contraintes de temps.

La découpe du projet se fait sur deux axes. L’application est divisée en quatre modules logiques : IHM Main pour le cœur de l’interface, IHM Share pour les éléments d’interface liés aux partages (vidéo, commentaires, …). Temporellement, le développement a été divisé en 4 versions, dans lesquelles les fonctionnalités sont détaillées pour chaque module (voir section). Cette organisation est formalisée dans un tableau et un diagramme de Gant, menant à un rendu final le 16 décembre. L’organisation temporelle inclut aussi la rédaction des livrables et la préparation de la soutenance.

La panel d’outils mis en place pour le projet se décline comme suit. Pour la communication, un serveur Discord central avec des salons pour chaque module, ainsi que pour les rôles de manager, directeur, responsables Git et qualité. Nous utiliserons uniquement des outils de développement gratuits, ou avec des licences étudiantes (IntelliJ avec la licence étudiante, Maven, GitHub, GitHub Projects,...).

Pour transmettre les informations, des réunions sont effectuées en début de séance et en fin de séance, en plus de toutes les fois où se réunir est nécessaire pour faire avancer le projet. Au cours de ces réunions, un point est fait sur l’avancement de chaque équipe, permettant de remettre les objectifs en perspective. Pour assurer le suivi, chaque membre du projet remplit également une fiche de suivi individuelle qui décrit les tâches effectuées de manière granulaire. En cas d’imprévu (absences, annulation de cours), des mesures ont été prévues pour pouvoir réagir rapidement et s’adapter.
