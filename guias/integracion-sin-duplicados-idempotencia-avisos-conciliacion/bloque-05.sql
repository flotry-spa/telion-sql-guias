-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 05 de 09: Bloqueo de la fila, cambio de estado condicionado y registro del resultado, en una sola transacción.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
BEGIN;

-- Un pago se procesa de a uno: un segundo aviso simultáneo espera en esta línea.
SELECT id, estado FROM pagos WHERE clave_idempotencia = 'reserva-501' FOR UPDATE;

-- Aquí la aplicación consulta el estado al medio de pago. Solo si responde «aprobado»:
UPDATE pagos
   SET estado = 'PAGADO', pagado_en = now()
 WHERE clave_idempotencia = 'reserva-501'
   AND estado IN ('CREADO', 'PENDIENTE', 'VENCIDO');  -- un pago FALLIDO no se sobrescribe

UPDATE avisos_pago
   SET pago_id = (SELECT id FROM pagos WHERE clave_idempotencia = 'reserva-501'),
       procesado_en = now(),
       resultado = 'pagado'
 WHERE proveedor = 'medio-de-pago' AND aviso_id = 'aviso-9001';

COMMIT;  -- recién ahora se responde «recibido» al medio de pago

SELECT p.estado, a.resultado
  FROM pagos p JOIN avisos_pago a ON a.pago_id = p.id;  -- PAGADO, pagado
