package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Catalogue;
import utils.ArticleForm;

@WebServlet("/ModifierArticle")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 25 * 1024 * 1024)
public class ModifierArticle extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        int id;
        try {
            id = Integer.parseInt(request.getParameter("id"));
        } catch (NumberFormatException e) {
            response.sendRedirect("adminProduits.jsp?msg=introuvable");
            return;
        }

        ArticleForm f = ArticleForm.lire(request, getServletContext());
        if (f.erreur != null) {
            request.setAttribute("f", f);
            request.getRequestDispatcher("formArticle.jsp").forward(request, response);
            return;
        }

        boolean ok = Catalogue.modifier(id, f.nom, f.prix, f.quantite, f.categorie, f.images);
        response.sendRedirect("adminProduits.jsp?msg=" + (ok ? "modifie" : "introuvable"));
    }
}