<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.lang != null ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang != null ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recuperar Contraseña — SaludBoyacá</title>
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
    <div class="loader-text">Enviando código...</div>
</div>

<div class="login-wrapper">
<div class="login-card fade-in-up">

    <!-- Header -->
    <div class="login-header">
        <div class="login-logo">
            <div style="width:60px;height:60px;border-radius:50%;background:linear-gradient(135deg,#6C3483,#9B59B6);display:flex;align-items:center;justify-content:center;margin:0 auto;">
                <i class="fas fa-key" style="font-size:1.6rem;color:white;"></i>
            </div>
        </div>
        <div class="login-logo-text">Salud<span>Boyacá</span></div>
        <div class="login-subtitle">
            <c:choose>
                <c:when test="${param.paso == 'codigo'}">Ingresa el código enviado a tu correo</c:when>
                <c:otherwise>Recuperación de contraseña</c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="login-body">
        <c:if test="${not empty error}">
            <div class="alert-glass alert-error" id="srv-error">
                <i class="fas fa-exclamation-circle"></i><span>${error}</span>
            </div>
        </c:if>

        <%-- PASO 1: ingresar username --%>
        <c:if test="${param.paso != 'codigo'}">
            <p style="color:var(--color-text-soft);font-size:0.88rem;margin-bottom:1.5rem;text-align:center;">
                Ingresa tu nombre de usuario y te enviaremos un código de verificación al correo registrado.
            </p>
            <form id="frmEnviar" action="${pageContext.request.contextPath}/recuperar-password?paso=enviar" method="post" novalidate>
                <div class="form-group">
                    <label class="form-label">Usuario</label>
                    <div class="input-icon-wrap">
                        <input type="text" name="username" class="form-control-glass"
                               placeholder="Tu nombre de usuario" required autofocus>
                        <i class="fas fa-user input-icon"></i>
                    </div>
                </div>
                <button type="submit" id="btnEnviar" class="btn-3d btn-full" style="background:linear-gradient(135deg,#6C3483,#9B59B6);color:white;box-shadow:0 4px 20px rgba(108,52,131,0.5);">
                    <i class="fas fa-paper-plane"></i> Enviar código de recuperación
                </button>
            </form>
        </c:if>

        <%-- PASO 2: ingresar código y nueva contraseña --%>
        <c:if test="${param.paso == 'codigo'}">
            <c:if test="${not empty sessionScope.recuperarEmail}">
                <div style="text-align:center;margin-bottom:1.25rem;">
                    <div style="font-size:0.82rem;color:var(--color-text-soft);">Código enviado a:</div>
                    <div style="color:#9B59B6;font-weight:600;font-size:0.9rem;">${sessionScope.recuperarEmail}</div>
                </div>
            </c:if>

            <%-- Inputs OTP de 6 dígitos --%>
            <div class="form-group">
                <label class="form-label" style="text-align:center;display:block;">Código de verificación</label>
                <div class="otp-inputs" id="otp-inputs" style="--otp-color:#6C3483;">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                    <input type="text" class="otp-digit" style="border-color:rgba(108,52,131,0.4);background:rgba(108,52,131,0.08);" maxlength="1" inputmode="numeric" autocomplete="off">
                </div>
            </div>

            <form id="frmCambiar" action="${pageContext.request.contextPath}/recuperar-password?paso=cambiar" method="post" novalidate>
                <input type="hidden" name="otpCodigo" id="otpCodigoHidden">

                <div class="form-group">
                    <label class="form-label">Nueva contraseña</label>
                    <div class="input-icon-wrap" style="position:relative;">
                        <input type="password" id="nuevaPassword" name="nuevaPassword"
                               class="form-control-glass" placeholder="Mínimo 6 caracteres" required minlength="6">
                        <i class="fas fa-lock input-icon"></i>
                        <button type="button" id="toggleNueva" style="position:absolute;right:1rem;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--color-text-muted);cursor:pointer;">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Confirmar contraseña</label>
                    <div class="input-icon-wrap">
                        <input type="password" id="confirmaPassword" name="confirmaPassword"
                               class="form-control-glass" placeholder="Repite la nueva contraseña" required>
                        <i class="fas fa-lock input-icon"></i>
                    </div>
                </div>

                <button type="submit" id="btnCambiar" class="btn-3d btn-full" style="background:linear-gradient(135deg,#6C3483,#9B59B6);color:white;box-shadow:0 4px 20px rgba(108,52,131,0.5);">
                    <i class="fas fa-shield-check"></i> Cambiar contraseña
                </button>
            </form>

            <div style="text-align:center;margin-top:1rem;">
                <a href="${pageContext.request.contextPath}/recuperar-password"
                   style="font-size:0.82rem;color:var(--color-text-muted);">
                    <i class="fas fa-redo-alt"></i> Solicitar nuevo código
                </a>
            </div>
        </c:if>
    </div>

    <div class="login-footer">
        <a href="${pageContext.request.contextPath}/login" class="login-link">
            <i class="fas fa-arrow-left"></i> Volver al inicio de sesión
        </a>
    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/js/saludboyaca-main.js"></script>
<script>
(function(){
    // OTP inputs
    initOTPInputs('otp-inputs');

    // Toggle contraseña
    var tb = document.getElementById('toggleNueva');
    if(tb){
        tb.addEventListener('click',function(){
            var p=document.getElementById('nuevaPassword');
            var i=tb.querySelector('i');
            p.type=p.type==='password'?'text':'password';
            i.className=p.type==='password'?'fas fa-eye':'fas fa-eye-slash';
        });
    }

    // Loader al enviar
    var f1=document.getElementById('frmEnviar');
    if(f1) f1.addEventListener('submit',function(){
        Loader.show('Enviando código de recuperación...');
        document.getElementById('btnEnviar').disabled=true;
    });
    var f2=document.getElementById('frmCambiar');
    if(f2) f2.addEventListener('submit',function(e){
        var codigo=document.getElementById('otpCodigoHidden').value;
        if(!codigo||codigo.length<6){
            e.preventDefault();
            Toast.show('Ingresa el código de 6 dígitos.','error');
            return;
        }
        var p1=document.getElementById('nuevaPassword').value;
        var p2=document.getElementById('confirmaPassword').value;
        if(p1!==p2){
            e.preventDefault();
            Toast.show('Las contraseñas no coinciden.','error');
            return;
        }
        Loader.show('Actualizando contraseña...');
        document.getElementById('btnCambiar').disabled=true;
    });

    // Toast errores del servidor
    var e=document.getElementById('srv-error');
    if(e) Toast.show(e.querySelector('span').textContent,'error');
})();
</script>
</body>
</html>
