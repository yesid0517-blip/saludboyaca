package co.sena.cimm.adso.saludboyaca.util;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/**
 * Intercepta TODAS las peticiones (/*) y detecta el parámetro ?lang=XX.
 * Si el usuario cambió el idioma, lo guarda en sesión.
 * Si no hay idioma en sesión, usa español por defecto.
 * 
 * SaludBoyacá tiene 3 idiomas: es, en, it (sin francés).
 */
@WebFilter(urlPatterns = {"/*"})
public class LocaleFilter implements Filter {

    // Lista de idiomas válidos en SaludBoyacá
    // A diferencia del sistema de vacunación (que tenía fr), aquí solo 3
    private static final List<String> IDIOMAS_VALIDOS = Arrays.asList("es", "en", "it");
    private static final String IDIOMA_DEFAULT = "es";

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpSession session = httpRequest.getSession();

        // ① ¿El usuario pasó ?lang=XX en la URL?
        String lang = httpRequest.getParameter("lang");

        if (lang != null && IDIOMAS_VALIDOS.contains(lang.toLowerCase())) {
            // Idioma válido — guardarlo en sesión
            // Clave "lang" — debe coincidir con ${sessionScope.lang} en los JSP
            session.setAttribute("lang", lang.toLowerCase());
        }

        // ② Si no hay idioma en sesión, usar español por defecto
        if (session.getAttribute("lang") == null) {
            session.setAttribute("lang", IDIOMA_DEFAULT);
        }

        // ③ CRÍTICO: sin esta línea la petición se bloquea aquí para siempre
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}