<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.*" %>
<%
    ArticleForm f = (ArticleForm) request.getAttribute("f");   // présent si la servlet a trouvé une erreur
    Article existant = null;
    try {
        existant = Catalogue.getById(Integer.parseInt(request.getParameter("id")));
    } catch (NumberFormatException e) { /* pas d'id : mode ajout */ }

    if (request.getParameter("id") != null && existant == null) {
        response.sendRedirect("adminProduits.jsp?msg=introuvable");
        return;
    }
    boolean edition = (existant != null);

    String nom = f != null ? f.nomSaisi : (edition ? existant.getNom() : "");
    String prix = f != null ? f.prixSaisi : (edition ? String.format(Locale.US, "%.3f", existant.getPrix()) : "");
    String quantite = f != null ? f.quantiteSaisie : (edition ? String.valueOf(existant.getQuantite()) : "10");
    String categorie = f != null ? f.categorie : (edition ? existant.getCategorie() : "");
    String images = f != null ? f.imagesSaisies : (edition ? String.join("\n", existant.getImages()) : "");
%>
<%@ include file="includes/header.jspf" %>

<main class="container my-4 flex-grow-1">
    <% String ongletAdmin = "produits"; %>
    <%@ include file="includes/adminNav.jspf" %>

    <h2 class="h4 mb-3"><%= edition ? "Modifier le produit n° " + existant.getId() : "Ajouter un produit" %></h2>

    <div class="card shadow-sm">
      <div class="card-body p-4">
        <% if (f != null && f.erreur != null) { %>
            <div class="alert alert-danger"><%= Html.esc(f.erreur) %></div>
        <% } %>
        
        
        <form action="<%= edition ? "ModifierArticle" : "AjouterArticle" %>" method="post"
              enctype="multipart/form-data">
          <% if (edition) { %><input type="hidden" name="id" value="<%= existant.getId() %>"><% } %>

          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label" for="nom">Nom du produit</label>
              <input class="form-control" id="nom" name="nom" required value="<%= Html.esc(nom) %>">
            </div>
            <div class="col-md-3">
              <label class="form-label" for="prix">Prix (DT)</label>
              <input class="form-control" id="prix" name="prix" type="number" step="0.001" min="0.001"
                     required value="<%= Html.esc(prix) %>">
            </div>
            <div class="col-md-3">
              <label class="form-label" for="quantite">Quantité en stock</label>
              <input class="form-control" id="quantite" name="quantite" type="number" min="0" step="1"
                     required value="<%= Html.esc(quantite) %>">
              <div class="form-text">0 = rupture de stock.</div>
            </div>

            <div class="col-md-6">
              <label class="form-label" for="categorie">Catégorie</label>
              <select class="form-select" id="categorie" name="categorie" required>
                <option value="" disabled <%= categorie.isEmpty() ? "selected" : "" %>>Choisir...</option>
                <% for (String c : Catalogue.CATEGORIES) { %>
                  <option value="<%= c %>" <%= c.equals(categorie) ? "selected" : "" %>><%= c %></option>
                <% } %>
              </select>
            </div>

            <div class="col-12">
              <label class="form-label" for="images">Images déjà enregistrées (un chemin par ligne)</label>
              <textarea class="form-control font-monospace" id="images" name="images" rows="3"
                        placeholder="images/mug-1.jpg"><%= Html.esc(images) %></textarea>
              <div class="form-text">Supprime une ligne pour retirer une image. Les chemins valides commencent par <code>images/</code> ou <code>https://</code>.</div>
              <% if (edition) { %>
                <div class="d-flex flex-wrap gap-2 mt-2">
                  <% for (String img : existant.getImages()) { %>
                    <img src="<%= Html.esc(img) %>" alt="" class="thumb"
                         onerror="this.onerror=null;this.src='images/placeholder.svg'">
                  <% } %>
                </div>
              <% } %>
            </div>

            <div class="col-12">
              <label class="form-label" for="fichiers">Ajouter des images (une ou plusieurs)</label>
              <input class="form-control" id="fichiers" name="fichiers" type="file"
                     accept="image/*" multiple>
              <div class="form-text">JPG, PNG, WEBP ou GIF. 5 Mo maximum par image.</div>
            </div>
          </div>

          <div class="d-flex justify-content-between mt-4">
            <a class="btn btn-outline-dark" href="adminProduits.jsp"><i class="bi bi-arrow-left"></i> Annuler</a>
            <button class="btn btn-success" type="submit">
                <i class="bi bi-check2-circle"></i> <%= edition ? "Enregistrer les modifications" : "Ajouter le produit" %>
            </button>
          </div>
        </form>
      </div>
    </div>
</main>
<%@ include file="includes/footer.jspf" %>