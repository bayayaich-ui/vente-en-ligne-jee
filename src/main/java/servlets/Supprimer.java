package servlets;

import java.io.IOException;
import java.util.Vector;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Article;

@WebServlet("/Supprimer")
public class Supprimer extends HttpServlet {

    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean tout = "1".equals(request.getParameter("tout"));

            if (panier != null) {
                if (tout) {
                    panier.removeIf(a -> a.getId() == id);
                } else {
                    for (int i = 0; i < panier.size(); i++) {
                        if (panier.get(i).getId() == id) { panier.remove(i); break; }
                    }
                }
            }
        } catch (NumberFormatException e) {
            // paramètre invalide : rien à supprimer
        }
        response.sendRedirect("afficherPanier.jsp");
    }
}