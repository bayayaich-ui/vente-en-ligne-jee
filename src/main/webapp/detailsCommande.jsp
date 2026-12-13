<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html,utils.*" %>
<%
    Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");
    Commande c = null;
    try {
        int idx = Integer.parseInt(request.getParameter("index"));
        if (commandes != null && idx >= 0 && idx < commandes.size()) c = commandes.get(idx);
    } catch (Exception e) { /* index invalide */ }
%>
<%@ include file="includes/header.jspf" %>

<main class="container my-4 flex-grow-1">
<% if (c == null) { %>
    <div class="alert alert-warning">Commande introuvable.</div>
<% } else { %>
    <h2 class="h4 mb-3">Détails de la commande</h2>

    <div class="card shadow-sm mb-4">
        <div class="card-body">
            <p class="mb-1"><strong><%= Html.esc(c.getPrenom()) %> <%= Html.esc(c.getNom()) %></strong></p>
            <p class="mb-1"><i class="bi bi-telephone"></i> <%= Html.esc(c.getTel()) %></p>
            <p class="mb-0"><i class="bi bi-geo-alt"></i> <%= Html.esc(c.getAdresse()) %></p>
        </div>
    </div>

    <div class="card shadow-sm">
      <div class="table-responsive">
        <table class="table align-middle mb-0">
<thead class="table-light"><tr><th>Réf.</th><th>Image</th><th>Article</th><th class="text-end">Prix</th></tr></thead>
          <tbody>
          <% for (Article a : c.getAchats()) { %>
          <tr>
  <td><%= a.getId() %></td>
  <td><img src="<%= a.getImage() %>" alt="<%= a.getNom() %>" class="thumb"
           onerror="this.onerror=null;this.src='images/placeholder.svg'"></td>
  <td><%= a.getNom() %></td>
  <td class="text-end"><%= String.format("%.3f DT", a.getPrix()) %></td>
</tr>
          <% } %>
          </tbody>
          <tfoot class="table-light">
            <tr><th colspan="3" class="text-end">Total</th>
                <th class="text-end"><%= String.format("%.3f DT", c.getTotal()) %></th></tr>
          </tfoot>
        </table>
      </div>
    </div>
<% } %>
    <a class="btn btn-outline-dark mt-3" href="admin.jsp"><i class="bi bi-arrow-left"></i> Retour aux commandes</a>
</main>
<%@ include file="includes/footer.jspf" %>