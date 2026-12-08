```mermaid
classDiagram
    class Patient {
        String identifiant
        String nom
        String prenom
        peutReserver() 
    }

    class Docteur {
        String matricule
        String nom
        String specialite
        annulerRdv(RendezVous rdv)
    }

    class Creneau {
        Date dateHeureDebut
        Date dateHeureFin
        Disponibilite
    }

    class RendezVous {
        Date dateHeurePrise
        Date dateHeureRdv
        StatutRdv statut
        calculerDelaiAnnulation(Date dateDemande) 
        estAnnulable(Date dateDemande) 
    }

    class StatutRdv {
        PLANIFIE
        ANNULER
    
    }

    class Role {
        PATIENT
        DOCTEUR
        INFIRMIERE
        SECRETAIRE
        DIRECTEUR
    }

    Docteur "1" -- "0..*" Creneau : propose
    Creneau "1" -- "0..1" RendezVous : reserve
    Patient "1" -- "0..*" RendezVous : effectue
    RendezVous ..> StatutRdv