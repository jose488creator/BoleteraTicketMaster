function activarSugerencias(contenedor, opciones, puntuar, alElegir = () => {}) {
  const entrada = contenedor.querySelector('input');
  const lista = contenedor.querySelector('[role="listbox"]');
  const estado = contenedor.querySelector('[role="status"]');
  entrada.setAttribute('role', 'combobox');
  entrada.setAttribute('aria-autocomplete', 'list');
  entrada.setAttribute('aria-controls', lista.id);
  entrada.setAttribute('aria-expanded', 'false');
  let resultados = [];
  let activo = -1;

  function cerrarSugerencias() {
    lista.hidden = true;
    entrada.setAttribute('aria-expanded', 'false');
    entrada.removeAttribute('aria-activedescendant');
    activo = -1;
  }

  function mostrarSugerencias() {
    cerrarSugerencias();
    const consulta = palabrasBusqueda(entrada.value);
    resultados = [];
    estado.textContent = '';
    if (!consulta.length) return;

    resultados = opciones.map(opcion => ({ opcion, prioridad: puntuar(consulta, opcion) }))
      .filter(resultado => resultado.prioridad >= 0)
      .sort((primero, segundo) => segundo.prioridad - primero.prioridad)
      .map(resultado => resultado.opcion);

    lista.replaceChildren(...resultados.map((opcion, indice) => {
      const item = document.createElement('li');
      item.id = lista.id + '-' + indice;
      item.dataset.indice = indice;
      item.setAttribute('role', 'option');
      item.setAttribute('aria-selected', 'false');
      item.textContent = opcion.texto;
      return item;
    }));
    lista.hidden = !resultados.length;
    entrada.setAttribute('aria-expanded', String(!lista.hidden));
    estado.classList.toggle('sr-only', !lista.hidden);
    estado.textContent = lista.hidden ? 'No hay coincidencias.' : resultados.length + ' sugerencias.';
  }

  function elegir(indice) {
    const opcion = resultados[indice];
    entrada.value = opcion.texto;
    alElegir(opcion);
    cerrarSugerencias();
    estado.classList.add('sr-only');
    estado.textContent = entrada.value + ' seleccionado.';
  }

  entrada.addEventListener('input', mostrarSugerencias);
  entrada.addEventListener('keydown', evento => {
    if (evento.isComposing) return;
    if (evento.key === 'Escape') {
      if (!lista.hidden) evento.preventDefault();
      cerrarSugerencias();
    } else if (evento.key === 'Enter') {
      if (lista.hidden) return;
      evento.preventDefault();
      elegir(activo < 0 ? 0 : activo);
    } else if (evento.key === 'ArrowDown' || evento.key === 'ArrowUp') {
      if (lista.hidden) mostrarSugerencias();
      if (lista.hidden) return;
      evento.preventDefault();
      lista.children[activo]?.setAttribute('aria-selected', 'false');
      const abajo = evento.key === 'ArrowDown';
      activo = abajo ? (activo + 1) % resultados.length
        : (activo <= 0 ? resultados.length - 1 : activo - 1);
      const item = lista.children[activo];
      item.setAttribute('aria-selected', 'true');
      entrada.setAttribute('aria-activedescendant', item.id);
      item.scrollIntoView({ block: 'nearest' });
    }
  });
  lista.addEventListener('mousedown', evento => evento.preventDefault());
  lista.addEventListener('click', evento => {
    const item = evento.target.closest('[data-indice]');
    if (item && !lista.hidden) elegir(Number(item.dataset.indice));
  });
  entrada.addEventListener('blur', cerrarSugerencias);
}

for (const contenedor of document.querySelectorAll('[data-busqueda-prefijos]')) {
  const opciones = [...contenedor.querySelector('template').content.querySelectorAll('span')]
    .map(elemento => ({ texto: elemento.textContent, palabras: palabrasBusqueda(elemento.textContent) }));

  activarSugerencias(contenedor, opciones, (consulta, opcion) => {
    const prefijos = consulta.map(palabra => [...palabra].slice(0, 3).join(''));
    if (!prefijos.some(prefijo => opcion.palabras.some(palabra => palabra.startsWith(prefijo)))) return -1;
    const completas = consulta.filter(termino => opcion.palabras.some(palabra => palabra.startsWith(termino)));
    return completas.length;
  });
}
