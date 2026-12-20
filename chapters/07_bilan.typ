= Bilan <bilan>

== Résultat obtenu

L'application UTube a été livrée pour la soutenance du 16 décembre, avec les trois premières versions prévues. Un·e utilisateur·rice peut se connecter au serveur, créer et modifier son profil, partager une vidéo, en consulter les détails, la regarder, la télécharger directement depuis un autre client, la noter et la commenter. Iel peut aussi consulter le profil d'un·e autre utilisateur·rice, rechercher une vidéo, et exporter ou importer son profil. Seules les fonctionnalités de la V4, la suppression de vidéo et la gestion des contacts, n'ont pas été réalisées : nous avons choisi de les retirer le 18 novembre pour garder le temps de stabiliser les fonctionnalités principales (voir @deroulement).

Ce résultat représente environ 1 400 heures de travail pour l'équipe, réparties entre les séances de TD et le travail personnel (voir la section sur l'ingénierie soutenable). Sur le dépôt de l'application, il se traduit par près de 500 commits et plus de 60 _pull requests_ relues puis fusionnées.

== Respect des délais

La conception a tenu ses délais, et le rendu final du 16 décembre a été respecté. Entre les deux, le planning a dû être fortement revu : la V1 a été intégrée avec environ quatre semaines de retard, à cause du blocage de l'UTC et du passage des séances à distance. Ce retard ne s'est pas cumulé sur les versions suivantes, puisque l'intégration de la V2 et celle de la V3 n'ont pris qu'environ une semaine de retard chacune (voir @charges).

Ce rattrapage s'explique par deux choix faits dès la planification. Les fonctionnalités étaient classées par priorité, ce qui nous a permis de retirer la V4 sans toucher aux fonctionnalités principales. Les semaines d'intégration prévues après la V2 et la V3 ont joué leur rôle de zones tampons et ont absorbé une partie du retard (voir @planification).

== Ce qui a bien fonctionné

- *Les interfaces et les _mocks_.* Comme chaque module était développé contre les interfaces définies à la conception, les équipes ont pu avancer en parallèle, même à distance, sans attendre le travail des autres.
- *Les outils de suivi.* Les _Issues_ et les kanbans GitHub ont remplacé le tour de table en salle pendant les séances à distance. Ils permettaient de savoir à tout moment qui travaillait sur quoi et ce qui bloquait.
- *Les _pull requests_ et les relectures.* Aucune fonctionnalité n'a été fusionnée sans relecture. Avec les conventions communes et SonarQube, cela a gardé un code homogène malgré le nombre de contributeur·rice·s, et Git a évité toute perte de code.
- *La communication entre rôles.* Les réunions entre directeur·rice·s, managers, responsables Git et responsables qualité ont permis de faire circuler l'information entre les modules, et de régler les conflits sur le code commun par des demandes écrites et précises.

== Difficultés rencontrées

La principale difficulté n'avait pas été anticipée : le passage à distance pendant le blocage. Il a aggravé plusieurs des risques identifiés en début de projet, en particulier les retards, les erreurs d'estimation et les problèmes de communication (voir @tab-risques-suivi).

L'intégration entre modules a été la deuxième difficulté. Les interfaces ont dû être reprises pendant le développement, et après la fusion de la V2, la branche principale ne compilait plus. Il a fallu regrouper les correctifs sur une branche d'intégration dédiée avant de pouvoir avancer.

Enfin, nos estimations portaient surtout sur le développement des fonctionnalités. Elles ont sous-estimé les charges transverses : l'appropriation du sujet, la coordination entre modules, l'intégration et la documentation.

== Enseignements pour un prochain projet

Si nous devions recommencer, nous garderions le découpage en versions avec des priorités, les interfaces définies dès la conception et le suivi par _Issues_. Nous changerions en revanche plusieurs points :

- prévoir dans l'analyse des risques un risque d'indisponibilité des salles, avec un plan d'action défini à l'avance (outils de visioconférence, règles de communication écrite, rythme des points d'avancement) ;
- estimer les charges transverses comme des tâches à part entière, au même titre que les fonctionnalités ;
- valider et figer les interfaces entre modules plus tôt, puis versionner toute modification, pour limiter les surprises à l'intégration ;
- automatiser davantage les contrôles sur le dépôt, avec SonarQube Cloud et une mesure de la couverture des tests sur chaque _pull request_ (voir @quality-improvements) ;
- mettre en place les kanbans dès la phase de conception, et répartir le travail de façon équitable dès le départ plutôt que selon les spécialités.

Au-delà de l'application livrée, ce projet nous a fait vivre en conditions réelles ce que le cours présente : un planning qui ne se déroule jamais comme prévu, des risques qui se réalisent, et la nécessité d'arbitrer entre le périmètre, les délais et la qualité. La coordination de 24 personnes réparties en quatre équipes interdépendantes, en partie à distance, a été la partie la plus exigeante du projet, et sans doute la plus formatrice.
