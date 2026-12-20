-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 04 de 09: Registro de eventos. La factura que cuadra queda con su aceptación y su recibo de mercaderías, por enviar.
-- Resultado esperado: la última sentencia devuelve una fila con el valor 2.
-- expect: {"lastValue":2}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE eventos_sii (
  rut_emisor    text   NOT NULL,
  tipo_dte      int    NOT NULL,
  folio         bigint NOT NULL,
  accion        text   NOT NULL CHECK (accion IN ('ACD', 'ERM', 'RCD', 'RFP', 'RFT')),
  aprobado_por  text   NOT NULL,  -- 'politica' o el cargo de quien aprobó
  estado        text   NOT NULL DEFAULT 'por_enviar'
    CHECK (estado IN ('por_enviar', 'registrado', 'reintentar', 'revisar')),
  codigo_sii    int,              -- código de respuesta del servicio web
  respondido_en timestamptz,
  FOREIGN KEY (rut_emisor, tipo_dte, folio) REFERENCES facturas_recibidas,
  UNIQUE (rut_emisor, tipo_dte, folio, accion)
);

-- Una decisión por factura: aceptar o reclamar, nunca las dos.
CREATE UNIQUE INDEX una_decision_por_factura
    ON eventos_sii (rut_emisor, tipo_dte, folio)
 WHERE accion IN ('ACD', 'RCD', 'RFP', 'RFT');

-- La política acepta lo que cuadra y otorga el recibo de mercaderías.
INSERT INTO eventos_sii (rut_emisor, tipo_dte, folio, accion, aprobado_por)
SELECT c.rut_emisor, c.tipo_dte, c.folio, a.accion, 'politica'
  FROM cruce c
 CROSS JOIN (VALUES ('ACD'), ('ERM')) AS a (accion)
 WHERE c.propuesta = 'ACEPTAR'
ON CONFLICT DO NOTHING;

SELECT count(*) AS eventos_por_enviar FROM eventos_sii;  -- 2
