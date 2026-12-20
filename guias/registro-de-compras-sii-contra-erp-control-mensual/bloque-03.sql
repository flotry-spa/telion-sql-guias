-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 03 de 07: Facturas contabilizadas que no están en ninguna sección del registro. En el ejemplo, una.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW c2_en_erp_no_en_sii AS
SELECT e.rut_proveedor, e.tipo_dte, e.folio, e.neto
  FROM erp_compras e
 WHERE e.estado = 'contabilizada'
   AND e.tipo_dte IN (33, 34)
   AND NOT EXISTS (
         SELECT 1 FROM rcv_compras r
          WHERE (r.rut_emisor, r.tipo_dte, r.folio) = (e.rut_proveedor, e.tipo_dte, e.folio));

SELECT * FROM c2_en_erp_no_en_sii;  -- 66666666-0, factura 7007
