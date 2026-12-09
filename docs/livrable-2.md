# CAR-HMS - Livrable 2 : Domaine

## 1. Couverture

| Champ | Valeur |
| --- | --- |
| Projet | Système de gestion des événements de randonnée du Club Cairn (CAR-HMS) |
| Équipe | Mohamed Khalil EL OTHMANI et Mohamed Khalil Mehdaoui |
| Cours | SEG 3502 - automne 2026 |
| Professeur | Kalenji Kalala, selon l’orthographe communiquée par l’équipe |
| Livrable | 2 - Domaine |
| Date | 9 décembre 2026 |
| Dépôt | https://github.com/elothkhalil/livrable1seg3502 |

| Membre | Numéro étudiant | GitHub |
| --- | --- | --- |
| Mohamed Khalil EL OTHMANI | 300389979 | elothkhalil |
| Mohamed Khalil Mehdaoui | 300371110 | Non communiqué par le membre |

## 2. Sommaire exécutif

Ce document présente au client, à l’équipe et à l’évaluateur le modèle tactique du domaine CAR-HMS et la réalisation de ses commandes applicatives. Il décrit les agrégats, les collaborations d’objets, les décisions de conception et les contrats exécutables qui vérifient les règles du club sans dépendre d’une base de données ou de services externes réels.

## 3. Équipe et responsabilités

La répartition retenue reprend les responsabilités définies par l’équipe; elle doit être validée par les membres au regard de leur participation effective au livrable 2. Aucun nombre d’heures ni pourcentage n’est inventé.

| Membre | Responsabilités de préparation et de revue |
| --- | --- |
| Mohamed Khalil EL OTHMANI | Exigences, hypothèses, documentation des agrégats et des collaborations, cohérence du rapport, dépôt et preuves d’intégration. |
| Mohamed Khalil Mehdaoui | Interfaces et implémentations Kotlin, DTO, étapes Cucumber, stubs, compilation et cohérence entre commandes et contrats. |
| Les deux membres | Revue des cas d’utilisation, analyse des résultats, vérification de l’adéquation du document au code et relecture finale. |

## 4. Hypothèses et décisions de conception

Les règles initiales figurent dans CAR-Req-01 et dans le [livrable 1](../rapport/Livrable1_CAR-HMS.md). Les décisions suivantes rendent leur implémentation déterministe. Une règle ajoutée ou précisée est identifiée; aucune présence physique n’est déduite d’une réservation.

| ID | Décision et raison | Effet dans le code et les contrats |
| --- | --- | --- |
| D01 | Les sous-domaines sont des modules d’un même domaine, pas sept microservices. | Le noyau partagé `domain/Domain.kt` contient erreurs et événements; ce fichier ne constitue pas un huitième sous-domaine. |
| D02 | `Hike` est la racine de l’agrégat qui contient les inscriptions. | Capacité, ordre FIFO et transitions sont décidés ensemble sous transaction. La façade d’inscription manipule ce même agrégat; elle ne conserve pas une seconde copie des places. |
| D03 | Les autres racines sont `Member`, `Account`, `Invitation` et `Notification`. | Les liens entre racines sont des UUID, un courriel normalisé ou un code d’invitation; aucun agrégat ne possède une référence mutable vers une autre racine. |
| D04 | Un sentier est un instantané immuable de données CCN, pas un catalogue éditable. | `Trail` et `Season` sont des objets-valeurs. Le cache externe est indexé par `ccnId`; l’agrégat `Hike` conserve l’instantané ayant fondé sa création. |
| D05 | La difficulté utilise des rangs 1 à 4; la participation autorise d ≤ min(4,n+1), y compris les niveaux inférieurs. | La certification utilise une difficulté maximale distincte du niveau personnel. Les tests couvrent débutant/modéré, débutant/difficile et avancé/facile. |
| D06 | Les instants sont UTC; l’âge, les dates de certificat et les saisons sont évalués dans America/Toronto. | Certification valide aux deux bornes incluses. Échéance : début-14 jours ≤ échéance < début et maintenant < échéance à la création/participation. |
| D07 | Le refus à l’échéance ne dépend pas du passage de l’ordonnanceur. | `Hike.available` vérifie l’heure même si le statut persistant est encore OPEN. Fermeture et rappel exigent le principal SYSTEM. |
| D08 | L’inscription initiale et la connexion amorcent le compte sans session préalable. | Invitation existante, non consommée et non expirée; courriel normalisé unique; décharge et preuve de tuteur pour moins de 18 ans. |
| D09 | Toute mutation applicative passe par une transaction et un registre de requêtes. | Clé acteur/commande/requestId; un rejeu identique renvoie le résultat initial, un contenu différent est refusé. Enregistrement de compte, invitation et profil atomique. |
| D10 | L’ordre d’attente est (instant de demande, séquence croissante). | Une réinscription reprend la même entité avec un nouveau rang. Une promotion revalide l’adhésion et le niveau; les entrées devenues inadmissibles sont annulées avant d’examiner la suivante. |
| D11 | Le changement d’adhésion/certificat n’annule pas rétroactivement les événements. | Les commandes administratives changent seulement le membre; les nouvelles participations et promotions revalident les droits. |
| D12 | Les courriels sont des intentions distinctes, dédupliquées par clé métier. | Une panne de messagerie laisse PENDING; les rappels annulés ou devenus sans objet sont SUPPRESSED. Une livraison externe exactement une fois n’est pas garantie sans coopération du fournisseur. |
| D13 | La météo est facultative et fournie par un port d’application. | Pluie/neige ajoutent un avertissement; indisponibilité ne bloque pas le rappel. Le délai d’attente réseau devra être borné par l’adaptateur réel au livrable 3. |
| D14 | Le rappel est exigible entre début-24 h inclus et début exclu. | Les confirmations tardives sont prises en compte au prochain passage; un même rappel n’est pas recréé à chaque passage. |
| D15 | La consultation publique expose seulement les événements ouverts et des données non privées. | Le filtre incluant les complètes exige une session; nom affiché du chef et compteurs sont projetés sans courriel, urgence ou liste nominative. |
| D16 | Les fabriques et dépôts restent des interfaces dans les sources principales. | Leurs implémentations de ce livrable sont exclusivement les doubles en mémoire des tests. Aucune base ni service réseau réel n’est exigé pour les contrats. |
| D17 | Le bus d’événements participe à la transaction logique des contrats. | Les changements publient des événements immuables. Le stub peut échouer pour vérifier la restauration des profils, comptes, invitations et événements. Un outbox réel sera à prévoir avec la persistance. |
| D18 | `TrailUsage` compte des réservations, jamais des présences. | Dates locales incluses, événements annulés inclus dans le total mais exclus des réservations; effectif figé pour les événements terminés. |
| D19 | Les contrats initiaux en prose sont conservés et rendus plus précis pour l’exécution. | Les originaux sont archivés dans `docs/contrats-livrable-1`; les tables des contrats exécutables donnent les fixtures et observations, notamment les valeurs limites et l’absence d’effet sur rejet. |
| D20 | Le domaine est vérifié indépendamment du conteneur Spring. | `CairnApplication` implémente les neuf interfaces sans démarrer de serveur. Une composition réelle des ports de production relève du livrable 3. |

## 5. Modèle du domaine

Légende : `AggregateRoot` est une entité racine, `Entity` une entité interne, `ValueObject` un objet-valeur immuable et `Service` une opération sans identité métier. Les losanges ouverts sont les agrégations UML internes; les liens entre agrégats sont représentés par les attributs d’identifiant. Les flèches pointillées représentent des dépendances de service et non des associations de données. Les UUID et instants sont des types-valeurs du langage.

### 5.1 Planification - agrégat Randonnée

```mermaid
classDiagram
class Hike {
  <<AggregateRoot>>
  UUID id
  UUID organizerId
  HikeStatus status
  Int finishedReservations
  enqueue(member, now, factory, actor)
  withdraw(id, memberId, actor, now, eligible)
  close(now)
  cancel(actor, now, reason)
  finish(now)
}
class HikeDetails {
  <<ValueObject>>
  String title
  Instant startsAt
  Instant deadline
  Int durationMinutes
  Int capacity
  validate(now)
}
class Trail { <<ValueObject>> }
class Registration { <<Entity>> }
class Transition {
  <<ValueObject>>
  HikeStatus before
  HikeStatus after
  String actor
  Instant at
  String cause
}
class PlanningFacade { <<Service>> }
class HikeRepository { <<interface>> }
class HikeFactory { <<interface>> }
Hike "1" o-- "1" HikeDetails
Hike "1" o-- "1" Trail : instantane
Hike "1" o-- "0..*" Registration
Hike "1" o-- "0..*" Transition
PlanningFacade ..> HikeRepository : get / all / save
PlanningFacade ..> HikeFactory : create
HikeFactory ..> Hike : construit
note for Hike "Racine : Hike. organizerId reference Member par UUID. trail.ccnId reference la source externe."
```

### 5.2 Inscriptions - entités de l’agrégat Randonnée

```mermaid
classDiagram
class Hike { <<AggregateRoot>> }
class Registration {
  <<Entity>>
  UUID id
  UUID memberId
  Instant requestedAt
  Long sequence
  RegistrationStatus status
  String cancelledReason
  cancel(reason)
}
class RegistrationFacade {
  <<Service>>
  join(hike, member, now)
  withdraw(hike, id, memberId, now)
}
class RegistrationFactory { <<interface>> }
class PlanningFacade { <<Service>> }
class MembersFacade { <<Service>> }
Hike "1" o-- "0..*" Registration
RegistrationFacade ..> RegistrationFactory : create
RegistrationFacade ..> PlanningFacade : save
RegistrationFacade ..> MembersFacade : revalider admissibilite
note for Registration "memberId est une reference par UUID vers Member; unicite du couple Hike / Member. L'agregat appartient a la planification et contient les entites de ce module."
```

### 5.3 Membres - agrégats Membre et Invitation

```mermaid
classDiagram
class Member {
  <<AggregateRoot>>
  UUID id
  String email
  Membership membership
  Long version
  eligible(difficulty)
  update(profile, expectedVersion, waiver, today, now)
  change(status, expectedVersion)
  certify(certification, expectedVersion)
}
class MemberProfile { <<ValueObject>> }
class EmergencyContact { <<ValueObject>> }
class Certification {
  <<ValueObject>>
  String number
  LocalDate issued
  LocalDate expires
  Int level
  permits(date, difficulty)
}
class AcceptedWaiver { <<ValueObject>> }
class Waiver { <<ValueObject>> }
class Invitation {
  <<AggregateRoot>>
  String code
  Instant expiresAt
  Boolean consumed
}
class MembersFacade { <<Service>> }
class MemberRepository { <<interface>> }
class InvitationRepository { <<interface>> }
class MemberFactory { <<interface>> }
Member "1" o-- "1" MemberProfile
MemberProfile "1" o-- "1" EmergencyContact
Member "1" o-- "0..1" Certification
Member "1" o-- "0..*" AcceptedWaiver
AcceptedWaiver "1" o-- "1" Waiver
MembersFacade ..> MemberRepository
MembersFacade ..> InvitationRepository
MembersFacade ..> MemberFactory
note for Invitation "Agregat distinct identifie par code; consommation et creation Member dans une transaction applicative."
```

### 5.4 Sentiers - valeurs externes mises en cache

```mermaid
classDiagram
class Trail {
  <<ValueObject>>
  String ccnId
  String name
  Int difficulty
  Boolean permitted
  String meetingPoint
  Instant asOf
  String region
  Boolean allYear
  permits(date)
}
class Season {
  <<ValueObject>>
  MonthDay from
  MonthDay through
  contains(date)
}
class TrailsFacade { <<Service>> }
class TrailRepository { <<interface>> }
Trail "1" o-- "0..1" Season
TrailsFacade ..> TrailRepository : get(ccnId)
note for Trail "Pas d'agregat editable du club; objet-valeur CCN conserve dans le cache et comme instantane dans Hike. La source est referencee par ccnId."
```

### 5.5 Identité - agrégat Compte

```mermaid
classDiagram
class Account {
  <<AggregateRoot>>
  UUID id
  UUID memberId
  String email
  String passwordHash
}
class Principal {
  <<ValueObject>>
  UUID memberId
  Role role
  String auditId
}
class IdentityFacade {
  <<Service>>
  authenticated()
  admin()
  system()
  principal()
}
class CallerContext { <<interface>> }
class AccountRepository { <<interface>> }
class AccountFactory { <<interface>> }
IdentityFacade ..> CallerContext : current
CallerContext ..> Principal : fournit
AccountFactory ..> Account : construit
note for Account "memberId reference Member par UUID. Les secrets ne figurent pas dans les DTO de sortie."
```

### 5.6 Notifications - agrégat Notification

```mermaid
classDiagram
class Notification {
  <<AggregateRoot>>
  UUID id
  String key
  UUID hikeId
  UUID memberId
  String kind
  String body
  Delivery delivery
  Instant deliveredAt
}
class NotificationsFacade {
  <<Service>>
  queue(key, hikeId, memberId, kind, body)
  delivered(notification, at)
  suppressReminders(hikeId)
  all()
}
class NotificationRepository { <<interface>> }
class NotificationFactory { <<interface>> }
NotificationsFacade ..> NotificationRepository
NotificationsFacade ..> NotificationFactory
NotificationFactory ..> Notification : construit
note for Notification "Racine autonome : hikeId et memberId sont des references par UUID. Aucun objet Member ou Hike n'est detenu."
```

### 5.7 Rapports - projection sans agrégat persistant

```mermaid
classDiagram
class TrailUsage {
  <<ValueObject>>
  Int hikes
  Int reservations
  Int cancelled
}
class ReportingFacade {
  <<Service>>
  usage(trailId, from, to)
}
class PlanningFacade { <<Service>> }
ReportingFacade ..> PlanningFacade : all
ReportingFacade ..> TrailUsage : calcule
note for TrailUsage "Projection immuable; aucune identite ni agregat persistant propre. trailId designe la reference CCN fournie a la requete."
```

### 5.8 Dépendances et responsabilités transversales

`CairnApplication` orchestre les façades et implémente toutes les interfaces de commandes existantes. `Transactions`, `RequestLedger`, `PasswordHasher`, `EmailService` et `WeatherService` sont des ports dans `application.services`. `EventPublisher` et `DomainEvent` appartiennent au noyau partagé du domaine. L’horloge et l’identité sont injectées; elles ne sont jamais lues depuis un identifiant d’acteur ou une date fournis par le client.

Les interfaces de dépôts et fabriques de chaque sous-domaine n’ont pas d’implémentation de production dans ce livrable. `ContractWorld` fournit uniquement des doubles de test : cartes en mémoire, identifiants de fabrique, horloge fixe, contexte par thread, émetteur enregistrant les événements, courriel contrôlable et météo simulée. La transaction du double prend un instantané des agrégats, comptes, invitations, intentions et registre de requêtes et les restaure sur exception. Un verrou réentrant commun protège les mutations concurrentes des places.

## 6. Réalisations des cas d’utilisation

Chaque commande donne lieu à un niveau 1 (collaboration applicative/façades) et un niveau 2 (objets, fabriques et dépôts). Le cas Mettre à jour un randonneur est détaillé en trois commandes aux permissions distinctes. On obtient ainsi 22 diagrammes, couvrant les neuf cas exigés. Les lectures n’émettent pas d’événement de changement d’état. Les événements d’une mutation sont publiés uniquement dans la transaction logique; un rejet la restaure.

### UC01 - Parcourir les randonnées

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as PlanningFacade
participant Bus as EventPublisher
Caller->>App: browseHikes(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: all
F-->>App: resultat / changement
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as PlanningFacade
participant Repo as HikeRepository
participant E as Hike
participant Bus as EventPublisher
App->>F: all
F->>Repo: all
Repo-->>F: randonnees
F-->>App: liste
Note over App: Filtrer / trier puis projeter HikeSummary sans donnees privees
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** Lecture seule, pas d’evenement de mutation. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC02 - Enregistrer un randonneur

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as MembersFacade
participant Bus as EventPublisher
Caller->>App: registerHiker(query)
App->>Auth: contexte anonyme autorise
App->>Tx: atomic
App->>F: register
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as MembersFacade
participant Repo as MemberRepository
participant E as Member
participant Factory as MemberFactory
participant Bus as EventPublisher
participant Invitations as InvitationRepository
participant Accounts as AccountRepository
participant AccountFactory as AccountFactory
F->>Invitations: get(code) / verifier
App->>F: register
F->>Repo: byEmail / save
F->>Factory: create
Factory-->>F: resultat
F->>E: valider profil et decharge
F->>Invitations: save(consumed)
App->>AccountFactory: create(memberId, email, hash)
App->>Accounts: save(account)
F->>Repo: save(agregat)
App->>Bus: publish(MemberRegistered, InvitationConsumed, AccountCreated)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** MemberRegistered, InvitationConsumed, AccountCreated. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC05 - S’inscrire à une randonnée

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as RegistrationFacade
participant Bus as EventPublisher
Caller->>App: signUpForHike(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: join
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as RegistrationFacade
participant Repo as HikeRepository
participant E as Hike
participant Factory as RegistrationFactory
participant Bus as EventPublisher
App->>F: join
F->>Repo: get / save
F->>Factory: create
Factory-->>F: resultat
F->>E: enqueue
Note over E: Disponible avant echeance, membre actif, niveau admissible
Note over E: Derniere place : FULL, sinon attente FIFO si capacite atteinte
F->>Repo: save(agregat)
App->>Bus: publish(RegistrationChanged, HikeStatusChanged si complet, NotificationQueued)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** RegistrationChanged, HikeStatusChanged si complet, NotificationQueued. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC06 - Annuler une inscription

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as RegistrationFacade
participant Bus as EventPublisher
Caller->>App: cancelSignUp(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: withdraw
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as RegistrationFacade
participant Repo as HikeRepository
participant E as Hike
participant Factory as MembersFacade
participant Bus as EventPublisher
App->>F: withdraw
F->>Repo: all / save
F->>Factory: get pour revalidation FIFO
Factory-->>F: resultat
F->>E: withdraw
Note over E: Annuler puis revalider la premiere attente admissible
F->>Repo: save(agregat)
App->>Bus: publish(RegistrationChanged, HikeStatusChanged si reouvert, NotificationQueued)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** RegistrationChanged, HikeStatusChanged si reouvert, NotificationQueued. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC07a - Mettre à jour le profil

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as MembersFacade
participant Bus as EventPublisher
Caller->>App: updateProfile(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: get / save
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as MembersFacade
participant Repo as MemberRepository
participant E as Member
participant Bus as EventPublisher
App->>F: get / save
F->>Repo: get / save
F->>E: update
F->>Repo: save(agregat)
App->>Bus: publish(ProfileUpdated)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** ProfileUpdated. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC07b - Modifier l’adhésion

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as MembersFacade
participant Bus as EventPublisher
Caller->>App: changeMembership(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: get / save
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as MembersFacade
participant Repo as MemberRepository
participant E as Member
participant Bus as EventPublisher
App->>F: get / save
F->>Repo: get / save
F->>E: change
F->>Repo: save(agregat)
App->>Bus: publish(MembershipChanged)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** MembershipChanged. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC07c - Enregistrer une certification

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as MembersFacade
participant Bus as EventPublisher
Caller->>App: recordCertification(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: get / save
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as MembersFacade
participant Repo as MemberRepository
participant E as Member
participant Bus as EventPublisher
App->>F: get / save
F->>Repo: get / save
F->>E: certify
F->>Repo: save(agregat)
App->>Bus: publish(CertificationRecorded)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** CertificationRecorded. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC08 - Fermer une randonnée

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as PlanningFacade
participant Bus as EventPublisher
Caller->>App: closeHike(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: get / save
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as PlanningFacade
participant Repo as HikeRepository
participant E as Hike
participant Bus as EventPublisher
App->>F: get / save
F->>Repo: get / save
F->>E: close
F->>Repo: save(agregat)
App->>Bus: publish(HikeStatusChanged si transition)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** HikeStatusChanged si transition. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC09 - Envoyer un rappel

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as NotificationsFacade
participant Bus as EventPublisher
Caller->>App: sendHikeReminder(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: queue / all / delivered
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as NotificationsFacade
participant Repo as NotificationRepository
participant E as Notification
participant Factory as NotificationFactory
participant Bus as EventPublisher
participant Planning as PlanningFacade
participant Weather as WeatherService
participant Email as EmailService
App->>Planning: get(hikeId)
App->>Weather: forecast(depart, debut)
Note over App,Weather: Indisponibilite : avertissement omis
App->>F: queue / all / delivered
F->>Repo: all / save
F->>Factory: create
Factory-->>F: resultat
F->>E: deduplication par key
F->>Repo: save(agregat)
App->>Bus: publish(NotificationQueued, NotificationDelivered ou NotificationSuppressed)
App->>Email: send(notification en attente)
alt remise reussie
App->>F: delivered(notification, now)
else panne
Note over F: Conserver PENDING pour reprise
end
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** NotificationQueued, NotificationDelivered ou NotificationSuppressed. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC10 - Créer une randonnée

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as PlanningFacade
participant Bus as EventPublisher
Caller->>App: createHike(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: create
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as PlanningFacade
participant Repo as HikeRepository
participant E as Hike
participant Factory as HikeFactory
participant Bus as EventPublisher
participant Members as MembersFacade
participant Trails as TrailsFacade
App->>Members: get(organizerId)
App->>Trails: get(trailCcnId)
App->>F: create
F->>Repo: save
F->>Factory: create
Factory-->>F: resultat
F->>E: enregistrer transition initiale
F->>Repo: save(agregat)
App->>Bus: publish(HikeCreated)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** HikeCreated. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### UC11 - Annuler une randonnée

**Niveau 1**

```mermaid
sequenceDiagram
actor Caller as Appelant
participant App as CairnApplication
participant Auth as IdentityFacade
participant Tx as Transactions
participant F as PlanningFacade
participant Bus as EventPublisher
Caller->>App: cancelHike(query)
App->>Auth: verifier session / role
App->>Tx: atomic
App->>F: get / save
F-->>App: resultat / changement
App->>Bus: publish(evenements de la commande)
App-->>Caller: resultat
Note over App,Tx: Sur violation : restauration transactionnelle, aucune modification conservee
```

**Niveau 2**

```mermaid
sequenceDiagram
participant App as CairnApplication
participant F as PlanningFacade
participant Repo as HikeRepository
participant E as Hike
participant Bus as EventPublisher
App->>F: get / save
F->>Repo: get / save
F->>E: cancel
F->>Repo: save(agregat)
App->>Bus: publish(HikeCancelled, RegistrationChanged, NotificationQueued, NotificationSuppressed)
Note over App,Repo: Rejeu identique : resultat initial, pas de nouvelle mutation
```

**Événements et variantes :** HikeCancelled, RegistrationChanged, NotificationQueued, NotificationSuppressed. Les rejets, bornes temporelles, permissions et reprises sont décrits dans les contrats exécutables associés.

### 6.1 Cycle de vie

```mermaid
stateDiagram-v2
[*] --> OPEN : creation valide
OPEN --> FULL : derniere place confirmee
FULL --> OPEN : place liberee sans remplacement
OPEN --> CLOSED : echeance atteinte
FULL --> CLOSED : echeance atteinte
OPEN --> CANCELLED : annulation avant debut
FULL --> CANCELLED : annulation avant debut
CLOSED --> CANCELLED : annulation avant debut
CLOSED --> FINISHED : debut passe sans annulation
CANCELLED --> [*]
FINISHED --> [*]
```

Une entrée d’attente n’est jamais promue après l’échéance. Une annulation d’événement retire toutes les inscriptions actives sans promotion; elle supprime également les rappels encore en attente. `finish` signifie que la date prévue est passée et ne certifie pas la tenue physique de l’événement.

## 7. Vérification et limites

### 7.1 Contrats exécutables

Les onze fichiers `.feature` correspondent aux onze commandes du livrable 1. Les étapes utilisent les mêmes DTO et la même classe `CairnApplication` que l’application; les assertions interrogent les agrégats, comptes, invitations, événements et intentions réellement produits. Les commandes rejetées sont comparées à un instantané complet antérieur, sans se limiter à un message d’erreur.

Les scénarios de concurrence utilisent deux threads et une barrière : ils ne simulent pas une concurrence par deux appels successifs. Le test de la dernière place impose exactement deux confirmations au total et une entrée d’attente; le test de double retrait vérifie les promotions sans doublons. Les échecs de publication d’événements vérifient une restauration transactionnelle réelle du double.

### 7.2 Intégration continue

Le workflow `.github/workflows/contracts.yml` est déclenché manuellement, expire après 15 minutes et conserve les rapports pendant 90 jours même en cas d’échec. Il compile les sources principales et les étapes puis exécute les contrats via `./gradlew test`.

Les liens d’exécution et les résultats mesurés figurent dans [l’état technique](etat-technique-livrable-2.md). La première exécution disponible avec étapes non définies ne constitue pas une preuve conforme du bonus de développement piloté par les tests. Aucun bonus TDD n’est revendiqué à partir de cette exécution; une exécution verte atteste seulement le passage des contrats à cet état du code.

### 7.3 Limites de ce livrable

Les dépôts, fabriques et services extérieurs réels seront implémentés ultérieurement. Le stub de hachage n’est pas un hacheur utilisable en production. Les transactions et reprises réseau sont vérifiées sur des doubles en mémoire; cela ne démontre ni une transaction de base de données ni une livraison exactement une fois chez un fournisseur courriel. Le blocage réseau et le chiffrement de la persistance devront être traités dans les adaptateurs réels.

Le nom d’utilisateur GitHub du second membre et les contributions effectivement réalisées doivent être vérifiés par les membres avant remise. Les liens de commit permettent de remettre la version exacte sur Brightspace.

## 8. Références

1. **Livrable 2 : Domaine**, SEG 3502, projet de l’automne 2026, document fourni `livrable-2-fr.pdf`, 4 pages : modèle et réalisations p. 1, code p. 2, intégration continue et remise p. 2-3.
2. **CAR-Req-01**, Système de gestion des événements de randonnée du Cairn, exigences initiales, automne 2026 : glossaire, contraintes, exigences et cas d’utilisation.
3. [Rapport du livrable 1](../rapport/Livrable1_CAR-HMS.md) et [contrats initiaux conservés](contrats-livrable-1/).
4. [Cucumber JUnit Platform Engine 7.20.1](https://github.com/cucumber/cucumber-jvm/blob/v7.20.1/cucumber-junit-platform-engine/README.md), configuration technique du lanceur de contrats.
5. [Gradle 8.12](https://docs.gradle.org/8.12/userguide/gradle_wrapper.html), wrapper et lancement reproductible.
