# language: fr
@UC11 @cancelHike
Fonctionnalité: Contrat exécutable de cancelHike
  Interface: CancelHike; requête: CancelHikeQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Annulation de OPEN
    Étant donné le contexte métier suivant
      | role | ORGANIZER |
      | status | OPEN |
      | confirmed | 1 |
      | waiting | 1 |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | status | CANCELLED |
      | confirmed | 0 |
      | waiting | 0 |
      | cancelled | 2 |
      | notifications | 2 |
      | eventKind | HikeCancelled |

  Scénario: Annulation de FULL
    Étant donné le contexte métier suivant
      | role | ORGANIZER |
      | status | FULL |
      | confirmed | 1 |
      | waiting | 1 |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | status | CANCELLED |
      | confirmed | 0 |
      | waiting | 0 |
      | cancelled | 2 |
      | notifications | 2 |
      | eventKind | HikeCancelled |

  Scénario: Annulation de CLOSED
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | status | CLOSED |
      | confirmed | 1 |
      | waiting | 1 |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | status | CANCELLED |
      | confirmed | 0 |
      | waiting | 0 |
      | cancelled | 2 |
      | notifications | 2 |
      | eventKind | HikeCancelled |

  Scénario: Refus autre chef
    Étant donné le contexte métier suivant
      | role | HIKER |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |

  Scénario: Refus motif vide
    Étant donné le contexte métier suivant
      | role | ORGANIZER |
      | reason |  |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | error | REASON_REQUIRED |
      | unchanged | true |

  Scénario: Refus début atteint
    Étant donné le contexte métier suivant
      | role | ORGANIZER |
      | startOffset | 0 |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | error | ALREADY_STARTED |
      | unchanged | true |

  Scénario: Refus terminée
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | status | FINISHED |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | error | ALREADY_STARTED |
      | unchanged | true |

  Scénario: Rejeu et panne messagerie
    Étant donné le contexte métier suivant
      | role | ORGANIZER |
      | confirmed | 1 |
      | mail | false |
      | replay | true |
    Quand la commande "cancel" est exécutée
    Alors les observations métier sont
      | status | CANCELLED |
      | notifications | 1 |
      | pending | 1 |
