ALTER TABLE compra
    ADD COLUMN IF NOT EXISTS referencia_simulada CHAR(36) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
    ADD COLUMN IF NOT EXISTS evento_simulado VARCHAR(150) DEFAULT NULL,
    ADD COLUMN IF NOT EXISTS seleccion_simulada TEXT DEFAULT NULL,
    ADD COLUMN IF NOT EXISTS vence_simulado_ms BIGINT DEFAULT NULL,
    ADD COLUMN IF NOT EXISTS cancelacion_solicitada_ms BIGINT DEFAULT NULL,
    ADD UNIQUE KEY IF NOT EXISTS uk_compra_referencia_simulada (referencia_simulada);
