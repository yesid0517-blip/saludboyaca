<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="otp.titulo"/> — SaludBoyacá</title>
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
    <div class="loader-text">Verificando código...</div>
</div>

<div class="otp-wrapper">
<div class="otp-card fade-in-up">
    <div class="otp-header">
        <i class="fas fa-shield-alt"></i>
        <h2><fmt:message key="otp.titulo"/></h2>
    </div>
    <div class="otp-body">
        <c:if test="${not empty error}">
            <div class="alert-glass alert-error" id="srv-error"><i class="fas fa-exclamation-circle"></i><span>${error}</span></div>
        </c:if>
        <p class="otp-email-text">
            <fmt:message key="otp.instruccion"><fmt:param value="${emailMasked}"/></fmt:message>
        </p>
        <div class="text-center" style="margin:0.5rem 0 0.25rem;">
            <span class="otp-email-address">${emailMasked}</span>
        </div>

        <!-- Contador circular SVG — mismo tiempo 5min que el original -->
        <div class="otp-timer-wrap">
            <div style="position:relative;width:90px;height:90px;display:flex;align-items:center;justify-content:center;">
                <svg width="90" height="90" class="otp-timer-svg" style="position:absolute;top:0;left:0;">
                    <circle class="otp-timer-track" cx="45" cy="45" r="40"/>
                    <circle class="otp-timer-progress" cx="45" cy="45" r="40" id="otpProgress"/>
                </svg>
                <span class="otp-time-text" id="otpTimer">5:00</span>
            </div>
            <div style="font-size:0.75rem;color:var(--color-text-muted);">Tiempo restante</div>
        </div>

        <!-- Formulario — mismo name="otpCodigo" que el original -->
        <form id="otpForm" action="${pageContext.request.contextPath}/otp" method="post">
            <div class="otp-inputs" id="otp-inputs">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
                <input type="text" class="otp-digit" maxlength="1" inputmode="numeric" autocomplete="off">
            </div>
            <!-- Campo oculto con el código completo — mismo name que el Servlet original -->
            <input type="hidden" name="otpCodigo" id="otpCodigoHidden">

            <button type="submit" id="btnVerificar" class="btn-3d btn-otp-3d btn-full" style="margin-top:1rem;">
                <i class="fas fa-check-circle"></i> <fmt:message key="otp.verificar"/>
            </button>
        </form>

        <div style="text-align:center;margin-top:1.25rem;">
            <a href="${pageContext.request.contextPath}/login" class="login-link" style="font-size:0.85rem;">
                <i class="fas fa-redo-alt"></i> <fmt:message key="otp.reenviar"/>
            </a>
        </div>
        <div class="lang-selector" style="justify-content:center;margin-top:1.5rem;">
            <a href="?lang=es" class="lang-btn ${sessionScope.lang == 'es' || sessionScope.lang == null ? 'active' : ''}">🇨🇴</a>
            <a href="?lang=en" class="lang-btn ${sessionScope.lang == 'en' ? 'active' : ''}">🇺🇸</a>
            <a href="?lang=it" class="lang-btn ${sessionScope.lang == 'it' ? 'active' : ''}">🇮🇹</a>
        </div>
    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
// Inicializar inputs OTP de 6 dígitos
initOTPInputs('otp-inputs');
// Contador circular
OTPTimer.init(document.getElementById('otpProgress'), document.getElementById('otpTimer'), function(){
    Toast.show('El código ha expirado. Solicite uno nuevo.','warning','Tiempo agotado');
    document.getElementById('btnVerificar').disabled=true;
    document.querySelectorAll('.otp-digit').forEach(function(i){i.disabled=true;});
});
// Envío del formulario
document.getElementById('otpForm').addEventListener('submit',function(e){
    var codigo=document.getElementById('otpCodigoHidden').value;
    if(!codigo||codigo.length<6){
        e.preventDefault();
        Toast.show('Ingrese los 6 dígitos del código OTP.','error');
        return;
    }
    Loader.show('Verificando código...');
    document.getElementById('btnVerificar').disabled=true;
});
// Toast de error del servidor
var se=document.getElementById('srv-error');
if(se) Toast.show(se.querySelector('span').textContent,'error','Código inválido');
</script>
</body>
</html>
