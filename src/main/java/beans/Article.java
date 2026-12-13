package beans;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class Article {
    private int id;
    private String nom;
    private double prix;
    private List<String> images = new ArrayList<>();
    private volatile int quantite;        // NOUVEAU : stock disponible
    private long retourStockLe = 0;       // NOUVEAU : 0 = jamais revenu en stock
    private String categorie = "";

    public String getCategorie() { return categorie; }
    public void setCategorie(String categorie) { this.categorie = categorie; }

    private static final long DUREE_BADGE = 7L * 24 * 3600 * 1000;   // 7 jours

    public Article() { }

    // Constructeur de l'Annexe 2 (conservé)
    public Article(int id, String nom, double prix) {
        this.id = id;
        this.nom = nom;
        this.prix = prix;
    }

    public Article(int id, String nom, double prix, String... images) {
        this(id, nom, prix);
        this.images = new ArrayList<>(Arrays.asList(images));
    }

    public int getId() { return id; }
    public String getNom() { return nom; }
    public double getPrix() { return prix; }
    public List<String> getImages() { return images; }
    public int getQuantite() { return quantite; }
    public long getRetourStockLe() { return retourStockLe; }

    public String getImage() {
        return images.isEmpty() ? "images/placeholder.svg" : images.get(0);
    }

    // Vrai si le produit est revenu en stock il y a moins de 7 jours
    public boolean isRetourEnStock() {
        return quantite > 0 && retourStockLe > 0
               && System.currentTimeMillis() - retourStockLe < DUREE_BADGE;
    }

    public void setId(int id) { this.id = id; }
    public void setNom(String nom) { this.nom = nom; }
    public void setPrix(double prix) { this.prix = prix; }
    public void setImages(List<String> images) { this.images = images; }
    public void setQuantite(int quantite) { this.quantite = quantite; }
    public void setRetourStockLe(long retourStockLe) { this.retourStockLe = retourStockLe; }
}