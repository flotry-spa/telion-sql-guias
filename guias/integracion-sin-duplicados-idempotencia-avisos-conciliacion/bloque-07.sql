-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 07 de 09: La segunda reserva se cruza media hora con la primera y la base de datos la rechaza.
-- Resultado esperado: falla con un error que contiene «sin_doble_reserva» (es lo que el bloque demuestra).
-- expect: {"error":"sin_doble_reserva"}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
INSERT INTO reservas_recurso (reserva_id, recurso_id, inicio, termino)
VALUES (502, 7, '2026-11-20 19:30-03', '2026-11-20 20:30-03');
-- ERROR: conflicting key value violates exclusion constraint "sin_doble_reserva"
