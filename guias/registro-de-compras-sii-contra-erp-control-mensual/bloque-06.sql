-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 06 de 07: Documentos contabilizados que el registro tiene en Reclamados o No incluir. En el ejemplo, uno.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW c5_valido_en_erp_reclamado_en_sii AS
SELECT r.rut_emisor, r.tipo_dte, r.folio, r.seccion
  FROM rcv_compras r
  JOIN erp_compras e
    ON (e.rut_proveedor, e.tipo_dte, e.folio) = (r.rut_emisor, r.tipo_dte, r.folio)
 WHERE r.seccion IN ('Reclamados', 'No incluir')
   AND e.estado = 'contabilizada';

SELECT * FROM c5_valido_en_erp_reclamado_en_sii;  -- 55555555-0, factura 6006, Reclamados
