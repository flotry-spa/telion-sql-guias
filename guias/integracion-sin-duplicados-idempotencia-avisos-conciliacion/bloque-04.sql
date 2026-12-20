-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 04 de 09: El intento de borrar falla.
-- Resultado esperado: falla con un error que contiene «solo agregar» (es lo que el bloque demuestra).
-- expect: {"error":"solo agregar"}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
DELETE FROM avisos_pago WHERE aviso_id = 'aviso-9001';
-- ERROR: avisos_pago es de solo agregar: DELETE no permitido
