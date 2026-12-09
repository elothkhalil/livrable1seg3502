# language: fr
@UC08 @closeHike
Fonctionnalité: Contrat exécutable de closeHike
  Interface: CloseHike; requête: CloseHikeQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Fermeture de OPEN
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | OPEN |
      | deadlineOffset | 0 |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | status | CLOSED |
      | auditActor | SYSTEM |
      | eventKind | HikeStatusChanged |

  Scénario: Fermeture de FULL
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | FULL |
      | deadlineOffset | 0 |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | status | CLOSED |
      | auditActor | SYSTEM |
      | eventKind | HikeStatusChanged |

  Scénario: Fermeture anticipée interdite
    Étant donné le contexte métier suivant
      | role | SYSTEM |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | error | TOO_EARLY |
      | unchanged | true |

  Scénario: Fermeture humaine interdite
    Étant donné le contexte métier suivant
      | role | HIKER |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |

  Scénario: Rejeu sur CLOSED
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | CLOSED |
      | replay | true |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | status | CLOSED |
      | events | 0 |

  Scénario: Rejeu sur CANCELLED
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | CANCELLED |
      | replay | true |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | status | CANCELLED |
      | events | 0 |

  Scénario: Rejeu sur FINISHED
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | FINISHED |
      | replay | true |
    Quand la commande "close" est exécutée
    Alors les observations métier sont
      | status | FINISHED |
      | events | 0 |
