package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import beans.Catalogue;
import utils.ArticleForm;

@WebServlet("/AjouterArticle")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 25 * 1024 * 1024)
public class AjouterArticle extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        ArticleForm f = ArticleForm.lire(request, getServletContext());

        if (f.erreur != null) {                       // erreur : on réaffiche le formulaire
            request.setAttribute("f", f);
            request.getRequestDispatcher("formArticle.jsp").forward(request, response);
            return;
        }
        Catalogue.ajouter(f.nom, f.prix, f.quantite, f.categorie, f.images);
        response.sendRedirect("adminProduits.jsp?msg=ajoute");
    }
}