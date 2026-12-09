# Contrats exécutables

Les onze fonctionnalités couvrent les onze commandes applicatives. Elles exécutent la classe `CairnApplication` et ses façades au moyen des définitions d’étapes dans `src/test/kotlin/ca/cairn/carhms/contracts/steps`.

Les tables de contexte décrivent les fixtures; les observations interrogent l’état effectivement produit par le domaine. Un rejet est vérifié par comparaison à l’instantané antérieur des agrégats, comptes, invitations, événements, notifications et registre des requêtes. Les cellules vides sont conservées comme des chaînes vides pour vérifier les champs obligatoires.

Les fabriques, dépôts et services externes sont des doubles de test. Les scénarios de concurrence utilisent deux threads et une barrière. Les tests ne remplacent pas les commandes par des réponses prédéfinies.

Depuis la racine, avec JDK 17 : `./gradlew test`. Les contrats initiaux du livrable 1 sont conservés dans `docs/contrats-livrable-1`; les modifications rendent leurs fixtures et résultats observables sans dépendre d’une interface Web.
