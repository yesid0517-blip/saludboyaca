<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="login.titulo"/> — SaludBoyacá</title>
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
    <div class="loader-text">Verificando credenciales...</div>
</div>

<div class="login-wrapper">
<div class="login-card fade-in-up">
    <div class="login-header">
        <div class="login-logo">
            <svg width="60" height="60" viewBox="0 0 64 64" fill="none">
                <defs><linearGradient id="lg1" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#00A86B"/><stop offset="100%" stop-color="#D4AF37"/></linearGradient></defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z" fill="url(#lg1)" opacity="0.9"/>
                <path d="M22 38L28 22L32 30L36 18L42 38Z" fill="rgba(255,255,255,0.55)" stroke="white" stroke-width="0.5" stroke-linejoin="round"/>
                <rect x="29" y="38" width="6" height="12" rx="1" fill="white" opacity="0.8"/>
                <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
            </svg>
        </div>
        <div class="login-logo-text">Salud<span>Boyacá</span></div>
        <div class="login-subtitle"><fmt:message key="app.institucion"/></div>
        <div class="lang-selector" style="margin-top:1rem;justify-content:center;">
            <a href="?lang=es" class="lang-btn ${sessionScope.lang == 'es' || sessionScope.lang == null ? 'active' : ''}" title="Español">🇨🇴</a>
            <a href="?lang=en" class="lang-btn ${sessionScope.lang == 'en' ? 'active' : ''}" title="English">🇺🇸</a>
            <a href="?lang=it" class="lang-btn ${sessionScope.lang == 'it' ? 'active' : ''}" title="Italiano">🇮🇹</a>
        </div>
    </div>
    <div class="login-body">
        <c:if test="${not empty error}">
            <div class="alert-glass alert-error"><i class="fas fa-exclamation-circle"></i><span>${error}</span></div>
        </c:if>
        <form id="loginForm" action="${pageContext.request.contextPath}/login" method="post" novalidate>
            <div class="form-group">
                <label class="form-label"><fmt:message key="login.usuario"/></label>
                <div class="input-icon-wrap">
                    <input type="text" name="username" class="form-control-glass" placeholder="usuario" required autofocus>
                    <i class="fas fa-user input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label"><fmt:message key="login.contrasena"/></label>
                <div class="input-icon-wrap" style="position:relative;">
                    <input type="password" id="pwdField" name="password" class="form-control-glass" placeholder="••••••••" required>
                    <i class="fas fa-lock input-icon"></i>
                    <button type="button" id="togglePass" style="position:absolute;right:1rem;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--color-text-muted);cursor:pointer;">
                        <i class="fas fa-eye" id="toggleIcon"></i>
                    </button>
                </div>
            </div>
            <button type="submit" id="btnLogin" class="btn-3d btn-primary-3d btn-full" style="margin-top:0.5rem;">
                <i class="fas fa-sign-in-alt"></i> <fmt:message key="login.ingresar"/>
            </button>
        </form>
    </div>
    <div class="login-footer">
        <a href="${pageContext.request.contextPath}/recuperar-password" class="login-link" style="color:var(--color-text-muted);">
            <i class="fas fa-key"></i> ¿Olvidaste tu contraseña?
        </a>
        <a href="${pageContext.request.contextPath}/consulta-cita" class="login-link">
            <i class="fas fa-search"></i> <fmt:message key="login.consulta"/>
        </a>
        <div style="font-size:0.72rem;color:var(--color-text-muted);margin-top:0.5rem;"><fmt:message key="app.footer"/></div>
    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
document.getElementById('togglePass').addEventListener('click',function(){
    var p=document.getElementById('pwdField'),i=document.getElementById('toggleIcon');
    p.type=p.type==='password'?'text':'password';
    i.className=p.type==='password'?'fas fa-eye':'fas fa-eye-slash';
});
document.getElementById('loginForm').addEventListener('submit',function(){
    Loader.show('Verificando credenciales...');
    document.getElementById('btnLogin').disabled=true;
});
var e=document.querySelector('.alert-glass.alert-error span');
if(e) Toast.show(e.textContent,'error','Acceso denegado');
</script>
</body>
</html>
