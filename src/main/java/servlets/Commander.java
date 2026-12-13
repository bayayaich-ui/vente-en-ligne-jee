package servlets;

import java.io.IOException;
import java.util.Vector;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Article;
import beans.Commande;

@WebServlet("/Commander")
public class Commander extends HttpServlet {

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");              // accents dans le formulaire
        HttpSession session = request.getSession();
        ServletContext application = getServletContext();   // récupération de l'application

        Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
        if (panier == null || panier.isEmpty()) {
            response.sendRedirect("afficherPanier.jsp");
            return;
        }

        String nom     = valeur(request, "nom");
        String prenom  = valeur(request, "prenom");
        String tel     = valeur(request, "tel");
        String adresse = valeur(request, "adresse");

        if (nom.isEmpty() || prenom.isEmpty() || tel.isEmpty() || adresse.isEmpty()) {
            request.setAttribute("erreur", "Tous les champs sont obligatoires.");
            request.getRequestDispatcher("formulaire.jsp").forward(request, response);
            return;
        }
     // Vérification et décrémentation du stock (atomique)
        String erreurStock = beans.Catalogue.reserver(panier);
        if (erreurStock != null) {
            request.setAttribute("erreur", erreurStock);
            request.getRequestDispatcher("formulaire.jsp").forward(request, response);
            return;
        }
        // On copie le panier : la commande garde ses articles même si le panier est vidé
        Commande commande = new Commande(nom, prenom, tel, adresse, new Vector<>(panier));

        // Liste partagée entre tous les utilisateurs : accès synchronisé
        synchronized (application) {
            Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");
            if (commandes == null) {
                commandes = new Vector<>();
                application.setAttribute("commandes", commandes);
            }
            commandes.add(commande);
        }

        session.removeAttribute("panier");                  // le panier est vidé
        request.setAttribute("commande", commande);
        request.getRequestDispatcher("confirmation.jsp").forward(request, response);
    }

    private String valeur(HttpServletRequest request, String champ) {
        String v = request.getParameter(champ);
        return v == null ? "" : v.trim();
    }
}