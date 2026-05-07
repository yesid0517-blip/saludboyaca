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
    <title>SaludBoyacá — Centro de Salud Municipal de Paipa</title>
    <meta name="description" content="Centro de Salud Municipal de Paipa, Boyacá. Agenda tu cita médica en línea.">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- AOS -->
    <link href="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.css" rel="stylesheet">
    <!-- Swiper -->
    <link href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" rel="stylesheet">
    <!-- CSS de la landing page -->
    <link href="${pageContext.request.contextPath}/resources/css/home-3d.css" rel="stylesheet">
</head>
<body>

<!-- ── LOADER ─────────────────────────────────────────────────── -->
<div id="page-loader">
    <div class="loader-heart-wrap">
        <div class="loader-ring"></div>
        <div class="loader-ring-2"></div>
        <div class="loader-heart-icon">&#10084;</div>
    </div>
    <div class="loader-text" data-i18n="loader.texto">Preparando tu atención...</div>
</div>

<!-- ── FONDOS ──────────────────────────────────────────────────── -->
<div class="page-bg"></div>
<div class="nebula nebula-1"></div>
<div class="nebula nebula-2"></div>
<div id="tsparticles"></div>

<!-- Silueta de montañas boyacenses -->
<svg class="mountain-bg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 240" preserveAspectRatio="none">
    <path fill="white"
          d="M0,200 L50,170 L110,185 L190,100 L280,150 L370,75 L460,130
             L540,55 L620,105 L700,40 L790,90 L870,30 L960,80 L1040,20
             L1130,70 L1210,45 L1300,85 L1380,55 L1440,90
             L1440,240 L0,240 Z"/>
    <path fill="white" opacity="0.5"
          d="M0,220 L80,195 L180,210 L270,165 L370,190 L470,145 L570,175
             L670,135 L760,165 L850,125 L940,158 L1040,130 L1140,155
             L1240,128 L1340,150 L1440,130 L1440,240 L0,240 Z"/>
</svg>

<!-- Toast container -->
<div class="home-toast-container"></div>

<!-- ══════════════════════════════════════════════════════════════ -->
<!-- CONTENIDO PRINCIPAL                                            -->
<!-- ══════════════════════════════════════════════════════════════ -->
<div class="page-content">

    <!-- ── NAVBAR ─────────────────────────────────────────────── -->
    <nav class="home-navbar">
        <!-- Brand -->
        <a href="${pageContext.request.contextPath}/index" class="home-navbar-brand">
            <svg width="38" height="38" viewBox="0 0 64 64" fill="none">
                <defs>
                    <linearGradient id="logo-g" x1="0" y1="0" x2="64" y2="64" gradientUnits="userSpaceOnUse">
                        <stop offset="0%" stop-color="#00A86B"/>
                        <stop offset="100%" stop-color="#D4AF37"/>
                    </linearGradient>
                </defs>
                <path d="M32 54C32 54 8 38 8 22C8 14 14 8 22 8C26 8 30 10 32 14C34 10 38 8 42 8C50 8 56 14 56 22C56 38 32 54 32 54Z"
                      fill="url(#logo-g)" opacity="0.92"/>
                <path d="M22 40L28 24L32 32L36 18L42 40Z"
                      fill="rgba(255,255,255,0.5)" stroke="white" stroke-width="0.5" stroke-linejoin="round"/>
                <rect x="29" y="39" width="6" height="11" rx="1" fill="white" opacity="0.8"/>
                <rect x="24" y="43" width="16" height="5" rx="1" fill="white" opacity="0.8"/>
            </svg>
            <span class="brand-text">Salud<span>Boyacá</span></span>
        </a>

        <!-- Links -->
        <ul class="home-nav-links" id="home-nav-links">
            <li><a href="${pageContext.request.contextPath}/index" class="active" data-i18n="nav.inicio">Inicio</a></li>
            <li><a href="#servicios" data-i18n="nav.servicios">Servicios</a></li>
            <li><a href="#noticias" data-i18n="nav.noticias">Noticias</a></li>
            <li><a href="#contacto" data-i18n="nav.transparencia">Contacto</a></li>
            <li><a href="${pageContext.request.contextPath}/consulta-cita" data-i18n="nav.consulta">Consulta tu cita</a></li>
        </ul>

        <!-- Extremo derecho -->
        <div class="home-nav-end">
            <!-- Selector de idioma -->
            <div class="lang-pills">
                <a href="?lang=es" class="lang-pill ${sessionScope.lang=='es'||sessionScope.lang==null?'active':''}" title="Español">🇨🇴</a>
                <a href="?lang=en" class="lang-pill ${sessionScope.lang=='en'?'active':''}" title="English">🇺🇸</a>
                <a href="?lang=it" class="lang-pill ${sessionScope.lang=='it'?'active':''}" title="Italiano">🇮🇹</a>
            </div>

            <!-- Botón Agendar -->
            <a href="${pageContext.request.contextPath}/login"
               class="btn-agendar-nav ripple-btn" data-toast-agendar="true" data-i18n="nav.agendar">
                <i class="fas fa-calendar-plus"></i> Agendar cita
            </a>

            <!-- Hamburger -->
            <button class="home-hamburger" id="home-hamburger" aria-label="Menú">
                <i class="fas fa-bars"></i>
            </button>
        </div>
    </nav><!-- /navbar -->


    <!-- ══ SECCIÓN HERO ══════════════════════════════════════════ -->
    <section id="inicio" class="hero-section">
        <div class="container">
            <div class="row align-items-center">

                <!-- Texto izquierda -->
                <div class="col-lg-6 hero-content" data-aos="fade-right">
                    <div class="hero-badge">
                        <i class="fas fa-shield-heart"></i>
                        <span data-i18n="hero.badge">Centro de Salud Municipal · Paipa, Boyacá</span>
                    </div>

                    <h1 class="hero-title" data-i18n="hero.titulo">
                        Tu bienestar,<br>
                        <span class="highlight">nuestra prioridad</span>
                    </h1>

                    <p class="hero-subtitle" data-i18n="hero.subtitulo">
                        Centro de Salud Municipal de Paipa — Cuidamos de ti y tu familia
                        con tecnología moderna y la calidez humana boyacense.
                    </p>

                    <div class="hero-buttons">
                        <a href="${pageContext.request.contextPath}/login"
                           class="btn-hero-primary ripple-btn" data-toast-agendar="true">
                            <i class="fas fa-calendar-plus"></i>
                            <span data-i18n="hero.btn.agendar">Agendar cita</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/consulta-cita"
                           class="btn-hero-glass ripple-btn">
                            <i class="fas fa-search"></i>
                            <span data-i18n="hero.btn.consulta">Consulta tu cita</span>
                        </a>
                    </div>

                    <!-- Estadísticas -->
                    <div class="hero-stats">
                        <div class="hero-stat">
                            <div class="hero-stat-num" data-target="4800" data-suffix="+">0+</div>
                            <div class="hero-stat-label" data-i18n="hero.stat.pacientes">Pacientes</div>
                        </div>
                        <div class="hero-stat">
                            <div class="hero-stat-num" data-target="5" data-suffix="">0</div>
                            <div class="hero-stat-label" data-i18n="hero.stat.especialidades">Especialidades</div>
                        </div>
                        <div class="hero-stat">
                            <div class="hero-stat-num" data-target="15" data-suffix=" años">0 años</div>
                            <div class="hero-stat-label" data-i18n="hero.stat.experiencia">De experiencia</div>
                        </div>
                    </div>
                </div><!-- /col -->

                <!-- Visual derecha: tarjeta de cita 3D -->
                <div class="col-lg-6 hero-visual" data-aos="fade-left" data-aos-delay="150">

                    <!-- Objetos médicos flotantes -->
                    <div class="floating-obj float-cross">
                        <svg viewBox="0 0 60 60" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <defs>
                                <linearGradient id="cross-g" x1="0" y1="0" x2="60" y2="60" gradientUnits="userSpaceOnUse">
                                    <stop offset="0%" stop-color="#00A86B" stop-opacity="0.9"/>
                                    <stop offset="100%" stop-color="#00C07B" stop-opacity="0.6"/>
                                </linearGradient>
                            </defs>
                            <rect x="22" y="4" width="16" height="52" rx="4" fill="url(#cross-g)"/>
                            <rect x="4"  y="22" width="52" height="16" rx="4" fill="url(#cross-g)"/>
                            <rect x="22" y="4" width="16" height="52" rx="4" fill="rgba(255,255,255,0.15)"/>
                        </svg>
                    </div>

                    <div class="floating-obj float-heart">
                        <svg viewBox="0 0 50 50" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <defs>
                                <linearGradient id="heart-g" x1="0" y1="0" x2="50" y2="50" gradientUnits="userSpaceOnUse">
                                    <stop offset="0%" stop-color="#E74C3C" stop-opacity="0.8"/>
                                    <stop offset="100%" stop-color="#C0392B" stop-opacity="0.5"/>
                                </linearGradient>
                            </defs>
                            <path d="M25 42C25 42 4 30 4 17C4 11 9 6 15 6C19 6 22 8 25 12C28 8 31 6 35 6C41 6 46 11 46 17C46 30 25 42 25 42Z"
                                  fill="url(#heart-g)" stroke="rgba(255,255,255,0.3)" stroke-width="1"/>
                            <path d="M14 22 L20 22 L22 17 L25 27 L28 15 L30 22 L36 22"
                                  stroke="rgba(255,255,255,0.7)" stroke-width="1.5" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </div>

                    <div class="floating-obj float-steth">
                        <svg viewBox="0 0 55 55" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <circle cx="27" cy="27" r="20" fill="rgba(46,134,193,0.15)" stroke="rgba(46,134,193,0.5)" stroke-width="1.5"/>
                            <circle cx="27" cy="27" r="10" fill="rgba(46,134,193,0.25)" stroke="rgba(46,134,193,0.6)" stroke-width="1"/>
                            <circle cx="27" cy="27" r="4"  fill="rgba(46,134,193,0.8)"/>
                            <path d="M14 10 Q10 18 14 24 Q18 30 26 30" stroke="rgba(255,255,255,0.5)" stroke-width="2" fill="none" stroke-linecap="round"/>
                            <path d="M40 10 Q44 18 40 24 Q36 30 28 30" stroke="rgba(255,255,255,0.5)" stroke-width="2" fill="none" stroke-linecap="round"/>
                            <line x1="14" y1="10" x2="20" y2="10" stroke="rgba(255,255,255,0.5)" stroke-width="2" stroke-linecap="round"/>
                            <line x1="40" y1="10" x2="34" y2="10" stroke="rgba(255,255,255,0.5)" stroke-width="2" stroke-linecap="round"/>
                        </svg>
                    </div>

                    <!-- Tarjeta de cita virtual 3D -->
                    <div class="cita-card-3d">
                        <div class="cita-card-header">
                            <div class="cita-card-logo">
                                <i class="fas fa-heart-pulse"></i>
                            </div>
                            <div>
                                <div class="cita-card-title">Comprobante de Cita</div>
                                <div class="cita-card-sub">SaludBoyacá · Paipa</div>
                            </div>
                            <span class="cita-card-badge" style="margin-left:auto;">
                                <i class="fas fa-circle" style="font-size:0.5rem;"></i> Confirmada
                            </span>
                        </div>

                        <div class="cita-card-row">
                            <div>
                                <div class="cita-card-label">Paciente</div>
                                <div class="cita-card-value">Ana M. Bernal Cely</div>
                            </div>
                        </div>
                        <div class="cita-card-row">
                            <div>
                                <div class="cita-card-label">Médico</div>
                                <div class="cita-card-value">Dr. Carlos Pedraza</div>
                            </div>
                            <div>
                                <div class="cita-card-label">Especialidad</div>
                                <div class="cita-card-value">Med. General</div>
                            </div>
                        </div>
                        <div class="cita-card-row">
                            <div>
                                <div class="cita-card-label">Fecha</div>
                                <div class="cita-card-value" style="color:var(--primary);font-size:1.05rem;">
                                    <i class="fas fa-calendar-day" style="font-size:0.85rem;"></i> 15 Jun 2026
                                </div>
                            </div>
                            <div>
                                <div class="cita-card-label">Hora</div>
                                <div class="cita-card-value" style="color:var(--primary);font-size:1.05rem;">
                                    <i class="fas fa-clock" style="font-size:0.85rem;"></i> 07:30 AM
                                </div>
                            </div>
                        </div>

                        <div class="cita-card-qr">
                            <!-- QR mockup -->
                            <div class="qr-mock">
                                <c:forEach begin="1" end="25" var="i">
                                    <span></span>
                                </c:forEach>
                            </div>
                            <div class="qr-text">
                                Escanea para verificar<br>
                                <strong style="color:var(--primary);">#CITA-2026-0042</strong>
                            </div>
                        </div>
                    </div><!-- /cita-card-3d -->
                </div><!-- /col visual -->
            </div><!-- /row -->
        </div><!-- /container -->
    </section><!-- /hero -->


    <!-- ══ SECCIÓN SERVICIOS ═════════════════════════════════════ -->
    <section id="servicios" class="section">
        <div class="container">
            <div class="text-center mb-2" data-aos="fade-up">
                <div class="section-label">
                    <i class="fas fa-star"></i>
                    <span data-i18n="servicios.label">Lo que ofrecemos</span>
                </div>
                <h2 class="section-title" data-i18n="servicios.titulo">Nuestros Servicios</h2>
            </div>
            <div class="section-divider" data-aos="fade-up" data-aos-delay="100"></div>

            <div class="row g-4">
                <!-- Medicina General -->
                <div class="col-12 col-sm-6 col-xl-3" data-aos="fade-up" data-aos-delay="0">
                    <div class="service-card s-green">
                        <div class="service-icon"><i class="fas fa-stethoscope"></i></div>
                        <div class="service-title" data-i18n="servicios.med.general">Medicina General</div>
                        <p class="service-desc" data-i18n="servicios.med.general.desc">
                            Atención primaria, consultas de control y seguimiento de enfermedades crónicas para toda la familia.
                        </p>
                        <a href="${pageContext.request.contextPath}/login" class="btn-service">
                            <span data-i18n="servicios.mas.info">Agendar cita</span>
                            <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
                <!-- Pediatría -->
                <div class="col-12 col-sm-6 col-xl-3" data-aos="fade-up" data-aos-delay="80">
                    <div class="service-card s-orange">
                        <div class="service-icon"><i class="fas fa-baby"></i></div>
                        <div class="service-title" data-i18n="servicios.pediatria">Pediatría</div>
                        <p class="service-desc" data-i18n="servicios.pediatria.desc">
                            Cuidado especializado para niños y adolescentes, vacunación y control de crecimiento y desarrollo.
                        </p>
                        <a href="${pageContext.request.contextPath}/login" class="btn-service">
                            <span data-i18n="servicios.mas.info">Agendar cita</span>
                            <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
                <!-- Odontología -->
                <div class="col-12 col-sm-6 col-xl-3" data-aos="fade-up" data-aos-delay="160">
                    <div class="service-card s-blue">
                        <div class="service-icon"><i class="fas fa-tooth"></i></div>
                        <div class="service-title" data-i18n="servicios.odontologia">Odontología</div>
                        <p class="service-desc" data-i18n="servicios.odontologia.desc">
                            Salud oral integral: limpieza, restauraciones, extracciones y revisiones preventivas para todas las edades.
                        </p>
                        <a href="${pageContext.request.contextPath}/login" class="btn-service">
                            <span data-i18n="servicios.mas.info">Agendar cita</span>
                            <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
                <!-- Ginecología -->
                <div class="col-12 col-sm-6 col-xl-3" data-aos="fade-up" data-aos-delay="240">
                    <div class="service-card s-purple">
                        <div class="service-icon"><i class="fas fa-venus"></i></div>
                        <div class="service-title" data-i18n="servicios.ginecologia">Ginecología</div>
                        <p class="service-desc" data-i18n="servicios.ginecologia.desc">
                            Atención integral en salud de la mujer: controles prenatales, citologías y seguimiento reproductivo.
                        </p>
                        <a href="${pageContext.request.contextPath}/login" class="btn-service">
                            <span data-i18n="servicios.mas.info">Agendar cita</span>
                            <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section><!-- /servicios -->


    <!-- ══ SECCIÓN CAMPAÑAS ══════════════════════════════════════ -->
    <section id="noticias" class="section" style="background:rgba(255,255,255,0.018);">
        <div class="container">
            <div class="text-center mb-2" data-aos="fade-up">
                <div class="section-label">
                    <i class="fas fa-bullhorn"></i>
                    <span data-i18n="noticias.label">Campañas activas</span>
                </div>
                <h2 class="section-title" data-i18n="noticias.titulo">Noticias y Campañas</h2>
            </div>
            <div class="section-divider" data-aos="fade-up" data-aos-delay="80"></div>

            <div class="swiper swiper-campaign" data-aos="fade-up" data-aos-delay="150">
                <div class="swiper-wrapper">

                    <!-- Slide 1 -->
                    <div class="swiper-slide">
                        <div class="campaign-card">
                            <div class="campaign-img-bg"
                                 style="background: linear-gradient(135deg,rgba(0,168,107,0.3),rgba(0,80,50,0.5));"></div>
                            <div class="campaign-body">
                                <span class="campaign-badge vacuna" data-i18n="campana.vacuna.badge">Vacunación</span>
                                <div class="campaign-title" data-i18n="campana.vacuna.titulo">Jornada de Vacunación Gratuita</div>
                                <p class="campaign-desc" data-i18n="campana.vacuna.desc">
                                    Protege a tu familia. Jornadas de vacunación gratuitas todos los sábados en el centro de salud.
                                </p>
                                <a href="#" class="btn-campaign" data-i18n="campana.leer.mas">
                                    Leer más <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Slide 2 -->
                    <div class="swiper-slide">
                        <div class="campaign-card">
                            <div class="campaign-img-bg"
                                 style="background: linear-gradient(135deg,rgba(108,52,131,0.3),rgba(60,20,80,0.5));"></div>
                            <div class="campaign-body">
                                <span class="campaign-badge mental" data-i18n="campana.mental.badge">Salud Mental</span>
                                <div class="campaign-title" data-i18n="campana.mental.titulo">Cuidando tu Mente</div>
                                <p class="campaign-desc" data-i18n="campana.mental.desc">
                                    Consultas de psicología gratuitas para adultos mayores y jóvenes de Paipa. Agenda tu cita hoy.
                                </p>
                                <a href="#" class="btn-campaign" data-i18n="campana.leer.mas">
                                    Leer más <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Slide 3 -->
                    <div class="swiper-slide">
                        <div class="campaign-card">
                            <div class="campaign-img-bg"
                                 style="background: linear-gradient(135deg,rgba(243,156,18,0.3),rgba(120,60,0,0.5));"></div>
                            <div class="campaign-body">
                                <span class="campaign-badge dengue" data-i18n="campana.dengue.badge">Prevención</span>
                                <div class="campaign-title" data-i18n="campana.dengue.titulo">Prevención del Dengue</div>
                                <p class="campaign-desc" data-i18n="campana.dengue.desc">
                                    Campaña de fumigación y concientización en barrios y veredas de Paipa. Elimina los criaderos.
                                </p>
                                <a href="#" class="btn-campaign" data-i18n="campana.leer.mas">
                                    Leer más <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Slide 4 -->
                    <div class="swiper-slide">
                        <div class="campaign-card">
                            <div class="campaign-img-bg"
                                 style="background: linear-gradient(135deg,rgba(46,134,193,0.3),rgba(10,40,80,0.5));"></div>
                            <div class="campaign-body">
                                <span class="campaign-badge promo" data-i18n="campana.optometria.badge">Optometría</span>
                                <div class="campaign-title" data-i18n="campana.optometria.titulo">Semana de la Visión</div>
                                <p class="campaign-desc" data-i18n="campana.optometria.desc">
                                    Exámenes visuales gratuitos para niños en edad escolar. Agenda antes del 30 de junio.
                                </p>
                                <a href="#" class="btn-campaign" data-i18n="campana.leer.mas">
                                    Leer más <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>

                </div><!-- /swiper-wrapper -->
                <div class="swiper-pagination"></div>
            </div><!-- /swiper -->
        </div>
    </section><!-- /noticias -->


    <!-- ══ SECCIÓN CONTACTO / HORARIOS ══════════════════════════ -->
    <section id="contacto" class="section contact-section">
        <div class="container">
            <div class="text-center mb-2" data-aos="fade-up">
                <div class="section-label">
                    <i class="fas fa-map-marker-alt"></i>
                    <span data-i18n="contacto.label">Encuéntranos</span>
                </div>
                <h2 class="section-title" data-i18n="contacto.titulo">Horarios y Ubicación</h2>
            </div>
            <div class="section-divider" data-aos="fade-up" data-aos-delay="80"></div>

            <div class="row g-4">

                <!-- Horarios -->
                <div class="col-12 col-md-4" data-aos="fade-up" data-aos-delay="0">
                    <div class="contact-card">
                        <div class="contact-icon"><i class="fas fa-clock"></i></div>
                        <div class="contact-title" data-i18n="contacto.horarios">Horarios de Atención</div>
                        <table class="horario-table mt-3">
                            <tr><td data-i18n="contacto.lunes.viernes">Lunes – Viernes</td><td>7:00 AM – 5:00 PM</td></tr>
                            <tr><td data-i18n="contacto.sabados">Sábados</td><td>7:00 AM – 12:00 PM</td></tr>
                            <tr><td data-i18n="contacto.urgencias">Urgencias</td><td style="color:var(--primary);font-weight:700;">24/7</td></tr>
                        </table>
                    </div>
                </div>

                <!-- Información de contacto -->
                <div class="col-12 col-md-4" data-aos="fade-up" data-aos-delay="100">
                    <div class="contact-card">
                        <div class="contact-icon"><i class="fas fa-phone-alt"></i></div>
                        <div class="contact-title" data-i18n="contacto.info">Información de Contacto</div>
                        <div class="contact-text mt-3">
                            <div style="margin-bottom:0.75rem;">
                                <i class="fas fa-map-marker-alt" style="color:var(--primary);width:18px;"></i>
                                Calle 23 #5-42, Paipa, Boyacá
                            </div>
                            <div style="margin-bottom:0.75rem;">
                                <i class="fas fa-phone" style="color:var(--primary);width:18px;"></i>
                                (608) 785-4321
                            </div>
                            <div style="margin-bottom:0.75rem;">
                                <i class="fas fa-envelope" style="color:var(--primary);width:18px;"></i>
                                salud@paipa.gov.co
                            </div>
                            <div>
                                <i class="fas fa-globe" style="color:var(--primary);width:18px;"></i>
                                www.saludboyaca.gov.co
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Mapa embebido -->
                <div class="col-12 col-md-4" data-aos="fade-up" data-aos-delay="200">
                    <div class="contact-card" style="padding:0;overflow:hidden;">
                        <div class="map-embed">
                            <iframe
                                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3974.8!2d-73.113!3d5.778!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2sPaipa%2C+Boyac%C3%A1!5e0!3m2!1ses!2sco!4v1620000000000"
                                allowfullscreen="" loading="lazy"
                                referrerpolicy="no-referrer-when-downgrade"
                                title="Ubicación Centro de Salud Paipa">
                            </iframe>
                        </div>
                    </div>
                </div>

            </div><!-- /row -->
        </div>
    </section><!-- /contacto -->


    <!-- ══ FOOTER ════════════════════════════════════════════════ -->
    <footer class="home-footer">
        <div class="container">
            <div class="row g-4">

                <!-- Columna 1: Brand -->
                <div class="col-12 col-md-4" data-aos="fade-up" data-aos-delay="0">
                    <div class="footer-logo-text">Salud<span>Boyacá</span></div>
                    <p class="footer-tagline" data-i18n="footer.tagline">
                        Centro de Salud Municipal de Paipa, Boyacá. Comprometidos con la salud y el bienestar de nuestra comunidad.
                    </p>
                    <div class="footer-social">
                        <a href="#" class="social-btn" title="Facebook"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="social-btn" title="Instagram"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-btn" title="Twitter/X"><i class="fab fa-x-twitter"></i></a>
                        <a href="#" class="social-btn" title="WhatsApp"><i class="fab fa-whatsapp"></i></a>
                        <a href="#" class="social-btn" title="YouTube"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>

                <!-- Columna 2: Enlaces -->
                <div class="col-6 col-md-2" data-aos="fade-up" data-aos-delay="80">
                    <div class="footer-heading" data-i18n="footer.enlaces">Enlaces</div>
                    <ul class="footer-links">
                        <li><a href="${pageContext.request.contextPath}/index" data-i18n="nav.inicio">Inicio</a></li>
                        <li><a href="#servicios" data-i18n="nav.servicios">Servicios</a></li>
                        <li><a href="#noticias" data-i18n="nav.noticias">Noticias</a></li>
                        <li><a href="#contacto" data-i18n="footer.contacto">Contacto</a></li>
                        <li><a href="${pageContext.request.contextPath}/consulta-cita" data-i18n="nav.consulta">Consulta tu cita</a></li>
                        <li><a href="${pageContext.request.contextPath}/login" data-i18n="nav.agendar">Agendar cita</a></li>
                    </ul>
                </div>

                <!-- Columna 3: Servicios -->
                <div class="col-6 col-md-2" data-aos="fade-up" data-aos-delay="120">
                    <div class="footer-heading" data-i18n="footer.servicios">Servicios</div>
                    <ul class="footer-links">
                        <li><a href="${pageContext.request.contextPath}/login" data-i18n="servicios.med.general">Medicina General</a></li>
                        <li><a href="${pageContext.request.contextPath}/login" data-i18n="servicios.pediatria">Pediatría</a></li>
                        <li><a href="${pageContext.request.contextPath}/login" data-i18n="servicios.odontologia">Odontología</a></li>
                        <li><a href="${pageContext.request.contextPath}/login" data-i18n="servicios.ginecologia">Ginecología</a></li>
                        <li><a href="${pageContext.request.contextPath}/login">Optometría</a></li>
                    </ul>
                </div>

                <!-- Columna 4: Aliados -->
                <div class="col-12 col-md-4" data-aos="fade-up" data-aos-delay="160">
                    <div class="footer-heading" data-i18n="footer.aliados">Aliados Institucionales</div>
                    <div>
                        <span class="footer-partner"><i class="fas fa-graduation-cap" style="color:var(--primary);"></i> SENA</span>
                        <span class="footer-partner"><i class="fas fa-building" style="color:var(--gold);"></i> Gobernación de Boyacá</span>
                        <span class="footer-partner"><i class="fas fa-hospital" style="color:var(--blue-accent);"></i> Min. Salud</span>
                        <span class="footer-partner"><i class="fas fa-city" style="color:var(--orange);"></i> Alcaldía de Paipa</span>
                    </div>
                </div>

            </div><!-- /row -->

            <!-- Footer bottom -->
            <div class="footer-bottom">
                <span data-i18n="footer.copy">© 2026 SaludBoyacá · SENA CIMM · Regional Boyacá · Centro de Salud Municipal de Paipa</span>
            </div>
        </div>
    </footer>

</div><!-- /page-content -->


<!-- ══ SCRIPTS ══════════════════════════════════════════════════ -->
<!-- tsParticles -->
<script src="https://cdn.jsdelivr.net/npm/tsparticles@2.12.0/tsparticles.bundle.min.js"></script>
<!-- Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<!-- Vanilla Tilt -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.1/vanilla-tilt.min.js"></script>
<!-- Swiper -->
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- AOS -->
<script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script>
<!-- JS de la landing -->
<script src="${pageContext.request.contextPath}/resources/js/home-3d.js"></script>

</body>
</html>
