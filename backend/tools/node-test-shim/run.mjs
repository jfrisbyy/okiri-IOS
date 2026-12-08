import { register } from "node:module";
import { readdirSync, readFileSync } from "node:fs";
import { pathToFileURL } from "node:url";
register("./hooks.mjs", import.meta.url);
const tests = [];
globalThis.Deno = {
  test: (name, fn) => tests.push({ name, fn }),
  env: { get: () => undefined },
  // File reads for the FE-0 fixture tests (Deno needs --allow-read, see deno.json).
  readFileSync: (path) => new Uint8Array(readFileSync(path)),
  readTextFileSync: (path) => readFileSync(path, "utf8"),
  // Directory listing (the user-data registry test scans backend/migrations).
  readDirSync: (path) => readdirSync(path, { withFileTypes: true }).map((d) => ({ name: d.name, isFile: d.isFile(), isDirectory: d.isDirectory() })),
};
const dir = process.argv[2];
let pass = 0, fail = 0;
for (const f of readdirSync(dir).filter((f) => f.endsWith("_test.ts")).sort()) {
  tests.length = 0;
  await import(pathToFileURL(`${dir}/${f}`).href);
  for (const t of tests) {
    try { await t.fn(); pass++; console.log(`ok   ${f} :: ${t.name}`); }
    catch (e) { fail++; console.log(`FAIL ${f} :: ${t.name}\n     ${e.message.split("\n").slice(0, 12).join("\n     ")}`); }
  }
}
console.log(`\n${pass} passed, ${fail} failed`);
process.exit(fail ? 1 : 0);
