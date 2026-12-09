# Validation du livrable 2

Date : 9 décembre 2026.

## Résultats locaux

Commande exécutée depuis la racine avec Eclipse Temurin 17.0.21.1+2 et Gradle 8.12 :

```sh
./gradlew test --no-daemon --console=plain
```

| Vérification | Résultat observé |
| --- | --- |
| Compilation Kotlin principale et des tests | Réussite |
| Contrats Cucumber | 119 scénarios, 0 échec, 0 ignoré |
| Tests complémentaires JUnit | 4 tests, 0 échec, 0 ignoré |
| Diagrammes du document | 7 diagrammes de classes, 22 de séquence et 1 d’états; syntaxe des 30 blocs validée avec Mermaid 11.4.1 |
| Contrats du livrable 1 | Originaux conservés dans `docs/contrats-livrable-1`; nouvelle écriture explicite dans les ressources de test |
| Vérification structurelle des interfaces et DTO | `python3 tools/verify.py` |

Les métriques de l’exécution sont dans [`validation-finale.json`](validation-finale.json). Les rapports détaillés sont produits dans `backend/build/reports/` et `backend/build/test-results/`; ils ne sont pas versionnés.

Les tests exécutent réellement `CairnApplication`, les façades et les entités. Les définitions d’étapes ne substituent pas un résultat prédéfini à la commande. Les doubles remplacent exclusivement les fabriques, dépôts, contexte d’appel, horloge, bus d’événements et services externes. Ils permettent notamment de vérifier le retour à l’état antérieur si un événement ne peut pas être publié.

## Couverture des risques

- Deux demandes simultanées sur la dernière place et double retrait simultané, avec barrière de synchronisation et deux threads.
- Invitation à usage unique sous concurrence, rejeu idempotent et rejet d’une même clé avec contenu différent.
- Capacité, inscriptions en attente et promotion FIFO avec revalidation des membres devenus inadmissibles.
- Bornes des dates, échéance déjà atteinte avant l’ordonnanceur, certification à l’expiration et calendrier saisonnier traversant le nouvel an.
- Mineurs, preuve du tuteur, unicité du courriel normalisé, profil, permissions administratives et versions obsolètes.
- Consultation publique sans données privées et tri réel de plusieurs événements.
- Rappels, pluie/neige, météo inaccessible, panne et reprise courriel, déduplication et annulation avant remise.
- Statistiques sans présences réelles, période vide/inversée et conservation de l’effectif figé d’une randonnée terminée.

## Intégration continue

Le workflow **Contrats CAR-HMS** se déclenche uniquement via `workflow_dispatch`, s’exécute sous Java 17, expire après 15 minutes et conserve les rapports 90 jours même si le job échoue. Il est installé sur `main` et n’est pas déclenché à chaque push.

- [Première exécution distante conservée](https://github.com/elothkhalil/livrable1seg3502/actions/runs/48305624277) : échec avec étapes non définies, au stade de l’infrastructure initiale.
- [Validation distante réussie de l’implémentation](https://github.com/elothkhalil/livrable1seg3502/actions/runs/48307017894) : 119 scénarios Cucumber et 4 tests JUnit, tous réussis sur le commit `c8fe9ef8326ee8c5e728029f6ce138518e1a242b`.
- [Validation finale réussie avec les actions actualisées](https://github.com/elothkhalil/livrable1seg3502/actions/runs/48307364948), commit `c42aca8ed96e7989631bbabd81585509eaace684`. Le commit suivant ajoute uniquement ces liens de preuve; le code testé est inchangé.

**Limite du bonus :** le premier échec distant à étapes absentes ne remplit pas la preuve exigée d’étapes et stubs compilants face à des réalisations de cas d’utilisation vides. Il est conservé pour la traçabilité; aucun bonus TDD n’est revendiqué sur cette base et aucun historique d’exécution n’est fabriqué ou supprimé.

## Limites et vérifications de remise

Les ports de production restent sans implémentation, conformément au périmètre du livrable 2 : pas de persistance réelle, pas de transport réseau réel ni de hachage de production. Les garanties transactionnelles et de concurrence sont vérifiées sur des doubles; les futures bases de données et les reprises réseau devront préserver ces garanties. La livraison exactement une fois d’un courriel chez un fournisseur externe n’est pas démontrée.

L’équipe doit vérifier le nom d’utilisateur GitHub du second membre et confirmer que le tableau de responsabilités correspond à ses contributions effectivement réalisées. Le PDF de consignes mentionne « Dimanche 4 Décembre » alors que le 4 décembre 2026 est un vendredi; la date applicable doit être confirmée auprès du cours.
