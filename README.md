# CAR-HMS - Livrable 1 : domaine initial

SEG 3102 · Automne 2026 · Équipe CAR-HMS

## Contenu
- `rapport/Livrable1_CAR-HMS.pdf` : rapport du livrable.
- `rapport/Livrable1_CAR-HMS.md` : version texte du rapport.
- `rapport/contexte.svg` : diagramme de contexte.
- `backend/src/main/kotlin/ca/cairn/carhms/domain/` : 7 sous-domaines, chacun avec un README.
- `backend/src/main/kotlin/ca/cairn/carhms/application/usecases/` : 9 interfaces, 11 commandes.
- `backend/src/main/kotlin/ca/cairn/carhms/application/dtos/queries/` : DTO de requête.
- `backend/src/test/resources/contracts/` : 11 contrats Cucumber en français.
- `tools/verify.py` : contrôle de cohérence entre commandes, DTO et contrats.

## Vérification
`python3 tools/verify.py`

Compilation (JDK 17 et Gradle) : `cd backend` puis `gradle compileKotlin`.

Les contrats sont des spécifications initiales : aucune définition de pas Cucumber ni logique métier n'est incluse à cette étape.

## Préparation du livrable 2

Le document distinct est dans [`docs/livrable-2.md`](docs/livrable-2.md). Il indique explicitement les parties de conception restant à réaliser par l’équipe et déclare l’aide de l’IA pour l’infrastructure.

Avec Java 17 installé, lancer depuis la racine :

```sh
./gradlew test --no-daemon --console=plain
```

Le lanceur découvre les contrats du livrable 1. Tant que leurs étapes et l’implémentation conforme à la conception de l’équipe ne sont pas ajoutées, l’exécution doit échouer : il ne s’agit pas d’un domaine terminé. Les rapports se trouvent dans `backend/build/reports/tests/test/` et `backend/build/reports/cucumber/`.

Le workflow `.github/workflows/contracts.yml` est déclenché uniquement manuellement et expire après 15 minutes. Voir l’état exact des validations dans [`docs/etat-technique-livrable-2.md`](docs/etat-technique-livrable-2.md).
