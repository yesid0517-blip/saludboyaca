package co.sena.cimm.adso.saludboyaca.util;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.util.Base64;
import java.util.Random;
import javax.imageio.ImageIO;

/**
 * Generador de CAPTCHA gráfico.
 * SOLO se usa en el módulo de consulta pública (/consulta-cita).
 * En el login se usa OTP — aquí no hay cuenta de usuario ni correo.
 */
public class CaptchaGenerator {

    private static final int ANCHO  = 160;
    private static final int ALTO   = 50;
    private static final int LARGO  = 6; // caracteres del CAPTCHA

    private static final String CARACTERES = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
    // Se omiten: I, O, 0, 1 — fáciles de confundir visualmente

    /**
     * Genera un texto aleatorio de 6 caracteres para el CAPTCHA.
     */
    public static String generarTexto() {
        Random rnd = new Random();
        StringBuilder sb = new StringBuilder(LARGO);
        for (int i = 0; i < LARGO; i++) {
            sb.append(CARACTERES.charAt(rnd.nextInt(CARACTERES.length())));
        }
        return sb.toString();
    }

    /**
     * Genera la imagen del CAPTCHA como String Base64.
     * El JSP la muestra con: <img src="data:image/png;base64,${captchaImage}">
     */
    public static String generarImagenBase64(String texto) {
        try {
            BufferedImage imagen = new BufferedImage(ANCHO, ALTO, BufferedImage.TYPE_INT_RGB);
            Graphics2D g = imagen.createGraphics();

            // Activar antialiasing para mejor calidad visual
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            // Fondo degradado suave
            GradientPaint fondo = new GradientPaint(0, 0, new Color(234, 240, 247),
                                                     ANCHO, ALTO, new Color(214, 228, 242));
            g.setPaint(fondo);
            g.fillRect(0, 0, ANCHO, ALTO);

            // Líneas de ruido para dificultar lectura automática
            g.setStroke(new BasicStroke(1.0f));
            Random rnd = new Random();
            for (int i = 0; i < 6; i++) {
                g.setColor(new Color(150 + rnd.nextInt(80),
                                     150 + rnd.nextInt(80),
                                     150 + rnd.nextInt(80)));
                g.drawLine(rnd.nextInt(ANCHO), rnd.nextInt(ALTO),
                           rnd.nextInt(ANCHO), rnd.nextInt(ALTO));
            }

            // Puntos de ruido
            for (int i = 0; i < 40; i++) {
                g.setColor(new Color(rnd.nextInt(200), rnd.nextInt(200), rnd.nextInt(200)));
                g.fillOval(rnd.nextInt(ANCHO), rnd.nextInt(ALTO), 2, 2);
            }

            // Texto del CAPTCHA con ligera variación de posición y rotación
            Font fuente = new Font("Arial", Font.BOLD, 26);
            g.setFont(fuente);
            int x = 10;
            for (char c : texto.toCharArray()) {
                // Alternar colores entre azul oscuro y verde SENA
                g.setColor(rnd.nextBoolean()
                    ? new Color(26, 82, 118)   // azul primario
                    : new Color(39, 80, 11));   // verde oscuro

                // Rotación aleatoria leve por carácter
                double angulo = (rnd.nextDouble() - 0.5) * 0.3;
                g.rotate(angulo, x + 10, ALTO / 2);
                g.drawString(String.valueOf(c), x, ALTO - 12);
                g.rotate(-angulo, x + 10, ALTO / 2);
                x += 23;
            }

            g.dispose();

            // Convertir imagen a Base64
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ImageIO.write(imagen, "png", baos);
            return Base64.getEncoder().encodeToString(baos.toByteArray());

        } catch (Exception ex) {
            System.err.println("Error generando CAPTCHA: " + ex.getMessage());
            return "";
        }
    }

    /**
     * Valida el CAPTCHA — insensible a mayúsculas/minúsculas.
     */
    public static boolean validar(String ingresado, String real) {
        if (ingresado == null || real == null) return false;
        return ingresado.trim().equalsIgnoreCase(real.trim());
    }
}