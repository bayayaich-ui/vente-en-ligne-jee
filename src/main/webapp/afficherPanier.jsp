<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html" %>
<%@ include file="includes/header.jspf" %>
<%
    Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");

    // Regroupement : id -> quantité (LinkedHashMap garde l'ordre d'ajout)
    Map<Integer, Integer> qtes = new LinkedHashMap<>();
    Map<Integer, Article> arts = new HashMap<>();
    double total = 0;
    int nbArticles = 0;
    if (panier != null) {
        for (Article a : panier) {
            qtes.merge(a.getId(), 1, Integer::sum);
            arts.putIfAbsent(a.getId(), a);
            total += a.getPrix();
            nbArticles++;
        }
    }
    String epuise = request.getParameter("epuise");
%>
<main class="container my-4 flex-grow-1">
    <h2 class="h3 mb-4"><i class="bi bi-cart3"></i> Mon panier</h2>

    <% if (epuise != null) { %>
      <div class="alert alert-warning alert-dismissible fade show">
        <i class="bi bi-exclamation-triangle-fill"></i> Stock maximum atteint pour cet article.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

<% if (qtes.isEmpty()) { %>
    <div class="card shadow-sm text-center py-5">
      <div class="card-body">
        <i class="bi bi-bag-heart fs-1" style="color:#e5ada3;"></i>
        <h3 class="h4 mt-3">Votre panier est vide</h3>
        <p class="text-muted">Découvrez notre vaisselle et ajoutez vos coups de coeur.</p>
        <a class="btn btn-primary" href="catalogue1.jsp">Voir le catalogue</a>
      </div>
    </div>
<% } else { %>
  <div class="row g-4">
    <div class="col-lg-8">
      <div class="card shadow-sm">
        <div class="table-responsive">
          <table class="table align-middle mb-0">
            <thead class="table-light">
              <tr><th>Article</th><th class="text-center">Quantité</th>
                  <th class="text-end">Sous-total</th><th></th></tr>
            </thead>
            <tbody>
            <% for (Map.Entry<Integer, Integer> e : qtes.entrySet()) {
                   Article a = arts.get(e.getKey());
                   int q = e.getValue();
                   Article courant = Catalogue.getById(a.getId());
                   int stock = (courant == null) ? 0 : courant.getQuantite();
            %>
              <tr>
                <td>
                  <div class="d-flex align-items-center gap-3">
                    <img src="<%= Html.esc(a.getImage()) %>" alt="" class="thumb"
                         onerror="this.onerror=null;this.src='images/placeholder.svg'">
                    <div>
                      <div class="cart-item-name"><%= Html.esc(a.getNom()) %></div>
                      <div class="small text-muted"><%= String.format("%.3f DT", a.getPrix()) %> l'unité</div>
                    </div>
                  </div>
                </td>
                <td class="text-center">
                  <div class="qty-box">
                    <a class="qty-btn text-decoration-none d-flex align-items-center justify-content-center"
                       href="Supprimer?id=<%= a.getId() %>" aria-label="Retirer un">&minus;</a>
                    <span class="px-2 fw-semibold"><%= q %></span>
                    <% if (q < stock) { %>
                      <a class="qty-btn text-decoration-none d-flex align-items-center justify-content-center"
                         href="Ajouter?id=<%= a.getId() %>&qte=1&retour=afficherPanier.jsp" aria-label="Ajouter un">+</a>
                    <% } else { %>
                      <span class="qty-btn d-flex align-items-center justify-content-center text-muted"
                            title="Stock maximum atteint" style="opacity:.4;">+</span>
                    <% } %>
                  </div>
                </td>
                <td class="text-end fw-semibold"><%= String.format("%.3f DT", a.getPrix() * q) %></td>
                <td class="text-end">
                  <a class="btn btn-sm btn-outline-danger" href="Supprimer?id=<%= a.getId() %>&tout=1"
                     title="Retirer cet article"><i class="bi bi-trash"></i></a>
                </td>
              </tr>
            <% } %>
            </tbody>
          </table>
        </div>
      </div>
      <a class="btn btn-outline-dark mt-3" href="catalogue1.jsp"><i class="bi bi-arrow-left"></i> Continuer mes achats</a>
    </div>

    <div class="col-lg-4">
      <div class="card shadow-sm summary-card">
        <div class="card-body p-4">
          <h3 class="h5 mb-3">Récapitulatif</h3>
          <div class="d-flex justify-content-between mb-2">
            <span class="text-muted"><%= nbArticles %> article(s)</span>
            <span><%= String.format("%.3f DT", total) %></span>
          </div>
          <hr>
          <div class="d-flex justify-content-between align-items-center mb-4">
            <span class="fw-semibold">Total</span>
            <span class="fs-4 fw-bold"><%= String.format("%.3f DT", total) %></span>
          </div>
          <a class="btn btn-success w-100 py-2" href="formulaire.jsp">
            <i class="bi bi-bag-check"></i> Commander</a>
        </div>
      </div>
    </div>
  </div>
<% } %>
</main>
<%@ include file="includes/footer.jspf" %>