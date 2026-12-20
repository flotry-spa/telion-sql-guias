-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 01 de 09: Política, órdenes de compra, recepciones y facturas recibidas. Datos sintéticos.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE politica (
  tolerancia_pct numeric     NOT NULL,  -- diferencia de precio aceptada, en %
  margen_horas   int         NOT NULL,  -- cuánto antes del plazo legal debe estar decidida
  ahora          timestamptz NOT NULL   -- en producción, now()
);
INSERT INTO politica VALUES (1.0, 48, '2026-11-17 09:00-03');

CREATE TABLE ordenes_compra (
  orden         text   PRIMARY KEY,
  rut_proveedor text   NOT NULL,
  neto_aprobado bigint NOT NULL
);

CREATE TABLE recepciones (
  orden         text   NOT NULL REFERENCES ordenes_compra,
  neto_recibido bigint NOT NULL,  -- lo que llegó, valorizado al precio de la orden
  recibido_en   date   NOT NULL
);

CREATE TABLE facturas_recibidas (
  rut_emisor    text        NOT NULL,
  tipo_dte      int         NOT NULL CHECK (tipo_dte IN (33, 34, 43)),
  folio         bigint      NOT NULL,
  monto         bigint      NOT NULL,  -- neto o exento, antes de impuestos
  recepcion_sii timestamptz NOT NULL,  -- fecha y hora de recepción en el SII
  orden         text,                  -- la orden de compra que cita la factura
  PRIMARY KEY (rut_emisor, tipo_dte, folio)
);

INSERT INTO ordenes_compra VALUES
  ('OC-501', '11111111-0', 1000000),
  ('OC-502', '22222222-0', 1000000),
  ('OC-503', '33333333-0',  800000);

INSERT INTO recepciones VALUES
  ('OC-501', 1000000, '2026-11-12'),
  ('OC-502', 1000000, '2026-11-13'),
  ('OC-503',  400000, '2026-11-14');

INSERT INTO facturas_recibidas VALUES
  ('11111111-0', 33, 1001, 1000000, '2026-11-12 10:15-03', 'OC-501'),
  ('22222222-0', 33, 2002, 1050000, '2026-11-13 16:40-03', 'OC-502'),
  ('33333333-0', 33, 3003,  800000, '2026-11-14 11:05-03', 'OC-503'),
  ('11111111-0', 34, 4004,   90000, '2026-11-11 08:30-03', NULL);
