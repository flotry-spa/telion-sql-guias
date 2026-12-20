-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 07 de 09: El control 2 lo confirma: 6 filas contra 5 y 415.000 contra 335.000.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT r.filas AS filas_origen, v.filas AS filas_cargadas,
       r.total AS total_origen, v.total AS total_cargado
  FROM referencia_origen r
 CROSS JOIN (SELECT count(*) AS filas, COALESCE(sum(monto), 0) AS total FROM ventas) v
 WHERE r.filas <> v.filas OR r.total <> v.total;
