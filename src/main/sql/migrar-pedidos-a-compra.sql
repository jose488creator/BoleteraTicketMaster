START TRANSACTION;

INSERT INTO compra (id_usuario, fecha_compra, subtotal, total, estado, fecha_confirmacion,
                    referencia_simulada, evento_simulado, seleccion_simulada, vence_simulado_ms,
                    cancelacion_solicitada_ms)
SELECT s.id_usuario, FROM_UNIXTIME(s.creado_ms / 1000), s.total, s.total,
       IF(s.metodo = 'tarjeta', 'pagada', 'pendiente'),
       IF(s.metodo = 'tarjeta', FROM_UNIXTIME(s.creado_ms / 1000), NULL),
       s.id_pedido, s.evento, s.seleccion, s.vence_ms, s.cancelacion_ms
FROM pedido_simulado s
WHERE NOT EXISTS (SELECT 1 FROM compra c WHERE c.referencia_simulada = BINARY s.id_pedido);

INSERT INTO pago (id_compra, monto, metodo_pago, proveedor, referencia_externa, estado, fecha_pago)
SELECT c.id_compra, s.total, s.metodo, 'simulador', s.id_pedido,
       IF(s.metodo = 'tarjeta', 'aprobado', 'pendiente'), FROM_UNIXTIME(s.creado_ms / 1000)
FROM pedido_simulado s
JOIN compra c ON c.referencia_simulada = BINARY s.id_pedido
WHERE NOT EXISTS (SELECT 1 FROM pago p WHERE p.proveedor = 'simulador' AND p.referencia_externa = BINARY s.id_pedido);

UPDATE compra c JOIN pedido_simulado s ON c.referencia_simulada = BINARY s.id_pedido
SET c.cancelacion_solicitada_ms = s.cancelacion_ms
WHERE c.cancelacion_solicitada_ms IS NULL AND s.cancelacion_ms IS NOT NULL;

COMMIT;
