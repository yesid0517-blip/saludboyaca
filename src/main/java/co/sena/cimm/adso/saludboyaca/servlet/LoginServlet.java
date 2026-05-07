package co.sena.cimm.adso.saludboyaca.servlet;
import co.sena.cimm.adso.saludboyaca.dao.UsuarioDAO;
import co.sena.cimm.adso.saludboyaca.dto.Usuario;
import co.sena.cimm.adso.saludboyaca.util.OTPService;
import jakarta.mail.MessagingException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.text.MessageFormat;
import java.time.Instant;
import java.util.Locale;
import java.util.ResourceBundle;
public class LoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/login.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        UsuarioDAO dao = new UsuarioDAO();
        Usuario usuario = dao.validarLogin(username, password);
        if (usuario != null) {
            String otp       = OTPService.generarOTP();
            long   timestamp = Instant.now().toEpochMilli();
            HttpSession session = request.getSession();
            session.setAttribute("usuario",       usuario);
            session.setAttribute("usuarioId",     usuario.getId());
            session.setAttribute("usuarioNombre", usuario.getNombreCompleto());
            session.setAttribute("usuarioRol",    usuario.getRol());
            session.setAttribute("otpCodigo",     otp);
            session.setAttribute("otpTimestamp",  timestamp);
            session.setAttribute("otpEmail",      usuario.getEmail());
            session.setAttribute("otpVerificado", false);
            String lang = (String) session.getAttribute("lang");
            if (lang == null) lang = "es";
            ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));
            String asunto = rb.getString("otp.email.asunto");
            String cuerpo = MessageFormat.format(rb.getString("otp.email.cuerpo"), otp);
            try {
                OTPService.enviarOTP(usuario.getEmail(), otp, asunto, cuerpo);
            } catch (MessagingException ex) {
                System.err.println("Error enviando OTP: " + ex.getMessage());
            }
            response.sendRedirect(request.getContextPath() + "/otp");
        } else {
            HttpSession session = request.getSession();
            String lang = (String) session.getAttribute("lang");
            if (lang == null) lang = "es";
            ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));
            request.setAttribute("error", rb.getString("login.error.credenciales"));
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
        }
    }
}