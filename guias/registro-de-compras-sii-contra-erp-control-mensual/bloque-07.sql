-- Guía: El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29
-- https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/
-- Bloque 07 de 07: Las cinco correcciones del ejemplo y los cinco controles juntos: cero filas.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- 5005 y la nota 810 faltaban: se contabilizan.
INSERT INTO erp_compras VALUES
  ('2026-10', '44444444-0', 33, 5005, 250000, 47500, 'contabilizada'),
  ('2026-10', '22222222-0', 61,  810, 100000, 19000, 'contabilizada');

-- 2002 se digitó con otro monto: se corrige al del documento.
UPDATE erp_compras SET neto = 500000, iva = 95000
 WHERE (rut_proveedor, tipo_dte, folio) = ('22222222-0', 33, 2002);

-- 7007 no fue recibido por el SII: se pide el reenvío y queda retenida mientras tanto.
UPDATE erp_compras SET estado = 'retenida'
 WHERE (rut_proveedor, tipo_dte, folio) = ('66666666-0', 33, 7007);

-- 6006 fue reclamada: el ERP la anula.
UPDATE erp_compras SET estado = 'anulada'
 WHERE (rut_proveedor, tipo_dte, folio) = ('55555555-0', 33, 6006);

SELECT 'control 1' AS control, count(*) AS filas FROM c1_en_sii_no_en_erp HAVING count(*) > 0
UNION ALL
SELECT 'control 2', count(*) FROM c2_en_erp_no_en_sii HAVING count(*) > 0
UNION ALL
SELECT 'control 3', count(*) FROM c3_montos_distintos HAVING count(*) > 0
UNION ALL
SELECT 'control 4', count(*) FROM c4_notas_sin_registrar HAVING count(*) > 0
UNION ALL
SELECT 'control 5', count(*) FROM c5_valido_en_erp_reclamado_en_sii HAVING count(*) > 0;
