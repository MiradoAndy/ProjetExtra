<%@ page contentType="text/html;charset=UTF-8" import="projetextra.model.Utilisateur, projetextra.model.Patient" %>
<%@ include file="commun.jspf" %>
<% String menuActif = "accueil"; %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/accueil.css">
</head>
<body>
    <% Patient patient = (Patient) request.getAttribute("patient"); %>

<%@ include file="menu.jspf" %>
<%@ include file="topbar.jspf" %>

    <main class="content">
        <section class="hero">
            <p class="eyebrow">Bienvenue</p>
            <% if (patient != null) { %>
            <h1>Bonjour, <span class="accent nom"><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></span></h1>
            <% } else { %>
            <h1>Bonjour, <span class="accent"><%= role %></span></h1>
            <% } %>
        </section>

        <section class="tiles">
            <article class="tile">
                <span class="tile-label">Prochain rendez-vous</span>
                <span class="tile-value">—</span>
            </article>
            <article class="tile">
                <span class="tile-label">Dossiers</span>
                <span class="tile-value">—</span>
            </article>
            <article class="tile">
                <span class="tile-label">Messages</span>
                <span class="tile-value">—</span>
            </article>
        </section>
    </main>
</body>
</html>
