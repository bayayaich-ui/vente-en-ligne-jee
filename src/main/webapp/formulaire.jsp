<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,beans.*,utils.Html,utils.*" %>
<%
    Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
    if (panier == null || panier.isEmpty()) {
        response.sendRedirect("afficherPanier.jsp");
        return;
    }
    double total = 0;
    for (Article a : panier) total += a.getPrix();
%>
<%@ include file="includes/header.jspf" %>

<main class="container my-4 flex-grow-1">
    <h2 class="h4 mb-3"><i class="bi bi-person-lines-fill"></i> Vos coordonnées</h2>

    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <% if (request.getAttribute("erreur") != null) { %>
                        <div class="alert alert-danger"><%= request.getAttribute("erreur") %></div>
                    <% } %>

                    <form action="Commander" method="post">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label" for="nom">Nom</label>
                                <input class="form-control" id="nom" name="nom" required
                                       value="<%= Html.esc(request.getParameter("nom")) %>">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label" for="prenom">Prénom</label>
                                <input class="form-control" id="prenom" name="prenom" required
                                       value="<%= Html.esc(request.getParameter("prenom")) %>">
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="tel">Téléphone</label>
                                <input class="form-control" id="tel" name="tel" type="tel" required
                                       pattern="[0-9 +]{8,15}" placeholder="ex : 22 123 456"
                                       value="<%= Html.esc(request.getParameter("tel")) %>">
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="adresse">Adresse</label>
                                <textarea class="form-control" id="adresse" name="adresse" rows="3" required><%= Html.esc(request.getParameter("adresse")) %></textarea>
                            </div>
                        </div>
                        <div class="d-flex justify-content-between mt-4">
                            <a class="btn btn-outline-dark" href="afficherPanier.jsp"><i class="bi bi-arrow-left"></i> Panier</a>
                            <button class="btn btn-success" type="submit"><i class="bi bi-check2-circle"></i> Enregistrer</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h3 class="h6 text-uppercase text-muted">Récapitulatif</h3>
                    <p class="mb-1"><%= panier.size() %> article(s)</p>
                    <p class="fs-4 fw-bold mb-0"><%= String.format("%.3f DT", total) %></p>
                </div>
            </div>
        </div>
    </div>
</main>
<%@ include file="includes/footer.jspf" %>