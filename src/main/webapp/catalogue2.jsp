<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html" %>
<%
    int debut = 6, fin = Integer.MAX_VALUE;
    String pageCourante = "catalogue2.jsp";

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
    <%@ include file="includes/barreRecherche.jspf" %>
    <%@ include file="includes/barreCategories.jspf" %>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="h4 mb-0"><%= cat.isEmpty() ? "Tous les produits" : cat %>
            <small class="text-muted fs-6"><%= total %> résultat(s) - page 2 / 2</small></h2>
        <a class="btn btn-outline-dark" href="afficherPanier.jsp"><i class="bi bi-cart3"></i> Afficher Panier</a>
    </div>

    <%@ include file="includes/grilleCatalogue.jspf" %>

    <div class="d-flex justify-content-start mt-4">
        <a class="btn btn-dark" href="catalogue1.jsp<%= suffixe %>"><i class="bi bi-arrow-left"></i> Retour</a>
    </div>
</main>

<%@ include file="includes/footer.jspf" %>