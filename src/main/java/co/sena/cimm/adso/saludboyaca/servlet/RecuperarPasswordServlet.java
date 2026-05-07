package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.UsuarioDAO;
import co.sena.cimm.adso.saludboyaca.dto.Usuario;
import co.sena.cimm.adso.saludboyaca.util.OTPService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Locale;
import java.util.ResourceBundle;

/**
 * Flujo de recuperación de contraseña:
 *  GET  /recuperar-password              → muestra formulario de username
 *  POST /recuperar-password?paso=enviar  → busca usuario, envía OTP al correo
 *  GET  /recuperar-password?paso=codigo  → muestra formulario de código + nueva clave
 *  POST /recuperar-password?paso=cambiar → valida OTP y actualiza contraseña
 */
@WebServlet(name = "RecuperarPasswordServlet", urlPatterns = {"/recuperar-password"})
public class RecuperarPasswordServlet extends HttpServlet {

    private static final long OTP_EXPIRA_MS = 5 * 60 * 1000L; // 5 minutos

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String paso = req.getParameter("paso");
        if ("codigo".equals(paso)) {
            // Verificar que hay sesión de recuperación activa
            HttpSession s = req.getSession(false);
            if (s == null || s.getAttribute("recuperarUserId") == null) {
                resp.sendRedirect(req.getContextPath() + "/recuperar-password");
                return;
            }
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String paso = req.getParameter("paso");
        String lang = getLang(req);
        ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));

        if ("enviar".equals(paso)) {
            enviarOTP(req, resp, rb);
        } else if ("cambiar".equals(paso)) {
            cambiarPassword(req, resp, rb);
        } else {
            resp.sendRedirect(req.getContextPath() + "/recuperar-password");
        }
    }

    /** Paso 1: buscar usuario por username y enviar OTP al correo */
    private void enviarOTP(HttpServletRequest req, HttpServletResponse resp, ResourceBundle rb)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        if (username == null || username.trim().isEmpty()) {
            req.setAttribute("error", rb.getString("error.requerido"));
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
            return;
        }

        Usuario u = new UsuarioDAO().buscarPorUsername(username.trim());

        // Por seguridad: aunque no exista, mostramos el mismo mensaje
        // (no revelar si el usuario existe o no)
        if (u != null && u.getEmail() != null && !u.getEmail().isEmpty()) {
            String otp = OTPService.generarOTP();
            HttpSession s = req.getSession(true);
            s.setAttribute("recuperarUserId",    u.getId());
            s.setAttribute("recuperarOtp",       otp);
            s.setAttribute("recuperarTimestamp", System.currentTimeMillis());
            s.setAttribute("recuperarEmail",     u.getEmail());

            // Email HTML con el código
            String asunto = "Recuperación de contraseña — SaludBoyacá";
            String cuerpo = "Ha solicitado restablecer su contraseña en SaludBoyacá. " +
                            "Su código de verificación es: " + otp + " (válido 5 minutos).";
            try {
                OTPService.enviarOTP(u.getEmail(), otp, asunto, cuerpo);
            } catch (Exception ex) {
                System.err.println("Error enviando OTP recuperación: " + ex.getMessage());
            }
        }

        // Redirigir al paso de ingresar código (siempre, por seguridad)
        resp.sendRedirect(req.getContextPath() + "/recuperar-password?paso=codigo");
    }

    /** Paso 2: validar OTP e ingresar nueva contraseña */
    private void cambiarPassword(HttpServletRequest req, HttpServletResponse resp, ResourceBundle rb)
            throws ServletException, IOException {

        HttpSession s        = req.getSession(false);
        String codigoInput   = req.getParameter("otpCodigo");
        String nuevaPass     = req.getParameter("nuevaPassword");
        String confirmaPass  = req.getParameter("confirmaPassword");

        if (s == null || s.getAttribute("recuperarUserId") == null) {
            resp.sendRedirect(req.getContextPath() + "/recuperar-password");
            return;
        }

        int    userId    = (int)  s.getAttribute("recuperarUserId");
        String otpGuardado = (String) s.getAttribute("recuperarOtp");
        long   timestamp   = (Long)   s.getAttribute("recuperarTimestamp");
        boolean expirado   = (System.currentTimeMillis() - timestamp) > OTP_EXPIRA_MS;

        // Validar código
        if (expirado || !otpGuardado.equals(codigoInput != null ? codigoInput.trim() : "")) {
            req.setAttribute("error", "Código incorrecto o expirado. Solicite uno nuevo.");
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
            return;
        }

        // Validar que las contraseñas coincidan
        if (nuevaPass == null || nuevaPass.length() < 6) {
            req.setAttribute("error", "La contraseña debe tener al menos 6 caracteres.");
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
            return;
        }
        if (!nuevaPass.equals(confirmaPass)) {
            req.setAttribute("error", "Las contraseñas no coinciden.");
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
            return;
        }

        // Actualizar contraseña
        boolean ok = new UsuarioDAO().actualizarPassword(userId, nuevaPass);

        // Limpiar sesión de recuperación
        s.removeAttribute("recuperarUserId");
        s.removeAttribute("recuperarOtp");
        s.removeAttribute("recuperarTimestamp");
        s.removeAttribute("recuperarEmail");

        if (ok) {
            req.getSession().setAttribute("flash_success",
                "¡Contraseña actualizada! Ya puedes iniciar sesión.");
            resp.sendRedirect(req.getContextPath() + "/login");
        } else {
            req.setAttribute("error", rb.getString("error.servidor"));
            req.getRequestDispatcher("/views/recuperar_password.jsp").forward(req, resp);
        }
    }

    private String getLang(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        String l = s != null ? (String) s.getAttribute("lang") : null;
        return l != null ? l : "es";
    }
}
