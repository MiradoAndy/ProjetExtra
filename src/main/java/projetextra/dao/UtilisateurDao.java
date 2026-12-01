package projetextra.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import projetextra.db.Connexion;
import projetextra.model.Utilisateur;

public class UtilisateurDao {
    public int insert(Utilisateur utilisateur) throws SQLException {
        String sql = "INSERT INTO utilisateur (email,mdp,role_id) VALUES (?,?,?)";

        try (Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, utilisateur.getEmail());
            ps.setString(2, utilisateur.getMdp());
            ps.setInt(3, utilisateur.getRoleId());
            ps.executeUpdate();

            try (ResultSet cles = ps.getGeneratedKeys()) {
                cles.next();
                return cles.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

    public int insert(Utilisateur utilisateur, Connection c) throws SQLException {
        String sql = "INSERT INTO utilisateur (email,mdp,role_id) VALUES (?,?,?)";

        try (
            PreparedStatement ps = c.prepareStatement(sql, new String[] {"id"})) {
            ps.setString(1, utilisateur.getEmail());
            ps.setString(2, utilisateur.getMdp());
            ps.setInt(3, utilisateur.getRoleId());
            ps.executeUpdate();

            try (ResultSet cles = ps.getGeneratedKeys()) {
                cles.next();
                return cles.getInt(1);
            }

        }
    }

    public Utilisateur getById(int id) throws SQLException {
        String sql = "SELECT * FROM utilisateur WHERE id = ?";

        try (Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Utilisateur u = new Utilisateur();
                    u.setId(rs.getInt("id"));
                    u.setEmail(rs.getString("email"));
                    u.setRoleId(rs.getInt("role_id"));
                    u.setMdp(rs.getString("mdp"));
                    u.setEstActif(rs.getBoolean("est_actif"));
                    return u;
                }
                return null;
            }
        }
    }

    public boolean emailExiste(String email) throws SQLException {
        String sql = "SELECT * FROM utilisateur WHERE LOWER(email) = LOWER(?)";

        try(Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);

            try(ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public String getMdpByEmail(String email) throws SQLException {
        String sql = "SELECT mdp FROM utilisateur WHERE LOWER(email) = LOWER(?)";

        try(Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);

            try(ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("mdp");
                }
                return null;
            }
        }
    }

    public int getRoleIdByMail(String email) throws SQLException {
        String sql = "SELECT role_id FROM utilisateur WHERE LOWER(email) = LOWER(?)";

        try(Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);

            try(ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("role_id");
                }
                return 0;
            }
        }
    }

    public int getIdByMail(String email) throws SQLException {
        String sql = "SELECT id FROM utilisateur WHERE LOWER(email) = LOWER(?)";

        try(Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);

            try(ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("id");
                }
                return 0;
            }
        }
    }

}