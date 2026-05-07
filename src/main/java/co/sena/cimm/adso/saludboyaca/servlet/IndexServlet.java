package co.sena.cimm.adso.saludboyaca.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet para la página de inicio (landing page pública) de SaludBoyacá.
 * Accesible sin autenticación: GET /index
 */
@WebServlet(name = "IndexServlet", urlPatterns = {"/index", "/home", ""})
public class IndexServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/index.jsp").forward(request, response);
    }
}
