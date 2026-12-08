# language: fr

Fonctionnalité: Délai d'annulation d'un rendez-vous (seuil de 12 heures)
  Afin de limiter les créneaux laissés vides au dernier moment dans les centres hospitaliers
  En tant que secretaire
  Je veux appliquer un délai minimum de 12 heures avant l'heure du rendez-vous pour annuler sans blocage

  Scénario: Cas normal — Annulation 24 heures avant le rendez-vous
    Soit un rendez-vous médical prévu le "2026-12-15" à "10:00"
    Et la demande d'annulation est effectuée le "2026-12-14" à "10:00"
    Quand l'utilisateur annule le rendez-vous
    Alors le délai restant calculé est de 24 heures
    Et l'annulation est acceptée
    Et le créneau est marqué comme disponible

  Scénario: Cas limite — Annulation exactement 12 heures avant le rendez-vous
    Soit un rendez-vous médical prévu le "2026-12-15" à "10:00"
    Et la demande d'annulation est effectuée le "2026-12-14" à "22:00"
    Quand l'utilisateur annule le rendez-vous
    Alors le délai restant calculé est de 12 heures
    Et l'annulation est acceptée selon la règle inclusive (>= 12 heures) validée avec le Product Owner

  Scénario: Cas refusé — Annulation seulement 4 heures avant le rendez-vous
    Soit un rendez-vous médical prévu le "2026-12-15" à "10:00"
    Et la demande d'annulation est effectuée le "2026-12-15" à "06:00"
    Quand l'utilisateur tente d'annuler le rendez-vous
    Alors le délai restant calculé est de 4 heures
    Et l'annulation est refusée car le délai est inférieur à 12 heures
    Et le rendez-vous reste maintenu