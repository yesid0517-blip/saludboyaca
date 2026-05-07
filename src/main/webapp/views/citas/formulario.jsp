<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="cita.nueva"/> — SaludBoyacá</title>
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
    <div class="loader-text">Programando cita...</div>
</div>

<!-- NAVBAR simplificada para formularios -->
<nav class="navbar-saludboyaca">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">
        <div class="navbar-brand-icon">
            <svg width="34" height="34" viewBox="0 0 64 64" fill="none">
                <defs><linearGradient id="ng4" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#ng4)" opacity="0.9"/>
                <rect x="29" y="38" width="6" height="12" rx="1" fill="white" opacity="0.8"/>
                <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
            </svg>
        </div>
        <span class="navbar-brand-text">Salud<span>Boyacá</span></span>
    </a>
    <div class="navbar-end">
        <div class="navbar-user">
            <div class="navbar-user-avatar">${sessionScope.usuarioNombre.substring(0,1)}</div>
            <span class="navbar-user-name">${sessionScope.usuarioNombre}</span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i><fmt:message key="nav.salir"/></a>
    </div>
</nav>

<div class="page-wrapper">
<div class="page-container" style="max-width:800px;">

    <div class="page-header fade-in-up">
        <div>
            <h1 class="page-title"><fmt:message key="cita.nueva"/></h1>
            <p class="page-subtitle">Complete los datos para registrar la cita médica</p>
        </div>
        <a href="${pageContext.request.contextPath}/citas" class="btn-3d btn-glass-3d">
            <i class="fas fa-arrow-left"></i> Volver
        </a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert-glass alert-error fade-in-up"><i class="fas fa-exclamation-circle"></i><span>${error}</span></div>
    </c:if>

    <!-- Formulario — mismos name="" del original: idPaciente, idEspecialidad, idMedico, fechaCita, horaCita, motivo -->
    <form id="formCita" action="${pageContext.request.contextPath}/citas" method="post" novalidate>
        <div class="row g-4">
            <div class="col-12 col-md-6">
                <div class="card-glass fade-in-up">
                    <h3 style="font-family:var(--font-display);font-size:1rem;font-weight:700;color:var(--color-primary);margin-bottom:1.5rem;">
                        <i class="fas fa-user-injured"></i> Paciente y Servicio
                    </h3>
                    <div class="form-group">
                        <label class="form-label"><fmt:message key="cita.paciente"/> *</label>
                        <div class="input-icon-wrap">
                            <select name="idPaciente" class="form-control-glass" required>
                                <option value="">-- Seleccione --</option>
                                <c:forEach var="p" items="${pacientes}">
                                    <option value="${p.id}">${p.apellidos}, ${p.nombres} — ${p.documento}</option>
                                </c:forEach>
                            </select>
                            <i class="fas fa-user input-icon"></i>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label"><fmt:message key="cita.especialidad"/> *</label>
                        <div class="input-icon-wrap">
                            <select name="idEspecialidad" class="form-control-glass" required>
                                <option value="">-- Seleccione --</option>
                                <c:forEach var="e" items="${especialidades}">
                                    <option value="${e.id}">${e.nombre}</option>
                                </c:forEach>
                            </select>
                            <i class="fas fa-stethoscope input-icon"></i>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label"><fmt:message key="cita.medico"/> *</label>
                        <div class="input-icon-wrap">
                            <select name="idMedico" class="form-control-glass" required>
                                <option value="">-- Seleccione --</option>
                                <c:forEach var="m" items="${medicos}">
                                    <option value="${m.id}">Dr. ${m.apellidos}, ${m.nombres}</option>
                                </c:forEach>
                            </select>
                            <i class="fas fa-user-md input-icon"></i>
                        </div>
                    </div>
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="cita.motivo"/></label>
                        <textarea name="motivo" class="form-control-glass" rows="3"
                                  placeholder="Describa el motivo de la consulta..."></textarea>
                    </div>
                </div>
            </div>
            <div class="col-12 col-md-6">
                <div class="card-glass fade-in-up">
                    <h3 style="font-family:var(--font-display);font-size:1rem;font-weight:700;color:var(--color-primary);margin-bottom:1.5rem;">
                        <i class="fas fa-calendar-day"></i> Fecha y Hora
                    </h3>
                    <div class="form-group">
                        <label class="form-label"><fmt:message key="cita.fecha"/> *</label>
                        <div class="input-icon-wrap">
                            <input type="date" name="fechaCita" class="form-control-glass" style="color-scheme:dark;" required>
                            <i class="fas fa-calendar input-icon"></i>
                        </div>
                    </div>
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="cita.hora"/> *</label>
                        <div class="input-icon-wrap">
                            <select name="horaCita" class="form-control-glass" required>
                                <option value="">-- Hora --</option>
                                <option value="07:00">07:00 AM</option><option value="07:30">07:30 AM</option>
                                <option value="08:00">08:00 AM</option><option value="08:30">08:30 AM</option>
                                <option value="09:00">09:00 AM</option><option value="09:30">09:30 AM</option>
                                <option value="10:00">10:00 AM</option><option value="10:30">10:30 AM</option>
                                <option value="11:00">11:00 AM</option><option value="11:30">11:30 AM</option>
                                <option value="13:00">01:00 PM</option><option value="13:30">01:30 PM</option>
                                <option value="14:00">02:00 PM</option><option value="14:30">02:30 PM</option>
                                <option value="15:00">03:00 PM</option><option value="15:30">03:30 PM</option>
                                <option value="16:00">04:00 PM</option><option value="16:30">04:30 PM</option>
                                <option value="17:00">05:00 PM</option>
                            </select>
                            <i class="fas fa-clock input-icon"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="d-flex gap-3 justify-content-end mt-4 fade-in-up">
            <a href="${pageContext.request.contextPath}/citas" class="btn-3d btn-glass-3d">
                <i class="fas fa-times"></i> <fmt:message key="paciente.cancelar"/>
            </a>
            <button type="submit" id="btnProgramar" class="btn-3d btn-primary-3d">
                <i class="fas fa-calendar-check"></i> <fmt:message key="cita.nueva"/>
            </button>
        </div>
    </form>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
document.getElementById('formCita').addEventListener('submit',function(){
    Loader.show('Programando cita...');
    document.getElementById('btnProgramar').disabled=true;
});
var err=document.querySelector('.alert-glass.alert-error span');
if(err) Toast.show(err.textContent,'error');
// Fecha mínima hoy
document.querySelector('[name="fechaCita"]').min=new Date().toISOString().split('T')[0];
</script>
</body>
</html>
