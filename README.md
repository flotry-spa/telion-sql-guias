# Ejemplos SQL de conciliación ERP, idempotencia y control de reportes

34 bloques de PostgreSQL ejecutables, con datos sintéticos, para cuatro problemas frecuentes al integrar sistemas en una empresa chilena:

- conciliar el Registro de Compras y Ventas del SII con el ERP;
- revisar facturas recibidas antes de aceptarlas o reclamarlas;
- evitar duplicados cuando un sistema reintenta avisos o webhooks;
- detener un reporte automatizado que no pasa sus controles.

Cada bloque acompaña una guía pública de [TELION](https://telion.cl/), que explica el contexto, los supuestos y sus fuentes. Este repositorio permite ejecutar los ejemplos y comprobar que hacen lo que declaran.

Licencia [MIT](LICENSE). [Alcance de la licencia y datos](NOTICE).

## Requisitos y ejecución

Necesitas Node.js 20 o superior y npm. No hace falta instalar PostgreSQL: el verificador usa [PGlite](https://github.com/electric-sql/pglite) 0.5.16, que incluye PostgreSQL compilado a WebAssembly.

```sh
git clone https://github.com/flotry-spa/telion-sql-guias.git
cd telion-sql-guias
npm ci --ignore-scripts
npm test
```

Para ejecutar una sola guía, indica su carpeta:

```sh
npm run verificar -- registro-de-compras-sii-contra-erp-control-mensual
```

También puedes copiar los bloques de una carpeta, en orden, a cualquier PostgreSQL de práctica. Los bloques posteriores usan las tablas y los datos que crean los anteriores. El bloque 06 de idempotencia usa una restricción de exclusión, que requiere la extensión `btree_gist`; el propio bloque la crea.

## Resultado esperado

La ejecución completa termina con código de salida `0` y esta salida final:

```text
SQL_SHA256 34743fdb2a985170e4ef9ebae38fcada7a5e8492324c96c9b4d51c3e0bdf54ac
Todos los bloques hicieron lo que declaran
```

Cada bloque declara su resultado en la cabecera `-- expect:`: que se ejecute sin error, una cantidad de filas, un valor o un error intencional. Hay 6 ejecuciones sin error, 23 conteos de filas, 2 valores y 3 errores que demuestran una restricción de integridad. La huella SHA-256 cubre el SQL y sus expectativas: si coincide, ejecutaste el mismo SQL que se probó. [Resultado esperado de cada bloque](RESULTADOS.md).

Otros códigos de salida: `1` si un bloque no hace lo que declara o el nombre de la guía no existe, `2` si falta PGlite y `3` si un archivo no tiene el formato esperado.

## Las cuatro guías

| Guía | Bloques | Qué se puede reproducir |
| --- | ---: | --- |
| [Idempotencia, webhooks y conciliación](https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/) | 9 | Avisos repetidos que se procesan una vez, historial de solo agregar, cierre condicionado de un pago, reservas que no se cruzan y barrido de pendientes. |
| [Controles antes de publicar un reporte automatizado](https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/) | 9 | Período, conteo y total contra el origen, duplicados y datos incompletos. Bitácora de reportes detenidos y reintentos sin doble publicación. |
| [Facturas recibidas: aceptar o reclamar antes del octavo día](https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/) | 9 | Cruce de factura, orden de compra y recepción. Fecha interna de decisión, decisión única y confirmaciones repetidas. |
| [Registro de Compras y Ventas contra el ERP](https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/) | 7 | Comparación por RUT del emisor, tipo de documento y folio: documentos ausentes, montos distintos, notas pendientes y estados en conflicto. |

## Datos

Todos los datos son inventados. Los seis RUT de ejemplo tienen un dígito verificador inválido a propósito, para que no identifiquen a ningún contribuyente. No hay datos de clientes, credenciales ni direcciones de correo. Los nombres de tablas y columnas son del ejemplo: verifica los del archivo que descarga tu portal o tu ERP.

## Limitaciones

- Son ejercicios técnicos, no asesoría tributaria, contable ni legal. Plazos, códigos de documento y formatos deben verificarse en las fuentes oficiales que enlaza cada guía y en la documentación del SII.
- En facturas, la fecha de recepción más ocho días es una referencia interna conservadora, no el cálculo oficial del plazo. La guía explica por qué.
- Los ejemplos usan pocas filas para que se lean fácil. No miden rendimiento ni cubren volúmenes grandes, concurrencia real ni todos los casos de cada sistema.
- Se probaron con PostgreSQL 18 en PGlite. En otras bases de datos, la sintaxis puede cambiar, en especial las restricciones de exclusión y los intervalos.

## Versiones

- **1.0.0 · 20-12-2026.** Primera versión pública. Los 34 bloques coinciden con el SQL publicado ese día en las cuatro guías de telion.cl. Dos bloques de facturas usan la columna `referencia_interna`, como la guía actual.

## Cómo citar

La versión 1.0.0 está archivada en Zenodo como software, con un DOI permanente. No es una investigación ni pasó por revisión de pares.

> FLOTRY SpA (TELION). (2026). *TELION SQL: 34 ejemplos PostgreSQL verificables para conciliación ERP, facturas recibidas, idempotencia y controles de reportes* (versión 1.0.0) [Software]. Zenodo. https://doi.org/10.5281/zenodo.25487114

Para citar el proyecto sin fijar una versión, usa https://doi.org/10.5281/zenodo.25487113. El archivo [CITATION.cff](CITATION.cff) tiene los mismos datos para gestores de referencias.

## Más recursos de TELION

- [Guías técnicas](https://telion.cl/recursos/) sobre integración, reportes y conciliación.
- [Herramientas](https://telion.cl/herramientas/) que funcionan en el navegador.

TELION es una marca de FLOTRY SpA (Chile) que desarrolla software e integraciones para empresas. Si encuentras un error en un ejemplo, abre un issue en este repositorio.

## Aplicarlo en tu empresa

Estos ejemplos usan datos inventados. Para aplicar los mismos controles a tus sistemas:

- [Integración de sistemas, datos y APIs](https://telion.cl/servicios/integracion-con-sistemas-datos-y-apis/): idempotencia, facturas recibidas y conciliación del Registro de Compras con el ERP.
- [Automatización de reportes, análisis y alertas](https://telion.cl/servicios/automatizacion-de-reportes-analisis-y-alertas/): controles antes de publicar un reporte.

Contacto: contacto@telion.cl.

## English summary

Runnable PostgreSQL examples, with synthetic data, for ERP reconciliation against Chile's SII purchase register, incoming invoice controls, webhook idempotency and quality gates before publishing automated reports. Each block declares its expected result, and `npm ci --ignore-scripts && npm test` reproduces all 34 checks with PGlite, without installing a database server. The examples and comments are in Spanish. MIT licensed. Version 1.0.0 is archived at https://doi.org/10.5281/zenodo.25487114.
