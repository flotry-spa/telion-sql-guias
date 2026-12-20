-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 09 de 09: Control de conciliación: devuelve filas solo si algo no cuadra.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- Lo que informa el medio de pago en su liquidación, cargado tal cual.
CREATE TABLE liquidacion_proveedor (
  referencia text   PRIMARY KEY,
  monto      bigint NOT NULL
);

INSERT INTO liquidacion_proveedor VALUES ('reserva-501', 18000);

SELECT COALESCE(p.clave_idempotencia, l.referencia) AS referencia,
       p.monto AS monto_sistema,
       l.monto AS monto_proveedor
  FROM (SELECT * FROM pagos WHERE estado = 'PAGADO') p
  FULL JOIN liquidacion_proveedor l ON l.referencia = p.clave_idempotencia
 WHERE p.id IS NULL OR l.referencia IS NULL OR p.monto <> l.monto;
