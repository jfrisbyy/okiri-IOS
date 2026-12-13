#!/usr/bin/env bash
# Rebuild and boot the tracked enrich handler with Deno 2.5.6. No bound port, deployment, provider
# call, real project secret, database loader or live scheduler request. Run from any directory.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../../supabase/functions"
out="$(mktemp -d)"
trap 'rm -f "$out/enrich.js" "$out/rebuilt.js" "$out/boot.mjs"; rmdir "$out"' EXIT

# Keeping the pinned npm imports external avoids a dynamic Node require in the bundled client.
for name in enrich rebuilt; do
  deno bundle --platform deno --external 'npm:*' --minify --frozen --output "$out/$name.js" enrich/index.ts
done
cmp "$out/enrich.js" "$out/rebuilt.js"
cat >"$out/boot.mjs" <<'JS'
import { createHash } from "node:crypto";
const bytes = await Deno.readFile(new URL("./enrich.js", import.meta.url));
console.log("enrich", bytes.length, "bytes, SHA-256", createHash("sha256").update(bytes).digest("hex"));
let handler;
Deno.serve = (fn) => {
  if (handler) throw Error("Multiple handlers registered");
  handler = fn;
};
await import("./enrich.js");
if (typeof handler !== "function") throw Error("Missing enrich handler");
for (const [method, expected, headers] of [
  ["OPTIONS", 204, {}], ["GET", 403, {}], ["POST", 403, {}], ["POST", 403, { "x-okiri-cron-secret": "invalid" }],
]) {
  const response = await handler(new Request("http://localhost/enrich", { method, headers }));
  console.log(method, response.status);
  if (response.status !== expected) throw Error("Unexpected scheduler response");
}
JS
CLIP_POOL_CRON_SECRET=fixture-only deno run --frozen --cached-only --allow-env=CLIP_POOL_CRON_SECRET \
  --allow-read="$out" "$out/boot.mjs"
