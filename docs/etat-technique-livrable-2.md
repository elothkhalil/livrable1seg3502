# État technique - livrable 2

Date : 9 décembre 2026. Branche de préparation : `livrable2`.

## Changements réalisés

- Conservation du domaine initial, des interfaces et des 11 fichiers de contrats du livrable 1; aucune nouvelle conception tactique n’a été inventée.
- Ajout d’un projet Gradle racine qui inclut `backend` et expose la commande demandée `./gradlew test`.
- Ajout du wrapper Gradle 8.12 (scripts Unix/Windows, JAR et propriétés); la distribution téléchargée est vérifiée par une somme SHA-256 épinglée.
- Ajout de la suite JUnit Platform `RunContractsTest`, sélectionnant les ressources `contracts` et le moteur Cucumber. Les scénarios ne sont pas exécutés une deuxième fois par découverte directe du moteur.
- Tests isolés du lancement Spring Boot; `cucumber-spring` n’est pas nécessaire tant que les étapes n’utilisent pas de contexte Spring. Le backend reste un projet Kotlin/Spring Boot.
- Rapports HTML, JSON et JUnit; absence de publication des rapports vers un service Cucumber externe.
- Workflow GitHub Actions `Contrats CAR-HMS`, uniquement manuel, limité à 15 minutes, permissions de lecture du dépôt et conservation des rapports en cas d’échec.
- Document Markdown distinct avec rubriques administratives, sections de conception non remplies et déclaration réelle d’assistance IA.

## Résultats locaux observés

Environnement : Eclipse Temurin 17.0.21.1+2 et Gradle 8.12. Java 17 a été téléchargé temporairement depuis la distribution officielle Adoptium et son archive vérifiée; ce JDK n’est pas inclus dans le dépôt.

Commande exécutée depuis la racine du dépôt :

```sh
./gradlew test --no-daemon --console=plain
```

| Vérification | Résultat |
| --- | --- |
| Génération du wrapper | Réussite |
| Compilation Kotlin du backend | Réussite |
| Compilation du lanceur de tests | Réussite |
| Découverte des scénarios Cucumber | 101 scénarios |
| Scénarios réussis | 0 |
| Scénarios en échec | 101, tous avec `UndefinedStepException` |
| Vérification structurelle du livrable 1 | Réussite des 51 contrôles existants |
| Vérification des espaces et conflits (`git diff --check`) | Réussite |

Les métriques sont conservées dans [`validation-initiale.json`](validation-initiale.json). Les rapports détaillés de l’exécution locale sont générés sous `backend/build/` et ne sont pas versionnés. Une machine qui relance la suite peut les reproduire.

**Interprétation :** la chaîne compile et lance réellement les contrats; les étapes, stubs, façades et objets du domaine requis pour le livrable 2 ne sont pas encore implémentés. Les scénarios en échec ne sont pas remplacés par de faux succès et ne sont pas masqués par `ignoreFailures` ou `continue-on-error`.

## Ce qui reste indispensable

1. Conception tactique de l’équipe : hypothèses/décisions, diagrammes de classes de chaque sous-domaine, agrégats/racines, multiplicités et références entre agrégats.
2. Diagrammes de séquence niveaux 1 et 2 des neuf cas d’utilisation concernés; collaborations, fabriques, dépôts, façades et événements à définir par l’équipe.
3. Implémentation Kotlin conforme à cette conception : entités, objets-valeurs, événements, services, interfaces des fabriques/dépôts, façades et services applicatifs.
4. Définitions d’étapes et stubs conformes à cette conception; exécution effective de tous les contrats sans étape manquante et avec assertions métier.
5. Pour le bonus, workflow disponible sur la branche par défaut **avant l’implémentation**; première exécution où les étapes et stubs compilent mais tous les contrats échouent face à des cas d’utilisation non implémentés, puis exécution verte. Les liens doivent être conservés dans le document. Le diagnostic local actuel à étapes absentes ne remplit pas cette exigence.
6. Nom d’utilisateur GitHub de Mohamed Khalil Mehdaoui, contributions réelles au livrable 2 et références effectivement utilisées par l’équipe.
7. Vérification de l’échéance et de l’attribution du dépôt avec le cours : le PDF mentionne « Dimanche 4 Décembre », alors que le 4 décembre 2026 est un vendredi. Aucune nouvelle échéance n’est déduite de cette contradiction.

## Workflow et branche par défaut

Le workflow est préparé sur la branche de travail et n’est pas déclenché par les pushes. GitHub n’expose normalement son bouton manuel qu’après sa présence sur la branche par défaut; il faudra l’y intégrer avant les preuves exigées pour le bonus. Aucune exécution distante échouée ou réussie n’est revendiquée à ce stade, et aucun échec de contrat n’a été supprimé.

## Références techniques consultées

- [Cucumber JUnit Platform Engine 7.20.1](https://github.com/cucumber/cucumber-jvm/blob/v7.20.1/cucumber-junit-platform-engine/README.md) : découverte par suite JUnit et configuration des contrats.
- [Somme officielle Gradle 8.12](https://services.gradle.org/distributions/gradle-8.12-bin.zip.sha256) : vérification de la distribution du wrapper.
