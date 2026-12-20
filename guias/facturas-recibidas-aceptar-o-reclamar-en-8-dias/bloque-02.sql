-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 02 de 09: Referencia interna y fecha de decisión, de la más urgente a la menos urgente.
-- Resultado esperado: la última sentencia devuelve 4 filas.
-- expect: {"lastRows":4}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT f.folio,
       f.recepcion_sii + interval '8 days' AS referencia_interna,
       f.recepcion_sii + interval '8 days'
         - make_interval(hours => p.margen_horas) AS decidir_antes_de
  FROM facturas_recibidas f
 CROSS JOIN politica p
 ORDER BY referencia_interna;  -- 4004 primero: su fecha interna ya pasó
