function palabrasBusqueda(texto) {
  const normalizado = texto.toLowerCase().normalize('NFD').replace(/\p{M}/gu, '');
  return normalizado.match(/[\p{L}\p{N}]+/gu) ?? [];
}

function coincideBusqueda(consulta, palabras, tolerarErrata = false) {
  return consulta.length === 0 || consulta.some(termino =>
    palabras.some(palabra => palabra.includes(termino)
      || (tolerarErrata && termino.length >= 4 && coincideConUnaErrata(termino, palabra)))
  );
}

function coincideConUnaErrata(primera, segunda) {
  if (Math.abs(primera.length - segunda.length) > 1) return false;

  const [corta, larga] = primera.length <= segunda.length
    ? [primera, segunda] : [segunda, primera];
  let indice = 0;
  while (indice < corta.length && corta[indice] === larga[indice]) indice++;

  if (corta.length !== larga.length) {
    return corta.slice(indice) === larga.slice(indice + 1);
  }

  return corta.slice(indice + 1) === larga.slice(indice + 1)
    || (corta[indice] === larga[indice + 1]
      && corta[indice + 1] === larga[indice]
      && corta.slice(indice + 2) === larga.slice(indice + 2));
}
