const filtroUsuarios = document.querySelector('[data-filtro-usuarios]');
const buscarUsuario = filtroUsuarios.querySelector('input');
const sinUsuarios = document.querySelector('[data-sin-usuarios]');
const usuarios = [...document.querySelectorAll('#tabla-usuarios [data-usuario-nombre]')].map(nombre => {
  const fila = nombre.closest('tr');
  return {
    fila,
    nombre: palabrasBusqueda(nombre.textContent),
    correo: fila.querySelector('[data-usuario-correo]').textContent.trim().toLowerCase(),
    telefono: fila.querySelector('[data-usuario-telefono]').textContent.replace(/\D/g, ''),
  };
});

function filtrarUsuarios() {
  const consulta = buscarUsuario.value.trim().toLowerCase();
  const palabras = palabrasBusqueda(consulta);
  const telefono = /^[\d\s+().-]+$/.test(consulta) ? consulta.replace(/\D/g, '') : '';
  let hayCoincidencias = false;

  for (const usuario of usuarios) {
    const coincideNombre = /\p{L}/u.test(consulta) && !consulta.includes('@')
      && palabras.every(palabra => usuario.nombre.some(nombre => nombre.includes(palabra)));
    usuario.fila.hidden = !(consulta === '' || coincideNombre || usuario.correo.includes(consulta)
      || (telefono && usuario.telefono.includes(telefono)));
    hayCoincidencias ||= !usuario.fila.hidden;
  }

  sinUsuarios.hidden = !consulta || hayCoincidencias;
}

if (usuarios.length) {
  filtroUsuarios.hidden = false;
  buscarUsuario.addEventListener('input', filtrarUsuarios);
  window.addEventListener('pageshow', filtrarUsuarios);
  filtrarUsuarios();
}
