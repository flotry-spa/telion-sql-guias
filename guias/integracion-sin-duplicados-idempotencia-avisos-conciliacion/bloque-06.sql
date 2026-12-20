-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 06 de 09: Restricción de exclusión: el mismo recurso no admite dos reservas vigentes que se crucen.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE reservas_recurso (
  reserva_id  bigint      NOT NULL,
  recurso_id  bigint      NOT NULL,
  inicio      timestamptz NOT NULL,
  termino     timestamptz NOT NULL,
  liberada_en timestamptz,
  CONSTRAINT sin_doble_reserva
    EXCLUDE USING gist (recurso_id WITH =, tstzrange(inicio, termino) WITH &&)
    WHERE (liberada_en IS NULL)
);

INSERT INTO reservas_recurso (reserva_id, recurso_id, inicio, termino)
VALUES (501, 7, '2026-11-20 19:00-03', '2026-11-20 20:00-03');
