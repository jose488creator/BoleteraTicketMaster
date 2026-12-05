const filtros = document.querySelector('#filtros');

if (filtros) {
  const buscar = document.querySelector('#buscar');
  const categoria = document.querySelector('#categoria');
  const sinResultados = document.querySelector('#sin-resultados');
  const tarjetas = [...document.querySelectorAll('[data-funcion]')];

  function filtrar() {
    const consulta = palabrasBusqueda(buscar.value);
    let visibles = 0;
    for (const tarjeta of tarjetas) {
      const grupo = tarjeta.dataset.categoria;
      const contenido = [...tarjeta.querySelectorAll('[data-busqueda]')]
        .map(elemento => elemento.textContent).join(' ');
      tarjeta.hidden = (categoria.value !== '' && categoria.value !== grupo)
        || !coincideBusqueda(consulta, palabrasBusqueda(contenido), true);
      if (!tarjeta.hidden) visibles += 1;
    }
    sinResultados.hidden = tarjetas.length === 0 || visibles > 0;
  }

  buscar.addEventListener('input', filtrar);
  categoria.addEventListener('change', filtrar);
  filtros.hidden = false;
  filtrar();
}
