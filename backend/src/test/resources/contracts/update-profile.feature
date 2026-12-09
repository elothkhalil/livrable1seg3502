# language: fr
@UC07 @updateProfile
Fonctionnalité: Contrat exécutable de updateProfile
  Interface: UpdateHiker; requête: UpdateProfileQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Modification limitée au profil
    Étant donné le contexte métier suivant
      | role | HIKER |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | memberVersion | 1 |
      | membership | ACTIVE |
      | eventKind | ProfileUpdated |

  Scénario: Refus urgence invalide
    Étant donné le contexte métier suivant
      | emergencyPhone |  |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | error | INVALID_CONTACT |
      | unchanged | true |

  Scénario: Refus naissance future
    Étant donné le contexte métier suivant
      | futureBirth | true |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | error | INVALID_BIRTH |
      | unchanged | true |

  Scénario: Refus version périmée
    Étant donné le contexte métier suivant
      | expectedVersion | 1 |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | error | VERSION_CONFLICT |
      | unchanged | true |

  Scénario: Refus mineur sans tuteur
    Étant donné le contexte métier suivant
      | age | 17 |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | error | GUARDIAN_REQUIRED |
      | unchanged | true |

  Scénario: Refus sans session
    Étant donné le contexte métier suivant
      | role | VISITOR |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | error | UNAUTHENTICATED |
      | unchanged | true |

  Scénario: Correction vers minorité avec preuve
    Étant donné le contexte métier suivant
      | age | 17 |
      | provideWaiver | true |
      | guardian | true |
    Quand la commande "profile" est exécutée
    Alors les observations métier sont
      | memberVersion | 1 |
      | guardianProof | true |
