/* ═══════════════════════════════════════════════════════════════════
   SaludBoyacá — home-3d.js  (i18n incluido)
   ═══════════════════════════════════════════════════════════════════ */

/* ── DICCIONARIO i18n COMPLETO (3 idiomas) ──────────────────────── */
var HOME_I18N = {
  es: {
    'loader.texto':               'Preparando tu atención...',
    'nav.inicio':                 'Inicio',
    'nav.servicios':              'Servicios',
    'nav.noticias':               'Noticias',
    'nav.transparencia':          'Contacto',
    'nav.consulta':               'Consulta tu cita',
    'nav.agendar':                'Agendar cita',
    'hero.badge':                 'Centro de Salud Municipal · Paipa, Boyacá',
    'hero.titulo':                'Tu bienestar, nuestra prioridad',
    'hero.subtitulo':             'Centro de Salud Municipal de Paipa — Cuidamos de ti y tu familia con tecnología moderna y la calidez humana boyacense.',
    'hero.btn.agendar':           'Agendar cita',
    'hero.btn.consulta':          'Consulta tu cita',
    'hero.stat.pacientes':        'Pacientes',
    'hero.stat.especialidades':   'Especialidades',
    'hero.stat.experiencia':      'De experiencia',
    'servicios.label':            'Lo que ofrecemos',
    'servicios.titulo':           'Nuestros Servicios',
    'servicios.med.general':      'Medicina General',
    'servicios.med.general.desc': 'Atención primaria, consultas de control y seguimiento de enfermedades crónicas para toda la familia.',
    'servicios.pediatria':        'Pediatría',
    'servicios.pediatria.desc':   'Cuidado especializado para niños y adolescentes, vacunación y control de crecimiento.',
    'servicios.odontologia':      'Odontología',
    'servicios.odontologia.desc': 'Salud oral integral: limpieza, restauraciones y revisiones preventivas para todas las edades.',
    'servicios.ginecologia':      'Ginecología',
    'servicios.ginecologia.desc': 'Atención integral en salud de la mujer: controles prenatales, citologías y seguimiento reproductivo.',
    'servicios.mas.info':         'Agendar cita',
    'noticias.label':             'Campañas activas',
    'noticias.titulo':            'Noticias y Campañas',
    'campana.vacuna.badge':       'Vacunación',
    'campana.vacuna.titulo':      'Jornada de Vacunación Gratuita',
    'campana.vacuna.desc':        'Protege a tu familia. Jornadas de vacunación gratuitas todos los sábados en el centro de salud.',
    'campana.mental.badge':       'Salud Mental',
    'campana.mental.titulo':      'Cuidando tu Mente',
    'campana.mental.desc':        'Consultas de psicología gratuitas para adultos mayores y jóvenes de Paipa.',
    'campana.dengue.badge':       'Prevención',
    'campana.dengue.titulo':      'Prevención del Dengue',
    'campana.dengue.desc':        'Campaña de fumigación y concientización en barrios y veredas de Paipa.',
    'campana.optometria.badge':   'Optometría',
    'campana.optometria.titulo':  'Semana de la Visión',
    'campana.optometria.desc':    'Exámenes visuales gratuitos para niños en edad escolar.',
    'campana.leer.mas':           'Leer más',
    'contacto.label':             'Encuéntranos',
    'contacto.titulo':            'Horarios y Ubicación',
    'contacto.horarios':          'Horarios de Atención',
    'contacto.lunes.viernes':     'Lunes – Viernes',
    'contacto.sabados':           'Sábados',
    'contacto.urgencias':         'Urgencias',
    'contacto.info':              'Información de Contacto',
    'footer.tagline':             'Centro de Salud Municipal de Paipa, Boyacá. Comprometidos con la salud y el bienestar de nuestra comunidad.',
    'footer.enlaces':             'Enlaces',
    'footer.servicios':           'Servicios',
    'footer.aliados':             'Aliados Institucionales',
    'footer.contacto':            'Contacto',
    'footer.copy':                '© 2026 SaludBoyacá · SENA CIMM · Regional Boyacá · Centro de Salud Municipal de Paipa'
  },
  en: {
    'loader.texto':               'Preparing your care...',
    'nav.inicio':                 'Home',
    'nav.servicios':              'Services',
    'nav.noticias':               'News',
    'nav.transparencia':          'Contact',
    'nav.consulta':               'Check your appointment',
    'nav.agendar':                'Book appointment',
    'hero.badge':                 'Municipal Health Center · Paipa, Boyacá',
    'hero.titulo':                'Your wellbeing, our priority',
    'hero.subtitulo':             'Municipal Health Center of Paipa — We care for you and your family with modern technology and warm human care.',
    'hero.btn.agendar':           'Book appointment',
    'hero.btn.consulta':          'Check your appointment',
    'hero.stat.pacientes':        'Patients',
    'hero.stat.especialidades':   'Specialties',
    'hero.stat.experiencia':      'Years of experience',
    'servicios.label':            'What we offer',
    'servicios.titulo':           'Our Services',
    'servicios.med.general':      'General Medicine',
    'servicios.med.general.desc': 'Primary care, check-ups and chronic disease follow-up for the whole family.',
    'servicios.pediatria':        'Pediatrics',
    'servicios.pediatria.desc':   'Specialized care for children and adolescents, vaccinations and growth monitoring.',
    'servicios.odontologia':      'Dentistry',
    'servicios.odontologia.desc': 'Comprehensive oral health: cleanings, restorations and preventive check-ups for all ages.',
    'servicios.ginecologia':      'Gynecology',
    'servicios.ginecologia.desc': "Comprehensive women's health: prenatal care, pap smears and reproductive follow-up.",
    'servicios.mas.info':         'Book appointment',
    'noticias.label':             'Active campaigns',
    'noticias.titulo':            'News & Campaigns',
    'campana.vacuna.badge':       'Vaccination',
    'campana.vacuna.titulo':      'Free Vaccination Day',
    'campana.vacuna.desc':        'Protect your family. Free vaccination days every Saturday at the health center.',
    'campana.mental.badge':       'Mental Health',
    'campana.mental.titulo':      'Caring for Your Mind',
    'campana.mental.desc':        'Free psychology consultations for seniors and young people in Paipa.',
    'campana.dengue.badge':       'Prevention',
    'campana.dengue.titulo':      'Dengue Prevention',
    'campana.dengue.desc':        'Fumigation campaign and awareness in Paipa neighborhoods and villages.',
    'campana.optometria.badge':   'Optometry',
    'campana.optometria.titulo':  'Vision Week',
    'campana.optometria.desc':    'Free eye exams for school-age children.',
    'campana.leer.mas':           'Read more',
    'contacto.label':             'Find us',
    'contacto.titulo':            'Hours & Location',
    'contacto.horarios':          'Opening Hours',
    'contacto.lunes.viernes':     'Monday – Friday',
    'contacto.sabados':           'Saturdays',
    'contacto.urgencias':         'Emergencies',
    'contacto.info':              'Contact Information',
    'footer.tagline':             'Municipal Health Center of Paipa, Boyacá. Committed to the health and wellbeing of our community.',
    'footer.enlaces':             'Links',
    'footer.servicios':           'Services',
    'footer.aliados':             'Institutional Partners',
    'footer.contacto':            'Contact',
    'footer.copy':                '© 2026 SaludBoyacá · SENA CIMM · Boyacá Region · Municipal Health Center of Paipa'
  },
  it: {
    'loader.texto':               'Preparando la tua cura...',
    'nav.inicio':                 'Inizio',
    'nav.servicios':              'Servizi',
    'nav.noticias':               'Notizie',
    'nav.transparencia':          'Contatti',
    'nav.consulta':               'Controlla appuntamento',
    'nav.agendar':                'Prenota appuntamento',
    'hero.badge':                 'Centro Sanitario Municipale · Paipa, Boyacá',
    'hero.titulo':                'Il tuo benessere, la nostra priorità',
    'hero.subtitulo':             'Centro Sanitario Municipale di Paipa — Ci prendiamo cura di te e della tua famiglia con tecnologia moderna e calore umano.',
    'hero.btn.agendar':           'Prenota appuntamento',
    'hero.btn.consulta':          'Controlla appuntamento',
    'hero.stat.pacientes':        'Pazienti',
    'hero.stat.especialidades':   'Specialità',
    'hero.stat.experiencia':      'Anni di esperienza',
    'servicios.label':            'Cosa offriamo',
    'servicios.titulo':           'I Nostri Servizi',
    'servicios.med.general':      'Medicina Generale',
    'servicios.med.general.desc': 'Cure primarie, visite di controllo e follow-up per tutta la famiglia.',
    'servicios.pediatria':        'Pediatria',
    'servicios.pediatria.desc':   'Assistenza per bambini e adolescenti, vaccinazioni e monitoraggio della crescita.',
    'servicios.odontologia':      'Odontoiatria',
    'servicios.odontologia.desc': 'Salute orale completa: pulizie, restauri e controlli preventivi per tutte le età.',
    'servicios.ginecologia':      'Ginecologia',
    'servicios.ginecologia.desc': 'Assistenza sanitaria femminile: cure prenatali, citologie e follow-up riproduttivo.',
    'servicios.mas.info':         'Prenota appuntamento',
    'noticias.label':             'Campagne attive',
    'noticias.titulo':            'Notizie e Campagne',
    'campana.vacuna.badge':       'Vaccinazione',
    'campana.vacuna.titulo':      'Giornata di Vaccinazione Gratuita',
    'campana.vacuna.desc':        'Proteggi la tua famiglia. Giornate di vaccinazione gratuite ogni sabato.',
    'campana.mental.badge':       'Salute Mentale',
    'campana.mental.titulo':      'Prendersi Cura della Mente',
    'campana.mental.desc':        'Consulenze psicologiche gratuite per anziani e giovani di Paipa.',
    'campana.dengue.badge':       'Prevenzione',
    'campana.dengue.titulo':      'Prevenzione della Dengue',
    'campana.dengue.desc':        'Campagna di fumigazione e sensibilizzazione a Paipa.',
    'campana.optometria.badge':   'Optometria',
    'campana.optometria.titulo':  'Settimana della Vista',
    'campana.optometria.desc':    'Esami visivi gratuiti per bambini in età scolare.',
    'campana.leer.mas':           'Leggi di più',
    'contacto.label':             'Trovaci',
    'contacto.titulo':            'Orari e Posizione',
    'contacto.horarios':          'Orari di apertura',
    'contacto.lunes.viernes':     'Lunedì – Venerdì',
    'contacto.sabados':           'Sabati',
    'contacto.urgencias':         'Urgenze',
    'contacto.info':              'Informazioni di contatto',
    'footer.tagline':             'Centro Sanitario Municipale di Paipa, Boyacá. Impegnati per la salute della nostra comunità.',
    'footer.enlaces':             'Link',
    'footer.servicios':           'Servizi',
    'footer.aliados':             'Partner Istituzionali',
    'footer.contacto':            'Contatti',
    'footer.copy':                '© 2026 SaludBoyacá · SENA CIMM · Regione Boyacá · Centro Sanitario Municipale di Paipa'
  }
};

/* ── DETECTAR IDIOMA (URL > sessionScope > localStorage) ─────────── */
function detectHomeLang() {
  var url   = new URLSearchParams(window.location.search).get('lang');
  if (url && HOME_I18N[url]) return url;
  var html  = document.documentElement.lang;
  if (html  && HOME_I18N[html]) return html;
  var local = localStorage.getItem('sb_lang');
  if (local && HOME_I18N[local]) return local;
  return 'es';
}

/* ── APLICAR TRADUCCIONES A TODOS LOS [data-i18n] ─────────────────── */
function applyHomeI18n(lang) {
  var dict = HOME_I18N[lang] || HOME_I18N['es'];
  document.querySelectorAll('[data-i18n]').forEach(function(el) {
    var key = el.getAttribute('data-i18n');
    if (dict[key] !== undefined) el.textContent = dict[key];
  });
  // Marcar botón activo
  document.querySelectorAll('.lang-pill').forEach(function(btn) {
    var href  = btn.getAttribute('href') || '';
    var match = href.match(/lang=([a-z]{2})/);
    if (match) {
      btn.classList.toggle('active', match[1] === lang);
    }
  });
  localStorage.setItem('sb_lang', lang);
}

/* ═══════════════════════════════════════════════════════════════════
   Código original home-3d.js (loader, partículas, tilt, swiper, etc.)
   ═══════════════════════════════════════════════════════════════════ */

/* ── 1. LOADER ──────────────────────────────────────────────────── */
window.addEventListener('load', function () {
    setTimeout(function () {
        var loader = document.getElementById('page-loader');
        if (loader) {
            loader.classList.add('hidden');
            setTimeout(function () { loader.style.display = 'none'; }, 700);
        }
    }, 1800);
});

/* ── 2. DOMContentLoaded ────────────────────────────────────────── */
document.addEventListener('DOMContentLoaded', function () {

    // Aplicar idioma al cargar la página
    var currentLang = detectHomeLang();
    applyHomeI18n(currentLang);

    /* ── tsParticles ─────────────────────────────────────────── */
    if (typeof tsParticles !== 'undefined') {
        tsParticles.load('tsparticles', {
            fpsLimit: 60,
            particles: {
                number: { value: 50, density: { enable: true, value_area: 900 } },
                color:  { value: ['#D4AF37', '#00A86B', '#7FB3D3'] },
                shape:  { type: 'circle' },
                opacity: { value: 0.4, random: true,
                    animation: { enable: true, speed: 0.5, minimumValue: 0.1, sync: false } },
                size: { value: 2.5, random: { enable: true, minimumValue: 1 } },
                links: { enable: true, distance: 160,
                    color: 'rgba(255,255,255,0.05)', opacity: 0.25, width: 1 },
                move: { enable: true, speed: 0.55, random: true,
                    outModes: { default: 'out' } }
            },
            interactivity: {
                events: { onHover: { enable: true, mode: 'bubble' } },
                modes:  { bubble: { distance: 100, size: 4, duration: 2, opacity: 0.55 } }
            },
            detectRetina: true
        });
    }

    /* ── Vanilla Tilt ────────────────────────────────────────── */
    if (typeof VanillaTilt !== 'undefined') {
        VanillaTilt.init(document.querySelectorAll('.service-card'), {
            max: 6, speed: 400, glare: true, 'max-glare': 0.1, scale: 1.02
        });
    }

    /* ── AOS ─────────────────────────────────────────────────── */
    if (typeof AOS !== 'undefined') {
        AOS.init({ duration: 700, easing: 'ease-out-cubic', once: true, offset: 60 });
    }

    /* ── Swiper ──────────────────────────────────────────────── */
    if (typeof Swiper !== 'undefined') {
        new Swiper('.swiper-campaign', {
            slidesPerView: 1.15, spaceBetween: 20, loop: true,
            autoplay: { delay: 4000, disableOnInteraction: false },
            pagination: { el: '.swiper-pagination', clickable: true },
            breakpoints: {
                576: { slidesPerView: 2, spaceBetween: 20 },
                992: { slidesPerView: 3, spaceBetween: 24 }
            }
        });
    }

    /* ── Hamburger ───────────────────────────────────────────── */
    var hamburger = document.getElementById('home-hamburger');
    var navLinks  = document.getElementById('home-nav-links');
    if (hamburger && navLinks) {
        hamburger.addEventListener('click', function () {
            navLinks.classList.toggle('open');
            var icon = hamburger.querySelector('i');
            if (icon) icon.className = navLinks.classList.contains('open')
                ? 'fas fa-times' : 'fas fa-bars';
        });
        document.addEventListener('click', function (e) {
            if (!hamburger.contains(e.target) && !navLinks.contains(e.target)) {
                navLinks.classList.remove('open');
                var icon = hamburger.querySelector('i');
                if (icon) icon.className = 'fas fa-bars';
            }
        });
    }

    /* ── Ripple ──────────────────────────────────────────────── */
    document.addEventListener('click', function (e) {
        var btn = e.target.closest('.ripple-btn');
        if (!btn) return;
        var rect = btn.getBoundingClientRect();
        var size = Math.max(rect.width, rect.height) * 1.8;
        var wave = document.createElement('span');
        wave.className = 'ripple-wave';
        wave.style.cssText = 'width:'+size+'px;height:'+size+'px;' +
            'left:'+(e.clientX-rect.left-size/2)+'px;' +
            'top:' +(e.clientY-rect.top -size/2)+'px;';
        btn.appendChild(wave);
        wave.addEventListener('animationend', function () { wave.remove(); });
    });

    /* ── Parallax ────────────────────────────────────────────── */
    var mountain   = document.querySelector('.mountain-bg');
    var heroVisual = document.querySelector('.hero-visual');
    window.addEventListener('scroll', function () {
        var sy = window.scrollY;
        if (mountain)   mountain.style.transform   = 'translateY('+(sy*0.12)+'px)';
        if (heroVisual) heroVisual.style.transform = 'translateY('+(sy*0.06)+'px)';
    }, { passive: true });

    /* ── Toast agendar ───────────────────────────────────────── */
    document.querySelectorAll('[data-toast-agendar]').forEach(function (btn) {
        btn.addEventListener('click', function () {
            showHomeToast('Serás redirigido al sistema de autenticación.', 'Agendando cita');
        });
    });

    /* ── Navbar sombra ───────────────────────────────────────── */
    window.addEventListener('scroll', function () {
        var nav = document.querySelector('.home-navbar');
        if (nav) nav.style.boxShadow = window.scrollY > 30
            ? '0 8px 40px rgba(0,0,0,0.55)'
            : '0 4px 30px rgba(0,0,0,0.4)';
    }, { passive: true });

    /* ── Contador estadísticas hero ──────────────────────────── */
    var counted  = false;
    var statNums = document.querySelectorAll('.hero-stat-num[data-target]');
    if (statNums.length > 0) {
        var obs = new IntersectionObserver(function (entries) {
            if (entries[0].isIntersecting && !counted) {
                counted = true;
                statNums.forEach(function (el) {
                    var target = parseInt(el.getAttribute('data-target'));
                    var suffix = el.getAttribute('data-suffix') || '';
                    var cur = 0, step = Math.max(1, Math.ceil(target/50));
                    var tmr = setInterval(function () {
                        cur = Math.min(cur+step, target);
                        el.textContent = cur.toLocaleString()+suffix;
                        if (cur >= target) clearInterval(tmr);
                    }, 30);
                });
                obs.disconnect();
            }
        }, { threshold: 0.3 });
        obs.observe(statNums[0]);
    }

});

/* ── TOAST ──────────────────────────────────────────────────────── */
function showHomeToast(msg, title) {
    var c = document.querySelector('.home-toast-container');
    if (!c) {
        c = document.createElement('div');
        c.className = 'home-toast-container';
        document.body.appendChild(c);
    }
    if (c.children.length >= 3) {
        var first = c.firstElementChild;
        if (first) { first.classList.add('hide'); setTimeout(function(){ first.remove(); }, 400); }
    }
    var t = document.createElement('div');
    t.className = 'home-toast';
    t.style.position = 'relative';
    t.innerHTML = '<div class="home-toast-icon"><i class="fas fa-calendar-check"></i></div>' +
        '<div class="home-toast-body"><div class="toast-title">'+(title||'Aviso')+'</div>' +
        '<div class="toast-msg">'+msg+'</div></div>' +
        '<div class="home-toast-progress"></div>';
    c.appendChild(t);
    requestAnimationFrame(function(){
        requestAnimationFrame(function(){ t.classList.add('show'); });
    });
    setTimeout(function(){
        t.classList.remove('show'); t.classList.add('hide');
        setTimeout(function(){ t.remove(); }, 500);
    }, 4200);
}
