package projetextra.model;

public class Utilisateur {
    private int id;
    private String email;
    private String mdp;
    private int roleId;
    private boolean estActif; 

    public Utilisateur () {}
    public Utilisateur (String email , String mdp , int roleId , boolean estActif) {
        this.email = email;
        this.mdp = mdp;
        this.roleId = roleId;
        this.estActif = estActif;
    }
    public Utilisateur (String email , String mdp , int roleId) {
        this.email = email;
        this.mdp = mdp;
        this.roleId = roleId;
    }
    public Utilisateur (int id, String email , int roleId) {
        this.id = id;
        this.email = email;
        this.roleId = roleId;
    }


    public void setId (int id) {
        this.id = id;
    }
    public void setEmail (String email) {
        this.email = email;
    }
    public void setMdp (String mdp) {
        this.mdp = mdp;
    }
    public void setRoleId (int roleId) {
        this.roleId = roleId;
    }
    public void setEstActif (boolean estActif) {
        this.estActif = estActif;
    }

    public int getId () {
        return this.id;
    }
    public String getEmail () {
        return this.email;
    }
    public String getMdp () {
        return this.mdp;
    }
    public int getRoleId () {
        return roleId;
    }
    public boolean getEstActif () {
        return estActif;
    }
}
