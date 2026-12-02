package projetextra.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import projetextra.db.Connexion;
import projetextra.model.Patient;

public class PatientDao {
    public void insert(Patient patient, Connection c) throws SQLException {
        String sql = "INSERT INTO patient (nom,prenom,sexe_id,date_de_naissance,utilisateur_id) VALUES (?,?,?,?,?)";

        try(PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, patient.getNom());
            ps.setString(2, patient.getPrenom());
            ps.setInt(3, patient.getSexeId());
            ps.setDate(4, patient.getDateDeNaissance());
            ps.setInt(5, patient.getUtilisateurId());
            ps.executeUpdate();
        }
    }

    // Renvoie le patient lié à cet utilisateur, ou null s'il n'y en a pas
    public Patient getByUtilisateurId(int utilisateurId) throws SQLException {
        String sql = "SELECT id, nom, prenom, sexe_id, date_de_naissance, utilisateur_id FROM patient WHERE utilisateur_id = ?";

        try (Connection c = Connexion.ouvrir();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, utilisateurId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Patient p = new Patient();
                    p.setId(rs.getInt("id"));
                    p.setNom(rs.getString("nom"));
                    p.setPrenom(rs.getString("prenom"));
                    p.setSexeId(rs.getInt("sexe_id"));
                    p.setDateDeNaissance(rs.getDate("date_de_naissance"));
                    p.setUtilisateurId(rs.getInt("utilisateur_id"));
                    return p;
                }
                return null;          // aucun patient pour cet utilisateur
            }
        }
    }
}
