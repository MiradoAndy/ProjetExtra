package projetextra.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import projetextra.db.Connexion;
import projetextra.model.Sexe;

public class SexeDao {
    public  boolean insert(Sexe sexe) throws SQLException {
        String sql = "INSERT INTO sexe (libelle) VALUES (?)";

        try (Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, sexe.getLibelle());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

    }

    public List<Sexe> getAll() throws SQLException {
        List<Sexe> sexes = new ArrayList<>();
        String sql = "SELECT * FROM sexe";
        try (Connection c = Connexion.ouvrir();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Sexe r = new Sexe();
                r.setId(rs.getInt("id"));
                r.setLibelle(rs.getString("libelle"));
                sexes.add(r);
            }
        }
        return sexes;
    }
}
