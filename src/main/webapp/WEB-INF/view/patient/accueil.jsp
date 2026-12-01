<%@ page contentType="text/html;charset=UTF-8" import="projetextra.model.Utilisateur" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>accueil</title>
</head>
<body>
    <% 
        Utilisateur u = (Utilisateur) request.getAttribute("utilisateur");
        String role = "";

        if (u != null) {
            int roleId = u.getRoleId();
            if(roleId == 2) {
                role = "patient";
            } else if(roleId == 3) {
                role = "medecin";
            } else {
                role = "anonyme";
            }
        }
    %>

    <p>Bienvenue en tant que <%= role %></p>
</body>
</html>