# language: fr
@UC07 @changeMembership
Fonctionnalité: Contrat exécutable de changeMembership
  Interface: UpdateHiker; requête: ChangeMembershipQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Statut ACTIVE
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | newMembership | ACTIVE |
      | confirmed | 1 |
      | ownConfirmed | true |
    Quand la commande "membership" est exécutée
    Alors les observations métier sont
      | membership | ACTIVE |
      | memberVersion | 1 |
      | confirmed | 1 |
      | eventKind | MembershipChanged |

  Scénario: Statut EXPIRED
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | newMembership | EXPIRED |
      | confirmed | 1 |
      | ownConfirmed | true |
    Quand la commande "membership" est exécutée
    Alors les observations métier sont
      | membership | EXPIRED |
      | memberVersion | 1 |
      | confirmed | 1 |
      | eventKind | MembershipChanged |

  Scénario: Statut SUSPENDED
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | newMembership | SUSPENDED |
      | confirmed | 1 |
      | ownConfirmed | true |
    Quand la commande "membership" est exécutée
    Alors les observations métier sont
      | membership | SUSPENDED |
      | memberVersion | 1 |
      | confirmed | 1 |
      | eventKind | MembershipChanged |

  Scénario: Refus auto réactivation
    Étant donné le contexte métier suivant
      | membership | EXPIRED |
      | newMembership | ACTIVE |
    Quand la commande "membership" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |

  Scénario: Refus version périmée
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | expectedVersion | 1 |
    Quand la commande "membership" est exécutée
    Alors les observations métier sont
      | error | VERSION_CONFLICT |
      | unchanged | true |
