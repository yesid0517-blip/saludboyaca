package co.sena.cimm.adso.saludboyaca.util;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Protege las rutas que requieren autenticación completa.
 * Condición: usuario en sesión AND otpVerificado = true.
 * 
 * Rutas excluidas (no están en urlPatterns):
 *   /login         → para entrar al sistema
 *   /otp           → para verificar el código OTP
 *   /consulta-cita → módulo público sin cuenta de usuario
 */
@WebFilter(urlPatterns = {
    "/dashboard",
    "/pacientes",
    "/citas",
    "/horarios",
    "/usuarios"
})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  httpRequest  = (HttpServletRequest)  request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // false = no crear sesión nueva si no existe — solo verificar
        HttpSession session = httpRequest.getSession(false);

        // Dos condiciones obligatorias:
        // 1. Que exista el objeto usuario en sesión (login correcto)
        // 2. Que otpVerificado sea true (código OTP ingresado correctamente)
        // Boolean.TRUE.equals() maneja null sin NullPointerException
        boolean isLoggedIn = (session != null
                           && session.getAttribute("usuario") != null
                           && Boolean.TRUE.equals(session.getAttribute("otpVerificado")));

        if (isLoggedIn) {
            chain.doFilter(request, response); // autenticado — puede pasar
        } else {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
        }
    }

    @Override
    public void destroy() {}
}