-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 01 de 09: Ventas de la semana y la referencia del origen.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE ventas (
  documento text   NOT NULL,  -- clave de negocio: número de documento
  linea     int    NOT NULL,
  fecha     date   NOT NULL,
  sucursal  text,
  monto     bigint NOT NULL
);

-- Referencia: lo que el sistema de origen informa para el mismo período.
CREATE TABLE referencia_origen (
  periodo_desde date   NOT NULL,
  periodo_hasta date   NOT NULL,
  filas         int    NOT NULL,
  total         bigint NOT NULL
);

INSERT INTO ventas VALUES
  ('F-1001', 1, '2026-09-28', 'Centro', 120000),
  ('F-1001', 2, '2026-09-28', 'Centro',  30000),
  ('F-1002', 1, '2026-09-29', 'Norte',   80000),
  ('F-1003', 1, '2026-10-02', 'Sur',     45000),
  ('F-1004', 1, '2026-10-04', 'Centro',  60000);

INSERT INTO referencia_origen VALUES ('2026-09-28', '2026-10-04', 5, 335000);
