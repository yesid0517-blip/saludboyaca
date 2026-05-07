package co.sena.cimm.adso.saludboyaca.util;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.security.SecureRandom;
import java.time.Instant;
import java.util.Properties;

public class OTPService {

    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final int SMTP_PORT = 443;
    private static final String EMAIL_REMIT = "saludboyaca1@gmail.com";
    private static final String EMAIL_PASS =
    System.getenv("EMAIL_PASS") != null
    ? System.getenv("EMAIL_PASS")
    : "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";
    private static final int OTP_LONGITUD = 6;
    private static final long OTP_EXPIRA_MS = 5 * 60 * 1000;

    public static String generarOTP() {
        SecureRandom rnd = new SecureRandom();
        StringBuilder sb = new StringBuilder(OTP_LONGITUD);
        for (int i = 0; i < OTP_LONGITUD; i++) {
            sb.append(rnd.nextInt(10));
        }
        return sb.toString();
    }

    public static boolean esValido(String ingresado, String guardado, long timestamp) {
        if (ingresado == null || guardado == null) {
            return false;
        }
        long ahora = Instant.now().toEpochMilli();
        boolean noExpirado = (ahora - timestamp) <= OTP_EXPIRA_MS;
        boolean coincide = ingresado.trim().equals(guardado);
        return noExpirado && coincide;
    }

    public static void enviarOTP(String destinatario, String codigoOTP,
                              String asunto, String cuerpo)
        throws MessagingException {
    try {
        String jsonBody = "{"
            + "\"personalizations\":[{\"to\":[{\"email\":\"" + destinatario + "\"}]}],"
            + "\"from\":{\"email\":\"saludboyaca1@gmail.com\"},"
            + "\"subject\":\"" + asunto + "\","
            + "\"content\":[{\"type\":\"text/plain\",\"value\":\"" + cuerpo + "\"}]"
            + "}";

        java.net.URL url = new java.net.URL("https://api.sendgrid.com/v3/mail/send");
        java.net.HttpURLConnection conn = (java.net.HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Authorization", "Bearer " + EMAIL_PASS);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);
        conn.getOutputStream().write(jsonBody.getBytes("UTF-8"));
        int code = conn.getResponseCode();
        if (code != 202) {
            throw new MessagingException("SendGrid error: " + code);
        }
    } catch (Exception ex) {
        throw new MessagingException("Error enviando OTP: " + ex.getMessage());
    }
}
}
