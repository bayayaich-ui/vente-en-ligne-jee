package beans;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.text.Normalizer;
import java.util.Comparator;

public class Catalogue {

    // Liste des catégories : modifie-la ici pour en ajouter ou en retirer
    public static final List<String> CATEGORIES = List.of("Assiettes", "Verres", "Bols", "Tasses", "Plats");

    private static final List<Article> ARTICLES = new CopyOnWriteArrayList<>();
    private static int prochainId = 1;

    static {
        ajouter("Assiette plate en porcelaine (27 cm)", 8.500, 12, "Assiettes",
                List.of("images/AssiettePlate.jpg", "images/AssiettePlate2.jpg"));
        ajouter("Assiette creuse en porcelaine", 9.000, 8, "Assiettes", List.of("images/Creuse.jpg","images/creuse2.jpg"));
        ajouter("Assiette à dessert", 6.500, 15, "Assiettes",
                List.of("images/dessert.jpg"));
        ajouter("Bol à soupe", 7.000, 6, "Bols", List.of("images/soupe.jpg","images/soupe2.jpg"));
        ajouter("Tasse à café avec soucoupe", 11.000, 10, "Tasses",
                List.of("images/cafe.jpg", "images/cafe2.jpg"));
        ajouter("Mug en céramique", 9.500, 3, "Tasses", List.of("images/mug.jpg"));
        ajouter("Théière en porcelaine", 38.000, 0, "Tasses",
                List.of("images/thejpg.jpg"));
        ajouter("Plat de service ovale", 24.500, 5, "Plats", List.of("images/ova.jpg"));
        ajouter("Saladier en verre", 19.000, 7, "Bols",
                List.of("images/salad.jpg"));
        ajouter("Set de 6 verres à eau", 27.000, 9, "Verres",
                List.of("images/eau.jpg"));
        ajouter("Carafe en verre", 16.500, 4, "Verres", List.of("images/caraf.jpg"));
        ajouter("Plat à couscous (gasaa)", 45.000, 2, "Plats",
                List.of("images/cos.jpg"));
    }

    public static List<Article> getArticles() { return new ArrayList<>(ARTICLES); }

    // Articles d'une catégorie ("" ou catégorie inconnue = tous)
    public static List<Article> getArticles(String categorie) {
        if (categorie == null || !CATEGORIES.contains(categorie)) return getArticles();
        List<Article> res = new ArrayList<>();
        for (Article a : ARTICLES) {
            if (categorie.equals(a.getCategorie())) res.add(a);
        }
        return res;
    }

    public static Article getById(int id) {
        for (Article a : ARTICLES) {
            if (a.getId() == id) return a;
        }
        return null;
    }

    public static synchronized Article ajouter(String nom, double prix, int quantite,
                                               String categorie, List<String> images) {
        Article a = new Article(prochainId++, nom, prix, images.toArray(new String[0]));
        a.setQuantite(quantite);
        a.setCategorie(categorie);
        ARTICLES.add(a);
        return a;
    }

 // Filtre par catégorie et mot-clé, puis trie par prix.
 // tri : "prix_asc", "prix_desc" ou autre (ordre d'origine)
 public static List<Article> rechercher(String categorie, String q, String tri) {
     List<Article> res = getArticles(categorie);      // copie modifiable
     String mot = normaliser(q);
     if (!mot.isEmpty()) {
         res.removeIf(a -> !(normaliser(a.getNom()).contains(mot)
                          || normaliser(a.getCategorie()).contains(mot)));
     }
     if ("prix_asc".equals(tri)) {
         res.sort(Comparator.comparingDouble(Article::getPrix));
     } else if ("prix_desc".equals(tri)) {
         res.sort(Comparator.comparingDouble(Article::getPrix).reversed());
     }
     return res;
 }

 // Minuscules et sans accents : "Théière" est trouvée avec "theiere"
 private static String normaliser(String s) {
     if (s == null) return "";
     return Normalizer.normalize(s, Normalizer.Form.NFD)
                      .replaceAll("\\p{M}", "").toLowerCase().trim();
 }
    public static synchronized boolean modifier(int id, String nom, double prix, int quantite,
                                                String categorie, List<String> images) {
        for (int i = 0; i < ARTICLES.size(); i++) {
            Article ancien = ARTICLES.get(i);
            if (ancien.getId() == id) {
                Article n = new Article(id, nom, prix, images.toArray(new String[0]));
                n.setQuantite(quantite);
                n.setCategorie(categorie);
                if (ancien.getQuantite() == 0 && quantite > 0) {
                    n.setRetourStockLe(System.currentTimeMillis());
                } else {
                    n.setRetourStockLe(ancien.getRetourStockLe());
                }
                ARTICLES.set(i, n);
                return true;
            }
        }
        return false;
    }

    public static synchronized boolean supprimer(int id) {
        return ARTICLES.removeIf(a -> a.getId() == id);
    }

    public static synchronized String reserver(List<Article> panier) {
        Map<Integer, Integer> demande = new HashMap<>();
        for (Article a : panier) demande.merge(a.getId(), 1, Integer::sum);

        for (Map.Entry<Integer, Integer> e : demande.entrySet()) {
            Article courant = getById(e.getKey());
            if (courant == null) {
                return "Un article de votre panier n'est plus disponible. Retirez-le puis réessayez.";
            }
            if (courant.getQuantite() < e.getValue()) {
                return "Stock insuffisant pour « " + courant.getNom() + " » (disponible : "
                        + courant.getQuantite() + ", dans votre panier : " + e.getValue() + ").";
            }
        }
        for (Map.Entry<Integer, Integer> e : demande.entrySet()) {
            Article courant = getById(e.getKey());
            courant.setQuantite(courant.getQuantite() - e.getValue());
        }
        return null;
    }
}