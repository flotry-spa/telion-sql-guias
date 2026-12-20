# Resultados esperados

Cada bloque declara su resultado en la línea `-- expect:` de su cabecera. `npm test` ejecuta los bloques de cada guía en orden, sobre una base PostgreSQL nueva por guía, y compara lo obtenido con lo declarado. Este listado se genera desde esas cabeceras.

## [Integración de sistemas sin duplicados: idempotencia, webhooks y conciliación](https://telion.cl/recursos/integracion-sin-duplicados-idempotencia-avisos-conciliacion/)

| Bloque | Qué hace | Resultado esperado |
| ---: | --- | --- |
| [01](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-01.sql) | Tabla de pagos con clave única. La segunda inserción no crea nada. | la última sentencia devuelve una fila con el valor 1. |
| [02](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-02.sql) | Registro de avisos. La entrega repetida no devuelve filas. | la última sentencia devuelve 0 filas. |
| [03](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-03.sql) | Tabla de solo agregar: la base de datos rechaza borrar o reescribir un aviso. | se ejecuta sin error. |
| [04](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-04.sql) | El intento de borrar falla. | falla con un error que contiene «solo agregar» (es lo que el bloque demuestra). |
| [05](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-05.sql) | Bloqueo de la fila, cambio de estado condicionado y registro del resultado, en una sola transacción. | la última sentencia devuelve 1 fila. |
| [06](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-06.sql) | Restricción de exclusión: el mismo recurso no admite dos reservas vigentes que se crucen. | se ejecuta sin error. |
| [07](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-07.sql) | La segunda reserva se cruza media hora con la primera y la base de datos la rechaza. | falla con un error que contiene «sin_doble_reserva» (es lo que el bloque demuestra). |
| [08](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-08.sql) | Barrido de pagos pendientes pasado el umbral (aquí, 30 minutos). | la última sentencia devuelve 0 filas. |
| [09](guias/integracion-sin-duplicados-idempotencia-avisos-conciliacion/bloque-09.sql) | Control de conciliación: devuelve filas solo si algo no cuadra. | la última sentencia devuelve 0 filas. |

## [Reporte automatizado: los controles que deben pasar antes de publicarlo](https://telion.cl/recursos/controles-antes-de-publicar-un-reporte-automatizado/)

| Bloque | Qué hace | Resultado esperado |
| ---: | --- | --- |
| [01](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-01.sql) | Ventas de la semana y la referencia del origen. | se ejecuta sin error. |
| [02](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-02.sql) | Cero filas: el período está completo y no hay fechas fuera de rango. | la última sentencia devuelve 0 filas. |
| [03](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-03.sql) | Cero filas: 5 filas y 335.000 en ambos lados. | la última sentencia devuelve 0 filas. |
| [04](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-04.sql) | Cero filas: ninguna línea repetida. | la última sentencia devuelve 0 filas. |
| [05](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-05.sql) | Cero filas: no hay vacíos. | la última sentencia devuelve 0 filas. |
| [06](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-06.sql) | El control 3 devuelve la línea repetida: F-1002, línea 1, 2 veces. | la última sentencia devuelve 1 fila. |
| [07](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-07.sql) | El control 2 lo confirma: 6 filas contra 5 y 415.000 contra 335.000. | la última sentencia devuelve 1 fila. |
| [08](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-08.sql) | Registro de ejecuciones. La ejecución con un control fallido queda anotada y no publica. | se ejecuta sin error. |
| [09](guias/controles-antes-de-publicar-un-reporte-automatizado/bloque-09.sql) | Con los controles otra vez en cero filas se publica. El reintento no entrega de nuevo. | la última sentencia devuelve 0 filas. |

## [Facturas recibidas: cruzarlas y aceptar o reclamar antes del octavo día](https://telion.cl/recursos/facturas-recibidas-aceptar-o-reclamar-en-8-dias/)

| Bloque | Qué hace | Resultado esperado |
| ---: | --- | --- |
| [01](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-01.sql) | Política, órdenes de compra, recepciones y facturas recibidas. Datos sintéticos. | se ejecuta sin error. |
| [02](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-02.sql) | Referencia interna y fecha de decisión, de la más urgente a la menos urgente. | la última sentencia devuelve 4 filas. |
| [03](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-03.sql) | Cruce de cada factura con su orden de compra y su recepción. | la última sentencia devuelve 4 filas. |
| [04](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-04.sql) | Registro de eventos. La factura que cuadra queda con su aceptación y su recibo de mercaderías, por enviar. | la última sentencia devuelve una fila con el valor 2. |
| [05](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-05.sql) | La tarea se repite por un reintento: no agrega nada. | la última sentencia devuelve 0 filas. |
| [06](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-06.sql) | Un reclamo sobre la factura ya aceptada se rechaza aquí, antes de llegar al SII. | falla con un error que contiene «una_decision_por_factura» (es lo que el bloque demuestra). |
| [07](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-07.sql) | Una persona aprueba el reclamo propuesto para la factura 3003; se aplican las respuestas del servicio web. Queda una acción por reintentar. | la última sentencia devuelve 1 fila. |
| [08](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-08.sql) | Facturas sin decisión registrada que vencen primero. | la última sentencia devuelve 1 fila. |
| [09](guias/facturas-recibidas-aceptar-o-reclamar-en-8-dias/bloque-09.sql) | Control: acciones registradas que el SII no lista. Cero filas cuando cuadra. | la última sentencia devuelve 0 filas. |

## [El Registro de Compras y Ventas contra el ERP, cada mes, antes del F29](https://telion.cl/recursos/registro-de-compras-sii-contra-erp-control-mensual/)

| Bloque | Qué hace | Resultado esperado |
| ---: | --- | --- |
| [01](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-01.sql) | Registro de Compras descargado y compras contabilizadas en el ERP. Datos sintéticos. | se ejecuta sin error. |
| [02](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-02.sql) | Facturas de la sección Registro sin contabilizar. En el ejemplo, una. | la última sentencia devuelve 1 fila. |
| [03](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-03.sql) | Facturas contabilizadas que no están en ninguna sección del registro. En el ejemplo, una. | la última sentencia devuelve 1 fila. |
| [04](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-04.sql) | Documentos en los dos lados con neto o IVA distintos. En el ejemplo, uno. | la última sentencia devuelve 1 fila. |
| [05](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-05.sql) | Notas de la sección Registro sin contabilizar. En el ejemplo, una. | la última sentencia devuelve 1 fila. |
| [06](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-06.sql) | Documentos contabilizados que el registro tiene en Reclamados o No incluir. En el ejemplo, uno. | la última sentencia devuelve 1 fila. |
| [07](guias/registro-de-compras-sii-contra-erp-control-mensual/bloque-07.sql) | Las cinco correcciones del ejemplo y los cinco controles juntos: cero filas. | la última sentencia devuelve 0 filas. |
