-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 02 de 07: Facturas de la sección Registro sin contabilizar. En el ejemplo, una.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW c1_en_sii_no_en_erp AS
SELECT r.rut_emisor, r.tipo_dte, r.folio, r.monto_neto
  FROM rcv_compras r
 WHERE r.seccion = 'Registro'
   AND r.tipo_dte IN (33, 34)
   AND NOT EXISTS (
         SELECT 1 FROM erp_compras e
          WHERE e.estado = 'contabilizada'
            AND (e.rut_proveedor, e.tipo_dte, e.folio) = (r.rut_emisor, r.tipo_dte, r.folio));

SELECT * FROM c1_en_sii_no_en_erp;  -- 44444444-0, factura 5005
