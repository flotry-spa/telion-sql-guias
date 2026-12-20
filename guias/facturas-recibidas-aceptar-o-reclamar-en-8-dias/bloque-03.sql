-- Guía: Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día
-- https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/
-- Bloque 03 de 09: Cruce de cada factura con su orden de compra y su recepción.
-- Resultado esperado: la última sentencia devuelve 4 filas.
-- expect: {"lastRows":4}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE VIEW cruce AS
SELECT f.rut_emisor, f.tipo_dte, f.folio, f.monto,
       o.neto_aprobado,
       COALESCE(sum(r.neto_recibido), 0) AS neto_recibido,
       CASE
         WHEN o.orden IS NULL OR o.rut_proveedor <> f.rut_emisor
           THEN 'REVISAR: sin orden de compra del mismo proveedor'
         WHEN abs(f.monto - o.neto_aprobado) > o.neto_aprobado * p.tolerancia_pct / 100
           THEN 'PROPONER RCD: el monto no es el de la orden'
         WHEN COALESCE(sum(r.neto_recibido), 0) = 0
           THEN 'PROPONER RFT: no hay recepción'
         WHEN COALESCE(sum(r.neto_recibido), 0) < o.neto_aprobado * (1 - p.tolerancia_pct / 100)
           THEN 'PROPONER RFP: llegó solo una parte'
         ELSE 'ACEPTAR'
       END AS propuesta
  FROM facturas_recibidas f
 CROSS JOIN politica p
  LEFT JOIN ordenes_compra o ON o.orden = f.orden
  LEFT JOIN recepciones r ON r.orden = o.orden
 GROUP BY f.rut_emisor, f.tipo_dte, f.folio, f.monto,
          o.orden, o.rut_proveedor, o.neto_aprobado, p.tolerancia_pct;

SELECT folio, propuesta FROM cruce ORDER BY folio;
-- 1001 ACEPTAR, 2002 PROPONER RCD, 3003 PROPONER RFP, 4004 REVISAR
