-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 06 de 09: Un reclamo sobre la factura ya aceptada se rechaza aquí, antes de llegar al SII.
-- Resultado esperado: falla con un error que contiene «una_decision_por_factura» (es lo que el bloque demuestra).
-- expect: {"error":"una_decision_por_factura"}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
INSERT INTO eventos_sii (rut_emisor, tipo_dte, folio, accion, aprobado_por)
VALUES ('11111111-0', 33, 1001, 'RCD', 'jefatura de cuentas por pagar');
-- ERROR: duplicate key value violates unique constraint "una_decision_por_factura"
