for (const formulario of document.querySelectorAll('[data-programacion]')) {
  const categoria = formulario.querySelector('[data-categoria-programacion]');
  const cantidadControl = formulario.querySelector('[data-cantidad-funciones]');
  const cantidad = cantidadControl.querySelector('input');
  const horarios = formulario.querySelector('[data-horarios]');
  const boton = formulario.querySelector('button[type="submit"]');
  const textoBoton = boton.textContent;

  function ajustarHorarios() {
    const opcion = categoria.selectedOptions[0];
    const nombre = opcion?.dataset.categoria?.trim().toLowerCase();
    const requiereFin = opcion?.dataset.requiereFin !== 'false';
    const admiteVarias = nombre === 'cine' || nombre === 'teatro';
    cantidadControl.hidden = !admiteVarias;
    cantidad.disabled = !admiteVarias;
    const total = admiteVarias && cantidad.validity.valid ? Number(cantidad.value) : 1;
    while (horarios.children.length < total) {
      const nuevo = horarios.firstElementChild.cloneNode(true);
      for (const campo of nuevo.querySelectorAll('input')) {
        campo.value = '';
      }
      horarios.append(nuevo);
    }
    for (const [indice, horario] of [...horarios.children].entries()) {
      horario.hidden = indice >= total;
      horario.disabled = horario.hidden;
      const etiquetaFin = horario.querySelector('[data-hora-fin]');
      const fin = etiquetaFin.querySelector('input');
      etiquetaFin.hidden = !requiereFin;
      fin.disabled = !requiereFin;
      fin.required = requiereFin;
      horario.querySelector('legend').textContent = admiteVarias ? 'Función ' + (indice + 1) : 'Horario';
    }
    boton.textContent = total > 1
      ? (formulario.elements.accion.value === 'crear' ? 'Crear evento y funciones' : 'Agregar funciones')
      : textoBoton;
  }

  categoria.addEventListener('change', ajustarHorarios);
  cantidad.addEventListener('input', ajustarHorarios);
  window.addEventListener('pageshow', ajustarHorarios);
  ajustarHorarios();
}

for (const casilla of document.querySelectorAll('[data-editar-cupo]')) {
  const cupo = casilla.form.elements.cupo;
  const valorGuardado = cupo.defaultValue;
  const ajustarCupo = () => {
    cupo.readOnly = !casilla.checked;
    if (cupo.readOnly) cupo.value = valorGuardado;
  };
  casilla.addEventListener('change', ajustarCupo);
  window.addEventListener('pageshow', ajustarCupo);
  ajustarCupo();
}

const filtroSede = document.querySelector('[data-filtro-sede]');
if (filtroSede) {
  const buscador = filtroSede.querySelector('input');
  const formulario = buscador.form;
  const selector = formulario.elements.sede;
  const estado = formulario.querySelector('[data-estado-sede]');
  const opciones = [...selector.options].slice(1).map(opcion => ({
    opcion,
    palabras: palabrasBusqueda(opcion.textContent),
  }));

  const elegirSede = formulario.querySelector('[data-elegir-sede]');
  const grupos = formulario.querySelectorAll('[data-sede-boletos]');

  function mostrarBoletosDeSede() {
    let sedeElegida = false;
    for (const grupo of grupos) {
      const activo = grupo.dataset.sedeBoletos === selector.value;
      grupo.hidden = !activo;
      grupo.disabled = !activo;
      sedeElegida ||= activo;
    }
    elegirSede.hidden = sedeElegida;
  }

  function filtrarSedes() {
    const consulta = palabrasBusqueda(buscador.value);
    let hayCoincidencias = false;

    for (const { opcion, palabras } of opciones) {
      const coincide = coincideBusqueda(consulta, palabras, true);
      opcion.hidden = !coincide;
      opcion.disabled = !coincide;
      hayCoincidencias ||= coincide;
    }

    if (selector.selectedOptions[0]?.disabled) selector.value = '';
    estado.hidden = consulta.length === 0 || hayCoincidencias;
    mostrarBoletosDeSede();
  }

  buscador.addEventListener('input', filtrarSedes);
  selector.addEventListener('change', mostrarBoletosDeSede);
  buscador.addEventListener('keydown', evento => {
    if (evento.key === 'Enter' && !evento.isComposing) {
      evento.preventDefault();
      selector.focus();
    }
  });
  window.addEventListener('pageshow', filtrarSedes);
  filtroSede.hidden = opciones.length === 0;
  filtrarSedes();
}

const editarSede = document.querySelector('[data-editar-sede]');
if (editarSede) {
  const sugeridor = editarSede.querySelector('.sugeridor-sedes');
  const entrada = sugeridor.querySelector('input');
  const selector = editarSede.elements.sedeEditar;
  const sedes = [...selector.options].slice(1).map(opcion => ({
    valor: opcion.value,
    texto: opcion.textContent.trim(),
    nombre: palabrasBusqueda(opcion.textContent),
    palabras: palabrasBusqueda(opcion.textContent + ' ' + opcion.dataset.direccion),
  }));

  activarSugerencias(sugeridor, sedes, (consulta, sede) => {
    const todos = consulta.every(termino => coincideBusqueda([termino], sede.palabras));
    const nombre = coincideBusqueda(consulta, sede.nombre);
    const exacto = coincideBusqueda(consulta, sede.palabras);
    const similar = coincideBusqueda(consulta, sede.palabras, true);
    return todos ? 3 : nombre ? 2 : exacto ? 1 : similar ? 0 : -1;
  }, sede => {
    selector.value = sede.valor;
    editarSede.requestSubmit();
  });

  selector.addEventListener('change', () => {
    if (selector.value) editarSede.requestSubmit();
  });
  entrada.value = selector.value ? selector.selectedOptions[0].textContent.trim() : '';
  sugeridor.hidden = false;
  editarSede.querySelector('button[type="submit"]').hidden = true;
}
