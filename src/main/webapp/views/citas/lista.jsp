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
    <title><fmt:message key="cita.titulo"/> — SaludBoyacá</title>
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

<!-- NAVBAR -->
<nav class="navbar-saludboyaca">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">
        <div class="navbar-brand-icon">
            <svg width="34" height="34" viewBox="0 0 64 64" fill="none">
                <defs><linearGradient id="ng3" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#ng3)" opacity="0.9"/>
                <rect x="29" y="38" width="6" height="12" rx="1" fill="white" opacity="0.8"/>
                <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
            </svg>
        </div>
        <span class="navbar-brand-text">Salud<span>Boyacá</span></span>
    </a>
    <ul class="navbar-nav" id="navbar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard"    class="nav-link"><i class="fas fa-th-large"></i><fmt:message key="nav.dashboard"/></a></li>
        <li><a href="${pageContext.request.contextPath}/pacientes"    class="nav-link"><i class="fas fa-users"></i><fmt:message key="nav.pacientes"/></a></li>
        <li><a href="${pageContext.request.contextPath}/citas"        class="nav-link active"><i class="fas fa-calendar-check"></i><fmt:message key="nav.citas"/></a></li>
        <li><a href="${pageContext.request.contextPath}/consulta-cita" class="nav-link"><i class="fas fa-search"></i><fmt:message key="nav.consulta"/></a></li>
    </ul>
    <div class="navbar-end">
        <div class="lang-selector">
            <a href="?lang=es" class="lang-btn ${sessionScope.lang=='es'||sessionScope.lang==null?'active':''}">🇨🇴</a>
            <a href="?lang=en" class="lang-btn ${sessionScope.lang=='en'?'active':''}">🇺🇸</a>
            <a href="?lang=it" class="lang-btn ${sessionScope.lang=='it'?'active':''}">🇮🇹</a>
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

<div class="page-wrapper">
<div class="page-container">

    <div class="page-header fade-in-up">
        <div>
            <h1 class="page-title"><fmt:message key="cita.titulo"/></h1>
            <p class="page-subtitle">Centro de Salud Municipal · Paipa, Boyacá</p>
        </div>
        <c:if test="${sessionScope.usuarioRol != 'ENFERMERO'}">
            <a href="${pageContext.request.contextPath}/citas?accion=nueva" class="btn-3d btn-primary-3d">
                <i class="fas fa-plus"></i> <fmt:message key="cita.nueva"/>
            </a>
        </c:if>
    </div>

    <!-- Alertas — mismas variables mensaje/error del original -->
    <c:if test="${not empty mensaje}">
        <div class="alert-glass alert-success fade-in-up"><i class="fas fa-check-circle"></i><span>${mensaje}</span></div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert-glass alert-error fade-in-up"><i class="fas fa-exclamation-circle"></i><span>${error}</span></div>
    </c:if>

    <!-- Tabla — misma lógica JSTL del original -->
    <div class="table-wrapper fade-in-up">
        <table class="table-glass">
            <thead>
                <tr>
                    <th><fmt:message key="cita.fecha"/></th>
                    <th><fmt:message key="cita.hora"/></th>
                    <th><fmt:message key="cita.paciente"/></th>
                    <th><fmt:message key="cita.medico"/></th>
                    <th><fmt:message key="cita.especialidad"/></th>
                    <th><fmt:message key="cita.estado"/></th>
                    <th style="text-align:center;"><fmt:message key="app.acciones"/></th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty citas}">
                        <tr><td colspan="7" style="text-align:center;padding:2.5rem;color:var(--color-text-muted);">
                            <i class="fas fa-calendar-times" style="font-size:2rem;display:block;margin-bottom:0.5rem;opacity:0.4;"></i>
                            <fmt:message key="cita.sin.registros"/>
                        </td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="c" items="${citas}">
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
                                <td>
                                    <!-- Botones de acción — misma lógica del original -->
                                    <c:if test="${sessionScope.usuarioRol != 'ENFERMERO'}">
                                        <div style="display:flex;gap:0.3rem;justify-content:center;flex-wrap:wrap;">
                                            <c:if test="${c.estado=='PROGRAMADA'}">
                                                <a href="${pageContext.request.contextPath}/citas?accion=cambiarEstado&id=${c.id}&estado=CONFIRMADA"
                                                   class="btn-3d btn-glass-3d btn-sm-3d" title="${lblConfirmada}"
                                                   style="color:var(--estado-confirmada);border-color:rgba(39,174,96,0.3);padding:.4rem .6rem;">
                                                    <i class="fas fa-check"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${c.estado=='CONFIRMADA'}">
                                                <a href="${pageContext.request.contextPath}/citas?accion=cambiarEstado&id=${c.id}&estado=ATENDIDA"
                                                   class="btn-3d btn-glass-3d btn-sm-3d" title="${lblAtendida}"
                                                   style="color:var(--estado-atendida);border-color:rgba(41,128,185,0.3);padding:.4rem .6rem;">
                                                    <i class="fas fa-user-check"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${c.estado!='CANCELADA' && c.estado!='ATENDIDA'}">
                                                <a href="${pageContext.request.contextPath}/citas?accion=cambiarEstado&id=${c.id}&estado=CANCELADA"
                                                   class="btn-3d btn-glass-3d btn-sm-3d" title="${lblCancelada}"
                                                   style="color:var(--estado-cancelada);border-color:rgba(231,76,60,0.3);padding:.4rem .6rem;"
                                                   onclick="return abrirConfirm(event,'¿Cancelar esta cita?','Esta acción cambiará el estado a Cancelada.','cancelar')">
                                                    <i class="fas fa-times"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${sessionScope.usuarioRol=='RECEPCIONISTA'}">
                                                <a href="${pageContext.request.contextPath}/citas?accion=eliminar&id=${c.id}"
                                                   class="btn-3d btn-danger-3d btn-sm-3d" title="Eliminar"
                                                   style="padding:.4rem .6rem;"
                                                   onclick="return abrirConfirm(event,'¿Eliminar esta cita?','Esta acción es permanente y no se puede deshacer.','eliminar')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${c.estado=='PROGRAMADA' || c.estado=='CONFIRMADA'}">
                                                <a href="${pageContext.request.contextPath}/citas?accion=descargarPDF&id=${c.id}"
                                                   class="btn-3d btn-glass-3d btn-sm-3d" title="Descargar PDF"
                                                   style="color:var(--estado-cancelada);border-color:rgba(231,76,60,0.25);padding:.4rem .6rem;">
                                                    <i class="fas fa-file-pdf"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </c:if>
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

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
var m=document.querySelector('.alert-glass.alert-success span');
var e=document.querySelector('.alert-glass.alert-error span');
if(m) Toast.show(m.textContent,'success');
if(e) Toast.show(e.textContent,'error');
</script>

<!-- ══ MODAL CONFIRMACIÓN GLASS ════════════════════════════════ -->
<div class="confirm-modal-overlay" id="confirmModal">
  <div class="confirm-modal">
    <div class="confirm-modal-icon danger"><i class="fas fa-exclamation-triangle"></i></div>
    <div class="confirm-modal-title" id="confirmTitle">Confirmar acción</div>
    <div class="confirm-modal-msg"   id="confirmMsg">¿Estás seguro?</div>
    <div class="confirm-modal-btns">
      <button class="btn-3d btn-glass-3d" id="confirmCancelar" onclick="cerrarConfirm()">
        <i class="fas fa-times"></i> No, volver
      </button>
      <a href="#" id="confirmAceptar" class="btn-3d btn-danger-3d">
        <i class="fas fa-check"></i> Sí, confirmar
      </a>
    </div>
  </div>
</div>
<script>
function abrirConfirm(e,titulo,msg,tipo){
  e.preventDefault();
  var url=e.currentTarget.href;
  document.getElementById("confirmTitle").textContent=titulo;
  document.getElementById("confirmMsg").textContent=msg;
  document.getElementById("confirmAceptar").href=url;
  document.getElementById("confirmModal").classList.add("open");
  return false;
}
function cerrarConfirm(){
  document.getElementById("confirmModal").classList.remove("open");
}
document.getElementById("confirmModal").addEventListener("click",function(e){
  if(e.target===this) cerrarConfirm();
});
</script>
</body>
</html>
