const shim = new URL("./assert.mjs", import.meta.url).href;
const fake = new URL("./fake_supabase.mjs", import.meta.url).href;
export async function resolve(specifier, context, next) {
  if (specifier.startsWith("jsr:@std/assert")) return { url: shim, shortCircuit: true };
  if (specifier.startsWith("npm:@supabase/supabase-js")) return { url: fake, shortCircuit: true };
  return next(specifier, context);
}
