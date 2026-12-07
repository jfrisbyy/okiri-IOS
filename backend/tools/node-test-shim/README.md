# Node test shim for the Edge Functions

Runs the Deno unit tests in `backend/supabase/functions/tests/` under Node 22 when Deno is not
installed. It maps `jsr:@std/assert` to a small assert shim and `npm:@supabase/supabase-js` to
a fake client.

    node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests

`smoke.mjs` drives all six functions end to end against the fake client. Run `deno test` and
`deno check` as well once Deno is available; this shim does not type-check.
