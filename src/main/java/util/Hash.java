package util;

import java.security.MessageDigest;

public class Hash {


    public static String sha256(String texto) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(texto.getBytes("UTF-8"));

            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) {
                sb.append(String.format("%02x", b));
            }

            return sb.toString();

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static void main(String[] args) {
        String original = "admin123";
        String encriptado = Hash.sha256(original);
        System.out.println("Texto original: " + original);
        System.out.println("SHA-256: " + encriptado);
    }
}
