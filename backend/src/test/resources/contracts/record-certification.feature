# language: fr
@UC07 @recordCertification
Fonctionnalité: Contrat exécutable de recordCertification
  Interface: UpdateHiker; requête: RecordCertificationQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Approbation administrative
    Étant donné le contexte métier suivant
      | role | ADMIN |
    Quand la commande "certificate" est exécutée
    Alors les observations métier sont
      | certificate | C-100 |
      | memberVersion | 1 |
      | eventKind | CertificationRecorded |

  Scénario: Refus sans autorité
    Étant donné le contexte métier suivant
      | role | HIKER |
    Quand la commande "certificate" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |

  Scénario: Refus numéro vide
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | number |  |
    Quand la commande "certificate" est exécutée
    Alors les observations métier sont
      | error | INVALID_CERTIFICATE |
      | unchanged | true |

  Scénario: Refus dates inversées
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | newExpires | 2025-01-01 |
    Quand la commande "certificate" est exécutée
    Alors les observations métier sont
      | error | INVALID_CERTIFICATE |
      | unchanged | true |

  Scénario: Refus version périmée
    Étant donné le contexte métier suivant
      | role | ADMIN |
      | expectedVersion | 1 |
    Quand la commande "certificate" est exécutée
    Alors les observations métier sont
      | error | VERSION_CONFLICT |
      | unchanged | true |
