# language: fr
@UC05 @signUpForHike
Fonctionnalité: Contrat exécutable de signUpForHike
  Interface: SignUpForHike; requête: SignUpForHikeQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Niveau 1 et difficulté 2
    Étant donné le contexte métier suivant
      | skill | 1 |
      | difficulty | 2 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | confirmed | 1 |
      | eventKind | RegistrationChanged |

  Scénario: Niveau 1 et difficulté 3
    Étant donné le contexte métier suivant
      | skill | 1 |
      | difficulty | 3 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | INELIGIBLE |
      | unchanged | true |

  Scénario: Niveau 3 et difficulté 1
    Étant donné le contexte métier suivant
      | skill | 3 |
      | difficulty | 1 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | confirmed | 1 |
      | eventKind | RegistrationChanged |

  Scénario: Niveau 4 et difficulté 4
    Étant donné le contexte métier suivant
      | skill | 4 |
      | difficulty | 4 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | confirmed | 1 |
      | eventKind | RegistrationChanged |

  Scénario: Niveau 2 et difficulté 4
    Étant donné le contexte métier suivant
      | skill | 2 |
      | difficulty | 4 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | INELIGIBLE |
      | unchanged | true |

  Scénario: Refus anonyme
    Étant donné le contexte métier suivant
      | role | VISITOR |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | UNAUTHENTICATED |
      | unchanged | true |

  Scénario: Refus expirée
    Étant donné le contexte métier suivant
      | membership | EXPIRED |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | INELIGIBLE |
      | unchanged | true |

  Scénario: Refus suspendue
    Étant donné le contexte métier suivant
      | membership | SUSPENDED |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | INELIGIBLE |
      | unchanged | true |

  Scénario: Refus doublon confirmé
    Étant donné le contexte métier suivant
      | confirmed | 1 |
      | ownConfirmed | true |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | DUPLICATE_REGISTRATION |
      | unchanged | true |

  Scénario: Refus doublon attente
    Étant donné le contexte métier suivant
      | confirmed | 2 |
      | waiting | 1 |
      | ownWaiting | true |
      | status | FULL |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | DUPLICATE_REGISTRATION |
      | unchanged | true |

  Scénario: Refus échéance égale
    Étant donné le contexte métier suivant
      | deadlineOffset | 0 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Refus échéance passée
    Étant donné le contexte métier suivant
      | deadlineOffset | -1 |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Refus état CLOSED
    Étant donné le contexte métier suivant
      | status | CLOSED |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Refus état CANCELLED
    Étant donné le contexte métier suivant
      | status | CANCELLED |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Refus état FINISHED
    Étant donné le contexte métier suivant
      | status | FINISHED |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | error | REGISTRATION_CLOSED |
      | unchanged | true |

  Scénario: Rejeu de réinscription en queue sans doublon
    Étant donné le contexte métier suivant
      | confirmed | 2 |
      | waiting | 1 |
      | status | FULL |
      | ownCancelled | true |
      | replay | true |
      | mail | false |
    Quand la commande "join" est exécutée
    Alors les observations métier sont
      | confirmed | 2 |
      | waiting | 2 |
      | waitingPosition | 2 |
      | notifications | 1 |
      | pending | 1 |

  Scénario: Attribution concurrente de la dernière place
    Étant donné le contexte métier suivant
      | confirmed | 1 |
    Quand deux membres demandent simultanément la dernière place
    Alors les observations métier sont
      | confirmed | 2 |
      | waiting | 1 |
      | status | FULL |
      | notifications | 2 |
      | eventKind | HikeStatusChanged |
