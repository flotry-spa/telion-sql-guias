-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 08 de 09: Facturas sin decisión registrada que vencen primero.
-- Resultado esperado: la última sentencia devuelve 1 fila.
-- expect: {"lastRows":1}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
SELECT c.folio, c.propuesta,
       f.recepcion_sii + interval '8 days' AS referencia_interna
  FROM facturas_recibidas f
  JOIN cruce c USING (rut_emisor, tipo_dte, folio)
 CROSS JOIN politica p
 WHERE NOT EXISTS (
         SELECT 1 FROM eventos_sii e
          WHERE (e.rut_emisor, e.tipo_dte, e.folio) = (f.rut_emisor, f.tipo_dte, f.folio)
            AND e.accion IN ('ACD', 'RCD', 'RFP', 'RFT')
            AND e.estado = 'registrado')
   AND f.recepcion_sii + interval '8 days' - make_interval(hours => p.margen_horas)
       <= p.ahora + interval '24 hours'
 ORDER BY referencia_interna;
-- 4004: sin orden de compra y con la fecha interna vencida; el plazo legal llega el 2026-11-19
