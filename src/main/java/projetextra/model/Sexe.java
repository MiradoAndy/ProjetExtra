package projetextra.model;

public class Sexe {
    private int id;
    private String libelle;

    public Sexe() {}
    public Sexe(int id , String libelle) {
        this.id = id;
        this.libelle = libelle;
    }

    public void setId(int id) {
        this.id = id;
    }
    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

    public int getId() {
        return this.id;
    }
    public String getLibelle() {
        return this.libelle;
    }
}
