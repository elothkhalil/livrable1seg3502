# CAR-HMS - Livrable 2 : Domaine

> **État : préparation technique, document non prêt à remettre.** Les sections de conception doivent être réalisées par l’équipe conformément aux consignes du livrable 2. L’infrastructure de tests ne constitue pas une implémentation du domaine.

## 1. Page couverture

- **Produit / projet :** système de gestion des événements de randonnée du Club Cairn (CAR-HMS).
- **Équipe :** Mohamed Khalil EL OTHMANI et Mohamed Khalil Mehdaoui; aucun nom distinct choisi.
- **Cours :** SEG 3502 - automne 2026.
- **Professeur :** Kalenji Kalala (orthographe communiquée par l’équipe).
- **Livrable :** 2 - Domaine.
- **Date de préparation :** 9 décembre 2026.
- **Dépôt :** https://github.com/elothkhalil/livrable1seg3502

| Membre | Numéro étudiant | Nom d’utilisateur GitHub |
| --- | --- | --- |
| Mohamed Khalil EL OTHMANI | 300389979 | elothkhalil |
| Mohamed Khalil Mehdaoui | 300371110 | À communiquer par le membre |

## 2. Sommaire exécutif

Ce document s’adresse à l’équipe, au client Cairn et à l’évaluateur du cours; il rassemblera la conception tactique du domaine, les réalisations des cas d’utilisation et les preuves d’exécution des contrats. Cette version prépare les rubriques et l’infrastructure de vérification; elle n’inclut pas de conception de domaine produite par IA.

## 3. Description de l’équipe et des rôles

| Membre | Contributions effectivement réalisées au livrable 2 |
| --- | --- |
| Mohamed Khalil EL OTHMANI | À renseigner selon le travail effectivement réalisé pour ce livrable. |
| Mohamed Khalil Mehdaoui | À renseigner selon le travail effectivement réalisé pour ce livrable. |

Les contributions du livrable 1 ne sont pas automatiquement attribuées au livrable 2. Le travail doit être réparti également et attesté par des contributions réelles; aucun pourcentage ni nombre d’heures n’est inventé.

## 4. Hypothèses et décisions de conception

**À rédiger par l’équipe, sans génération de la conception par IA.**

Pour chaque décision prise par l’équipe, consigner son identifiant, son motif, la source contractuelle ou l’exigence associée, ainsi que les classes et réalisations concernées. Les hypothèses du livrable 1 doivent être revues; elles ne sont pas automatiquement validées pour le livrable 2.

Aucune frontière d’agrégat, racine, collaboration d’objets ou règle tactique nouvelle n’est proposée dans cette préparation technique.

## 5. Modèle du domaine

**À produire par l’équipe avec un outil de diagrammation.** Les sous-domaines ci-dessous proviennent du livrable 1 et restent à corriger selon la solution de référence du cours et votre analyse.

| Sous-domaine existant | Diagramme de classes à fournir |
| --- | --- |
| Planification des randonnées | Non fourni |
| Inscriptions et liste d’attente | Non fourni |
| Profils et habilitations | Non fourni |
| Référentiel des sentiers CCN | Non fourni |
| Identité et contrôle d’accès | Non fourni |
| Notifications et intégrations météo | Non fourni |
| Rapports d’utilisation | Non fourni |

Chaque diagramme doit présenter les entités, objets-valeurs, agrégats et entités racines, les agrégations UML internes, les références par identifiant entre agrégats et les multiplicités de toutes les associations. Aucun diagramme généré par IA ne remplit cette section.

## 6. Réalisations des cas d’utilisation

**À concevoir et diagrammer par l’équipe.** Un diagramme de niveau 1 et un diagramme de niveau 2 sont requis pour chacun des cas suivants.

| Cas d’utilisation | Niveau 1 | Niveau 2 |
| --- | --- | --- |
| Parcourir les randonnées | Non fourni | Non fourni |
| Enregistrer un randonneur | Non fourni | Non fourni |
| S’inscrire à une randonnée | Non fourni | Non fourni |
| Annuler une inscription | Non fourni | Non fourni |
| Mettre à jour un randonneur | Non fourni | Non fourni |
| Fermer une randonnée | Non fourni | Non fourni |
| Envoyer un rappel de randonnée | Non fourni | Non fourni |
| Créer une randonnée | Non fourni | Non fourni |
| Annuler une randonnée | Non fourni | Non fourni |

Les consignes exemptent Se connecter, Se déconnecter et Générer le rapport d’utilisation des sentiers des diagrammes demandés. Les réalisations conçues par l’équipe doivent utiliser les façades, fabriques et dépôts et émettre les événements de domaine correspondant aux changements d’état des postconditions.

## 7. Déclaration d’utilisation de l’IA générative

### Outil et périmètre

- **Outil :** OpenAI Codex, application de bureau version **26.217.1959**, build **669**, relevés dans les métadonnées de l’application utilisée le 9 décembre 2026. La version exacte du modèle n’est pas exposée dans cette session et n’est pas inventée.
- **Demande initiale :** préparer le livrable 2 à partir des consignes et du dépôt du livrable 1.
- **Périmètre retenu après lecture des restrictions :** préparation de l’infrastructure Gradle, découverte des contrats par JUnit Platform/Cucumber, workflow GitHub Actions manuel, vérifications techniques et trame des sections administratives de ce document.
- **Conception du livrable 2 :** non réalisée dans cette préparation. Les sections 4 à 6 attendent le travail de l’équipe. Aucun modèle tactique ou diagramme généré par IA n’est présenté comme une conception des étudiants.
- **Fichiers techniques concernés :** fichiers Gradle racine, wrapper Gradle, configuration de test du backend, `RunContractsTest.kt`, `junit-platform.properties`, `.github/workflows/contracts.yml` et documentation de préparation.
- **Vérification :** voir [l’état technique](etat-technique-livrable-2.md), les commandes exécutées et les résultats observés. Découvrir des scénarios et constater leurs étapes manquantes ne signifie pas que le domaine a été testé avec succès.

Cette déclaration devra être complétée si l’IA intervient ensuite dans l’implémentation, les définitions d’étapes ou les stubs à partir de la conception fournie par l’équipe. Les éléments du livrable 1 ont fait l’objet d’une assistance IA antérieure; leur reprise ne constitue pas une validation de la conception tactique du livrable 2.

## 8. Références

1. **Livrable 2 : Domaine**, SEG 3502, projet de l’automne 2026, fichier fourni `livrable-2-fr.pdf`, 4 pages : contenu du document p. 1-2; restrictions et déclaration IA p. 2; code p. 2; bonus p. 2-3; remise et barème p. 3.
2. [Rapport du livrable 1](../rapport/Livrable1_CAR-HMS.md) et contrats existants du dépôt. Les choix existants restent à revoir par l’équipe.
3. [Cucumber JUnit Platform Engine, documentation de la version 7.20.1](https://github.com/cucumber/cucumber-jvm/blob/v7.20.1/cucumber-junit-platform-engine/README.md), consultée pour la configuration technique du lanceur de contrats.
4. [Recommandations sur la déclaration d’utilisation](https://llm-guidelines.org/guidelines/declare-usage/), lien indiqué dans les consignes du cours; la déclaration ci-dessus décrit l’utilisation effectivement observée dans cette préparation.

## Annexe - Bonus d’intégration continue

Le workflow est manuel (`workflow_dispatch`) et borné à 15 minutes. Il lance `./gradlew test`, conserve les rapports même lorsque les tests échouent et ne s’exécute pas à chaque push.

**Le bonus n’est pas acquis.** Avant l’implémentation métier, les étapes et stubs conformes à votre conception doivent compiler et une première exécution doit enregistrer l’échec de tous les contrats. Des étapes absentes ne remplissent pas cette exigence. Conserver cette exécution, puis ajouter le lien d’une exécution où tous les contrats réussissent. Ne pas supprimer les échecs et ne pas fabriquer de preuve de développement piloté par les tests.

- Première exécution conforme où tous les contrats échouent : non réalisée.
- Exécution où tous les contrats réussissent : non réalisée.
