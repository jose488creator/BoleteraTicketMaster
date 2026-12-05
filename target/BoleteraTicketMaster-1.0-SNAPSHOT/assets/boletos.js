function dibujarTexto(ctx, texto, y, fuente, interlineado) {
  const anchoMaximo = 800;
  ctx.font = fuente;
  let linea = '';
  for (const palabra of texto.trim().split(/\s+/)) {
    const siguiente = linea ? linea + ' ' + palabra : palabra;
    if (linea && ctx.measureText(siguiente).width > anchoMaximo) {
      ctx.fillText(linea, 48, y, anchoMaximo);
      y += interlineado;
      linea = palabra;
    } else {
      linea = siguiente;
    }
  }
  ctx.fillText(linea, 48, y, anchoMaximo);
  return y + interlineado;
}

async function guardarBoleto(boleto) {
  const canvas = document.createElement('canvas');
  canvas.width = 896;
  canvas.height = 1080;
  const ctx = canvas.getContext('2d');
  if (!ctx) throw new Error('No se pudo preparar la imagen.');

  ctx.fillStyle = '#151f39';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#a9beff';
  let y = dibujarTexto(ctx, boleto.querySelector('h2').textContent, 74, 'bold 44px system-ui', 54);
  ctx.fillStyle = '#ffffff';
  y = dibujarTexto(ctx, boleto.querySelector('.boleto-evento').textContent, y, 'bold 34px system-ui', 44);
  y += 16;
  for (const dato of boleto.querySelectorAll('dl > div')) {
    const etiqueta = dato.querySelector('dt').textContent.trim();
    const valor = dato.querySelector('dd').textContent.trim();
    y = dibujarTexto(ctx, etiqueta + ': ' + valor, y, '28px system-ui', 40);
  }

  const codigo = boleto.querySelector('.boleto-codigo p').textContent.trim();
  const barras = boleto.querySelector('.boleto-codigo svg path');
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(0, y, canvas.width, canvas.height - y);
  ctx.fillStyle = '#151515';
  if (barras) {
    ctx.save();
    ctx.translate(40, y + 24);
    ctx.scale(2, 2);
    ctx.fill(new Path2D(barras.getAttribute('d')));
    ctx.restore();
    y += 120;
  }
  ctx.font = '26px system-ui';
  ctx.textAlign = 'center';
  ctx.fillText(codigo, canvas.width / 2, y + 42, 800);

  const imagen = document.createElement('canvas');
  imagen.width = canvas.width;
  imagen.height = y + 76;
  imagen.getContext('2d').drawImage(canvas, 0, 0);
  const archivo = await new Promise(resolve => imagen.toBlob(resolve, 'image/png'));
  if (!archivo) throw new Error('No se pudo generar el PNG.');

  const url = URL.createObjectURL(archivo);
  const enlace = document.createElement('a');
  enlace.href = url;
  enlace.download = 'boleto-' + codigo.replace(/[^a-z0-9_-]/gi, '') + '.png';
  document.body.append(enlace);
  enlace.click();
  enlace.remove();
  window.setTimeout(() => URL.revokeObjectURL(url), 1000);
}

for (const boleto of document.querySelectorAll('.boleto-digital')) {
  boleto.querySelector('[data-guardar-boleto]').addEventListener('click', async () => {
    const estado = boleto.querySelector('.error-exportacion');
    estado.hidden = true;
    try {
      await guardarBoleto(boleto);
    } catch {
      estado.textContent = 'No se pudo guardar la imagen del boleto. Inténtalo de nuevo.';
      estado.hidden = false;
    }
  });

  boleto.querySelector('[data-imprimir-boleto]').addEventListener('click', () => {
    document.body.classList.add('impresion-boleto');
    boleto.classList.add('boleto-a-imprimir');
    window.addEventListener('afterprint', () => {
      document.body.classList.remove('impresion-boleto');
      boleto.classList.remove('boleto-a-imprimir');
    }, { once: true });
    window.print();
  });
}
