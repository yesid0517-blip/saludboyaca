package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.CitaDAO;
import co.sena.cimm.adso.saludboyaca.dao.EspecialidadDAO;
import co.sena.cimm.adso.saludboyaca.dao.PacienteDAO;
import co.sena.cimm.adso.saludboyaca.dao.UsuarioDAO;
import co.sena.cimm.adso.saludboyaca.dto.Cita;
import co.sena.cimm.adso.saludboyaca.util.PDFGenerator;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;

/**
 * Servlet CRUD para citas médicas.
 * 
 * GET  /citas                        → listar todas
 * GET  /citas?accion=nueva           → mostrar formulario
 * GET  /citas?accion=cambiarEstado&id=3&estado=CONFIRMADA → cambiar estado
 * GET  /citas?accion=eliminar&id=3   → eliminar (solo RECEPCIONISTA)
 * POST /citas                        → guardar nueva cita
 */
public class CitaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rol    = (String) session.getAttribute("usuarioRol");
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "nueva":
                // ENFERMERO solo puede ver
                if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }
                mostrarFormulario(request, response);
                break;

            case "cambiarEstado":
                cambiarEstado(request, response, rol);
                break;

            case "eliminar":
                // Solo RECEPCIONISTA puede eliminar citas
                if (!"RECEPCIONISTA".equals(rol)) { accesoDenegado(request, response); return; }
                eliminarCita(request, response);
                break;
            case "descargarPDF":
                descargarPDF(request, response);
                break;

            default:
                listarCitas(request, response, rol, session);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");

        if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }

        String lang = (String) session.getAttribute("lang");
        if (lang == null) lang = "es";
        ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));

        try {
            int    idPaciente     = Integer.parseInt(request.getParameter("idPaciente"));
            int    idMedico       = Integer.parseInt(request.getParameter("idMedico"));
            int    idEspecialidad = Integer.parseInt(request.getParameter("idEspecialidad"));
            Date   fechaCita      = Date.valueOf(request.getParameter("fechaCita"));
            Time   horaCita       = Time.valueOf(request.getParameter("horaCita") + ":00");
            String motivo         = request.getParameter("motivo");
            int    idRegistrador  = (int) session.getAttribute("usuarioId");

            CitaDAO dao = new CitaDAO();

            // ── Validar disponibilidad antes de insertar ───────────
            // Esta es la lógica más importante del módulo de citas.
            // Si el médico ya tiene una cita en esa fecha y hora, no se puede agendar.
            if (!dao.estaDisponible(idMedico, fechaCita, horaCita)) {
                request.setAttribute("error", rb.getString("cita.no.disponible"));
                mostrarFormulario(request, response);
                return;
            }

            Cita cita = new Cita();
            cita.setIdPaciente(idPaciente);
            cita.setIdMedico(idMedico);
            cita.setIdEspecialidad(idEspecialidad);
            cita.setFechaCita(fechaCita);
            cita.setHoraCita(horaCita);
            cita.setMotivo(motivo);
            cita.setIdRegistradoPor(idRegistrador);

            boolean ok = dao.insertar(cita);
            session.setAttribute(ok ? "mensaje" : "error",
                ok ? "Cita programada correctamente"
                   : rb.getString("error.servidor"));

        } catch (Exception ex) {
            session.setAttribute("error", "Error al procesar la cita: " + ex.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/citas");
    }

    // ── Métodos privados ───────────────────────────────────────────

    private void listarCitas(HttpServletRequest request, HttpServletResponse response,
                              String rol, HttpSession session)
            throws ServletException, IOException {

        CitaDAO dao = new CitaDAO();
        List<Cita> citas;

        // MEDICO solo ve sus propias citas — RECEPCIONISTA y ENFERMERO ven todas
        if ("MEDICO".equals(rol)) {
            int idMedico = (int) session.getAttribute("usuarioId");
            citas = dao.listarPorMedico(idMedico);
        } else {
            citas = dao.listarTodas();
        }

        request.setAttribute("citas", citas);

        // Leer y limpiar mensajes flash
        if (session.getAttribute("mensaje") != null) {
            request.setAttribute("mensaje", session.getAttribute("mensaje"));
            session.removeAttribute("mensaje");
        }
        if (session.getAttribute("error") != null) {
            request.setAttribute("error", session.getAttribute("error"));
            session.removeAttribute("error");
        }

        request.getRequestDispatcher("/views/citas/lista.jsp").forward(request, response);
    }

    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Cargar listas para los selects del formulario
        request.setAttribute("pacientes",     new PacienteDAO().listarTodos());
        request.setAttribute("medicos",       new UsuarioDAO().listarMedicos());
        request.setAttribute("especialidades",new EspecialidadDAO().listarTodas());
        request.getRequestDispatcher("/views/citas/formulario.jsp").forward(request, response);
    }

    private void cambiarEstado(HttpServletRequest request, HttpServletResponse response,
                                String rol)
            throws ServletException, IOException {
        int    id     = Integer.parseInt(request.getParameter("id"));
        String estado = request.getParameter("estado");

        // ENFERMERO no puede cambiar estados
        if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }

        // Validar que el estado sea uno de los permitidos
        if (!estado.matches("PROGRAMADA|CONFIRMADA|ATENDIDA|CANCELADA")) {
            request.getSession().setAttribute("error", "Estado no válido");
            response.sendRedirect(request.getContextPath() + "/citas");
            return;
        }

        boolean ok = new CitaDAO().cambiarEstado(id, estado);
        request.getSession().setAttribute(ok ? "mensaje" : "error",
            ok ? "Estado actualizado correctamente" : "Error al actualizar el estado");

        response.sendRedirect(request.getContextPath() + "/citas");
    }

    private void eliminarCita(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean ok = new CitaDAO().eliminar(id);
        request.getSession().setAttribute(ok ? "mensaje" : "error",
            ok ? "Cita eliminada correctamente" : "Error al eliminar la cita");
        response.sendRedirect(request.getContextPath() + "/citas");
    }

    private void accesoDenegado(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lang = (String) request.getSession().getAttribute("lang");
        if (lang == null) lang = "es";
        ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));
        request.getSession().setAttribute("error", rb.getString("error.acceso"));
        response.sendRedirect(request.getContextPath() + "/citas");
    }

    private void descargarPDF(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    int id = Integer.parseInt(request.getParameter("id"));
    Cita cita = new CitaDAO().buscarPorId(id);

    if (cita == null) {
        response.sendRedirect(request.getContextPath() + "/citas");
        return;
    }

    try {
        PDFGenerator.generarComprobante(response, cita);
    } catch (Exception ex) {
        System.err.println("Error generando PDF: " + ex.getMessage());
        response.sendRedirect(request.getContextPath() + "/citas");
    }
}
}