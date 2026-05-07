package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.PacienteDAO;
import co.sena.cimm.adso.saludboyaca.dto.Paciente;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;

public class PacienteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "nuevo":
                if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }
                mostrarFormulario(request, response, null);
                break;
            case "editar":
                if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }
                cargarParaEditar(request, response);
                break;
            case "eliminar":
                if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }
                eliminarPaciente(request, response);
                break;
            default:
                listarPacientes(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");
        if ("ENFERMERO".equals(rol)) { accesoDenegado(request, response); return; }

        String idStr     = request.getParameter("id");
        String nombres   = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String documento = request.getParameter("documento");
        String fechaStr  = request.getParameter("fechaNacimiento");
        String telefono  = request.getParameter("telefono");
        String email     = request.getParameter("email");
        String eps       = request.getParameter("eps");
        String vereda    = request.getParameter("veredaBarrio");

        Paciente p = new Paciente();
        p.setNombres(nombres);
        p.setApellidos(apellidos);
        p.setDocumento(documento);
        p.setFechaNacimiento(Date.valueOf(fechaStr));
        p.setTelefono(telefono);
        p.setEmail(email);
        p.setEps(eps);
        p.setVeredaBarrio(vereda);

        PacienteDAO dao = new PacienteDAO();

        if (idStr != null && !idStr.isEmpty()) {
            p.setId(Integer.parseInt(idStr));
            boolean ok = dao.actualizar(p);
            session.setAttribute(ok ? "mensaje" : "error",
                ok ? "Paciente actualizado correctamente"
                   : "Error al actualizar el paciente");
        } else {
            boolean ok = dao.insertar(p);
            session.setAttribute(ok ? "mensaje" : "error",
                ok ? "Paciente registrado correctamente"
                   : "No se pudo registrar. Verifique que el documento no esté duplicado.");
        }

        response.sendRedirect(request.getContextPath() + "/pacientes");
    }

    private void listarPacientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PacienteDAO dao = new PacienteDAO();
        request.setAttribute("pacientes", dao.listarTodos());

        HttpSession session = request.getSession();
        if (session.getAttribute("mensaje") != null) {
            request.setAttribute("mensaje", session.getAttribute("mensaje"));
            session.removeAttribute("mensaje");
        }
        if (session.getAttribute("error") != null) {
            request.setAttribute("error", session.getAttribute("error"));
            session.removeAttribute("error");
        }
        request.getRequestDispatcher("/views/pacientes/lista.jsp").forward(request, response);
    }

    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response,
                                    Paciente paciente) throws ServletException, IOException {
        request.setAttribute("paciente", paciente);
        request.getRequestDispatcher("/views/pacientes/formulario.jsp").forward(request, response);
    }

    private void cargarParaEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Paciente paciente = new PacienteDAO().buscarPorId(id);
        if (paciente == null) { response.sendRedirect(request.getContextPath() + "/pacientes"); return; }
        mostrarFormulario(request, response, paciente);
    }

    private void eliminarPaciente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean ok = new PacienteDAO().eliminar(id);
        request.getSession().setAttribute(ok ? "mensaje" : "error",
            ok ? "Paciente eliminado correctamente"
               : "No se puede eliminar — el paciente tiene citas registradas");
        response.sendRedirect(request.getContextPath() + "/pacientes");
    }

    private void accesoDenegado(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lang = (String) request.getSession().getAttribute("lang");
        if (lang == null) lang = "es";
        ResourceBundle rb = ResourceBundle.getBundle("messages", new Locale(lang));
        request.setAttribute("error", rb.getString("error.acceso"));
        listarPacientes(request, response);
    }
}