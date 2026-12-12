= Actions qualité <qualite>

Afin d’assurer la cohérence, la maintenabilité et la fiabilité du projet UTube, des règles qualité communes ont été définies dès le début du développement par les responsables qualité de chaque module. L’objectif était de disposer d’un cadre partagé par l’ensemble de l’équipe, malgré la répartition du projet entre plusieurs modules travaillant en parallèle. Ces règles concernent aussi bien la rédaction des livrables que le code source, l’utilisation de Git, la gestion des logs et l’analyse statique du code. 

== Conventions de rédaction

L’ensemble des livrables rédigés en français suit une convention commune d’écriture inclusive basée sur l’utilisation du point médian. Le site #link("http://eninclusif.fr")[eninclusif.fr] a été retenu comme référence afin d’éviter que chaque membre applique des conventions différentes. 

L’usage de l’écriture inclusive est primordial dans un projet pour la cohésion et le travail d’équipe. En effet, de nombreuses études en psycholinguistique montrent que la forme masculine oriente l’interprétation vers les hommes, non seulement en français, mais aussi dans d’autres langues comme l’anglais, l’allemand ou l’espagnol @inclusive. Afin que chaque membre se sente inclus, cela est plus que nécessaire.

Cette règle permet également d’assurer l’homogénéité des différents documents produits par le groupe. Le projet étant réalisé par plusieurs sous-groupes, une convention commune évite les variations de style d’une partie à l'autre et permet d’obtenir des livrables cohérents une fois les contributions regroupées.

== Conventions de code

Des conventions communes ont également été définies pour le code source. La documentation, les commentaires ainsi que les noms des variables, méthodes et classes doivent être rédigés en anglais. Ce choix permet de conserver une terminologie uniforme dans l’ensemble du projet et de suivre les pratiques courantes de développement logiciel. 

Des conventions précises de nommage ont été imposées : 

// show list with indent
#set list(indent: 1cm)
- les variables utilisent le _snake_case_, par exemple `avatar_path` ;
- les méthodes utilisent le _camelCase_, par exemple `getAvatar()` ;
- les classes utilisent le _PascalCase_, par exemple `UserLight`.


Au-delà de l’aspect esthétique, ces règles facilitent la lecture du code et permettent d’identifier immédiatement la nature d’un élément. Elles sont particulièrement importantes dans un projet collaboratif car un·e développeur·euse doit pouvoir interagir avec un module qu’iel n’a pas écrit sans devoir s’adapter à de nouvelles conventions.

La documentation Javadoc est également imposée pour chaque classe, interface et méthode. Chaque élément doit commencer par une description claire de son rôle, suivie, lorsqu'ils s'appliquent, des tags suivants : 

- `@param` décrit chaque paramètre d'une méthode ;
- `@return` décrit la valeur renvoyée ;
- `@author` indique la ou les personnes qui ont écrit la classe, ce qui permet de savoir à qui s'adresser en cas de question ;
- `@version` indique la version d’aboutissement de la classe.

Cette documentation vise à faciliter la compréhension et la maintenance du projet. Elle permet notamment de comprendre l’utilisation d’une méthode ou d’une interface sans avoir à analyser toute son implémentation. Cet aspect est particulièrement important pour les interfaces qui relient les modules entre eux. Chaque module appelle les méthodes des autres sans connaître leur fonctionnement interne : la Javadoc de l'interface est donc le principal moyen de savoir ce qu'une méthode attend et ce qu'elle produit.

== Gestion des logs <quality-logs>

Un système de logging a été mis en place afin de pouvoir mieux tracer et analyser les erreurs tout en comprenant mieux l’exécution du code. Une fois un problème identifié, les logs et la documentation permettent de le régler efficacement, même sans avoir rédigé le code en cause. Dans la mesure où notre application UTube repose sur l’exécution en parallèle d’un serveur et de plusieurs clients, chacun avec plusieurs threads, si on ne dispose pas de trace de ce que fait chaque partie, lorsqu’un message n’arrive pas à destination, il est difficile de localiser l’origine d’un problème. Celui-ci peut se situer chez l'expéditeur, chez le destinataire ou sur le serveur. 

C’est dans cette optique que l’utilisation d’un logger a été retenue plutôt que de simples affichages avec `System.out.println`. Le logger ajoute automatiquement l’heure, la classe et la méthode à l’origine du message et associe à chaque message un degré de sévérité. Ces loggers ont été ajoutés dans les classes manager de chaque sous-module. C’est le logger standard de Java qui a été retenu afin de ne pas ajouter de dépendance externe au projet.

Les deux niveaux de sévérité qui ont été utilisés sont : `ERROR` pour une erreur qui empêche une action d'aboutir, et `INFO` pour un événement normal mais utile au suivi de l'exécution (connexion d'un client, port d'écoute, etc). Par exemple, lors du téléchargement d’une vidéo entre deux clients, les logs produits permettent de suivre chaque étape de l’échange. En voici un extrait ci-dessous : 

#figure(
  caption: "Exemple de logs formattés",
  kind: "code",
  supplement: "Extrait de logs"
)[
```log
déc. 06, 2026 11:44:09 AM server.communication.NewConnectionListeningThread run
INFOS: Listening on 0.0.0.0/0.0.0.0:38139

déc. 06, 2026 11:44:09 AM client.communication.ClientListeningService startListening
INFOS: Listening for the other clients on port 42 049

déc. 06, 2026 11:44:09 AM server.communication.ActiveClient handleMessage
INFOS: received from f6903607-a499-4668-a75d-489574ad8ca3 : common.dataclasses.communication.messages.ConnectionRequestMessage
  ```
]

== Analyse statique avec SonarQube <quality-sonarqube>

Afin de ne pas reposer uniquement sur les revues manuelles, l’extension SonarQube for IDE a été intégrée au processus de développement. Elle analyse le code directement dans l’environnement de développement et signale les problèmes au fur et à mesure de leur apparition.

Plusieurs règles ont été activées afin de faire respecter automatiquement les conventions définies pour le projet : 

- java:S116 pour le nommage des attributs ;
- java:S117 pour le nommage des variables locales et paramètres ;
- java:S3008 pour le nommage des attributs statiques non finaux ;
- java:S1176 pour vérifier la présence de documentation Javadoc sur les éléments publics ;
- java:S106 pour empêcher l’utilisation directe des sorties standards comme mécanisme de logging.

Pour les trois règles de nommage, les expressions régulières ont été adaptées afin d’imposer les conventions choisies.

L’intérêt de cette analyse automatique est de détecter les écarts au moment où le code est écrit, plutôt que lors de l’intégration finale. Cela réduit le coût des corrections et évite que la personne chargée de la revue d’une Pull Request doive rechercher manuellement chaque problème de convention. 
Avant l’ouverture d’une Pull Request, chaque membre doit donc vérifier qu’aucun problème SonarQube n’apparaisse dans les fichiers qu’iel a modifiés.

= Actions qualité <qualite>

Afin d’assurer la cohérence, la maintenabilité et la fiabilité du projet UTube, des règles qualité communes ont été définies dès le début du développement par les responsables qualité de chaque module. L’objectif était de disposer d’un cadre partagé par l’ensemble de l’équipe, malgré la répartition du projet entre plusieurs modules travaillant en parallèle. Ces règles concernent aussi bien la rédaction des livrables que le code source, l’utilisation de Git, la gestion des logs et l’analyse statique du code. 

== Conventions de rédaction

L’ensemble des livrables rédigés en français suit une convention commune d’écriture inclusive basée sur l’utilisation du point médian. Le site #link("http://eninclusif.fr")[eninclusif.fr] a été retenu comme référence afin d’éviter que chaque membre applique des conventions différentes. 

L’usage de l’écriture inclusive est primordial dans un projet pour la cohésion et le travail d’équipe. En effet, de nombreuses études en psycholinguistique montrent que la forme masculine oriente l’interprétation vers les hommes, non seulement en français, mais aussi dans d’autres langues comme l’anglais, l’allemand ou l’espagnol @inclusive. Afin que chaque membre se sente inclus, cela est plus que nécessaire.

Cette règle permet également d’assurer l’homogénéité des différents documents produits par le groupe. Le projet étant réalisé par plusieurs sous-groupes, une convention commune évite les variations de style d’une partie à l'autre et permet d’obtenir des livrables cohérents une fois les contributions regroupées.

== Conventions de code

Des conventions communes ont également été définies pour le code source. La documentation, les commentaires ainsi que les noms des variables, méthodes et classes doivent être rédigés en anglais. Ce choix permet de conserver une terminologie uniforme dans l’ensemble du projet et de suivre les pratiques courantes de développement logiciel. 

Des conventions précises de nommage ont été imposées : 

// show list with indent
#set list(indent: 1cm)
- les variables utilisent le _snake_case_, par exemple `avatar_path` ;
- les méthodes utilisent le _camelCase_, par exemple `getAvatar()` ;
- les classes utilisent le _PascalCase_, par exemple `UserLight`.


Au-delà de l’aspect esthétique, ces règles facilitent la lecture du code et permettent d’identifier immédiatement la nature d’un élément. Elles sont particulièrement importantes dans un projet collaboratif car un·e développeur·euse doit pouvoir interagir avec un module qu’iel n’a pas écrit sans devoir s’adapter à de nouvelles conventions.

La documentation Javadoc est également imposée pour chaque classe, interface et méthode. Chaque élément doit commencer par une description claire de son rôle, suivie, lorsqu'ils s'appliquent, des tags suivants : 

- `@param` décrit chaque paramètre d'une méthode ;
- `@return` décrit la valeur renvoyée ;
- `@author` indique la ou les personnes qui ont écrit la classe, ce qui permet de savoir à qui s'adresser en cas de question ;
- `@version` indique la version d’aboutissement de la classe.

Cette documentation vise à faciliter la compréhension et la maintenance du projet. Elle permet notamment de comprendre l’utilisation d’une méthode ou d’une interface sans avoir à analyser toute son implémentation. Cet aspect est particulièrement important pour les interfaces qui relient les modules entre eux. Chaque module appelle les méthodes des autres sans connaître leur fonctionnement interne : la Javadoc de l'interface est donc le principal moyen de savoir ce qu'une méthode attend et ce qu'elle produit.

== Gestion des logs <quality-logs>

Un système de logging a été mis en place afin de pouvoir mieux tracer et analyser les erreurs tout en comprenant mieux l’exécution du code. Une fois un problème identifié, les logs et la documentation permettent de le régler efficacement, même sans avoir rédigé le code en cause. Dans la mesure où notre application UTube repose sur l’exécution en parallèle d’un serveur et de plusieurs clients, chacun avec plusieurs threads, si on ne dispose pas de trace de ce que fait chaque partie, lorsqu’un message n’arrive pas à destination, il est difficile de localiser l’origine d’un problème. Celui-ci peut se situer chez l'expéditeur, chez le destinataire ou sur le serveur. 

C’est dans cette optique que l’utilisation d’un logger a été retenue plutôt que de simples affichages avec `System.out.println`. Le logger ajoute automatiquement l’heure, la classe et la méthode à l’origine du message et associe à chaque message un degré de sévérité. Ces loggers ont été ajoutés dans les classes manager de chaque sous-module. C’est le logger standard de Java qui a été retenu afin de ne pas ajouter de dépendance externe au projet.

Les deux niveaux de sévérité qui ont été utilisés sont : `ERROR` pour une erreur qui empêche une action d'aboutir, et `INFO` pour un événement normal mais utile au suivi de l'exécution (connexion d'un client, port d'écoute, etc). Par exemple, lors du téléchargement d’une vidéo entre deux clients, les logs produits permettent de suivre chaque étape de l’échange. En voici un extrait ci-dessous : 

#figure(
  caption: "Exemple de logs formattés",
  kind: "code",
  supplement: "Extrait de logs"
)[
```log
déc. 06, 2026 11:44:09 AM server.communication.NewConnectionListeningThread run
INFOS: Listening on 0.0.0.0/0.0.0.0:38139

déc. 06, 2026 11:44:09 AM client.communication.ClientListeningService startListening
INFOS: Listening for the other clients on port 42 049

déc. 06, 2026 11:44:09 AM server.communication.ActiveClient handleMessage
INFOS: received from f6903607-a499-4668-a75d-489574ad8ca3 : common.dataclasses.communication.messages.ConnectionRequestMessage
  ```
]

== Analyse statique avec SonarQube <quality-sonarqube>

Afin de ne pas reposer uniquement sur les revues manuelles, l’extension SonarQube for IDE a été intégrée au processus de développement. Elle analyse le code directement dans l’environnement de développement et signale les problèmes au fur et à mesure de leur apparition.

Plusieurs règles ont été activées afin de faire respecter automatiquement les conventions définies pour le projet : 

- java:S116 pour le nommage des attributs ;
- java:S117 pour le nommage des variables locales et paramètres ;
- java:S3008 pour le nommage des attributs statiques non finaux ;
- java:S1176 pour vérifier la présence de documentation Javadoc sur les éléments publics ;
- java:S106 pour empêcher l’utilisation directe des sorties standards comme mécanisme de logging.

Pour les trois règles de nommage, les expressions régulières ont été adaptées afin d’imposer les conventions choisies.

L’intérêt de cette analyse automatique est de détecter les écarts au moment où le code est écrit, plutôt que lors de l’intégration finale. Cela réduit le coût des corrections et évite que la personne chargée de la revue d’une Pull Request doive rechercher manuellement chaque problème de convention. 
Avant l’ouverture d’une Pull Request, chaque membre doit donc vérifier qu’aucun problème SonarQube n’apparaisse dans les fichiers qu’iel a modifiés.

== Tests <quality-tests>

Des tests ont été mis en place pour vérifier que le code fonctionne comme prévu, et qu'une modification ne casse pas une fonctionnalité existante. Un test automatisé est un petit programme qui exécute une partie de l'application dans une situation précise, puis vérifie que le résultat obtenu est bien celui attendu. Il peut être relancé autant de fois que nécessaire, en quelques secondes, et donne une réponse claire : il réussit ou il échoue.

Deux outils ont été utilisés : JUnit 5, le framework de test classique en Java, complété par Mockito. Ils sont déclarés dans la configuration Maven commune du projet, ce qui permet à chaque module de les utiliser de la même façon.

JUnit fournit le cadre dans lequel les tests se déroulent. Un test est une méthode Java marquée par l'annotation `@Test`. D'autres annotations permettent d'organiser son déroulement : une méthode `@BeforeEach` prépare l'environnement avant chaque test (par exemple en démarrant un serveur), et une méthode `@AfterEach` le nettoie ensuite (typiquement en l'arrêtant). Chaque test repart ainsi d'un état neuf, et l'échec de l'un n'influence pas les autres. 

Pour vérifier un résultat, JUnit fournit des assertions : à titre d'exemple, `assertEquals` vérifie qu'une valeur est égale à la valeur attendue ou encore `assertThrows` qu'une erreur est bien levée dans une situation donnée. Si une assertion n'est pas respectée, le test échoue et indique précisément la valeur attendue et la valeur obtenue. Les résultats des tests s'affichent dans l'IDE sous la forme d'une liste, en vert pour les tests réussis et en rouge pour les tests échoués.

Comme mentionné précédemment, la difficulté principale vient de la découpe du projet en modules qui dépendent les uns des autres, mais sur lesquels des personnes distinctes travaillent. Pour pouvoir tester un module seul, sans attendre que les autres soient terminés, les modules extérieurs sont remplacés par des objets simulés, appelés _mocks_, qui implémentent leurs interfaces. Mockito permet de créer ces objets simulés. Un mock implémente toutes les méthodes d'une interface, mais sans aucun code réel derrière : c'est le test qui décide de ce que chaque méthode renvoie. Par exemple, dans le cas du test du téléchargement d'une vidéo entre deux clients, le mock renvoie les octets prévus :

#figure(
  caption: "Configuration d'un mock avec Mockito",
  kind: "code",
  supplement: "Extrait de code"
)[
```java
// Anna's Data gives the video when it is asked for it
when(anna_data_mock.askVideo(video_id, bob_id)).thenReturn(video_bytes);
```
]

L'intérêt des mocks est double. Ils isolent le module testé : si un test échoue, l'erreur vient forcément du module testé, et non d'un autre. Ils vérifient aussi que le module respecte les interfaces définies avec les autres modules lors de la conception.

Trois types de tests ont essentiellement été écrits au cours du projet :

- *Les tests unitaires* vérifient une classe isolée, sans réseau ni interface graphique. Ils portent surtout sur la gestion des données en local. Ils vérifient par exemple que l'export et l'import d'un profil conservent bien ses vidéos ;
- *Les tests d'interface* vérifient que les écrans réagissent correctement aux actions de l'utilisateur et aux appels venant des autres modules. Les modules extérieurs y sont remplacés par des mocks ;
- *Les tests d'intégration* lancent un vrai serveur et plusieurs clients sur la même machine, puis jouent des scénarios complets : connexion, partage d'une vidéo, téléchargement entre deux clients. Ils vérifient que les échanges réseau fonctionnent de bout en bout, que les messages arrivent bien à destination, et que les connexions s'ouvrent et se ferment correctement.

L'ensemble de ces tests doit passer avant la fusion d'une Pull Request car ils permettent de détecter des erreurs avant l'intégration.

== Complémentarité des actions de qualité

Les différentes mesures mises en place sont volontairement complémentaires. Les conventions assurent une base commune, SonarQube permet d’en automatiser une partie du contrôle, tandis que les Pull Request apportent une vérification humaine et fonctionnelle. Les tests et la compilation permettent ensuite de vérifier que les modifications n'amènent pas de régression avant leur intégration.

Cette démarche permet de détecter les erreurs le plus tôt possible, de limiter leur propagation entre les différents modules et de conserver un code homogène malgré le nombre important de contributeur·rice. Elle améliore aussi la maintenabilité du projet : les conventions de nommage, la documentation, les logs et l’historique Git facilitent la compréhension et le diagnostic du logiciel après son développement. Toutes les règles de qualité ont par ailleurs été documentées dans un fichier Markdown partagé sur le dépôt du projet, afin que chaque membre de l’équipe puisse s’y référer facilement.

Le plan qualité ne repose donc pas sur une simple vérification en fin de projet, mais sur une série de contrôles intégrés directement dans le processus de développement. Cette approche vise à faire de la qualité une tâche continue et collective plutôt qu’une étape réalisée uniquement avant livraison du projet.

== Pistes d'amélioration <quality-improvements>

Les actions mises en place ont permis de garder un code cohérent. Certaines vérifications reposent toutefois encore sur la rigueur de chacun·e. Plusieurs outils auraient pu renforcer la qualité du projet en automatisant davantage ces contrôles.

=== Analyse du code sur le dépôt avec SonarQube Cloud

L'extension SonarQube for IDE que nous avons utilisée analyse le code localement, sur le poste de chaque développeur·euse, mais rien ne garantit que l'analyse a bien été consultée et respectée avant l'ouverture d'une Pull Request.

SonarQube Cloud applique les mêmes règles, mais directement sur le dépôt GitHub, à chaque Pull Request. Il permet de définir un ensemble de conditions que le code doit respecter pour être accepté. Les branches peuvent ensuite être protégées sur GitHub : tant que le code ne respecte pas les conditions de qualité fixées, la Pull Request ne peut pas être fusionnée, même si elle a été approuvée par un·e relecteur·rice. Cela aurait permis de faire du respect des règles de qualité une condition indispensable à l'intégration du code, et donc d'être sûr·es qu'elles sont respectées rigoureusement.

=== Mesure de la couverture de code

Les tests mis en place par chacun·e vérifient les principales fonctionnalités du projet. Cependant, les tests ne sont pas systématiques dans notre projet, et certaines parties du code n'ont été vérifiées par aucun test. Cela pose problème car, si le code compile, il est poussé, et certains problèmes d'implémentation ne sont découverts que lors de la phase d'intégration.

Un outil de couverture de code aurait pu être utilisé, par exemple JaCoCo, qui s'intègre à Maven. Lors de l'exécution des tests, il relève les lignes et les branches qui ont été parcourues par des tests, puis produit un rapport qui met en évidence les parties non testées. Ce rapport peut également être transmis à SonarQube Cloud, afin d'imposer une couverture de tests minimale pour le nouveau code ajouté dans chaque Pull Request.

=== Suivi du taux de commentaires

Aucune règle ne fixe la quantité de commentaires à l'intérieur du code. Certaines parties auraient éventuellement gagné à être davantage expliquées. SonarQube propose une option de calcul du taux de commentaires, c'est-à-dire la proportion de lignes de commentaires par rapport au nombre total de lignes. Fixer un seuil minimal aurait permis de repérer les fichiers trop peu documentés.

Ce seuil doit cependant rester un indicateur, car un taux élevé ne garantit pas des commentaires utiles, et un code bien nommé a parfois moins besoin d'être commenté. Il doit donc évidemment être utilisé en complément de la relecture des Pull Request.

Ces trois pistes vont dans le même sens : faire passer la qualité d'une démarche reposant sur la rigueur de chacun·e à un contrôle automatique. Leur mise en place nous aurait demandé un peu plus de configuration au début du projet, mais ce temps aurait été vite rattrapé, car certains problèmes auraient pu être détectés dès l'ouverture d'une Pull Request plutôt qu'au moment de l'intégration, où ils sont plus longs à corriger.