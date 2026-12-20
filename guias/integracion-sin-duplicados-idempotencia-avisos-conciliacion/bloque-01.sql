-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 01 de 09: Tabla de pagos con clave única. La segunda inserción no crea nada.
-- Resultado esperado: la última sentencia devuelve una fila con el valor 1.
-- expect: {"lastValue":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE pagos (
  id                 bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  reserva_id         bigint NOT NULL,
  clave_idempotencia text   NOT NULL UNIQUE,
  estado             text   NOT NULL DEFAULT 'CREADO'
    CHECK (estado IN ('CREADO', 'PENDIENTE', 'PAGADO', 'FALLIDO', 'VENCIDO', 'REEMBOLSADO')),
  monto              bigint NOT NULL CHECK (monto > 0),
  creado_en          timestamptz NOT NULL DEFAULT now(),
  pagado_en          timestamptz
);

-- La misma solicitud enviada dos veces: la segunda no crea nada.
INSERT INTO pagos (reserva_id, clave_idempotencia, monto)
VALUES (501, 'reserva-501', 18000)
ON CONFLICT (clave_idempotencia) DO NOTHING;

INSERT INTO pagos (reserva_id, clave_idempotencia, monto)
VALUES (501, 'reserva-501', 18000)
ON CONFLICT (clave_idempotencia) DO NOTHING;

SELECT count(*) AS pagos_de_la_reserva FROM pagos WHERE reserva_id = 501;  -- 1
