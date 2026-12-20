-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 07 de 09: Una persona aprueba el reclamo propuesto para la factura 3003; se aplican las respuestas del servicio web. Queda una acción por reintentar.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
INSERT INTO eventos_sii (rut_emisor, tipo_dte, folio, accion, aprobado_por)
VALUES ('33333333-0', 33, 3003, 'RFP', 'jefatura de cuentas por pagar');

-- Lo que respondió el servicio web a cada envío, con los códigos de su documento:
-- 0 acción completada, 7 evento registrado previamente, -1 error interno.
CREATE TABLE respuestas_sii (
  rut_emisor text, tipo_dte int, folio bigint, accion text, codigo int
);
INSERT INTO respuestas_sii VALUES
  ('11111111-0', 33, 1001, 'ACD',  0),
  ('11111111-0', 33, 1001, 'ERM',  7),   -- el primer envío se hizo, la respuesta se perdió
  ('33333333-0', 33, 3003, 'RFP', -1);

UPDATE eventos_sii e
   SET codigo_sii    = r.codigo,
       respondido_en = now(),
       estado = CASE
                  WHEN r.codigo IN (0, 7) THEN 'registrado'
                  WHEN r.codigo = -1      THEN 'reintentar'
                  ELSE 'revisar'
                END
  FROM respuestas_sii r
 WHERE (r.rut_emisor, r.tipo_dte, r.folio, r.accion)
     = (e.rut_emisor, e.tipo_dte, e.folio, e.accion);

SELECT folio, accion, estado FROM eventos_sii WHERE estado <> 'registrado';
-- 3003 RFP reintentar
