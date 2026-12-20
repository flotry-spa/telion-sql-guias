-- Guía: Reporte automatizado: los controles que deben pasar antes de publicarlo
-- https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/
-- Bloque 08 de 09: Registro de ejecuciones. La ejecución con un control fallido queda anotada y no publica.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE TABLE ejecuciones_reporte (
  reporte      text NOT NULL,
  periodo      text NOT NULL,
  ejecutado_en timestamptz NOT NULL DEFAULT now(),
  resultado    text NOT NULL CHECK (resultado IN ('publicado', 'detenido')),
  detalle      text
);

-- Un reporte se publica una sola vez por período, aunque la tarea corra dos veces.
CREATE UNIQUE INDEX una_publicacion_por_periodo
    ON ejecuciones_reporte (reporte, periodo)
 WHERE resultado = 'publicado';

INSERT INTO ejecuciones_reporte (reporte, periodo, resultado, detalle)
VALUES ('ventas-semanal', '2026-W40', 'detenido',
        'control 3: F-1002, línea 1, repetida 2 veces');
