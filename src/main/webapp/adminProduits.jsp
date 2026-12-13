<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html" %>
<%@ include file="includes/header.jspf" %>
<%
    List<Article> produits = Catalogue.getArticles();
    String msg = request.getParameter("msg");
%>
<main class="container my-4 flex-grow-1">
    <% String ongletAdmin = "produits"; %>
    <%@ include file="includes/adminNav.jspf" %>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="h4 mb-0">Gestion des produits <small class="text-muted fs-6">(<%= produits.size() %>)</small></h2>
        <a class="btn btn-success" href="formArticle.jsp"><i class="bi bi-plus-circle"></i> Ajouter un produit</a>
    </div>

    <% if ("ajoute".equals(msg)) { %>
        <div class="alert alert-success alert-dismissible fade show">Produit ajouté.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
    <% } else if ("modifie".equals(msg)) { %>
        <div class="alert alert-success alert-dismissible fade show">Produit modifié.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
    <% } else if ("supprime".equals(msg)) { %>
        <div class="alert alert-warning alert-dismissible fade show">Produit supprimé.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
    <% } else if ("introuvable".equals(msg)) { %>
        <div class="alert alert-danger alert-dismissible fade show">Produit introuvable.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
    <% } %>

    <div class="card shadow-sm">
      <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
          <thead class="table-light">
            <tr><th>#</th><th>Image</th><th>Nom</th><th>Catégorie</th><th class="text-end">Prix</th>
                <th class="text-center">Stock</th><th class="text-center">Actions</th></tr>
          </thead>
          <tbody>
          <% for (Article a : produits) { %>
            <tr>
              <td class="text-muted"><%= a.getId() %></td>
              <td><img src="<%= Html.esc(a.getImage()) %>" alt="" class="thumb"
                       onerror="this.onerror=null;this.src='images/placeholder.svg'"></td>
              <td>
                <%= Html.esc(a.getNom()) %>
                <div class="small text-muted"><i class="bi bi-images"></i> <%= a.getImages().size() %> photo(s)</div>
              </td>
              <td><span class="badge rounded-pill badge-ok"><%= Html.esc(a.getCategorie()) %></span></td>
              <td class="text-end"><%= String.format("%.3f DT", a.getPrix()) %></td>
              <td class="text-center">
                <% if (a.getQuantite() == 0) { %>
                    <span class="badge rounded-pill badge-soldout">Rupture</span>
                <% } else { %>
                    <span class="badge rounded-pill <%= a.getQuantite() <= 3 ? "badge-low" : "badge-ok" %>"><%= a.getQuantite() %></span>
                    <% if (a.isRetourEnStock()) { %>
                        <span class="badge rounded-pill badge-back">Retour en stock</span>
                    <% } %>
                <% } %>
              </td>
              <td class="text-center">
                <a class="btn btn-sm btn-outline-primary" href="formArticle.jsp?id=<%= a.getId() %>">
                    <i class="bi bi-pencil-square"></i> Modifier</a>
                <form action="SupprimerArticle" method="post" class="d-inline"
                      onsubmit="return confirm('Supprimer ce produit ?');">
                    <input type="hidden" name="id" value="<%= a.getId() %>">
                    <button class="btn btn-sm btn-outline-danger" type="submit">
                        <i class="bi bi-trash"></i> Supprimer</button>
                </form>
              </td>
            </tr>
          <% } %>
          </tbody>
        </table>
      </div>
    </div>
</main>
<%@ include file="includes/footer.jspf" %>