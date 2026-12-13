package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Catalogue;

@WebServlet("/SupprimerArticle")
public class SupprimerArticle extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean ok = Catalogue.supprimer(id);
            response.sendRedirect("adminProduits.jsp?msg=" + (ok ? "supprime" : "introuvable"));
        } catch (NumberFormatException e) {
            response.sendRedirect("adminProduits.jsp?msg=introuvable");
        }
    }
}