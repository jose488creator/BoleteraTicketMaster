-- Carga los asientos reales por función y zona usando sus valores de id_fecha e id_zona.
CREATE TABLE IF NOT EXISTS inventario_asiento_fecha (
    id_asiento INT NOT NULL AUTO_INCREMENT,
    id_fecha INT NOT NULL,
    id_zona INT NOT NULL,
    fila VARCHAR(20) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    estado ENUM('disponible', 'reservado', 'vendido') NOT NULL DEFAULT 'disponible',
    PRIMARY KEY (id_asiento),
    UNIQUE KEY asiento_por_funcion_zona (id_fecha, id_zona, fila, numero)
);
