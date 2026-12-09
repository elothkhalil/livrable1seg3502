# CAR-HMS - Domaine et contrats

SEG 3502 - Automne 2026. Système de gestion des événements de randonnée du Club Cairn.

## Documents

- [Livrable 2 : domaine et réalisations](docs/livrable-2.md) : hypothèses, agrégats, 7 diagrammes de classes et 22 diagrammes de séquence.
- [Validation et intégration continue](docs/etat-technique-livrable-2.md) : résultats mesurés et liens des exécutions.
- [Livrable 1](rapport/Livrable1_CAR-HMS.pdf) : document initial conservé.
- [Contrats initiaux archivés](docs/contrats-livrable-1/) : prose du livrable 1 avant leur précision pour l’exécution.

## Exécution

Prérequis : JDK 17. Le wrapper télécharge Gradle 8.12 et vérifie sa somme SHA-256.

```sh
./gradlew test --no-daemon --console=plain
```

Les 11 fonctionnalités Cucumber exécutent les commandes applicatives; les tests JUnit complémentaires couvrent les projections historiques et les saisons. Aucun service réseau, base de données ou serveur Spring n’est nécessaire à ces tests.

Rapports générés :

- `backend/build/reports/tests/test/index.html`
- `backend/build/reports/cucumber/contracts.html`
- `backend/build/reports/cucumber/contracts.json`
- `backend/build/test-results/`

## Structure

- `backend/src/main/kotlin/ca/cairn/carhms/domain/` : 7 sous-domaines, entités, objets-valeurs, façades et interfaces de fabriques/dépôts.
- `domain/Domain.kt` : noyau commun des erreurs et événements; pas un sous-domaine supplémentaire.
- `application/usecases/implementation/CairnApplication.kt` : implémentation des 9 interfaces et 11 commandes.
- `application/services/` : ports de transaction, idempotence, météo, courriel et hachage.
- `backend/src/test/kotlin/` : étapes, fabriques et dépôts en mémoire, contexte par thread, transaction avec restauration et tests complémentaires.
- `backend/src/test/resources/contracts/` : contrats exécutables avec fixtures et observations explicites.

Les fabriques et dépôts de production restent des interfaces : leurs implémentations réelles relèvent du livrable 3. Le hacheur des tests est explicitement un stub, pas un dispositif de stockage sécurisé pour la production.

## Intégration continue

Le workflow **Contrats CAR-HMS** se lance manuellement depuis l’onglet Actions; aucun déclenchement à chaque push. Il utilise Java 17, expire après 15 minutes et conserve les rapports pendant 90 jours, y compris après un échec. Les preuves disponibles et leurs limites sont détaillées dans le document de validation.
