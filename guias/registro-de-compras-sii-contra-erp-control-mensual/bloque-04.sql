-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 04 de 07: Documentos en los dos lados con neto o IVA distintos. En el ejemplo, uno.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW c3_montos_distintos AS
SELECT r.rut_emisor, r.tipo_dte, r.folio,
       r.monto_neto AS neto_sii, e.neto AS neto_erp,
       r.monto_iva  AS iva_sii,  e.iva  AS iva_erp
  FROM rcv_compras r
  JOIN erp_compras e
    ON (e.rut_proveedor, e.tipo_dte, e.folio) = (r.rut_emisor, r.tipo_dte, r.folio)
 WHERE r.seccion = 'Registro'
   AND e.estado = 'contabilizada'
   AND (r.monto_neto <> e.neto OR r.monto_iva <> e.iva);

SELECT * FROM c3_montos_distintos;  -- 22222222-0, factura 2002: 500.000 contra 550.000
