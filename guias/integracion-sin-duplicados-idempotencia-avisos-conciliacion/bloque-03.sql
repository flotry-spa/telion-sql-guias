-- Guía: Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación
-- https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/
-- Bloque 03 de 09: Tabla de solo agregar: la base de datos rechaza borrar o reescribir un aviso.
-- Resultado esperado: se ejecuta sin error.
-- expect: {}
-- Datos sintéticos. No es asesoría tributaria, contable ni legal. Licencia MIT. Ver LICENSE y NOTICE.
-- ---
CREATE FUNCTION avisos_solo_agregar() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION 'avisos_pago es de solo agregar: % no permitido', TG_OP;
END $$;

CREATE TRIGGER avisos_sin_borrado
  BEFORE DELETE ON avisos_pago
  FOR EACH ROW EXECUTE FUNCTION avisos_solo_agregar();

CREATE TRIGGER avisos_identidad_inmutable
  BEFORE UPDATE OF proveedor, aviso_id, contenido ON avisos_pago
  FOR EACH ROW EXECUTE FUNCTION avisos_solo_agregar();
