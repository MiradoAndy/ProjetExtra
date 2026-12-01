package projetextra.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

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
}
