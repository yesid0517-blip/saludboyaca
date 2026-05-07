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
    <title><fmt:message key="nav.dashboard"/> — SaludBoyacá</title>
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
    <div class="loader-text">Cargando datos clínicos...</div>
</div>

<!-- NAVBAR — misma lógica de roles del original -->
<nav class="navbar-saludboyaca">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">
        <div class="navbar-brand-icon">
            <svg width="34" height="34" viewBox="0 0 64 64" fill="none">
                <defs><linearGradient id="ng2" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#ng2)" opacity="0.9"/>
                <rect x="29" y="38" width="6" height="12" rx="1" fill="white" opacity="0.8"/>
                <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
            </svg>
        </div>
        <span class="navbar-brand-text">Salud<span>Boyacá</span></span>
    </a>
    <ul class="navbar-nav" id="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard" class="nav-link active"><i class="fas fa-th-large"></i><fmt:message key="nav.dashboard"/></a></li>
        <li><a href="${pageContext.request.contextPath}/pacientes" class="nav-link"><i class="fas fa-users"></i><fmt:message key="nav.pacientes"/></a></li>
        <li><a href="${pageContext.request.contextPath}/citas"     class="nav-link"><i class="fas fa-calendar-check"></i><fmt:message key="nav.citas"/></a></li>
        <li><a href="${pageContext.request.contextPath}/consulta-cita" class="nav-link"><i class="fas fa-search"></i><fmt:message key="nav.consulta"/></a></li>
    </ul>
    <div class="navbar-end">
        <div class="lang-selector">
            <a href="?lang=es" class="lang-btn ${sessionScope.lang=='es'||sessionScope.lang==null?'active':''}" title="Español">🇨🇴</a>
            <a href="?lang=en" class="lang-btn ${sessionScope.lang=='en'?'active':''}" title="English">🇺🇸</a>
            <a href="?lang=it" class="lang-btn ${sessionScope.lang=='it'?'active':''}" title="Italiano">🇮🇹</a>
        </div>
        <div class="navbar-user">
            <div class="navbar-user-avatar">${sessionScope.usuarioNombre.substring(0,1)}</div>
            <span class="navbar-user-name">${sessionScope.usuarioNombre}</span>
        </div>
        <span style="font-size:0.7rem;padding:0.2rem 0.6rem;border-radius:50px;background:rgba(0,168,107,0.12);border:1px solid rgba(0,168,107,0.25);color:var(--color-primary);font-weight:600;text-transform:uppercase;">${sessionScope.usuarioRol}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i><fmt:message key="nav.salir"/></a>
        <button class="navbar-hamburger" id="hamburger-btn"><i class="fas fa-bars"></i></button>
    </div>
</nav>

<div class="page-wrapper" id="main-content" style="opacity:0;transition:opacity 0.5s ease;">
<div class="page-container">

    <!-- Bienvenida — misma lógica del original -->
    <div class="welcome-section fade-in-up">
        <h1 class="welcome-title">
            <fmt:message key="dashboard.bienvenida"><fmt:param value=""/></fmt:message>
            <span class="user-name">${sessionScope.usuarioNombre}</span>
        </h1>
        <p class="welcome-date" id="fechaActual"></p>
    </div>

    <!-- 4 KPI cards — mismos datos del original: citasHoy, citasPendientes, citasMes, totalPacientes -->
    <div class="row g-3 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="kpi-card kpi-green fade-in-up">
                <div class="kpi-icon"><i class="fas fa-calendar-day"></i></div>
                <div class="kpi-value">${citasHoy}</div>
                <div class="kpi-label"><fmt:message key="dashboard.citas.hoy"/></div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="kpi-card kpi-amber fade-in-up">
                <div class="kpi-icon"><i class="fas fa-clock"></i></div>
                <div class="kpi-value">${citasPendientes}</div>
                <div class="kpi-label"><fmt:message key="dashboard.citas.pendientes"/></div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="kpi-card kpi-teal fade-in-up">
                <div class="kpi-icon"><i class="fas fa-calendar-alt"></i></div>
                <div class="kpi-value">${citasMes}</div>
                <div class="kpi-label"><fmt:message key="dashboard.citas.mes"/></div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="kpi-card kpi-blue fade-in-up">
                <div class="kpi-icon"><i class="fas fa-users"></i></div>
                <div class="kpi-value">${totalPacientes}</div>
                <div class="kpi-label"><fmt:message key="dashboard.pacientes.total"/></div>
            </div>
        </div>
    </div>

    <!-- Accesos rápidos — misma condición de rol del original -->
    <div class="quick-actions fade-in-up">
        <c:if test="${sessionScope.usuarioRol != 'ENFERMERO'}">
            <a href="${pageContext.request.contextPath}/citas?accion=nueva" class="btn-3d btn-primary-3d">
                <i class="fas fa-calendar-plus"></i> <fmt:message key="cita.nueva"/>
            </a>
            <a href="${pageContext.request.contextPath}/pacientes?accion=nuevo" class="btn-3d btn-glass-3d">
                <i class="fas fa-user-plus"></i> <fmt:message key="paciente.nuevo"/>
            </a>
        </c:if>
        <a href="${pageContext.request.contextPath}/citas" class="btn-3d btn-glass-3d">
            <i class="fas fa-list"></i> <fmt:message key="nav.citas"/>
        </a>
    </div>

    <!-- Tabla próximas citas — misma lógica JSTL del original -->
    <div class="fade-in-up">
        <div class="section-header">
            <h2 class="section-title"><i class="fas fa-calendar-alt"></i> <fmt:message key="nav.citas"/></h2>
            <a href="${pageContext.request.contextPath}/citas" class="btn-3d btn-glass-3d btn-sm-3d">Ver todas <i class="fas fa-arrow-right"></i></a>
        </div>
        <div class="table-wrapper">
            <table class="table-glass">
                <thead>
                    <tr>
                        <th><fmt:message key="cita.fecha"/></th>
                        <th><fmt:message key="cita.hora"/></th>
                        <th><fmt:message key="cita.paciente"/></th>
                        <th><fmt:message key="cita.medico"/></th>
                        <th><fmt:message key="cita.especialidad"/></th>
                        <th><fmt:message key="cita.estado"/></th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty proximasCitas}">
                            <tr><td colspan="6" style="text-align:center;padding:2.5rem;color:var(--color-text-muted);">
                                <i class="fas fa-calendar-times" style="font-size:2rem;display:block;margin-bottom:0.5rem;opacity:0.4;"></i>
                                <fmt:message key="cita.sin.registros"/>
                            </td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="c" items="${proximasCitas}">
                                <tr>
                                    <td style="font-family:var(--font-display);font-weight:700;">${c.fechaCita}</td>
                                    <td style="font-family:var(--font-display);font-weight:700;">${c.horaCita}</td>
                                    <td>
                                        <div style="font-weight:500;">${c.paciente.nombres} ${c.paciente.apellidos}</div>
                                        <div style="font-size:0.75rem;color:var(--color-text-muted);">${c.paciente.documento}</div>
                                    </td>
                                    <td style="font-size:0.88rem;">Dr. ${c.medico.nombres} ${c.medico.apellidos}</td>
                                    <td style="font-size:0.85rem;">${c.especialidad.nombre}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.estado=='PROGRAMADA'}"><span class="badge-estado badge-programada">${lblProgramada}</span></c:when>
                                            <c:when test="${c.estado=='CONFIRMADA'}"><span class="badge-estado badge-confirmada">${lblConfirmada}</span></c:when>
                                            <c:when test="${c.estado=='ATENDIDA'}">  <span class="badge-estado badge-atendida">${lblAtendida}</span></c:when>
                                            <c:otherwise>                            <span class="badge-estado badge-cancelada">${lblCancelada}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>

</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.1/vanilla-tilt.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
// Loader inicial
Loader.show('Cargando datos clínicos...');
window.addEventListener('load',function(){
    setTimeout(function(){
        Loader.hide();
        document.getElementById('main-content').style.opacity='1';
        Toast.show('Datos actualizados correctamente.','info','Panel listo');
    },1400);
});
// Fecha actual
var f=new Date(),lang=document.documentElement.lang||'es';
document.getElementById('fechaActual').textContent=f.toLocaleDateString(lang+'-CO',{weekday:'long',year:'numeric',month:'long',day:'numeric'});
// Contador KPI animado
setTimeout(function(){
    document.querySelectorAll('.kpi-value').forEach(function(el){
        var target=parseInt(el.textContent)||0,cur=0,step=Math.max(1,Math.ceil(target/40));
        el.textContent='0';
        var t=setInterval(function(){cur=Math.min(cur+step,target);el.textContent=cur;if(cur>=target)clearInterval(t);},35);
    });
},1500);
</script>
</body>
</html>
