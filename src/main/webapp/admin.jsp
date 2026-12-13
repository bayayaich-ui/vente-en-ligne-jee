<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.*" %>
<%@ include file="includes/header.jspf" %>
<%
    Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");
%>
<main class="container my-4 flex-grow-1">
<% String ongletAdmin = "commandes"; %>
<%@ include file="includes/adminNav.jspf" %>
    <h2 class="h4 mb-3"><i class="bi bi-clipboard-data"></i> Commandes des clients</h2>

<% if (commandes == null || commandes.isEmpty()) { %>
    <div class="alert alert-info">Aucune commande pour le moment.</div>
<% } else { %>
    <div class="card shadow-sm">
      <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
          <thead class="table-light">
            <tr><th>N°</th><th>Nom</th><th>Prénom</th><th>Téléphone</th><th>Adresse</th><th class="text-center">Détails</th></tr>
          </thead>
          <tbody>
          <% for (int i = 0; i < commandes.size(); i++) {
                 Commande c = commandes.get(i); %>
            <tr>
              <td><span class="badge text-bg-secondary"><%= i + 1 %></span></td>
              <td><%= Html.esc(c.getNom()) %></td>
              <td><%= Html.esc(c.getPrenom()) %></td>
              <td><%= Html.esc(c.getTel()) %></td>
              <td><%= Html.esc(c.getAdresse()) %></td>
              <td class="text-center">
                <a href="detailsCommande.jsp?index=<%= i %>">Détails</a>
              </td>
            </tr>
          <% } %>
          </tbody>
        </table>
      </div>
    </div>
<% } %>
</main>
<%@ include file="includes/footer.jspf" %>