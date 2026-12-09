# language: fr
@UC09 @sendHikeReminder
Fonctionnalité: Contrat exécutable de sendHikeReminder
  Interface: SendHikeReminder; requête: SendHikeReminderQuery.
  Les fixtures sont explicites et toutes les observations interrogent le domaine réel.

  Scénario: Prévision RAIN, panne False
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | weather | RAIN |
      | weatherFails | false |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 1 |
      | warning | true |
      | sent | 1 |
      | reminderContents | true |

  Scénario: Prévision SNOW, panne False
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | weather | SNOW |
      | weatherFails | false |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 1 |
      | warning | true |
      | sent | 1 |
      | reminderContents | true |

  Scénario: Prévision NONE, panne False
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | weather | NONE |
      | weatherFails | false |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 1 |
      | warning | false |
      | sent | 1 |
      | reminderContents | true |

  Scénario: Prévision NONE, panne True
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | weather | NONE |
      | weatherFails | true |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 1 |
      | warning | false |
      | sent | 1 |
      | reminderContents | true |

  Scénario: Destinataires confirmés et déduplication
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | waiting | 1 |
      | ownCancelled | true |
      | replay | true |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 1 |
      | sent | 1 |
      | noDuplicateMessages | true |

  Scénario: Panne et reprise de remise
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
      | confirmed | 1 |
      | mail | false |
    Quand la commande "remind" est exécutée
    Et la messagerie revient et les notifications sont reprises
    Alors les observations métier sont
      | reminders | 1 |
      | pending | 0 |
      | sent | 1 |
      | noDuplicateMessages | true |

  Scénario: Confirmation tardive et annulation avant remise
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 36000 |
      | confirmed | 1 |
      | mail | false |
    Quand la commande "remind" est exécutée
    Et la randonnée est annulée avant la remise du rappel
    Alors les observations métier sont
      | remindersSent | 0 |
      | status | CANCELLED |

  Scénario: Aucun rappel trop tôt
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 90000 |
      | confirmed | 1 |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 0 |
      | sent | 0 |

  Scénario: Aucun rappel annulée
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | status | CANCELLED |
      | startOffset | 86400 |
      | confirmed | 1 |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 0 |
      | sent | 0 |

  Scénario: Aucun rappel déjà commencée
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 0 |
      | confirmed | 1 |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 0 |
      | sent | 0 |

  Scénario: Aucun rappel sans confirmé
    Étant donné le contexte métier suivant
      | role | SYSTEM |
      | startOffset | 86400 |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | reminders | 0 |
      | sent | 0 |

  Scénario: Appel humain interdit
    Étant donné le contexte métier suivant
      | startOffset | 86400 |
      | confirmed | 1 |
    Quand la commande "remind" est exécutée
    Alors les observations métier sont
      | error | FORBIDDEN |
      | unchanged | true |
