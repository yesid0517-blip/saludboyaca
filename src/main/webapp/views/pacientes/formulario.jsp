<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose><c:when test="${not empty paciente}"><fmt:message key="paciente.editar"/></c:when>
        <c:otherwise><fmt:message key="paciente.nuevo"/></c:otherwise></c:choose> — SaludBoyacá
    </title>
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
    <div class="loader-text">Guardando paciente...</div>
</div>

<nav class="navbar-saludboyaca">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">
        <div class="navbar-brand-icon">
            <svg width="34" height="34" viewBox="0 0 64 64" fill="none">
                <defs><linearGradient id="ng6" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#ng6)" opacity="0.9"/>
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
<div class="page-container" style="max-width:750px;">
    <div class="page-header fade-in-up">
        <div>
            <h1 class="page-title">
                <c:choose>
                    <c:when test="${not empty paciente}"><fmt:message key="paciente.editar"/></c:when>
                    <c:otherwise><fmt:message key="paciente.nuevo"/></c:otherwise>
                </c:choose>
            </h1>
        </div>
        <a href="${pageContext.request.contextPath}/pacientes" class="btn-3d btn-glass-3d">
            <i class="fas fa-arrow-left"></i> Volver
        </a>
    </div>

    <!-- Formulario — mismos name="" del original -->
    <div class="card-glass fade-in-up">
        <form id="formPaciente" action="${pageContext.request.contextPath}/pacientes" method="post" novalidate>
            <c:if test="${not empty paciente}">
                <input type="hidden" name="id" value="${paciente.id}">
            </c:if>
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.nombres"/> *</label>
                        <input type="text" name="nombres" class="form-control-glass" value="${paciente.nombres}" required placeholder="Ej: Luz Marina">
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.apellidos"/> *</label>
                        <input type="text" name="apellidos" class="form-control-glass" value="${paciente.apellidos}" required placeholder="Ej: Rodríguez Pineda">
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.documento"/> *</label>
                        <input type="text" name="documento" class="form-control-glass"
                               value="${paciente.documento}"
                               ${not empty paciente ? 'readonly' : 'required'}
                               placeholder="Ej: 1052111001">
                        <c:if test="${not empty paciente}">
                            <div style="font-size:0.75rem;color:var(--color-text-muted);margin-top:0.3rem;">El documento no puede modificarse.</div>
                        </c:if>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.nacimiento"/> *</label>
                        <input type="date" name="fechaNacimiento" class="form-control-glass" style="color-scheme:dark;" value="${paciente.fechaNacimiento}" required>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.eps"/> *</label>
                        <select name="eps" class="form-control-glass" required>
                                <option value="">-- Seleccione EPS --</option>
                                <option value="Adres" ${paciente.eps == 'Adres' ? 'selected' : ''}>Adres (Régimen Subsidiado)</option>
                                <option value="Aliansalud" ${paciente.eps == 'Aliansalud' ? 'selected' : ''}>Aliansalud</option>
                                <option value="Cafesalud" ${paciente.eps == 'Cafesalud' ? 'selected' : ''}>Cafesalud</option>
                                <option value="Capital Salud" ${paciente.eps == 'Capital Salud' ? 'selected' : ''}>Capital Salud</option>
                                <option value="Comfenalco Valle" ${paciente.eps == 'Comfenalco Valle' ? 'selected' : ''}>Comfenalco Valle</option>
                                <option value="Compensar" ${paciente.eps == 'Compensar' ? 'selected' : ''}>Compensar</option>
                                <option value="Coosalud" ${paciente.eps == 'Coosalud' ? 'selected' : ''}>Coosalud</option>
                                <option value="Eps Famisanar" ${paciente.eps == 'Eps Famisanar' ? 'selected' : ''}>Eps Famisanar</option>
                                <option value="EPS Sanitas" ${paciente.eps == 'EPS Sanitas' ? 'selected' : ''}>EPS Sanitas</option>
                                <option value="Medimas" ${paciente.eps == 'Medimas' ? 'selected' : ''}>Medimás</option>
                                <option value="Medisalud" ${paciente.eps == 'Medisalud' ? 'selected' : ''}>Medisalud</option>
                                <option value="Mutual Ser" ${paciente.eps == 'Mutual Ser' ? 'selected' : ''}>Mutual Ser</option>
                                <option value="Nueva EPS" ${paciente.eps == 'Nueva EPS' ? 'selected' : ''}>Nueva EPS</option>
                                <option value="Salud Bolivar" ${paciente.eps == 'Salud Bolivar' ? 'selected' : ''}>Salud Bolívar</option>
                                <option value="Salud Total" ${paciente.eps == 'Salud Total' ? 'selected' : ''}>Salud Total</option>
                                <option value="Sura" ${paciente.eps == 'Sura' ? 'selected' : ''}>Sura</option>
                                <option value="Otro" ${paciente.eps == 'Otro' ? 'selected' : ''}>Otro</option>
                            </select>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.telefono"/></label>
                        <input type="tel" name="telefono" class="form-control-glass" value="${paciente.telefono}" placeholder="Ej: 3101234567">
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.email"/></label>
                        <input type="email" name="email" class="form-control-glass" value="${paciente.email}" placeholder="Ej: correo@gmail.com">
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label class="form-label"><fmt:message key="paciente.vereda"/></label>
                        <input type="text" name="veredaBarrio" class="form-control-glass" value="${paciente.veredaBarrio}" placeholder="Ej: Barrio Centro">
                    </div>
                </div>
            </div>
            <div class="d-flex gap-3 mt-4">
                <button type="submit" id="btnGuardar" class="btn-3d btn-primary-3d">
                    <i class="fas fa-save"></i> <fmt:message key="paciente.guardar"/>
                </button>
                <a href="${pageContext.request.contextPath}/pacientes" class="btn-3d btn-glass-3d">
                    <i class="fas fa-times"></i> <fmt:message key="paciente.cancelar"/>
                </a>
            </div>
        </form>
    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
document.getElementById('formPaciente').addEventListener('submit',function(){
    Loader.show('Guardando paciente...');
    document.getElementById('btnGuardar').disabled=true;
});
</script>
</body>
</html>
