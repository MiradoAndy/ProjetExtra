package projetextra.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.SQLException;

import projetextra.dao.PatientDao;
import projetextra.dao.UtilisateurDao;
import projetextra.db.Connexion;
import projetextra.model.Patient;
import projetextra.model.Utilisateur;

public class LoginService {

    private final UtilisateurDao utilisateurDao = new UtilisateurDao();
    private final PatientDao patientDao = new PatientDao();

    public String hasherMdp(String mdp) { // SHA-256 
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(mdp.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 indisponible", e);
        }
    }


    public Utilisateur inscription(String nom, String prenom, int SexeId, Date dtn, String email, int roleId, String mdp) throws SQLException {
        if (mdp == null || mdp.isEmpty()) {
            return null;
        }
        String mdpHashe = hasherMdp(mdp);

        try(Connection c = Connexion.ouvrir()) {
            c.setAutoCommit(false);

            try {
                int utilisateurId = utilisateurDao.insert(new Utilisateur(email, mdpHashe, roleId),c);

                patientDao.insert(new Patient(nom, prenom, SexeId, dtn, utilisateurId), c);

                c.commit();
                return new Utilisateur(utilisateurId, email, roleId);

            } catch (SQLException e) {
                c.rollback();
                e.printStackTrace();
                return null;
            }
        }

    }    
}
