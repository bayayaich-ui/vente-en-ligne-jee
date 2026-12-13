package utils;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.regex.Pattern;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.Part;
import beans.Catalogue;

public class ArticleForm {

    // Valeurs brutes (pour réafficher le formulaire en cas d'erreur)
    public String nomSaisi = "";
    public String prixSaisi = "";
    public String quantiteSaisie = "";
    public String categorie = "";
    public String imagesSaisies = "";

    // Valeurs validées
    public String nom;
    public double prix;
    public int quantite;
    public List<String> images = new ArrayList<>();
    public String erreur;   // null si tout est correct

    // Chemin autorisé : "images/xxx.jpg" ou une URL http(s)
    private static final Pattern CHEMIN =
            Pattern.compile("^(images/[A-Za-z0-9_\\-./]+|https?://\\S+)$");
    private static final Set<String> EXTENSIONS = Set.of("jpg", "jpeg", "png", "webp", "gif");

    public static ArticleForm lire(HttpServletRequest req, ServletContext ctx)
            throws IOException, ServletException {

        ArticleForm f = new ArticleForm();
        f.nomSaisi = nz(req.getParameter("nom")).trim();
        f.prixSaisi = nz(req.getParameter("prix")).trim();
        f.quantiteSaisie = nz(req.getParameter("quantite")).trim();
        f.categorie = nz(req.getParameter("categorie")).trim();
        f.imagesSaisies = nz(req.getParameter("images"));

        // 1) Nom
        if (f.nomSaisi.isEmpty()) { f.erreur = "Le nom du produit est obligatoire."; return f; }
        f.nom = f.nomSaisi;

        // 2) Prix
        try {
            f.prix = Double.parseDouble(f.prixSaisi.replace(',', '.'));
        } catch (NumberFormatException e) {
            f.erreur = "Le prix est invalide."; return f;
        }
        if (f.prix <= 0) { f.erreur = "Le prix doit être supérieur à 0."; return f; }

        // 3) Quantité en stock
        try {
            f.quantite = Integer.parseInt(f.quantiteSaisie);
        } catch (NumberFormatException e) {
            f.erreur = "La quantité est invalide."; return f;
        }
        if (f.quantite < 0) { f.erreur = "La quantité ne peut pas être négative."; return f; }

        // 4) Catégorie
        if (!Catalogue.CATEGORIES.contains(f.categorie)) {
            f.erreur = "Choisis une catégorie valide."; return f;
        }

        // 5) Chemins d'images saisis (un par ligne)
        for (String ligne : f.imagesSaisies.split("\\r?\\n")) {
            String c = ligne.trim();
            if (c.isEmpty()) continue;
            if (c.contains("..") || !CHEMIN.matcher(c).matches()) {
                f.erreur = "Chemin d'image invalide : " + c; return f;
            }
            f.images.add(c);
        }

        // 6) Fichiers envoyés (champ "fichiers", plusieurs possibles)
        Path dossier = Paths.get(ctx.getRealPath("/images"));
        Files.createDirectories(dossier);
        for (Part p : req.getParts()) {
            if (!"fichiers".equals(p.getName()) || p.getSize() == 0) continue;
            String original = p.getSubmittedFileName();
            String ext = "";
            if (original != null && original.lastIndexOf('.') >= 0) {
                ext = original.substring(original.lastIndexOf('.') + 1).toLowerCase();
            }
            if (!EXTENSIONS.contains(ext)) {
                f.erreur = "Format d'image non accepté (jpg, png, webp ou gif)."; return f;
            }
            String nomFichier = UUID.randomUUID() + "." + ext;   // nom unique
            try (InputStream in = p.getInputStream()) {
                Files.copy(in, dossier.resolve(nomFichier));
            }
            f.images.add("images/" + nomFichier);
        }

        // 7) Au moins une image
        if (f.images.isEmpty()) {
            f.erreur = "Ajoute au moins une image (fichier ou chemin).";
        }
        return f;
    }

    private static String nz(String s) { return s == null ? "" : s; }
}