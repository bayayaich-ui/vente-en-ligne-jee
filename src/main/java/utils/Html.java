package utils;

public class Html {

    // Remplace les caractères spéciaux HTML par leurs entités
    public static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
 // Encode une valeur pour une URL (accents et espaces)
    public static String enc(String s) {
        try {
            return java.net.URLEncoder.encode(s == null ? "" : s, "UTF-8");
        } catch (java.io.UnsupportedEncodingException e) {
            return "";
        }
    }

    // Construit "?cat=Verres&q=carafe&tri=prix_asc" (seulement les paramètres non vides)
    public static String qs(String cat, String q, String tri) {
        StringBuilder sb = new StringBuilder();
        if (cat != null && !cat.isEmpty()) sb.append("&cat=").append(enc(cat));
        if (q != null && !q.isEmpty())     sb.append("&q=").append(enc(q));
        if (tri != null && !tri.isEmpty()) sb.append("&tri=").append(enc(tri));
        return sb.length() == 0 ? "" : "?" + sb.substring(1);
    }
}