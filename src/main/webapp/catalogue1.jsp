<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html" %>
<%
    int debut = 0, fin = 6;
    String pageCourante = "catalogue1.jsp";

    String cat = request.getParameter("cat");
    if (cat == null || !Catalogue.CATEGORIES.contains(cat)) cat = "";

    String q = request.getParameter("q");
    q = (q == null) ? "" : q.trim();
    if (q.length() > 50) q = q.substring(0, 50);

    String tri = request.getParameter("tri");
    if (!"prix_asc".equals(tri) && !"prix_desc".equals(tri)) tri = "";

    int total = Catalogue.rechercher(cat, q, tri).size();
    String suffixe = Html.qs(cat, q, tri);
%>
<%@ include file="includes/header.jspf" %>

<main class="container my-4 flex-grow-1">
    <div class="hero p-4 p-md-5 mb-4 shadow-sm">
        <h1 class="fw-bold">Sublimez votre table</h1>
        <p class="mb-0">Assiettes, verres, bols et plus : une vaisselle douce et chaleureuse pour vos repas.</p>
    </div>

    <%@ include file="includes/barreRecherche.jspf" %>
    <%@ include file="includes/barreCategories.jspf" %>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="h4 mb-0"><%= cat.isEmpty() ? "Tous les produits" : cat %>
            <small class="text-muted fs-6"><%= total %> résultat(s) - page 1 / <%= total > 6 ? 2 : 1 %></small></h2>
        <a class="btn btn-outline-dark" href="afficherPanier.jsp"><i class="bi bi-cart3"></i> Afficher Panier</a>
    </div>

    <%@ include file="includes/grilleCatalogue.jspf" %>

    <% if (total > 6) { %>
    <div class="d-flex justify-content-end mt-4">
        <a class="btn btn-dark" href="catalogue2.jsp<%= suffixe %>">Suivant <i class="bi bi-arrow-right"></i></a>
    </div>
    <% } %>
</main>

<%@ include file="includes/footer.jspf" %>