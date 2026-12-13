<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="beans.*,utils.Html,utils.*" %>
<%
    Commande commande = (Commande) request.getAttribute("commande");
    if (commande == null) { response.sendRedirect("catalogue1.jsp"); return; }
%>
<%@ include file="includes/header.jspf" %>

<main class="container my-5 flex-grow-1 text-center">
    <div class="card shadow-sm mx-auto" style="max-width: 560px;">
        <div class="card-body p-5">
            <i class="bi bi-check-circle-fill text-success" style="font-size: 4rem;"></i>
            <h2 class="h4 mt-3">Merci <%= Html.esc(commande.getPrenom()) %> !</h2>
            <p class="text-muted">Votre commande de <%= commande.getAchats().size() %> article(s)
               pour un total de <strong><%= String.format("%.3f DT", commande.getTotal()) %></strong>
               a bien été enregistrée.</p>
            <a class="btn btn-dark" href="catalogue1.jsp">Retour à la boutique</a>
        </div>
    </div>
</main>
<%@ include file="includes/footer.jspf" %>