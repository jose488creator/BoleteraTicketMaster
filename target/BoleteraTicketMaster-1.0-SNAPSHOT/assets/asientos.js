


for (const form of document.querySelectorAll('.asientos-selector')) {
  const resumen = form.querySelector('[data-resumen-asientos]');
  const conteo = form.querySelector('[data-conteo]');
  const lista = form.querySelector('[data-lista]');
  const subtotal = form.querySelector('[data-subtotal]');
  const aviso = form.querySelector('[data-aviso-asientos]');
  const continuar = form.querySelector('button[type="submit"]');

  const precio = Number(form.dataset.precio);
  const cupo = Number(form.dataset.cupo);

  const moneda = new Intl.NumberFormat('es-MX', {
    style: 'currency',
    currency: 'MXN'
  });

  const elegidos = () => [
    ...form.querySelectorAll('input[name="asiento"]:checked')
  ];

  function actualizar(asientos) {
    const cantidad = asientos.length;

    conteo.textContent = cantidad === 1
      ? '1 boleto'
      : cantidad + ' boletos';

    lista.textContent = cantidad
      ? asientos.map(asiento => asiento.dataset.etiqueta).join(', ')
      : 'Elige un asiento por boleto.';

    subtotal.textContent = moneda.format(cantidad * precio) + ' MXN';

    if (continuar) {
      continuar.disabled = cantidad === 0;
    }
  }

  if (continuar) {
    form.addEventListener('change', evento => {
      if (evento.target.name !== 'asiento') return;

      const excedeCupo = elegidos().length > cupo;

      if (excedeCupo) {
        evento.target.checked = false;

        aviso.textContent = cupo === 1
          ? 'Puedes elegir hasta 1 asiento en esta zona.'
          : 'Puedes elegir hasta ' + cupo +
            ' asientos en esta zona.';
      }

      aviso.hidden = !excedeCupo;

      actualizar(elegidos());
    });

    window.addEventListener('pageshow', () => {
      actualizar(elegidos());
    });
  }

  actualizar(elegidos());

  if (resumen) {
    resumen.hidden = false;
  }
}


if (!document.querySelector('#estilos-mapa-deportivo')) {
  const estilos = document.createElement('style');

  estilos.id = 'estilos-mapa-deportivo';

  estilos.textContent = `
    .mapa-deportivo-layout {
      display: grid;
      grid-template-columns: minmax(0, 1fr);
      grid-template-areas:
        "norte"
        "centro"
        "sur";
      gap: 12px;
      width: 100%;
      min-width: 720px;
      padding: 12px;
      background: #0c1429;
      border-radius: 14px;
    }

    .mapa-grada {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      min-width: 0;
      padding: 12px;
      border: 1px solid #40577e;
      border-radius: 12px;
      background: #172541;
    }

    .mapa-grada-norte {
      grid-area: norte;
      flex-direction: column;
    }

    .mapa-grada-sur {
      grid-area: sur;
      flex-direction: column;
    }

    .mapa-centro-deportivo {
      grid-area: centro;
      display: grid;
      grid-template-columns: minmax(125px, .7fr) minmax(280px, 2fr) minmax(125px, .7fr);
      align-items: stretch;
      gap: 10px;
      min-height: 230px;
    }

    .mapa-grada-oriente,
    .mapa-grada-poniente {
      flex-direction: column;
      justify-content: space-evenly;
    }

    .mapa-grada-titulo {
      margin: 0 0 8px;
      color: #dce7ff;
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 1px;
      text-align: center;
      text-transform: uppercase;
    }

    .mapa-grada .asientos-fila {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 5px;
      width: max-content;
      min-width: 0;
      margin: 0;
      padding: 6px;
      border-radius: 8px;
      background: #ffffff08;
    }

    .mapa-grada-norte .asientos-fila,
    .mapa-grada-sur .asientos-fila {
      flex-direction: row;
    }

    .mapa-grada .asientos-fila > strong {
      position: static;
      padding: 3px;
      color: #a9beff;
      background: transparent;
      font-size: 12px;
    }

    .mapa-grada .asientos-fila-opciones {
      display: flex;
      flex-direction: row;
      justify-content: center;
      flex-wrap: nowrap;
      gap: 4px;
      padding: 0;
    }

    .mapa-grada .asiento-numero {
      min-width: 27px;
      min-height: 27px;
      padding: 2px;
      border-radius: 6px;
      background: #1c3979;
      border-color: #6687d8;
      color: #fff;
      font-size: 11px;
    }

    .mapa-grada .asiento-numero.ocupado {
      background: #30394b;
      border-color: #536078;
      color: #aab3c5;
    }

    .mapa-grada .asiento-opcion input:checked + .asiento-numero {
      background: #ffd779;
      border-color: #ffd779;
      color: #17213a;
    }

    .mapa-cancha-central {
      position: relative;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      min-height: 230px;
      overflow: hidden;
      border: 3px solid #b9e2bd;
      border-radius: 8px;
      background:
        repeating-linear-gradient(
          90deg,
          #267345 0,
          #267345 50px,
          #2e8050 50px,
          #2e8050 100px
        );
      color: #fff;
      text-align: center;
    }

    .mapa-cancha-central::before {
      content: "";
      position: absolute;
      width: 90px;
      height: 90px;
      border: 2px solid #ffffffa8;
      border-radius: 50%;
    }

    .mapa-cancha-central::after {
      content: "";
      position: absolute;
      top: 0;
      bottom: 0;
      left: 50%;
      border-left: 2px solid #ffffffa8;
    }

    .mapa-cancha-central strong {
      position: relative;
      z-index: 1;
      padding: 8px 12px;
      border-radius: 6px;
      background: #123d2cbb;
      font-size: 16px;
      letter-spacing: 1px;
    }

    .mapa-cancha-central small {
      position: relative;
      z-index: 1;
      margin-top: 8px;
      font-weight: 700;
    }

    .mapa-deportivo-layout .mapa-grada .asiento-opcion {
      cursor: pointer;
    }

    .mapa-deportivo-layout .mapa-grada .asiento-opcion:hover
    .asiento-numero {
      border-color: #fff;
      transform: scale(1.08);
    }

    @media (max-width: 600px) {
      .mapa-deportivo-layout {
        min-width: 680px;
      }

      .mapa-centro-deportivo {
        grid-template-columns: 110px minmax(280px, 1fr) 110px;
      }
    }
  `;

  document.head.appendChild(estilos);
}



for (const panel of document.querySelectorAll('.asiento-panel')) {
  const mapa = panel.querySelector(
    '[data-mapa-contenido="true"]'
  );

  if (!mapa) continue;

  const tipoMapa = mapa.dataset.tipoMapa;

 
  if (tipoMapa !== 'deportes') continue;

  
  if (mapa.dataset.estadioConstruido === 'true') continue;

  const filas = [...mapa.querySelectorAll('.asientos-fila')];

  if (filas.length === 0) continue;

  const encabezado = mapa.querySelector('.mapa-frente');

  const nombreCancha = encabezado
    ? encabezado.textContent.trim()
    : 'CANCHA / CAMPO';

  const crearGrada = (nombre, clase) => {
    const grada = document.createElement('section');

    grada.className = 'mapa-grada ' + clase;
    grada.setAttribute('aria-label', 'Grada ' + nombre);

    const titulo = document.createElement('h4');

    titulo.className = 'mapa-grada-titulo';
    titulo.textContent = nombre;

    grada.appendChild(titulo);

    return grada;
  };

  const norte = crearGrada(
    'Grada Norte',
    'mapa-grada-norte'
  );

  const sur = crearGrada(
    'Grada Sur',
    'mapa-grada-sur'
  );

  const oriente = crearGrada(
    'Grada Oriente',
    'mapa-grada-oriente'
  );

  const poniente = crearGrada(
    'Grada Poniente',
    'mapa-grada-poniente'
  );

  const centro = document.createElement('div');

  centro.className = 'mapa-centro-deportivo';

  const cancha = document.createElement('div');

  cancha.className = 'mapa-cancha-central';
  cancha.setAttribute('role', 'img');
  cancha.setAttribute(
    'aria-label',
    'Cancha de fútbol en el centro del estadio'
  );

  const tituloCancha = document.createElement('strong');

  tituloCancha.textContent = nombreCancha;

  const descripcionCancha = document.createElement('small');

  descripcionCancha.textContent = 'Campo de juego';

  cancha.appendChild(tituloCancha);
  cancha.appendChild(descripcionCancha);

  centro.appendChild(poniente);
  centro.appendChild(cancha);
  centro.appendChild(oriente);

  const distribucion = document.createElement('div');

  distribucion.className = 'mapa-deportivo-layout';

  // Distribuir las filas existentes entre las cuatro gradas.
  const total = filas.length;

  const limiteNorte = Math.ceil(total * 0.25);
  const limiteOriente = Math.ceil(total * 0.50);
  const limiteSur = Math.ceil(total * 0.75);

  filas.forEach((fila, indice) => {
    if (indice < limiteNorte) {
      norte.appendChild(fila);
    } else if (indice < limiteOriente) {
      oriente.appendChild(fila);
    } else if (indice < limiteSur) {
      sur.appendChild(fila);
    } else {
      poniente.appendChild(fila);
    }
  });

  distribucion.appendChild(norte);
  distribucion.appendChild(centro);
  distribucion.appendChild(sur);

  mapa.replaceChildren(distribucion);

  mapa.dataset.estadioConstruido = 'true';
}




for (const panel of document.querySelectorAll('.asiento-panel')) {
  const mapa = panel.querySelector('.mapa-interactivo');

  const contenido = panel.querySelector(
    '[data-mapa-contenido="true"]'
  );

  if (!mapa || !contenido) continue;

  const acercar = panel.querySelector('[data-zoom-in]');
  const alejar = panel.querySelector('[data-zoom-out]');
  const restablecer = panel.querySelector('[data-zoom-reset]');

  let escala = 1;
  let x = 0;
  let y = 0;

  let arrastrando = false;
  let inicioX = 0;
  let inicioY = 0;

  const dibujar = () => {
    contenido.style.transform =
      `translate(${x}px, ${y}px) scale(${escala})`;
  };

  acercar?.addEventListener('click', () => {
    escala = Math.min(2.4, escala + 0.15);
    dibujar();
  });

  alejar?.addEventListener('click', () => {
    escala = Math.max(0.7, escala - 0.15);
    dibujar();
  });

  restablecer?.addEventListener('click', () => {
    escala = 1;
    x = 0;
    y = 0;
    dibujar();
  });

  mapa.addEventListener('wheel', evento => {
    evento.preventDefault();

    escala = Math.max(
      0.7,
      Math.min(
        2.4,
        escala + (evento.deltaY < 0 ? 0.12 : -0.12)
      )
    );

    dibujar();
  }, { passive: false });

  mapa.addEventListener('pointerdown', evento => {
    if (evento.target.closest('label, input, button, a')) {
      return;
    }

    arrastrando = true;

    inicioX = evento.clientX - x;
    inicioY = evento.clientY - y;

    mapa.classList.add('mapa-arrastrando');

    mapa.setPointerCapture(evento.pointerId);
  });

  mapa.addEventListener('pointermove', evento => {
    if (!arrastrando) return;

    x = evento.clientX - inicioX;
    y = evento.clientY - inicioY;

    dibujar();
  });

  const terminar = () => {
    arrastrando = false;
    mapa.classList.remove('mapa-arrastrando');
  };

  mapa.addEventListener('pointerup', terminar);
  mapa.addEventListener('pointercancel', terminar);

  mapa.addEventListener('keydown', evento => {
    if (evento.key === '+') {
      evento.preventDefault();
      escala = Math.min(2.4, escala + 0.15);
      dibujar();

    } else if (evento.key === '-') {
      evento.preventDefault();
      escala = Math.max(0.7, escala - 0.15);
      dibujar();

    } else if (evento.key === '0') {
      evento.preventDefault();

      escala = 1;
      x = 0;
      y = 0;

      dibujar();
    }
  });
}
