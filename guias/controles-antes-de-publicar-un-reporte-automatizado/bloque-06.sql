-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 06 de 09: El control 3 devuelve la línea repetida: F-1002, línea 1, 2 veces.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- Una exportación unida dos veces repite una línea.
INSERT INTO ventas VALUES ('F-1002', 1, '2026-09-29', 'Norte', 80000);

SELECT documento, linea, count(*) AS veces
  FROM ventas
 GROUP BY documento, linea
HAVING count(*) > 1;
