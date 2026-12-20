-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 09 de 09: Con los controles otra vez en cero filas se publica. El reintento no entrega de nuevo.
-- Resultado esperado: la última sentencia devuelve 0 filas.
-- expect: {"lastRows":0}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
-- En el ejemplo se elimina la copia; en un flujo real se recarga el período desde el origen.
DELETE FROM ventas a
 USING ventas b
 WHERE a.ctid > b.ctid AND a.documento = b.documento AND a.linea = b.linea;

INSERT INTO ejecuciones_reporte (reporte, periodo, resultado)
VALUES ('ventas-semanal', '2026-W40', 'publicado')
ON CONFLICT (reporte, periodo) WHERE resultado = 'publicado' DO NOTHING
RETURNING ejecutado_en;  -- una fila: se entrega

-- La tarea se repite por un reintento: no devuelve filas y no se entrega de nuevo.
INSERT INTO ejecuciones_reporte (reporte, periodo, resultado)
VALUES ('ventas-semanal', '2026-W40', 'publicado')
ON CONFLICT (reporte, periodo) WHERE resultado = 'publicado' DO NOTHING
RETURNING ejecutado_en;
