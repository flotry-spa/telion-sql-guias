-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 08 de 09: Barrido de pagos pendientes pasado el umbral (aquí, 30 minutos).
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT id, clave_idempotencia
  FROM pagos
 WHERE estado IN ('CREADO', 'PENDIENTE')
   AND creado_en <= now() - interval '30 minutes'
 ORDER BY creado_en
   FOR UPDATE SKIP LOCKED;
