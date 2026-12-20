#!/usr/bin/env node
// Ejecuta los bloques SQL de cada guía, en orden, sobre un PostgreSQL nuevo por guía, y comprueba que cada bloque
// hace lo que declara en su línea «-- expect:». Usa PGlite (PostgreSQL compilado a WebAssembly), así que no hace
// falta instalar un servidor.
//
//   npm ci --ignore-scripts          instala PGlite (dependencia de desarrollo, versión fija en package.json)
//   npm run verificar    o: node herramientas/verificar.mjs [slug-de-una-guía]
//
// Imprime también un hash SHA-256 de todos los bloques y sus expectativas. Si coincide con el que publica el README,
// el SQL de este repositorio es el mismo que se probó para las guías de telion.cl.
//
// Códigos de salida: 0 todo cuadra; 1 algún bloque no hizo lo que declara; 2 falta PGlite; 3 un archivo no tiene el
// formato esperado.
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const SEPARATOR = '\n-- ---\n';

// Lee una guía: cada bloque es la cabecera de comentarios, la línea «-- ---» y el SQL tal como lo publica la guía.
export function loadGuides(only) {
  const index = JSON.parse(readFileSync(join(root, 'guias', 'guias.json'), 'utf8'));
  return index
    .filter((guide) => !only || guide.slug === only)
    .map((guide) => {
      const blocks = [];
      for (let n = 1; n <= guide.bloques; n += 1) {
        const file = join(root, 'guias', guide.slug, `bloque-${String(n).padStart(2, '0')}.sql`);
        const text = readFileSync(file, 'utf8').replace(/\r\n/g, '\n');
        const cut = text.indexOf(SEPARATOR);
        const expectLine = text.slice(0, cut).split('\n').find((line) => line.startsWith('-- expect: '));
        if (cut < 0 || !expectLine) throw Object.assign(new Error(`${file}: falta la cabecera o la línea «-- expect:»`), { code: 3 });
        const caption = (text.match(/^-- Bloque \d+ de \d+: (.*)$/m) || [])[1] || '';
        blocks.push({
          file,
          caption,
          expect: JSON.parse(expectLine.slice('-- expect: '.length)),
          content: text.slice(cut + SEPARATOR.length).replace(/\n$/, ''),
        });
      }
      return { slug: guide.slug, blocks };
    });
}

// Un hash sobre todos los bloques y sus expectativas, en orden (el mismo cálculo que el corredor de las guías).
export function sqlHash(guides) {
  const hash = createHash('sha256');
  for (const guide of guides) {
    hash.update(`\n# ${guide.slug}\n`);
    for (const block of guide.blocks) hash.update(`${block.content}\n-- expect ${JSON.stringify(block.expect)}\n`);
  }
  return hash.digest('hex');
}

// Compara lo que hizo un bloque con lo que declara. Devuelve '' si cuadra, o el motivo si no.
export function verdict(expect, results, error) {
  if (expect.error) return error && String(error.message).includes(expect.error) ? '' : `debía fallar con «${expect.error}» y ${error ? `falló con «${error.message}»` : 'no falló'}`;
  if (error) return `falló: ${error.message}`;
  const last = results[results.length - 1];
  const rows = last && Array.isArray(last.rows) ? last.rows : [];
  if (expect.lastRows !== undefined && rows.length !== expect.lastRows) return `la última sentencia devolvió ${rows.length} filas y debía devolver ${expect.lastRows}`;
  if (expect.lastValue !== undefined) {
    const value = rows.length === 1 ? Number(Object.values(rows[0])[0]) : NaN;
    if (value !== expect.lastValue) return `la última sentencia devolvió ${value} y debía devolver ${expect.lastValue}`;
  }
  return '';
}

async function main() {
  const only = process.argv[2];
  let guides;
  try {
    guides = loadGuides(only);
  } catch (caught) {
    console.error(caught.message);
    return caught.code === 3 ? 3 : 1;
  }
  if (!guides.length) {
    console.error(`No hay una guía «${only}». Revisa guias/guias.json.`);
    return 1;
  }
  if (!only) console.log(`SQL_SHA256 ${sqlHash(guides)}`);
  let PGlite, btree_gist;
  try {
    ({ PGlite } = await import('@electric-sql/pglite'));
    ({ btree_gist } = await import('@electric-sql/pglite/contrib/btree_gist'));
  } catch {
    console.error('PGlite no está instalado. Ejecuta: npm ci --ignore-scripts');
    return 2;
  }
  let failures = 0;
  for (const guide of guides) {
    const db = new PGlite({ extensions: { btree_gist } });
    const version = (await db.query('select version()')).rows[0].version.split(' on ')[0];
    console.log(`\n${guide.slug} (${version})`);
    let index = 0;
    for (const block of guide.blocks) {
      index += 1;
      let results = [];
      let error = null;
      try {
        results = await db.exec(block.content);
      } catch (caught) {
        error = caught;
        try { await db.exec('ROLLBACK'); } catch { /* no había transacción abierta */ }
      }
      const reason = verdict(block.expect, results, error);
      if (reason) failures += 1;
      console.log(`${reason ? 'FALLA' : 'OK   '} bloque ${String(index).padStart(2, '0')}: ${block.caption}${reason ? ` — ${reason}` : ''}`);
    }
    await db.close();
  }
  console.log(failures ? `\n${failures} bloque(s) no hicieron lo que declaran` : '\nTodos los bloques hicieron lo que declaran');
  return failures ? 1 : 0;
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  process.exit(await main());
}
