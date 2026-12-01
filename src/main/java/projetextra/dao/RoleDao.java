package projetextra.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import projetextra.db.Connexion;
import projetextra.model.Role;

public class RoleDao {

    public boolean insert(Role role) throws SQLException {
        String sql = "INSERT INTO role (libelle) VALUES (?)";

        try (Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, role.getLibelle());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

    }

    public List<Role> getAll() throws SQLException {
        List<Role> roles = new ArrayList<>();
        String sql = "SELECT * FROM role";
        try (Connection c = Connexion.ouvrir();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Role r = new Role();
                r.setId(rs.getInt("id"));
                r.setLibelle(rs.getString("libelle"));
                roles.add(r);
            }
        }
        return roles;
    }

    public List<Role> getAllWithoutPublic() throws SQLException {
        List<Role> roles = new ArrayList<>();
        String sql = "SELECT * FROM role WHERE id != 1";
        try (Connection c = Connexion.ouvrir();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Role r = new Role();
                r.setId(rs.getInt("id"));
                r.setLibelle(rs.getString("libelle"));
                roles.add(r);
            }
        }
        return roles;
    }

    public Role getById(int id) throws SQLException {
        String sql = "SELECT id, libelle FROM role WHERE id = ?";

        try (Connection c = Connexion.ouvrir();
            PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Role r = new Role();
                    r.setId(rs.getInt("id"));
                    r.setLibelle(rs.getString("libelle"));
                    return r;
                }
                return null;          // aucun rôle avec cet id
            }
        }
    }
}
