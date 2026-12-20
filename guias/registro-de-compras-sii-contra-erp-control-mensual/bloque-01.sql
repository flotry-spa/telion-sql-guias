-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 01 de 07: Registro de Compras descargado y compras contabilizadas en el ERP. Datos sintéticos.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- Lo que trae la descarga del Registro de Compras del período, cargado tal cual.
-- Los nombres de columna son del ejemplo: verifica en tu portal los del archivo real.
CREATE TABLE rcv_compras (
  periodo    text   NOT NULL,
  seccion    text   NOT NULL
    CHECK (seccion IN ('Registro', 'Pendiente', 'Reclamados', 'No incluir')),
  rut_emisor text   NOT NULL,
  tipo_dte   int    NOT NULL,  -- 33 factura, 34 exenta, 56 nota de débito, 61 nota de crédito
  folio      bigint NOT NULL,
  monto_neto bigint NOT NULL,
  monto_iva  bigint NOT NULL,
  PRIMARY KEY (rut_emisor, tipo_dte, folio)
);

-- Lo que contabilizó el ERP para el mismo período (una consulta o una exportación).
CREATE TABLE erp_compras (
  periodo       text   NOT NULL,
  rut_proveedor text   NOT NULL,
  tipo_dte      int    NOT NULL,
  folio         bigint NOT NULL,
  neto          bigint NOT NULL,
  iva           bigint NOT NULL,
  estado        text   NOT NULL CHECK (estado IN ('contabilizada', 'retenida', 'anulada')),
  PRIMARY KEY (rut_proveedor, tipo_dte, folio)
);

INSERT INTO rcv_compras VALUES
  ('2026-10', 'Registro',   '11111111-0', 33, 1001, 1000000, 190000),
  ('2026-10', 'Registro',   '22222222-0', 33, 2002,  500000,  95000),
  ('2026-10', 'Registro',   '33333333-0', 34, 3003,   90000,      0),
  ('2026-10', 'Registro',   '44444444-0', 33, 5005,  250000,  47500),
  ('2026-10', 'Registro',   '22222222-0', 61,  810,  100000,  19000),
  ('2026-10', 'Reclamados', '55555555-0', 33, 6006,  300000,  57000);

INSERT INTO erp_compras VALUES
  ('2026-10', '11111111-0', 33, 1001, 1000000, 190000, 'contabilizada'),
  ('2026-10', '22222222-0', 33, 2002,  550000, 104500, 'contabilizada'),
  ('2026-10', '33333333-0', 34, 3003,   90000,      0, 'contabilizada'),
  ('2026-10', '66666666-0', 33, 7007,  120000,  22800, 'contabilizada'),
  ('2026-10', '55555555-0', 33, 6006,  300000,  57000, 'contabilizada');
