-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 02 de 09: Cero filas: el período está completo y no hay fechas fuera de rango.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT 'sin datos del día de corte' AS problema
 WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha = DATE '2026-10-04')
UNION ALL
SELECT 'fechas fuera del período'
 WHERE EXISTS (SELECT 1 FROM ventas
                WHERE fecha NOT BETWEEN DATE '2026-09-28' AND DATE '2026-10-04');
