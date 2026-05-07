<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<fmt:message key="cita.estado.programada" var="lblProgramada"/>
<fmt:message key="cita.estado.confirmada"  var="lblConfirmada"/>
<fmt:message key="cita.estado.atendida"    var="lblAtendida"/>
<fmt:message key="cita.estado.cancelada"   var="lblCancelada"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="consulta.titulo"/> — SaludBoyacá</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;600;700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca-3d.css" rel="stylesheet">
</head>
<body>
<div class="page-bg"></div>
<svg class="mountain-silhouette" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 220" preserveAspectRatio="none">
    <path fill="white" d="M0,180 L60,140 L130,165 L220,80 L320,130 L420,60 L520,110 L600,40 L700,100 L800,55 L900,95 L980,30 L1080,85 L1160,45 L1260,90 L1350,60 L1440,100 L1440,220 L0,220 Z"/>
</svg>
<div id="tsparticles"></div>
<div id="toast-container" class="toast-container"></div>
<div id="loader-overlay" class="loader-overlay">
    <div class="loader-heart-container"><div class="loader-ring"></div><div class="loader-heart">&#10084;</div></div>
    <div class="loader-text">Buscando sus citas...</div>
</div>

<!-- Header público sin navbar de autenticación -->
<header style="position:relative;z-index:100;padding:1.5rem 2rem;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:1rem;">
    <a href="${pageContext.request.contextPath}/login" style="display:flex;align-items:center;gap:0.75rem;text-decoration:none;">
        <svg width="38" height="38" viewBox="0 0 64 64" fill="none">
            <defs><linearGradient id="cg1" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
            <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#cg1)" opacity="0.9"/>
            <rect x="29" y="38" width="6" height="12" rx="1" fill="white" opacity="0.8"/>
            <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
        </svg>
        <div>
            <div style="font-family:var(--font-display);font-weight:800;font-size:1.15rem;color:white;">Salud<span style="color:var(--color-primary);">Boyacá</span></div>
            <div style="font-size:0.7rem;color:var(--color-text-muted);">Centro de Salud Municipal · Paipa</div>
        </div>
    </a>
    <div style="display:flex;align-items:center;gap:1rem;">
        <div class="lang-selector">
            <a href="?lang=es" class="lang-btn ${sessionScope.lang=='es'||sessionScope.lang==null?'active':''}">🇨🇴</a>
            <a href="?lang=en" class="lang-btn ${sessionScope.lang=='en'?'active':''}">🇺🇸</a>
            <a href="?lang=it" class="lang-btn ${sessionScope.lang=='it'?'active':''}">🇮🇹</a>
        </div>
        <a href="${pageContext.request.contextPath}/login" class="btn-3d btn-glass-3d btn-sm-3d">
            <i class="fas fa-sign-in-alt"></i> Acceso personal
        </a>
    </div>
</header>

<div class="consulta-wrapper">

    <!-- Título -->
    <div class="consulta-header">
        <div style="display:inline-flex;align-items:center;justify-content:center;width:70px;height:70px;border-radius:50%;margin:0 auto 1rem;background:rgba(0,168,107,0.12);border:2px solid rgba(0,168,107,0.25);">
            <i class="fas fa-calendar-check" style="font-size:1.8rem;color:var(--color-primary);"></i>
        </div>
        <h1 style="font-family:var(--font-display);font-size:2rem;font-weight:800;letter-spacing:-0.04em;color:white;margin-bottom:0.5rem;">
            <fmt:message key="consulta.titulo"/>
        </h1>
        <p style="color:var(--color-text-soft);font-size:0.92rem;max-width:420px;margin:0 auto;">
            <fmt:message key="consulta.instruccion"/>
        </p>
    </div>

    <!-- Card de búsqueda -->
    <div class="consulta-card fade-in-up">

        <c:if test="${not empty error}">
            <div class="alert-glass alert-error" id="srv-error"><i class="fas fa-exclamation-circle"></i><span>${error}</span></div>
        </c:if>

        <!-- Formulario — mismos name="" del original: documento, captcha -->
        <form id="formConsulta" action="${pageContext.request.contextPath}/consulta-cita" method="post" novalidate>

            <div class="form-group">
                <label class="form-label"><fmt:message key="consulta.documento"/></label>
                <div class="input-icon-wrap">
                    <input type="text" name="documento" class="form-control-glass"
                           value="${documentoBuscado}"
                           placeholder="Ej: 1052345001" required autofocus maxlength="20">
                    <i class="fas fa-id-card input-icon"></i>
                </div>
            </div>

            <!-- CAPTCHA — misma lógica del original -->
            <div class="form-group">
                <label class="form-label"><fmt:message key="consulta.captcha"/></label>
                <div class="captcha-box">
                    <div class="captcha-image-wrap">
                        <%-- captchaImagen viene del Servlet original como base64 --%>
                        <img src="data:image/png;base64,${captchaImagen}" alt="CAPTCHA" style="display:block;height:44px;border-radius:4px;" id="captchaImg">
                    </div>
                    <button type="button" class="captcha-refresh" id="btnRefreshCaptcha" title="Renovar">
                        <i class="fas fa-sync-alt"></i>
                    </button>
                    <input type="text" name="captcha" class="form-control-glass"
                           placeholder="Ingrese el código" maxlength="6" required autocomplete="off">
                </div>
            </div>

            <button type="submit" id="btnConsultar" class="btn-3d btn-primary-3d btn-full" style="margin-top:0.5rem;">
                <i class="fas fa-search"></i> <fmt:message key="consulta.buscar"/>
            </button>

        </form>
    </div>

    <!-- Resultados — misma lógica JSTL del original -->
    <c:if test="${not empty citas}">
        <div style="width:100%;max-width:680px;margin-top:2rem;">
            <div style="font-family:var(--font-display);font-size:1.1rem;font-weight:700;color:white;margin-bottom:1rem;display:flex;align-items:center;gap:.5rem;">
                <i class="fas fa-list-alt" style="color:var(--color-primary);"></i>
                Citas encontradas — <span style="color:var(--color-primary);">${citas.size()}</span>
            </div>
            <c:forEach var="c" items="${citas}">
                <div class="result-card fade-in-up">
                    <div class="result-card-header">
                        <div style="display:flex;align-items:center;gap:.6rem;">
                            <div style="width:38px;height:38px;border-radius:var(--radius-sm);background:rgba(0,168,107,0.12);border:1px solid rgba(0,168,107,0.2);display:flex;align-items:center;justify-content:center;font-size:1rem;color:var(--color-primary);">
                                <i class="fas fa-calendar-day"></i>
                            </div>
                            <div>
                                <div style="font-family:var(--font-display);font-weight:700;font-size:1rem;">${c.fechaCita}</div>
                                <div style="font-size:0.8rem;color:var(--color-text-muted);">${c.horaCita} hrs</div>
                            </div>
                        </div>
                        <c:choose>
                            <c:when test="${c.estado=='PROGRAMADA'}"><span class="badge-estado badge-programada">${lblProgramada}</span></c:when>
                            <c:when test="${c.estado=='CONFIRMADA'}"><span class="badge-estado badge-confirmada">${lblConfirmada}</span></c:when>
                            <c:when test="${c.estado=='ATENDIDA'}">  <span class="badge-estado badge-atendida">${lblAtendida}</span></c:when>
                            <c:otherwise>                            <span class="badge-estado badge-cancelada">${lblCancelada}</span></c:otherwise>
                        </c:choose>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:.5rem .75rem;font-size:0.85rem;margin-bottom:1rem;">
                        <div>
                            <span style="color:var(--color-text-muted);font-size:.75rem;text-transform:uppercase;letter-spacing:.05em;">Médico</span><br>
                            <strong>Dr. ${c.medico.nombres} ${c.medico.apellidos}</strong>
                        </div>
                        <div>
                            <span style="color:var(--color-text-muted);font-size:.75rem;text-transform:uppercase;letter-spacing:.05em;">Especialidad</span><br>
                            <strong>${c.especialidad.nombre}</strong>
                        </div>
                        <c:if test="${not empty c.motivo}">
                        <div style="grid-column:1/-1;">
                            <span style="color:var(--color-text-muted);font-size:.75rem;text-transform:uppercase;letter-spacing:.05em;">Motivo</span><br>
                            <strong>${c.motivo}</strong>
                        </div>
                        </c:if>
                    </div>
                    <c:if test="${c.estado=='PROGRAMADA' || c.estado=='CONFIRMADA'}">
                        <a href="${pageContext.request.contextPath}/consulta-cita?accion=pdf&id=${c.id}"
                           class="btn-3d btn-glass-3d btn-sm-3d"
                           style="color:var(--estado-cancelada);border-color:rgba(231,76,60,0.25);">
                            <i class="fas fa-file-pdf"></i> <fmt:message key="consulta.descargar"/>
                        </a>
                    </c:if>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <!-- Sin resultados -->
    <c:if test="${consultaRealizada && empty citas}">
        <div class="consulta-card" style="max-width:680px;text-align:center;padding:2.5rem;margin-top:2rem;">
            <i class="fas fa-calendar-times" style="font-size:3rem;color:var(--color-text-muted);opacity:.4;margin-bottom:1rem;display:block;"></i>
            <p style="color:var(--color-text-soft);"><fmt:message key="consulta.no.encontrado"/></p>
        </div>
    </c:if>

    <div style="margin-top:3rem;margin-bottom:2rem;text-align:center;color:var(--color-text-muted);font-size:0.75rem;">
        <fmt:message key="app.footer"/>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
document.getElementById('formConsulta').addEventListener('submit',function(){
    Loader.show('Buscando sus citas...');
    document.getElementById('btnConsultar').disabled=true;
});
// Refrescar CAPTCHA — redirige al GET para que el Servlet genere uno nuevo
document.getElementById('btnRefreshCaptcha').addEventListener('click',function(){
    window.location.href='${pageContext.request.contextPath}/consulta-cita';
});
var e=document.getElementById('srv-error');
if(e) Toast.show(e.querySelector('span').textContent,'error');
<c:if test="${consultaRealizada && empty citas}">
Toast.show('<fmt:message key="consulta.no.encontrado"/>','info','Sin resultados');
</c:if>
</script>
</body>
</html>
