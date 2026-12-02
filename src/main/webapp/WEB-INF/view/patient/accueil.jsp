<%@ page contentType="text/html;charset=UTF-8" import="projetextra.model.Utilisateur, projetextra.model.Patient" %>
<%!
    // échappe le HTML d'un texte saisi par l'utilisateur (nom, prénom)
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/accueil.css">
</head>
<body>
    <%
        Utilisateur u = (Utilisateur) request.getAttribute("utilisateur");
        Patient patient = (Patient) request.getAttribute("patient");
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

    <!-- Menu fixe flottant (boutons fictifs) -->
    <nav class="sidebar">
        <div class="brand">
            <!-- Icône de ravinala (palmier du voyageur) : éventail de feuilles + tronc -->
            <svg class="brand-icon" viewBox="0 0 24 24" aria-hidden="true">
                <defs><path id="feuille" d="M12 18.5C10.5 13.5 10.7 7.5 12 2C13.3 7.5 13.5 13.5 12 18.5Z"/></defs>
                <g class="ravinala-leaves">
                    <use href="#feuille" transform="rotate(-76 12 18.5) translate(12 18.5) scale(.78) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(76 12 18.5) translate(12 18.5) scale(.78) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(-58 12 18.5) translate(12 18.5) scale(.88) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(58 12 18.5) translate(12 18.5) scale(.88) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(-38 12 18.5) translate(12 18.5) scale(.96) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(38 12 18.5) translate(12 18.5) scale(.96) translate(-12 -18.5)"/>
                    <use href="#feuille" transform="rotate(-19 12 18.5)"/>
                    <use href="#feuille" transform="rotate(19 12 18.5)"/>
                    <use href="#feuille"/>
                </g>
                <path class="ravinala-trunk" d="M11.2 18H12.8L13.3 22.5H10.7Z"/>
            </svg>
            Ravinala
        </div>

        <button type="button" class="menu-btn active">
            <svg class="ico" viewBox="0 0 24 24"><path d="M3 11l9-8 9 8"/><path d="M5 10v10h14V10"/></svg>
            Accueil
        </button>
        <button type="button" class="menu-btn">
            <svg class="ico" viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/></svg>
            Rendez-vous
        </button>
        <button type="button" class="menu-btn">
            <svg class="ico" viewBox="0 0 24 24"><path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/></svg>
            Dossiers
        </button>
        <button type="button" class="menu-btn">
            <svg class="ico" viewBox="0 0 24 24"><path d="M21 12a8 8 0 0 1-11.5 7.2L3 21l1.8-6.5A8 8 0 1 1 21 12z"/></svg>
            Messages
        </button>
        <button type="button" class="menu-btn">
            <svg class="ico" viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 0 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 0 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 0 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 0 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/></svg>
            Paramètres
        </button>

        <!-- Déconnexion : vide la session puis retourne à la page de connexion -->
        <a class="menu-btn logout" href="${pageContext.request.contextPath}/signout">
            <svg class="ico" viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg>
            Déconnexion
        </a>
    </nav>

    <!-- Rôle affiché en haut, fixe et flottant (sans bandeau) -->
    <header class="topbar">
        <span class="role-badge">
            <span class="avatar"><%= role.isEmpty() ? "?" : role.substring(0, 1).toUpperCase() %></span>
            <span>Connecté en tant que <strong><%= role %></strong></span>
        </span>
    </header>

    <main class="content">
        <section class="hero">
            <p class="eyebrow">Bienvenue</p>
            <% if (patient != null) { %>
            <h1>Bonjour, <span class="accent nom"><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></span></h1>
            <% } else { %>
            <h1>Bonjour, <span class="accent"><%= role %></span></h1>
            <% } %>        </section>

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
