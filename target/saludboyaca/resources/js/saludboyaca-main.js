/* ═══════════════════════════════════════════════════════════════════
   SALUDBOYACÁ — saludboyaca-main.js
   Componentes JS: Partículas, Tilt, Ripple, OTP, Toast, Loader, i18n
   ═══════════════════════════════════════════════════════════════════ */

/* ── 1. INICIALIZACIÓN GENERAL ──────────────────────────────────────── */
document.addEventListener('DOMContentLoaded', () => {
  SaludBoyaca.initParticles();
  SaludBoyaca.initRipple();
  SaludBoyaca.initNavbar();
  SaludBoyaca.initLang();

  // Inicializar tilt si hay tarjetas KPI
  if (document.querySelectorAll('.kpi-card').length > 0) {
    SaludBoyaca.initTilt();
  }
});

/* ── NAMESPACE PRINCIPAL ────────────────────────────────────────────── */
const SaludBoyaca = {

  /* ── PARTÍCULAS ─────────────────────────────────────────────────── */
  initParticles() {
    if (typeof tsParticles === 'undefined') return;
    tsParticles.load("tsparticles", {
      fpsLimit: 60,
      particles: {
        number: { value: 55, density: { enable: true, value_area: 900 } },
        color: {
          value: ["#D4AF37", "#00A86B", "#7FB3D3"]
        },
        shape: { type: "circle" },
        opacity: {
          value: 0.45,
          random: true,
          animation: { enable: true, speed: 0.5, minimumValue: 0.1, sync: false }
        },
        size: {
          value: 2.5,
          random: { enable: true, minimumValue: 1 }
        },
        links: {
          enable: true,
          distance: 160,
          color: "rgba(255,255,255,0.06)",
          opacity: 0.3,
          width: 1
        },
        move: {
          enable: true,
          speed: 0.6,
          direction: "none",
          random: true,
          straight: false,
          outModes: { default: "out" }
        }
      },
      interactivity: {
        events: {
          onHover: { enable: true, mode: "bubble" },
          onClick: { enable: false }
        },
        modes: {
          bubble: { distance: 100, size: 4, duration: 2, opacity: 0.6 }
        }
      },
      detectRetina: true
    });
  },

  /* ── VANILLA TILT (solo KPI cards) ─────────────────────────────── */
  initTilt() {
    if (typeof VanillaTilt === 'undefined') return;
    VanillaTilt.init(document.querySelectorAll('.kpi-card'), {
      max:        5,
      speed:      400,
      glare:      true,
      'max-glare': 0.08,
      scale:      1.02,
      perspective: 1000
    });
  },

  /* ── RIPPLE EFFECT ──────────────────────────────────────────────── */
  initRipple() {
    document.addEventListener('click', function(e) {
      const btn = e.target.closest('.btn-3d');
      if (!btn) return;

      const rect = btn.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;
      const size = Math.max(rect.width, rect.height) * 1.8;

      const ripple = document.createElement('span');
      ripple.className = 'ripple-wave';
      ripple.style.cssText = `
        width: ${size}px; height: ${size}px;
        left: ${x - size/2}px; top: ${y - size/2}px;
      `;

      btn.appendChild(ripple);
      ripple.addEventListener('animationend', () => ripple.remove());
    });
  },

  /* ── NAVBAR HAMBURGUESA ─────────────────────────────────────────── */
  initNavbar() {
    const hamburger = document.querySelector('.navbar-hamburger');
    const nav = document.querySelector('.navbar-nav');
    if (!hamburger || !nav) return;

    hamburger.addEventListener('click', () => {
      nav.classList.toggle('open');
      const icon = hamburger.querySelector('i');
      if (icon) {
        icon.className = nav.classList.contains('open')
          ? 'fas fa-times'
          : 'fas fa-bars';
      }
    });

    // Cerrar al hacer clic fuera
    document.addEventListener('click', (e) => {
      if (!hamburger.contains(e.target) && !nav.contains(e.target)) {
        nav.classList.remove('open');
        const icon = hamburger.querySelector('i');
        if (icon) icon.className = 'fas fa-bars';
      }
    });
  },

  /* ── SELECTOR DE IDIOMA ─────────────────────────────────────────── */
  initLang() {
    const langBtns = document.querySelectorAll('.lang-btn');
    const urlParams = new URLSearchParams(window.location.search);
    const currentLang = urlParams.get('lang')
      || document.documentElement.lang
      || localStorage.getItem('sb_lang')
      || 'es';

    langBtns.forEach(btn => {
      if (btn.dataset.lang === currentLang) {
        btn.classList.add('active');
      }
    });
  }
};

/* ── 2. SISTEMA DE TOASTS ───────────────────────────────────────────── */
const Toast = (() => {
  let container;

  const icons = {
    success: 'fa-check-circle',
    error:   'fa-exclamation-circle',
    info:    'fa-info-circle',
    warning: 'fa-exclamation-triangle'
  };

  const titles = {
    success: 'Éxito',
    error:   'Error',
    info:    'Información',
    warning: 'Advertencia'
  };

  function getContainer() {
    if (!container) {
      container = document.getElementById('toast-container');
      if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        container.className = 'toast-container';
        document.body.appendChild(container);
      }
    }
    return container;
  }

  function show(message, type = 'info', titleOverride = null, duration = 4000) {
    const c = getContainer();

    // Máximo 3 toasts
    const existingToasts = c.querySelectorAll('.toast-glass');
    if (existingToasts.length >= 3) {
      remove(existingToasts[0]);
    }

    const toast = document.createElement('div');
    toast.className = `toast-glass ${type}`;
    toast.innerHTML = `
      <div class="toast-icon"><i class="fas ${icons[type] || icons.info}"></i></div>
      <div class="toast-body">
        <div class="toast-title">${titleOverride || titles[type] || 'Notificación'}</div>
        <div class="toast-message">${message}</div>
      </div>
      <button class="toast-close" aria-label="Cerrar">
        <i class="fas fa-times"></i>
      </button>
      <div class="toast-progress"></div>
    `;

    c.appendChild(toast);

    // Trigger animation
    requestAnimationFrame(() => {
      requestAnimationFrame(() => toast.classList.add('show'));
    });

    toast.querySelector('.toast-close').addEventListener('click', () => remove(toast));

    // Auto-remove
    setTimeout(() => remove(toast), duration);

    return toast;
  }

  function remove(toast) {
    if (!toast || !toast.parentNode) return;
    toast.classList.remove('show');
    toast.classList.add('hide');
    setTimeout(() => toast.remove(), 500);
  }

  return { show };
})();

/* ── 3. LOADER ──────────────────────────────────────────────────────── */
const Loader = (() => {
  let overlay;

  const messages = [
    'Preparando tu atención...',
    'Cargando datos clínicos...',
    'Procesando solicitud...',
    'Un momento por favor...'
  ];

  function getOverlay() {
    if (!overlay) {
      overlay = document.getElementById('loader-overlay');
      if (!overlay) {
        overlay = document.createElement('div');
        overlay.id = 'loader-overlay';
        overlay.className = 'loader-overlay';
        overlay.innerHTML = `
          <div class="loader-heart-container">
            <div class="loader-ring"></div>
            <div class="loader-heart">&#10084;</div>
          </div>
          <div class="loader-text" id="loader-text">Preparando tu atención...</div>
        `;
        document.body.appendChild(overlay);
      }
    }
    return overlay;
  }

  function show(msg) {
    const o = getOverlay();
    const textEl = o.querySelector('#loader-text');
    if (textEl) textEl.textContent = msg || messages[Math.floor(Math.random() * messages.length)];
    o.classList.add('visible');
  }

  function hide() {
    const o = getOverlay();
    o.classList.remove('visible');
  }

  function withLoader(fn, msg, delay = 1500) {
    show(msg);
    return new Promise(resolve => {
      setTimeout(async () => {
        try { await fn(); }
        catch(e) { console.error(e); }
        finally { hide(); resolve(); }
      }, delay);
    });
  }

  return { show, hide, withLoader };
})();

/* ── 4. MODALES ─────────────────────────────────────────────────────── */
const Modal = (() => {
  function open(modalId) {
    const backdrop = document.getElementById(modalId);
    if (!backdrop) return;
    backdrop.classList.add('open');
    document.body.style.overflow = 'hidden';
  }

  function close(modalId) {
    const backdrop = document.getElementById(modalId);
    if (!backdrop) return;
    backdrop.classList.add('closing');
    setTimeout(() => {
      backdrop.classList.remove('open', 'closing');
      document.body.style.overflow = '';
    }, 300);
  }

  // Cerrar al hacer clic en backdrop
  document.addEventListener('click', (e) => {
    if (e.target.classList.contains('modal-backdrop-blur')) {
      close(e.target.id);
    }
    // Botones data-modal-close
    const closeBtn = e.target.closest('[data-modal-close]');
    if (closeBtn) {
      close(closeBtn.dataset.modalClose);
    }
    // Botones data-modal-open
    const openBtn = e.target.closest('[data-modal-open]');
    if (openBtn) {
      open(openBtn.dataset.modalOpen);
    }
  });

  // Cerrar con Escape
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      const openModal = document.querySelector('.modal-backdrop-blur.open');
      if (openModal) close(openModal.id);
    }
  });

  return { open, close };
})();

/* ── 5. CONTADOR OTP ────────────────────────────────────────────────── */
const OTPTimer = (() => {
  let interval;
  const TOTAL = 5 * 60; // 5 minutos en segundos
  const CIRCUNFERENCIA = 251.2; // 2 * π * 40

  function pad(n) {
    return String(n).padStart(2, '0');
  }

  function init(progressEl, textEl, onExpire) {
    if (!progressEl || !textEl) return;

    let remaining = TOTAL;

    function tick() {
      remaining--;

      // Actualizar círculo SVG
      const offset = CIRCUNFERENCIA * (1 - remaining / TOTAL);
      progressEl.style.strokeDashoffset = offset;

      // Actualizar texto
      const mins = Math.floor(remaining / 60);
      const secs = remaining % 60;
      textEl.textContent = `${pad(mins)}:${pad(secs)}`;

      // Urgente si < 60 segundos
      if (remaining <= 60) {
        progressEl.classList.add('urgent');
        textEl.classList.add('urgent');
      }

      if (remaining <= 0) {
        clearInterval(interval);
        textEl.textContent = '0:00';
        if (onExpire) onExpire();
      }
    }

    clearInterval(interval);
    interval = setInterval(tick, 1000);
    tick(); // primer tick inmediato
  }

  function stop() {
    clearInterval(interval);
  }

  return { init, stop };
})();

/* ── 6. INPUTS OTP (6 dígitos) ──────────────────────────────────────── */
function initOTPInputs(containerId) {
  const container = document.getElementById(containerId);
  if (!container) return;

  const inputs = container.querySelectorAll('.otp-digit');
  const hiddenInput = document.getElementById('otpCodigoHidden');

  function updateHidden() {
    if (hiddenInput) {
      hiddenInput.value = Array.from(inputs).map(i => i.value).join('');
    }
  }

  inputs.forEach((input, idx) => {
    input.addEventListener('input', (e) => {
      const val = e.target.value.replace(/[^0-9]/g, '');
      input.value = val.slice(-1);

      if (input.value) {
        input.classList.add('filled');
        if (idx < inputs.length - 1) inputs[idx + 1].focus();
      } else {
        input.classList.remove('filled');
      }
      updateHidden();
    });

    input.addEventListener('keydown', (e) => {
      if (e.key === 'Backspace' && !input.value && idx > 0) {
        inputs[idx - 1].focus();
        inputs[idx - 1].value = '';
        inputs[idx - 1].classList.remove('filled');
        updateHidden();
      }
    });

    input.addEventListener('paste', (e) => {
      e.preventDefault();
      const paste = e.clipboardData.getData('text').replace(/[^0-9]/g, '');
      inputs.forEach((inp, i) => {
        inp.value = paste[i] || '';
        if (inp.value) inp.classList.add('filled');
        else inp.classList.remove('filled');
      });
      updateHidden();
      if (inputs[Math.min(paste.length, 5)]) {
        inputs[Math.min(paste.length, 5)].focus();
      }
    });
  });

  // Focus primer input
  if (inputs[0]) inputs[0].focus();
}

/* ── 7. FORMULARIO NUEVA CITA — DATOS MOCK ──────────────────────────── */
const CitaMock = {
  especialidades: [
    { id: 1, nombre: 'Medicina General' },
    { id: 2, nombre: 'Odontología' },
    { id: 3, nombre: 'Pediatría' },
    { id: 4, nombre: 'Ginecología' },
    { id: 5, nombre: 'Optometría' }
  ],

  medicos: {
    1: [{ id: 1, nombre: 'Dr. Carlos Pedraza Rondón' }, { id: 4, nombre: 'Dra. Lucía Vargas Páez' }],
    2: [{ id: 5, nombre: 'Dra. Sandra Morales Cely' }],
    3: [{ id: 6, nombre: 'Dr. Andrés Buitrago Leal' }],
    4: [{ id: 7, nombre: 'Dra. María Suárez Cely' }],
    5: [{ id: 8, nombre: 'Dr. Felipe Niño Torres' }]
  },

  horasBase: ['07:00','07:30','08:00','08:30','09:00','09:30','10:00',
              '10:30','11:00','11:30','14:00','14:30','15:00','15:30','16:00'],

  ocupadas: {
    '1_2025-06-15': ['08:00','09:30','11:00'],
    '4_2025-06-15': ['07:30','10:00','14:00']
  },

  getMedicos(especialidadId) {
    return this.medicos[especialidadId] || [];
  },

  getHoras(medicoId, fecha) {
    const key = `${medicoId}_${fecha}`;
    const ocupadas = this.ocupadas[key] || [];
    return this.horasBase.map(h => ({
      hora: h,
      ocupada: ocupadas.includes(h)
    }));
  }
};

/* ── 8. VALIDACIÓN DE FORMULARIOS ───────────────────────────────────── */
function validateForm(formEl) {
  let valid = true;
  const required = formEl.querySelectorAll('[required]');

  required.forEach(field => {
    field.classList.remove('error');
    if (!field.value.trim()) {
      field.classList.add('error');
      valid = false;
      field.addEventListener('input', () => field.classList.remove('error'), { once: true });
    }
  });

  return valid;
}

/* ── 9. CARGA DINÁMICA DE MÉDICOS Y HORAS ───────────────────────────── */
function initFormularioCita() {
  const selectEsp = document.getElementById('especialidad');
  const selectMed = document.getElementById('medico');
  const selectFecha = document.getElementById('fecha_cita');
  const slotsContainer = document.getElementById('time-slots');
  const horaHidden = document.getElementById('hora_cita_hidden');

  if (!selectEsp) return;

  selectEsp.addEventListener('change', () => {
    const espId = parseInt(selectEsp.value);
    if (!selectMed) return;

    selectMed.innerHTML = '<option value="">-- Seleccione médico --</option>';

    if (espId) {
      const medicos = CitaMock.getMedicos(espId);
      medicos.forEach(m => {
        const opt = document.createElement('option');
        opt.value = m.id;
        opt.textContent = m.nombre;
        selectMed.appendChild(opt);
      });
      selectMed.disabled = false;
    } else {
      selectMed.disabled = true;
    }

    if (slotsContainer) slotsContainer.innerHTML = '';
    if (horaHidden) horaHidden.value = '';
  });

  if (selectMed && selectFecha && slotsContainer) {
    function cargarSlots() {
      const medId = selectMed.value;
      const fecha = selectFecha.value;
      if (!medId || !fecha) return;

      const horas = CitaMock.getHoras(medId, fecha);
      slotsContainer.innerHTML = '';

      horas.forEach(({ hora, ocupada }) => {
        const btn = document.createElement('button');
        btn.type = 'button';
        btn.className = `time-slot${ocupada ? ' occupied' : ''}`;
        btn.textContent = hora;
        btn.disabled = ocupada;

        if (!ocupada) {
          btn.addEventListener('click', () => {
            slotsContainer.querySelectorAll('.time-slot').forEach(b => b.classList.remove('selected'));
            btn.classList.add('selected');
            if (horaHidden) horaHidden.value = hora;
          });
        }

        slotsContainer.appendChild(btn);
      });
    }

    selectMed.addEventListener('change', cargarSlots);
    selectFecha.addEventListener('change', cargarSlots);
  }
}

/* ── 10. CAPTCHA CANVAS ─────────────────────────────────────────────── */
const CaptchaManager = (() => {
  const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  let current = '';

  function generateCode(len = 5) {
    current = '';
    for (let i = 0; i < len; i++) {
      current += chars[Math.floor(Math.random() * chars.length)];
    }
    return current;
  }

  function draw(canvasEl) {
    if (!canvasEl) return;
    const ctx = canvasEl.getContext('2d');
    const w = canvasEl.width;
    const h = canvasEl.height;

    // Fondo
    ctx.fillStyle = '#0f1e2e';
    ctx.fillRect(0, 0, w, h);

    // Ruido
    for (let i = 0; i < 60; i++) {
      ctx.beginPath();
      ctx.arc(
        Math.random() * w,
        Math.random() * h,
        Math.random() * 1.5,
        0, Math.PI * 2
      );
      ctx.fillStyle = `rgba(${80+Math.random()*120},${80+Math.random()*120},${150+Math.random()*100},0.5)`;
      ctx.fill();
    }

    // Líneas de distorsión
    for (let i = 0; i < 3; i++) {
      ctx.beginPath();
      ctx.moveTo(Math.random() * w, Math.random() * h);
      ctx.lineTo(Math.random() * w, Math.random() * h);
      ctx.strokeStyle = `rgba(100,180,220,0.25)`;
      ctx.lineWidth = 1;
      ctx.stroke();
    }

    // Texto
    ctx.font = 'bold 26px Courier New, monospace';
    ctx.textBaseline = 'middle';

    const code = generateCode();
    const letterSpacing = (w - 20) / code.length;

    for (let i = 0; i < code.length; i++) {
      const x = 12 + i * letterSpacing + letterSpacing * 0.3;
      const y = h / 2 + (Math.random() * 10 - 5);
      const angle = (Math.random() * 0.4 - 0.2);

      ctx.save();
      ctx.translate(x, y);
      ctx.rotate(angle);

      const hue = [180, 200, 160, 140, 220][i % 5];
      ctx.fillStyle = `hsl(${hue}, 70%, 75%)`;
      ctx.fillText(code[i], 0, 0);
      ctx.restore();
    }

    return code;
  }

  function validate(input) {
    return input.trim().toUpperCase() === current.toUpperCase();
  }

  function refresh(canvasId) {
    const canvas = document.getElementById(canvasId);
    if (canvas) {
      current = draw(canvas);
    }
  }

  return { draw, validate, refresh, getCurrent: () => current };
})();

/* ── 11. DICCIONARIO i18n (DEMO) ────────────────────────────────────── */
const I18N = {
  es: {
    'app.nombre':              'SaludBoyacá',
    'login.titulo':            'Iniciar Sesión',
    'login.usuario':           'Usuario',
    'login.contrasena':        'Contraseña',
    'login.ingresar':          'Ingresar',
    'login.error.credenciales':'Usuario o contraseña incorrectos',
    'otp.titulo':              'Verificación en Dos Pasos',
    'otp.instruccion':         'Ingrese el código de 6 dígitos enviado a:',
    'otp.campo':               'Código OTP',
    'otp.verificar':           'Verificar',
    'otp.reenviar':            'Reenviar código',
    'otp.error':               'Código incorrecto o expirado.',
    'nav.dashboard':           'Panel de Control',
    'nav.pacientes':           'Pacientes',
    'nav.citas':               'Citas Médicas',
    'nav.horarios':            'Horarios',
    'nav.salir':               'Cerrar Sesión',
    'dashboard.bienvenida':    'Bienvenido,',
    'dashboard.citas.hoy':     'Citas para hoy',
    'dashboard.citas.pendientes': 'Citas pendientes',
    'dashboard.citas.mes':     'Citas este mes',
    'dashboard.pacientes.total':'Total de pacientes',
    'cita.titulo':             'Gestión de Citas',
    'cita.nueva':              'Nueva Cita',
    'paciente.titulo':         'Gestión de Pacientes',
    'paciente.nuevo':          'Nuevo Paciente',
    'consulta.titulo':         'Consulta de Cita Médica',
    'consulta.buscar':         'Consultar',
  },
  en: {
    'app.nombre':              'SaludBoyacá',
    'login.titulo':            'Sign In',
    'login.usuario':           'Username',
    'login.contrasena':        'Password',
    'login.ingresar':          'Log In',
    'login.error.credenciales':'Incorrect username or password',
    'otp.titulo':              'Two-Step Verification',
    'otp.instruccion':         'Enter the 6-digit code sent to:',
    'otp.campo':               'OTP Code',
    'otp.verificar':           'Verify',
    'otp.reenviar':            'Resend code',
    'otp.error':               'Incorrect or expired code.',
    'nav.dashboard':           'Dashboard',
    'nav.pacientes':           'Patients',
    'nav.citas':               'Medical Appointments',
    'nav.horarios':            'Schedules',
    'nav.salir':               'Log Out',
    'dashboard.bienvenida':    'Welcome,',
    'dashboard.citas.hoy':     "Today's appointments",
    'dashboard.citas.pendientes': 'Pending appointments',
    'dashboard.citas.mes':     'Appointments this month',
    'dashboard.pacientes.total':'Total patients',
    'cita.titulo':             'Appointment Management',
    'cita.nueva':              'New Appointment',
    'paciente.titulo':         'Patient Management',
    'paciente.nuevo':          'New Patient',
    'consulta.titulo':         'Check My Appointment',
    'consulta.buscar':         'Search',
  },
  it: {
    'app.nombre':              'SaludBoyacá',
    'login.titulo':            'Accedi',
    'login.usuario':           'Nome utente',
    'login.contrasena':        'Password',
    'login.ingresar':          'Accedi',
    'login.error.credenciales':'Nome utente o password errati',
    'otp.titulo':              'Verifica in Due Passaggi',
    'otp.instruccion':         'Inserisci il codice a 6 cifre inviato a:',
    'otp.campo':               'Codice OTP',
    'otp.verificar':           'Verifica',
    'otp.reenviar':            'Reinvia codice',
    'otp.error':               'Codice errato o scaduto.',
    'nav.dashboard':           'Pannello di Controllo',
    'nav.pacientes':           'Pazienti',
    'nav.citas':               'Appuntamenti Medici',
    'nav.horarios':            'Orari',
    'nav.salir':               'Disconnetti',
    'dashboard.bienvenida':    'Benvenuto,',
    'dashboard.citas.hoy':     'Appuntamenti oggi',
    'dashboard.citas.pendientes':'Appuntamenti in sospeso',
    'dashboard.citas.mes':     'Appuntamenti questo mese',
    'dashboard.pacientes.total':'Totale pazienti',
    'cita.titulo':             'Gestione Appuntamenti',
    'cita.nueva':              'Nuovo Appuntamento',
    'paciente.titulo':         'Gestione Pazienti',
    'paciente.nuevo':          'Nuovo Paziente',
    'consulta.titulo':         'Consulta Appuntamento',
    'consulta.buscar':         'Cerca',
  }
};

function applyI18n(lang) {
  const dict = I18N[lang] || I18N.es;
  document.querySelectorAll('[data-i18n]').forEach(el => {
    const key = el.dataset.i18n;
    if (dict[key]) el.textContent = dict[key];
  });
  // Placeholders
  document.querySelectorAll('[data-i18n-ph]').forEach(el => {
    const key = el.dataset.i18nPh;
    if (dict[key]) el.placeholder = dict[key];
  });
  localStorage.setItem('sb_lang', lang);
}

// Aplicar idioma guardado al cargar
(function() {
  const saved = new URLSearchParams(window.location.search).get('lang')
    || localStorage.getItem('sb_lang') || 'es';
  applyI18n(saved);
})();
