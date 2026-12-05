const imprimirOrden = document.querySelector('#imprimir-orden');

imprimirOrden.addEventListener('click', () => window.print());
window.addEventListener('load', () => window.print(), { once: true });
