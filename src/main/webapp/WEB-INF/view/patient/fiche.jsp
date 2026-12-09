<%@ page contentType="text/html;charset=UTF-8" import="java.text.SimpleDateFormat, projetextra.model.Utilisateur, projetextra.model.Patient, projetextra.model.Sexe" %>
<%@ include file="commun.jspf" %>
<% String menuActif = "fiche"; %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma fiche</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/accueil.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/fiche.css">
</head>
<body>
    <%
        Patient patient = (Patient) request.getAttribute("patient");
        Sexe sexe = (Sexe) request.getAttribute("sexe");
    %>

<%@ include file="menu.jspf" %>
<%@ include file="topbar.jspf" %>

    <main class="content">
        <section class="hero">
            <p class="eyebrow">Mon profil</p>
            <h1>Ma <span class="accent">fiche</span></h1>
        </section>

        <section class="fiche">
            <% if (patient != null) { %>
            <div class="fiche-head">
                <span class="fiche-avatar"><%= esc(patient.getPrenom().substring(0, 1).toUpperCase()) %><%= esc(patient.getNom().substring(0, 1).toUpperCase()) %></span>
                <div>
                    <p class="fiche-nom"><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></p>
                    <p class="fiche-role"><%= role %></p>
                </div>
            </div>

            <dl class="fiche-liste">
                <div class="fiche-ligne">
                    <dt>Nom</dt>
                    <dd><%= esc(patient.getNom()) %></dd>
                </div>
                <div class="fiche-ligne">
                    <dt>Prénom</dt>
                    <dd><%= esc(patient.getPrenom()) %></dd>
                </div>
                <div class="fiche-ligne">
                    <dt>Date de naissance</dt>
                    <dd><%= new SimpleDateFormat("dd/MM/yyyy").format(patient.getDateDeNaissance()) %></dd>
                </div>
                <div class="fiche-ligne">
                    <dt>Sexe</dt>
                    <dd><%= sexe != null ? esc(sexe.getLibelle()) : "—" %></dd>
                </div>
                <div class="fiche-ligne">
                    <dt>Email</dt>
                    <dd><%= u != null ? esc(u.getEmail()) : "—" %></dd>
                </div>
            </dl>
            <% } else { %>
            <p class="fiche-vide">Aucune fiche patient n'est liée à cet accès.</p>
            <% } %>
        </section>
    </main>
</body>
</html>
