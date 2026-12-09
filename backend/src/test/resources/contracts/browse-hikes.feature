# language: fr
@UC01 @browseHikes
Fonctionnalité: Contrat exécutable de browseHikes
  Interface: BrowseHikes; requête: BrowseHikesQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Consultation publique sans données privées
    Étant donné le contexte métier suivant
      | role | VISITOR |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | error | NONE |
      | resultSize | 1 |
      | remaining | 2 |
      | noPrivateData | true |
      | chronological | true |
      | unchanged | true |

  Scénario: Complète consultable après connexion
    Étant donné le contexte métier suivant
      | includeFull | true |
      | confirmed | 2 |
      | status | FULL |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 1 |
      | remaining | 0 |

  Scénario: Complète exclue par défaut
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | confirmed | 2 |
      | status | FULL |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: Filtre des complètes protégé
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | includeFull | true |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | error | UNAUTHENTICATED |
      | unchanged | true |

  Scénario: Personnalisation séparée de l’adhésion
    Étant donné le contexte métier suivant
      | skill | 2 |
      | difficulty | 3 |
      | membership | EXPIRED |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 1 |
      | levelCompatible | true |
      | membershipAllows | false |

  Scénario: Recherche vide, cache local utilisable
    Étant donné le contexte métier suivant
      | search | absent |
      | cache | false |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |
      | unchanged | true |

  Scénario: État invisible CLOSED
    Étant donné le contexte métier suivant
      | status | CLOSED |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: État invisible CANCELLED
    Étant donné le contexte métier suivant
      | status | CANCELLED |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: État invisible FINISHED
    Étant donné le contexte métier suivant
      | status | FINISHED |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: Échéance dépassée avant ordonnanceur
    Étant donné le contexte métier suivant
      | deadlineOffset | 0 |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: Filtre de difficulté
    Étant donné le contexte métier suivant
      | filterDifficulty | 4 |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 0 |

  Scénario: Tri réel de plusieurs événements et exclusion des annulés
    Étant donné le contexte métier suivant
      | role | VISITOR |
      | multipleHikes | true |
    Quand la commande "browse" est exécutée
    Alors les observations métier sont
      | resultSize | 2 |
      | resultTitles | B,Randonnée A |
      | chronological | true |
      | unchanged | true |
