-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 05 de 09: La tarea se repite por un reintento: no agrega nada.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
INSERT INTO eventos_sii (rut_emisor, tipo_dte, folio, accion, aprobado_por)
SELECT c.rut_emisor, c.tipo_dte, c.folio, a.accion, 'politica'
  FROM cruce c
 CROSS JOIN (VALUES ('ACD'), ('ERM')) AS a (accion)
 WHERE c.propuesta = 'ACEPTAR'
ON CONFLICT DO NOTHING
RETURNING folio, accion;
