# Vendored: supabase-js

| | |
|---|---|
| Package | `@supabase/supabase-js` |
| Version | **2.119.2** (published 19 November 2026) |
| File | `supabase-2.119.2.js` = `package/dist/umd/supabase.js` from the npm tarball, unmodified |
| sha256 of the file | `8816af04d9915dbba1882d6f84f0b402dc40268063a63d9c66d24f52f371c263` |
| sha256 of the tarball | `7d30bf47ece9223a4b2a4d483cb8966f47f3031550b5f1457aab7893a404f1c6` |
| npm integrity | `sha512-4HvF4G2DwdqjmwPBpz9RHnXWfdK0wSkw4yBhxe64CdeF8gdxsTF9WZuHFuNWtQnHllq71ZDyAghr4Q8nC0m/NA==` |

The bundle defines the global `supabase` (`supabase.createClient`). It is the only third-party script HQ loads,
served from our own origin (the CSP is `script-src 'self'`; no CDN at runtime).

To upgrade: `npm pack @supabase/supabase-js@<exact version>`, check `npm view @supabase/supabase-js@<version>
dist.integrity` against the tarball, copy `package/dist/umd/supabase.js` here as `supabase-<version>.js`, update
the `<script src>` in `../index.html` and this table (`sha256sum`), then run `node web/hq/test/smoke.mjs`.
