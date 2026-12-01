package projetextra.model;

import java.sql.Date;

public class Patient {
    private int id;
    private String nom;
    private String prenom;
    private int sexeId;
    private Date dateDeNaissance;
    private int utilisateurId;

    public Patient() {}

    public Patient(String nom, String prenom, int sexeId, Date dateDeNaissance, int utilisateurId) {
        this.nom = nom;
        this.prenom = prenom;
        this.sexeId = sexeId;
        this.dateDeNaissance = dateDeNaissance;
        this.utilisateurId = utilisateurId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public int getSexeId() {
        return sexeId;
    }

    public void setSexeId(int sexeId) {
        this.sexeId = sexeId;
    }

    public Date getDateDeNaissance() {
        return dateDeNaissance;
    }

    public void setDateDeNaissance(Date dateDeNaissance) {
        this.dateDeNaissance = dateDeNaissance;
    }

    public int getUtilisateurId() {
        return utilisateurId;
    }

    public void setUtilisateurId(int utilisateurId) {
        this.utilisateurId = utilisateurId;
    }
}
