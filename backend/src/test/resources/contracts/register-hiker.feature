# language: fr
@UC02 @registerHiker
Fonctionnalité: Contrat exécutable de registerHiker
  Interface: RegisterHiker; requête: RegisterHikerQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Décharge âge 18, tuteur False
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | age | 18 |
      | guardian | false |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | membersAdded | 1 |
      | invitationConsumed | true |
      | factoryMember | 1 |
      | eventKind | MemberRegistered |
      | passwordProtected | true |

  Scénario: Décharge âge 17, tuteur True
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | age | 17 |
      | guardian | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | membersAdded | 1 |
      | invitationConsumed | true |
      | factoryMember | 1 |
      | eventKind | MemberRegistered |
      | passwordProtected | true |

  Scénario: Décharge âge 17, tuteur False
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | age | 17 |
      | guardian | false |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | GUARDIAN_REQUIRED |
      | unchanged | true |

  Scénario: Refus invitation inconnue
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | invitation | absent |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_INVITATION |
      | unchanged | true |

  Scénario: Refus invitation consommée
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | consumedInvitation | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_INVITATION |
      | unchanged | true |

  Scénario: Refus invitation expirée
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | expiredInvitation | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_INVITATION |
      | unchanged | true |

  Scénario: Refus courriel dupliqué
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | duplicateEmail | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | DUPLICATE_EMAIL |
      | unchanged | true |

  Scénario: Refus naissance future
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | futureBirth | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_BIRTH |
      | unchanged | true |

  Scénario: Refus décharge refusée
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | waiver | false |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | WAIVER_REQUIRED |
      | unchanged | true |

  Scénario: Refus téléphone absent
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | phone |  |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_PROFILE |
      | unchanged | true |

  Scénario: Refus courriel invalide
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | email | invalid |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | INVALID_EMAIL |
      | unchanged | true |

  Scénario: Refus échec émetteur
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | failPublish | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | error | PUBLISH_FAILED |
      | unchanged | true |

  Scénario: Rejeu sans seconde consommation
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | replay | true |
    Quand la commande "register" est exécutée
    Alors les observations métier sont
      | membersAdded | 1 |
      | invitationConsumed | true |
      | factoryMember | 1 |
      | passwordProtected | true |

  Scénario: Course sur une invitation
    Étant donné le contexte métier suivant
      | role | VISITOR |
    Quand deux visiteurs utilisent simultanément la même invitation
    Alors les observations métier sont
      | membersAdded | 1 |
      | invitationConsumed | true |
