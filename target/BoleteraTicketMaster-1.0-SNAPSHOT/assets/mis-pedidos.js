const historial = document.querySelector('[data-hora-servidor-ms]');
const dialogo = document.querySelector('#confirmar-cancelacion');
const inicio = performance.now();
let solicitud;

for (const acciones of historial.querySelectorAll('[data-fin-funcion-ms]')) {
  const fin = Number(acciones.dataset.finFuncionMs);
  const botones = [...acciones.querySelectorAll('button:not(:disabled)')];
  if (!fin || !botones.length) continue;

  function revisarHorario() {
    const hora = Number(historial.dataset.horaServidorMs) + performance.now() - inicio;
    if (hora < fin) {
      window.setTimeout(revisarHorario, Math.min(fin - hora, 2147483647));
      return;
    }
    for (const boton of botones) boton.disabled = true;
    acciones.nextElementSibling.hidden = false;
    if (dialogo.open && solicitud && acciones.contains(solicitud)) dialogo.close('no');
  }

  revisarHorario();
  window.addEventListener('pageshow', () => {
    if (Number(historial.dataset.horaServidorMs) + performance.now() - inicio >= fin) revisarHorario();
  });
}

for (const formulario of historial.querySelectorAll('[data-solicitar-cancelacion]')) {
  formulario.addEventListener('submit', evento => {
    if (formulario.elements.confirmarCancelacion.value === 'si') return;
    evento.preventDefault();
    if (formulario.querySelector('button').disabled) return;
    solicitud = formulario;
    dialogo.returnValue = '';
    dialogo.showModal();
  });
}

dialogo.addEventListener('close', () => {
  const formulario = solicitud;
  solicitud = null;
  if (dialogo.returnValue !== 'si' || !formulario || formulario.querySelector('button').disabled) return;
  formulario.elements.confirmarCancelacion.value = 'si';
  formulario.requestSubmit();
  formulario.elements.confirmarCancelacion.value = '';
});
