-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 04 de 09: Cero filas: ninguna línea repetida.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT documento, linea, count(*) AS veces
  FROM ventas
 GROUP BY documento, linea
HAVING count(*) > 1;
