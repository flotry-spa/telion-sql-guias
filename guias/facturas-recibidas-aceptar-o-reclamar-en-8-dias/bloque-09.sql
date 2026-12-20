-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 09 de 09: Control: acciones registradas que el SII no lista. Cero filas cuando cuadra.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- Eventos que devolvió listarEventosHistDoc, convertidos a las mismas acciones.
CREATE TABLE eventos_en_sii (rut_emisor text, tipo_dte int, folio bigint, accion text);
INSERT INTO eventos_en_sii VALUES
  ('11111111-0', 33, 1001, 'ACD'),
  ('11111111-0', 33, 1001, 'ERM');

SELECT e.folio, e.accion
  FROM eventos_sii e
 WHERE e.estado = 'registrado'
   AND NOT EXISTS (
         SELECT 1 FROM eventos_en_sii s
          WHERE (s.rut_emisor, s.tipo_dte, s.folio, s.accion)
              = (e.rut_emisor, e.tipo_dte, e.folio, e.accion));
