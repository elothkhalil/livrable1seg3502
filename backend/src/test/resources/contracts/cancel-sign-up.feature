# language: fr
@UC06 @cancelSignUp
Fonctionnalité: Contrat exécutable de cancelSignUp
  Interface: CancelSignUp; requête: CancelSignUpQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: FIFO, sauter une attente devenue inadmissible
    Étant donné le contexte métier suivant
      | capacity | 1 |
      | confirmed | 1 |
      | ownConfirmed | true |
      | waiting | 3 |
      | status | FULL |
      | firstWaitingInactive | true |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | confirmed | 1 |
      | waiting | 1 |
      | cancelled | 2 |
      | status | FULL |
      | fifo | 3 |
      | notifications | 3 |

  Scénario: Réouverture sans attente
    Étant donné le contexte métier suivant
      | capacity | 1 |
      | confirmed | 1 |
      | ownConfirmed | true |
      | status | FULL |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | status | OPEN |
      | confirmed | 0 |
      | eventKind | HikeStatusChanged |

  Scénario: Retrait de la liste sans libérer une place
    Étant donné le contexte métier suivant
      | confirmed | 2 |
      | waiting | 2 |
      | ownWaiting | true |
      | status | FULL |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | status | FULL |
      | confirmed | 2 |
      | waiting | 1 |

  Scénario: Refus autre membre
    Étant donné le contexte métier suivant
      | confirmed | 1 |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |

  Scénario: Refus déjà annulée
    Étant donné le contexte métier suivant
      | ownCancelled | true |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | error | ALREADY_CANCELLED |
      | unchanged | true |

  Scénario: Refus échéance égale
    Étant donné le contexte métier suivant
      | confirmed | 1 |
      | ownConfirmed | true |
      | deadlineOffset | 0 |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Refus randonnée annulée
    Étant donné le contexte métier suivant
      | confirmed | 1 |
      | ownConfirmed | true |
      | status | CANCELLED |
    Quand la commande "withdraw" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Égalité des instants et deux retraits simultanés
    Étant donné le contexte métier suivant
      | confirmed | 2 |
      | waiting | 2 |
      | status | FULL |
    Quand deux confirmations annulent simultanément leur inscription
    Alors les observations métier sont
      | confirmed | 2 |
      | waiting | 0 |
      | cancelled | 2 |
      | fifo | 3 |
      | noDuplicateMessages | true |
