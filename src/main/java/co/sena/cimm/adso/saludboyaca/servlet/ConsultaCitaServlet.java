package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.CitaDAO;
import co.sena.cimm.adso.saludboyaca.dto.Cita;
import co.sena.cimm.adso.saludboyaca.util.CaptchaGenerator;
import co.sena.cimm.adso.saludboyaca.util.PDFGenerator;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;

public class ConsultaCitaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if ("pdf".equals(accion)) {
            descargarPDF(request, response);
            return;
        }
        // GET: generar CAPTCHA y mostrarlo
        generarCaptcha(request);
        request.getRequestDispatcher("/views/consulta_cita.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String lang = (String) session.getAttribute("lang");
        if (lang == null) lang = "es";
        ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));

        // ── CRÍTICO: leer el captcha guardado ANTES de regenerar
        String captchaReal      = (String) session.getAttribute("captchaTexto");
        String captchaIngresado = request.getParameter("captcha");

        // Regenerar CAPTCHA para el siguiente intento (DESPUÉS de leer el actual)
        generarCaptcha(request);

        // Validar CAPTCHA
        if (!CaptchaGenerator.validar(captchaIngresado, captchaReal)) {
            request.setAttribute("error", rb.getString("consulta.captcha.error"));
            request.getRequestDispatcher("/views/consulta_cita.jsp").forward(request, response);
            return;
        }

        // Validar documento
        String documento = request.getParameter("documento");
        if (documento == null || documento.trim().isEmpty()) {
            request.setAttribute("error", rb.getString("error.requerido"));
            request.getRequestDispatcher("/views/consulta_cita.jsp").forward(request, response);
            return;
        }
        documento = documento.trim();

        // Buscar citas — solo PROGRAMADA y CONFIRMADA (ya filtrado en CitaDAO)
        List<Cita> citas = new CitaDAO().listarPorDocumentoPaciente(documento);

        request.setAttribute("consultaRealizada", true);
        // Pasar el documento como atributo (no param) para que se mantenga en el JSP
        request.setAttribute("documentoBuscado", documento);

        if (citas.isEmpty()) {
            request.setAttribute("error", rb.getString("consulta.no.encontrado"));
            request.getRequestDispatcher("/views/consulta_cita.jsp").forward(request, response);
            return;
        }

        request.setAttribute("citas", citas);
        request.getRequestDispatcher("/views/consulta_cita.jsp").forward(request, response);
    }

    /** Genera CAPTCHA, lo guarda en sesión Y en request para el JSP actual */
    private void generarCaptcha(HttpServletRequest request) {
        String texto  = CaptchaGenerator.generarTexto();
        String imagen = CaptchaGenerator.generarImagenBase64(texto);
        HttpSession session = request.getSession();
        session.setAttribute("captchaTexto", texto);   // para validar en próximo POST
        request.setAttribute("captchaImagen", imagen); // para mostrar en el JSP
    }

    private void descargarPDF(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Cita cita = new CitaDAO().buscarPorId(id);
            if (cita == null) {
                response.sendRedirect(request.getContextPath() + "/consulta-cita");
                return;
            }
            PDFGenerator.generarComprobante(response, cita);
        } catch (Exception ex) {
            System.err.println("Error generando PDF: " + ex.getMessage());
            response.sendRedirect(request.getContextPath() + "/consulta-cita");
        }
    }
}
