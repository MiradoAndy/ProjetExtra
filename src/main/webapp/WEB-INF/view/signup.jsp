<%@ page contentType="text/html;charset=UTF-8" import="java.util.List, projetextra.model.Sexe, projetextra.model.Role" %>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Inscription</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

  <div class="split">
  <aside class="panel panel--left">
    <div class="panel-content">
      <h2>Déjà inscrit ?</h2>
      <p>Connectez-vous pour retrouver votre espace.</p>
      <a class="btn-ghost" href="${pageContext.request.contextPath}/signin/form">Se connecter</a>
    </div>
  </aside>

  <main class="form-side">
    <div class="card">
    <h2>Inscription</h2>
    <p class="subtitle">Créez votre compte en quelques secondes.</p>

    <%
        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
        <p class="alert-error"><%= message %></p>
    <%
        }
    %>

    <form method="post" action="${pageContext.request.contextPath}/signup/save">
      <div class="row">
        <div class="field">
          <label for="nom">Nom</label>
          <input type="text" id="nom" name="patient.nom" required>
        </div>
        <div class="field">
          <label for="prenom">Prénom</label>
          <input type="text" id="prenom" name="patient.prenom" required>
        </div>
      </div>

      <div class="row">
        <div class="field">
          <label for="sexe">Sexe</label>
          <select id="sexe" name="patient.sexe.id" required>
            <option value="">-- choisir --</option>
            <%
              List<Sexe> sexes = (List<Sexe>) request.getAttribute("sexes");
              for (Sexe s : sexes) {
            %>
              <option value="<%= s.getId() %>"><%= s.getLibelle() %></option>
            <% } %>
          </select>
        </div>
        <div class="field">
          <label for="naissance">Date de naissance</label>
          <input type="date" id="naissance" name="patient.dateDeNaissance" required>
        </div>
      </div>

      <div class="field">
        <label for="email">Email</label>
        <input type="email" id="email" name="patient.utilisateur.email" required>
      </div>

      <div class="field">
        <label for="role">Rôle</label>
        <select id="role" name="patient.role.id" required>
          <option value="">-- choisir --</option>
          <%
            List<Role> roles = (List<Role>) request.getAttribute("roles");
            for (Role r : roles) {
          %>
            <option value="<%= r.getId() %>"><%= r.getLibelle() %></option>
          <% } %>
        </select>
      </div>

      <div class="field">
        <label for="mdp">Mot de passe</label>
        <div class="password-wrap">
          <input type="password" id="mdp" name="patient.utilisateur.mdp" required>
          <button type="button" class="toggle-pwd" aria-label="Afficher le mot de passe">
            <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7S1 12 1 12z"/>
              <circle cx="12" cy="12" r="3"/>
              <line class="slash" x1="3" y1="3" x2="21" y2="21" style="display:none"/>
            </svg>
          </button>
        </div>
      </div>

      <button type="submit">Créer mon compte</button>
    </form>

    <p class="alt"><a href="${pageContext.request.contextPath}/anonyme">Accéder anonymement</a></p>

    </div>
  </main>
  </div>

  <script src="${pageContext.request.contextPath}/js/login.js"></script>
</body>
</html>
