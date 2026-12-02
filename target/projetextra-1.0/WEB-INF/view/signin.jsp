<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Connexion</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

  <div class="split">
  <main class="form-side">
    <div class="card">
    <h2>Connexion</h2>
    <p class="subtitle">Entrez vos identifiants pour continuer.</p>

    <%
        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
        <p class="alert-error"><%= message %></p>
    <%
        }
    %>

    <form method="post" action="${pageContext.request.contextPath}/signin/save">
      <div class="field">
        <label for="email">Email</label>
        <input type="email" id="email" name="utilisateur.email" required>
      </div>
      <div class="field">
        <label for="mdp">Mot de passe</label>
        <div class="password-wrap">
          <input type="password" id="mdp" name="utilisateur.mdp" required>
          <button type="button" class="toggle-pwd" aria-label="Afficher le mot de passe">
            <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7S1 12 1 12z"/>
              <circle cx="12" cy="12" r="3"/>
              <line class="slash" x1="3" y1="3" x2="21" y2="21" style="display:none"/>
            </svg>
          </button>
        </div>
      </div>
      <button type="submit">Se connecter</button>
    </form>

    <p class="alt"><a href="${pageContext.request.contextPath}/anonyme">Accéder anonymement</a></p>

    </div>
  </main>

  <aside class="panel panel--right">
    <div class="panel-content">
      <h2>Nouveau ici ?</h2>
      <p>Créez votre compte et rejoignez-nous en quelques secondes.</p>
      <a class="btn-ghost" href="${pageContext.request.contextPath}/signup/form">S'inscrire</a>
    </div>
  </aside>
  </div>

  <script src="${pageContext.request.contextPath}/js/login.js"></script>
</body>
</html>
