package projetextra.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Connexion {
    private static final String URL = "jdbc:postgresql://localhost:5432/projetextra";   
    private static final String UTILISATEUR = "postgres";                          
    private static final String MOT_DE_PASSE = "1234";                 

    public static Connection ouvrir() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver PostgreSQL introuvable : vérifie le pom.xml", e);
        }
        return DriverManager.getConnection(URL, UTILISATEUR, MOT_DE_PASSE);
    }
}
