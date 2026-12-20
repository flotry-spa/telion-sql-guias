-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 02 de 09: Registro de avisos. La entrega repetida no devuelve filas.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE avisos_pago (
  id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  proveedor    text   NOT NULL,
  aviso_id     text   NOT NULL,
  pago_id      bigint REFERENCES pagos (id),
  contenido    jsonb  NOT NULL,
  recibido_en  timestamptz NOT NULL DEFAULT now(),
  procesado_en timestamptz,
  resultado    text,
  UNIQUE (proveedor, aviso_id)
);

-- Primera entrega: devuelve el id y se procesa.
INSERT INTO avisos_pago (proveedor, aviso_id, contenido)
VALUES ('medio-de-pago', 'aviso-9001', '{"referencia": "reserva-501"}')
ON CONFLICT (proveedor, aviso_id) DO NOTHING
RETURNING id;

-- Entrega repetida: no devuelve filas. Se responde «recibido» y no se procesa otra vez.
INSERT INTO avisos_pago (proveedor, aviso_id, contenido)
VALUES ('medio-de-pago', 'aviso-9001', '{"referencia": "reserva-501"}')
ON CONFLICT (proveedor, aviso_id) DO NOTHING
RETURNING id;
