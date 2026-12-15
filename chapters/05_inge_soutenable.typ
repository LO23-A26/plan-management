= Réflexions sur l'ingénierie soutenable
#show table: set par(justify: false) //pour que les titres des tableaux ne soient pas justifiés à gauche sinon ça fait bizarre

== Introduction 

Un projet, qu'il soit informatique ou non, se doit de prendre en compte les enjeux du monde qui l'entoure. Avec la situation climatique actuelle, l'impact environnemental de celui-ci doit ainsi obligatoirement être pris en compte et remis en question. Cette étude doit être la plus large possible, et considérer aussi bien le produit fini que son élaboration. C'est pourquoi, nous étudierons l'impact de l'intelligence artificielle générative, le cycle de vie de l'application, les choix de conception que nous avons fait ainsi que les différentes optimisations et autres choix de conceptions que nous aurions pu faire afin de rendre le produit et sa réalisation plus soutenables. 

== Intelligence artificielle générative

Afin d'évaluer l'impact environnemental de l'intelligence artificielle liée au  développement de notre application, nous avons soumis un questionnaire à chacun.e des membres du projet afin de se rendre compte l'usage qui en a été fait. 
Voici les résultats de ce sondage : 

#figure(
  image("../assets/usages_IA.png", width: 100%),
  caption: [Usages de l'IA générative déclarés par les membres du projet],
) <fig-usages-ia>

#figure(
  image("../assets/nombre_requetes_AI.png", width: 100%),
  caption: [Nombre de requêtes d'IA textuelles par semaine, pour chaque membre du projet (anonymisé)],
) <fig-requetes-ia>

En moyenne, chaque membre a formulé 5,7 requêtes textuelles par semaine. En retenant les chiffres de consommation qui sont énoncés ci-dessous : cela représente environ 32 Wh et 35 ml d'eau par semaine. Cette estimation est toutefois une borne basse. En effet, les membres du groupe ont aussi, pour certains, eu recours à l'auto-complétion proposée par leur éditeur de code, et comme cela est développé ci-dessous, la consommation d'un requête dépend largement de sa complexité, et de sa nature. Dans notre cas, comme l'indique la figure @fig-usages-ia, la majorité des requêtes ont été faites pour de l'aide à la programmation. Or, ces requêtes nécessitent souvent plus de ressources que de la simple rédaction.

Pour avoir une idée de ce à quoi correspond une requête en terme de consommation énergétique on peut déjà avoir en tête un chiffre clef : une requête sur chat GPT-4 représente une consommation électrique 40% plus élevée qu'une recherche Google @energie_ia. Selon l'institut de recherche Epoch AI, la consommation d'énergie d'une requête typique sur ChatGPT est d'environ 0,3 Wh @impact_ia_wikipedia @ai_footprint_ecogpt. Toutefois, cette consommation électrique dépend beaucoup des modèles puisque une requête avec le modèle DeepSeek R1 consomme 67 fois plus qu'une recherche Google. Elle dépend également beaucoup de la nature des requêtes. En effet, certaines requêtes sont plus complexes que d'autres et requièrent davantage de “réflexion” de l'IA. Cela induit une consommation d'énergie plus élevée, parfois très significativement puisque certaines requêtes requièrent jusqu'à 50 fois plus d'énergie que d'autres @energy_cost_ai. Par ailleurs, il faut ajouter aux requêtes IA “conscientes” les requêtes incluses directement dans les navigateurs de recherche.

Les centres de données représentent une consommation d'électricité immense. Et cela freine l'affranchissement des pays aux énergies fossiles. Aux USA par exemple, la consommation d'énergie électrique nécessite de brûler des énergies fossiles @energie_ia. Par ailleurs, l'installation de ces centres est faite en ignorant complètement le stress hydrique des régions concernées qui, pour beaucoup d'entre elles, sont dans des situations très critiques @powering_ai. En outre, les requêtes IA représentent une consommation d'eau colossale puisque une requête ChatGPT consomme 0,32 ml d'eau @impact_ia_wikipedia. Pour illustrer encore davantage, certaines études montrent que d'ici 2030 la consommation d'eau due à l'IA pourrait égaliser les besoins annuels domestiques de 1,3 milliards de personnes @ai_environmental_cost. D'autres études montrent que l'IA consommerait désormais plus d'eau chaque année que la consommation mondiale totale d'eau en bouteille @datacenter_carbon_water_footprint. On pourrait légitimement se dire que des progrès en coût et en performance pourraient être réalisés afin de diminuer cette consommation. Or, avec l'effet rebond, même si de tels progrès étaient réalisés, ils seraient réinvestis, donc on ne consommerait pas moins.

L'impact environnemental de l'intelligence artificielle est multifactoriel. Il ne suffit pas de prendre en compte l'impact des requêtes, l'apprentissage du modèle est lui aussi important. Par exemple, GPT-3 a libéré 552 tonnes de dioxyde de carbone dans l'atmosphère lors de son entraînement, soit l'équivalent des émissions annuelles de 123 voitures à essence @ai_carbon_footprint @ai_idea_carbon_footprint. Une grande partie du coût énergétique est due aux architectures de modèles et aux processeurs inefficaces @ai_carbon_footprint. Un modèle nommé BLOOM, développé par Hugging Face, a été entraîné avec des puces plus efficaces et n'a libéré que 25 tonnes de CO2 @ai_idea_carbon_footprint. Malheureusement, cet impact n'est pas quantifiable dans le cadre du projet LO23. L'impact global de l'IAg sur le projet sera forcément minimisé. 

== Analyse du cycle de vie

Pour évaluer l'impact environnemental de notre projet, nous analysons les impacts des différentes étapes de son cycle de vie.

=== Fabrication

Pour l'étape de la fabrication de l'application, nous devons prendre en compte la consommation des machines utilisées par les membres du projets, mais aussi les locaux et le déplacement de chacun.

Dans le questionnaire que nous avons réalisé, nous avons ajouté des questions sur les moyens de transports de chacun, dont les résultats sont présentés dans le schéma de la Figure @fig-modes-deplacement .

#figure(
  image("../assets/modes_deplacement.png", width: 100%),
  caption: [Modes de déplacement des membres du projet],
) <fig-modes-deplacement>

La grande majorité des membres du projet vient à pied ou à vélo, ce qui n'émet pas de gaz à effet de serre. A partir de ces données et d'un outil de calcul dédié @sensibilisation_impact_ademe et mis à disposition par l'ADEME, nous avons pu calculer l'impact carbone des déplacements des membres du projet. Nous obtenons environ 5 kg CO₂e par séance, dont la quasi-totalité est due au trajet en train (160 km aller-retour, à environ 30 g CO₂e par km en TER).

Par ailleurs, certaines séances ont eu lieu en distanciel, pour celles-ci, nous n'avons pas eu besoin de nous déplacer. Cependant, nous étions toustes connecté.e.s en visioconférence pendant le créneau du cours. Il est compliqué de calculer l'impact environnemental de ces visioconférences, mais en extrapolant les résultat d'une étude sur l'impact environnemental des visioconférences @visioconférence_emprunte, on peut faire une estimation approximative de cet impact : en supposant 45min toustes ensembles, et 2h15 par groupe, où chacun est dans son groupe (4 groupes de 6), et en supposant que tout le monde est présent (ce qui n'était pas le cas), on obtient une emprunte carbone de 9,5 kg CO₂e /séance. 

Dans la fabrication, il faut aussi prendre en compte les locaux. Dans le cadre du projet, nous utilisons les locaux de l'UTC, qui sont chauffés, éclairés et entretenus. Ce qui a un impact aussi. Dans le cas des séances en visioconférences, nous n'utilisions pas les locaux de l'UTC, mais comme chaque membre du projet était chez lui au lieu d'être dans les locaux de l'UTC, chacun à chauffé et éclairé son logement pendant ce temps de travail, ce qui peut avoir un impact tout aussi important de part la démultiplication des salles à chauffer et éclairer.

Le projet LO23 a requis le travail de plus de vingt personnes, chacune utilisant un ordinateur. Les étudiant.e.s ont utilisé leur ordinateur pendant les séances de TD dédiées à cet effet mais aussi chez elleux. Cela représente une consommation énergétique non négligeable. 

Pour avoir une idée de la consommation nous avons demandé aux membres du projet de remplir un formulaire à propos de leur temps de travail en dehors du TD. Voici les résultats :

#figure(
  image("../assets/temps_travail.png", width: 100%),
  caption: [Temps de travail hors TD par semaine, pour chaque membre du projet (anonymisé)],
) <fig-temps-travail>

En dehors des TD, les membres du projet déclarent avoir travaillé en moyenne 29 heures sur LO23 au cours du semestre (médiane de 24 heures), soit environ 555 heures au total pour l'équipe. À cela s'ajoutent les séances de TD : 3 heures par semaine pendant 12 semaines, soit 36 heures au total par personne et 864 heures au total pour l'équipe. Au total, le projet a donc nécessité environ 1 419 heures de travail sur ordinateur.

La consommation dépend beaucoup du matériel qui est utilisé et de la façon dont il est utilisé. Par exemple, la consommation induite par l'écriture de mails est bien moindre que celle induite par des visioconférences, elle-même bien moindre que celle induite par le streaming. Au sein même de chacun de ces usages, la consommation dépend de la durée d'utilisation et d'autres paramètres tels que les pièces jointes attachées aux mails et la définition des vidéos visionnées @emprunte_carbone_numérique.

La consommation est donc très dépendante de la durée et du type d'activité. De la même façon, la consommation est très dépendante du type d'ordinateur utilisé. Voici un tableau qui met cela en évidence @consommation_electric_maison : 

#figure(
  table(
    columns: (auto, auto, auto),
    stroke: 0.4pt + luma(180),
    inset: 10pt,
    align: (center, center, center),
    table.header([*Appareil*], [*Durée d'utilisation moyenne*], [*Consommation annuelle moyenne (kWh/an)*]),
    table.cell()[Ordinateur portable], [3h13/jour], [25],
    table.cell()[Ordinateur fixe], [3h54/jour], [140],
  ),
  caption: [Consommation annuelle moyenne selon le type d'ordinateur],
) <tab-conso-usage>


Pour une durée d'utilisation à peine plus élevée, un ordinateur fixe consomme plus de 5 fois plus qu'un ordinateur portable. Par ailleurs, le CPU est également à prendre en compte. En effet, la consommation varie beaucoup en fonction du CPU de l'ordinateur. Par exemple, la consommation électrique au repos à la prise (12V) d'un CPU Core-i7-7740X est de 53 W tandis que celle d'un CPU Core-i9-7900X est de 78W. Ces différences sont aussi très notables en charge. @comparatif_cpu

=== Distribution

La distribution de notre application nécessite de prendre en compte l'hébergement des fichiers d'installation et leur téléchargement par les utilisateur.ice.s. Ces opérations mobilisent des serveurs, des équipements réseau et les ordinateurs destinataires. Leur consommation dépend notamment du poids de l'application, du nombre de téléchargements et de la fréquence des mises à jour. Un hébergement mutualisé et des mises à jour limitées aux fichiers modifiés permettraient de limiter les ressources nécessaires. Nous n'avons toutefois pas réalisé de mesures permettant de chiffrer précisément cet impact.

Une fois l'application installée, les vidéos sont transférées directement entre les utilisateur.ice.s. Le serveur central conserve uniquement les informations nécessaires à leur référencement et à la mise en relation. Ce fonctionnement limite ses besoins en stockage et en bande passante, mais déplace une partie de la consommation vers les ordinateurs qui partagent les vidéos. Ceux-ci doivent rester allumés pendant les échanges, ce qui doit également être pris en compte dans l'évaluation environnementale de notre application.

=== Usage de l'application

Pour évaluer les ressources consommées par l'application une fois lancée, un scénario type a été lancé puis mesuré sur un ordinateur portable courant, représentatif de ceux utilisés par les membres du groupe (processeur Intel Core i5-10210U de 15 W, 8 Go de mémoire vive). Le serveur et deux clients ont été lancés sur cette machine. En environ six minutes, le scénario déroule les actions suivantes : connexion, partage d'une vidéo de 245 Mo, téléchargement de cette vidéo par l'autre client, lecture de la vidéo, ajout d'un commentaire et d'une note, puis déconnexion des deux clients.

Pendant tout le scénario, un script lancé dans le terminal a relevé toutes les cinq secondes le temps de calcul et la mémoire vive utilisés par chaque programme. Voici les résultats clés qui ont été obtenus :

- *Processeur au repos* : moins de 0,1 % de sa capacité, pour les clients comme pour le serveur
- *Processeur au maximum* : 56 % de sa capacité pendant la lecture d'une vidéo. À titre de comparaison, la lecture de la même vidéo avec le lecteur multimédia de Windows n'utilise qu'environ 13 % du processeur, car il confie le décodage de la vidéo à la carte graphique
- *Mémoire vive au repos* : de 100 à 300 Mo pour un client
- *Mémoire vive pendant le transfert d'une vidéo de 245 Mo* : de 720 à 860 Mo pour chacun des deux clients
- *Espace disque* : 1,3 Mo pour l'application, plus la taille de chaque vidéo téléchargée. Le serveur, quant à lui, n'écrit rien sur disque.

Au repos, l'application ne consomme presque rien : le processeur n'est sollicité que lorsqu'un·e utilisateur·ice agit. Le serveur reste très léger, puisqu'il ne fait que mettre les utilisateur·ices en relation : les vidéos passent directement d'un client à l'autre.

#figure(
  image("../assets/ram.png", width: 100%),
  caption: [Mémoire vive utilisée par les clients et le serveur pendant le scénario],
) <fig-usage-ram>

La @fig-usage-ram montre l'évolution de la mémoire vive au fil du scénario. Elle reste faible tant qu'aucune vidéo n'est manipulée, puis bondit au moment du téléchargement chez les deux clients, et atteint son maximum pendant la lecture de la vidéo par le client B qui l'a précedemment téléchargée.

Deux actions concentrent l'essentiel de la consommation. La lecture d'une vidéo représente à elle seule plus de 80 % du temps de calcul du scénario. Le transfert d'une vidéo mobilise beaucoup de mémoire vive : la vidéo étant chargée entièrement en mémoire puis recopiée avant l'envoi, il faut disposer de deux à trois fois sa taille. Enfin, chaque vidéo téléchargée est une copie complète du fichier, qui reste sur l'ordinateur tant que l'utilisateur·ice ne la supprime pas.

L'application utilise 23 types de messages, envoyés uniquement en réponse à une action. Pendant le scénario, une dizaine de messages ont été échangés avec le serveur (connexion, partage, notifications, déconnexion) et quelques-uns directement entre les deux clients (détails de la vidéo, téléchargement, commentaire et note). La plupart ne pèsent que quelques Ko. Deux messages sont nettement plus lourds : à la connexion, le serveur envoie au nouveau client l'index complet, c'est-à-dire la liste de tous les utilisateur·ices et de toutes les vidéos partagées, dont la taille augmente avec le nombre de vidéos. Egalement, lors d'un téléchargement, la vidéo est envoyée en un seul message, qui pèse donc autant qu'elle.

Plusieurs améliorations permettraient de réduire ces consommations. Limiter la définition des vidéos au moment du partage réduirait à la fois la mémoire et les données échangées. À la connexion, le serveur pourrait n'envoyer que les vidéos récentes plutôt que l'index complet.

=== Fin de vie

La fin de vie de l'application concerne d'abord les données qu'elle laisse sur les ordinateurs. Supprimer l'application ne suffit pas : les profils et les vidéos téléchargées sont stockés dans un dossier séparé qui reste en place après la désinstallation. D'autant plus que nous n'avons pas codé la fonctionnalité de suppression de vidéo ou de compte utilisateur, il faut penser à supprimer manuellement ces fichiers pour que l'ordinateur ne conserve plus de traces de l'application. Il serait intéressant d'ajouter une fonctionnalité de suppression automatique des données lors de la désinstallation.

Côté serveur, la fin de vie est simple : il n'écrit rien sur disque et conserve uniquement en mémoire la liste des utilisateur·ices connecté·es et des vidéos partagées. L'arrêter suffit à effacer toutes ses données et à libérer les ressources qu'il consomme.


== Conception et optimisation
=== Choix de conception

Pour l'application, une architecture client/serveur a été choisie. Cette architecture implique qu'un serveur tourne en continu et cela n'est pas non plus sans impact sur l'environnement. A l'échelle mondiale, les data centers sont à l'origine de 2 % des émissions de gaz à effet de serre, atteignant le même niveau que le transport aérien. De plus, en France, la part des data centers dans l'empreinte carbone du numérique s'élève à 14 % @datacenter_emprunte. Malheureusement, il reste très difficile d'estimer l'impact de notre application vis-à-vis du serveur puisque très peu de données sont disponibles sur cela. 

Une autre possibilité aurait été d'opter pour une architecture pair à pair. L'avantage du client/serveur est que moins de messages sont nécessaires pour communiquer les utilisateur·ice·s connecté·e·s et les ressources partagées. Si beaucoup d'utilisateur.rice.s sont connecté·e·s en même temps et cela en continu, cela peut être plus judicieux. Néanmoins, si les utilisateur.ice.s ne sont pas trop nombreux ou qu'iels ne se connectent pas en continu, le pair à pair serait plus intéressant.

Le téléchargement de vidéo est une fonctionnalité qui est très lourde sur le réseau. C'est pourquoi, nous avons décidé de la faire sans l'intermédiaire du serveur. Une connexion est directement créée entre les deux machines et le téléchargement ne surcharge ni le réseau ni le serveur. De cette manière, le serveur nécessite très peu de ressources et la vidéo fait moins de trajet, réduisant ainsi son impact. Notre architecture, bien que restant centralisée pour la communication des utilisateur·ice·s connecté·e·s, peut être qualifiée d'hybride.

=== Sobriété fonctionnelle

Les vidéos sont des objets très lourds pour transiter sur le réseau. C'est pourquoi, les vidéos partagées sont disponibles au téléchargement mais pas présentes sur chaque ordinateur ou sur le serveur. Tout de même, selon les besoins de l'application, plusieurs solutions auraient pu être envisagées afin de réduire leur impact: il aurait pu être intéressant d'instaurer une limite de taille au moment de l'importation. Sinon, de les redimensionner, de les compresser jusqu'à une certaine qualité ou taille. De plus, cela aurait eu un autre avantage: le téléchargement plus rapide. 

La même logique peut être appliquée sur les avatars qui eux sont envoyés à chaque utilisateur.ice constamment. Nous pouvons aller même plus loin, des avatars prédéfinis auraient pu être ajoutés. L'utilisateur.rice ne choisirait plus une image sur son ordinateur mais fera un choix parmi plusieurs avatars donnés. De ce fait, seul un numéro d'identification de l'avatar transiterait.

Un problème assez récurrent sur les applications est la présence d'algorithmes de recommandation pouvant parfois créer des comportements addictifs chez les utilisateur·rice·s. UTube en est dépourvu: son algorithme de recherche repose sur une recherche textuelle basique et la découverte des vidéos est filtrée par date de partage. Ceci est d'autant plus important compte tenu de son impact computationnel.

Une analyse fonctionnelle de l'outil aurait pu être faite avec le client afin de déterminer les fonctionnalités primordiales de celles non nécessaires. Parmi elles, la nécessité des fonctionnalités de commentaire ou de note peuvent être remise en question. Leur suppression permettrait la présence de moins de messages sur le réseau. A noté, que la limite d'un commentaire et d'une note par utilisateur.ice.s, contribue déjà à diminuer leur impact. Les listes d'accès, non implémentées dans la version finale de l'application par manque de moyen, auraient pu pallier ce problème. De plus, elles auraient permis la restriction de la diffusion d'une vidéo à un certain nombre d'utilisateur.ice, diminuant encore plus le transit réseau. En revanche, leur implémentation aurait alourdi l'application et le poids des objets transmis. Son implémentation est alors à mettre en perspective.

Afin d'informer l'utilisateur.ice de l'impact de ses actions sur l'application, il aurait pu être intéressant d'inscrire l'impact environnemental auprès de chaque bouton. Cela aurait pu prendre la forme d'un texte de petite taille indiquant le degré d'impact de l'action. Le téléchargement d'une vidéo serait alors à 5 lorsqu'un commentaire serait à 2. Dans cette même démarche, une rubrique informationnelle ou tutorielle et une étude ergonomique pourraient permettre une meilleure compréhension de l'application. De ce fait, l'utilisateur saurait comment supprimer ses données et pourrait y accéder le plus facilement possible.

