package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.CitaDAO;
import co.sena.cimm.adso.saludboyaca.dao.PacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Servlet del panel principal. Carga estadísticas según el rol del usuario: -
 * MEDICO: ve estadísticas de sus propias citas - RECEPCIONISTA y ENFERMERO: ven
 * estadísticas globales
 */
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");
        int idUsuario = (int) session.getAttribute("usuarioId");

        CitaDAO citaDAO = new CitaDAO();
        PacienteDAO pacDAO = new PacienteDAO();

        int citasHoy, citasPendientes, citasMes;
        int totalPacientes = pacDAO.contarTotal();

// MÉDICO ve solo sus estadísticas
// RECEPCIONISTA y ENFERMERO ven estadísticas globales
        if ("MEDICO".equals(rol)) {
            citasHoy = citaDAO.contarHoyPorMedico(idUsuario);
            citasPendientes = citaDAO.contarPendientesPorMedico(idUsuario);
            citasMes = citaDAO.contarMesPorMedico(idUsuario);
        } else {
            citasHoy = citaDAO.contarHoy();
            citasPendientes = citaDAO.contarPendientes();
            citasMes = citaDAO.contarMes();
        }

        request.setAttribute("citasHoy", citasHoy);
        request.setAttribute("citasPendientes", citasPendientes);
        request.setAttribute("citasMes", citasMes);
        request.setAttribute("totalPacientes", totalPacientes);
        // Próximas citas según rol
        // MEDICO solo ve las suyas — los demás ven todas
        if ("MEDICO".equals(rol)) {
            request.setAttribute("proximasCitas", citaDAO.listarPorMedico(idUsuario));
        } else {
            request.setAttribute("proximasCitas", citaDAO.listarTodas());
        }

        request.getRequestDispatcher("/views/dashboard.jsp").forward(request, response);
    }
}
