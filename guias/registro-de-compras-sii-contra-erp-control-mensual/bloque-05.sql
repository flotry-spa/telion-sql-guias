-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 05 de 07: Notas de la sección Registro sin contabilizar. En el ejemplo, una.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW c4_notas_sin_registrar AS
SELECT r.rut_emisor, r.tipo_dte, r.folio, r.monto_neto
  FROM rcv_compras r
 WHERE r.seccion = 'Registro'
   AND r.tipo_dte IN (56, 61)
   AND NOT EXISTS (
         SELECT 1 FROM erp_compras e
          WHERE e.estado = 'contabilizada'
            AND (e.rut_proveedor, e.tipo_dte, e.folio) = (r.rut_emisor, r.tipo_dte, r.folio));

SELECT * FROM c4_notas_sin_registrar;  -- 22222222-0, nota de crédito 810
