package beans;

import java.util.Vector;

public class Commande {
    private String nom;
    private String prenom;
    private String tel;
    private String adresse;
    private Vector<Article> achats;

    public Commande() { }

    public Commande(String nom, String prenom, String tel, String adresse, Vector<Article> achats) {
        this.nom = nom;
        this.prenom = prenom;
        this.tel = tel;
        this.adresse = adresse;
        this.achats = achats;
    }

    public String getNom() { return nom; }
    public String getPrenom() { return prenom; }
    public String getTel() { return tel; }
    public String getAdresse() { return adresse; }
    public Vector<Article> getAchats() { return achats; }

    public void setNom(String nom) { this.nom = nom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public void setTel(String tel) { this.tel = tel; }
    public void setAdresse(String adresse) { this.adresse = adresse; }
    public void setAchats(Vector<Article> achats) { this.achats = achats; }

    // Montant total de la commande
    public double getTotal() {
        double total = 0;
        if (achats != null) {
            for (Article a : achats) total += a.getPrix();
        }
        return total;
    }
}