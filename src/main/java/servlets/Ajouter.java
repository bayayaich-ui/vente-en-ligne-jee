package servlets;

import java.io.IOException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Vector;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Article;
import beans.Catalogue;

@WebServlet("/Ajouter")
public class Ajouter extends HttpServlet {

    private static final List<String> RETOURS =
            List.of("catalogue1.jsp", "catalogue2.jsp", "afficherPanier.jsp", "detailProduit.jsp");

    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Page de retour (liste blanche)
        String retour = request.getParameter("retour");
        if (retour == null || !RETOURS.contains(retour)) retour = "catalogue1.jsp";

        // Quantité demandée (1 à 99)
        int qte = 1;
        try {
            qte = Integer.parseInt(request.getParameter("qte"));
        } catch (NumberFormatException e) { /* 1 par défaut */ }
        qte = Math.max(1, Math.min(99, qte));

        // Identifiant du produit
        int id = -1;
        try {
            id = Integer.parseInt(request.getParameter("id"));
        } catch (NumberFormatException e) { /* id invalide */ }

        // Paramètres à renvoyer dans l'URL de retour
        List<String> params = new ArrayList<>();

        // Catégorie du catalogue
        String cat = request.getParameter("cat");
        if (cat != null && Catalogue.CATEGORIES.contains(cat)) {
            params.add("cat=" + URLEncoder.encode(cat, "UTF-8"));
        }

        // Recherche et tri du catalogue
        String q = request.getParameter("q");
        if (q != null && !q.trim().isEmpty() && q.length() <= 50) {
            params.add("q=" + URLEncoder.encode(q.trim(), "UTF-8"));
        }
        String tri = request.getParameter("tri");
        if ("prix_asc".equals(tri) || "prix_desc".equals(tri)) {
            params.add("tri=" + tri);
        }

        // La page détail a besoin de l'id pour se réafficher
        if ("detailProduit.jsp".equals(retour)) params.add("id=" + id);

        // Ajout au panier avec vérification du stock
        Article article = Catalogue.getById(id);
        if (article != null) {
            Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
            if (panier == null) {
                panier = new Vector<>();
                session.setAttribute("panier", panier);
            }
            int dejaDansPanier = 0;
            for (Article a : panier) {
                if (a.getId() == id) dejaDansPanier++;
            }
            int restant = Math.max(article.getQuantite() - dejaDansPanier, 0);

            if (restant >= qte) {
                for (int i = 0; i < qte; i++) panier.add(article);
                params.add("ajout=" + qte);
            } else {
                params.add("epuise=" + restant);   // exemplaires encore ajoutables
            }
        }

        String url = retour + (params.isEmpty() ? "" : "?" + String.join("&", params));
        response.sendRedirect(url);
    }
}