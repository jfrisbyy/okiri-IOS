# Okiri HQ (`/hq/`)

HQ is the owner-only dashboard at **https://okiri.app/hq/**: users and activity, usage per service, spend against
the daily caps, content per language, job health, Edge Function errors, and the remote-config switches (store mode,
kill switches, feature flags), with every change audited.

It is a static page (no framework, no build step): `index.html`, `hq.css`, `hq.js`, `config.js` and the vendored
supabase-js in `vendor/` (version and sha256 in `vendor/README.md`). `web/build.mjs` copies it to `dist/hq/`
(without this README and `test/`). All data comes from the `hq_*` Postgres RPCs in
`backend/migrations/0080_okiri_hq.sql`, called as the signed-in owner, plus the `hq-logs` Edge Function for
function errors.

## Owner setup (once)

1. **Apply** `backend/migrations/0080_okiri_hq.sql` (and deploy the `hq-logs` function when it is ready).
2. **A dedicated HQ account.** Create an email + password user just for HQ in the Supabase dashboard
   (Authentication → Users → Add user, auto-confirm). Don't use the account you use in the app: an app session
   should never be one step from HQ. HQ never offers sign-up, and there is no email-link sign-in.
3. **MFA.** Authentication → Multi-Factor: make sure **TOTP** is enabled.
4. **List it** in the SQL editor (the row starts "pending": HQ will only offer authenticator setup):
   ```sql
   insert into public.hq_admins (user_id, note) select id, 'owner' from auth.users where email = '<hq email>';
   ```
5. **Enrol at once:** sign in at https://okiri.app/hq/, scan the QR code (or type the key) into your authenticator
   app, enter the 6-digit code. HQ then shows the pin step.
6. **Pin that authenticator** in the SQL editor. Check there is exactly one verified factor, created a moment ago,
   then pin it (HQ shows the same SQL):
   ```sql
   select id, friendly_name, created_at from auth.mfa_factors
    where user_id = (select user_id from public.hq_admins where note = 'owner') and status = 'verified';
   update public.hq_admins set factor_id = '<that id>' where note = 'owner';
   ```
   Reload HQ. Only sessions verified with the pinned authenticator open HQ, so a factor added to the account by
   anyone else never counts. Revoke: `update public.hq_admins set revoked_at = now() where note = 'owner';`
   (takes effect on the next request).
7. **Function errors panel** shows "Not connected" until the `hq-logs` function's `HQ_MANAGEMENT_TOKEN` secret (a Supabase personal access token) is set as an Edge Function secret (see `docs/okiri-hq.md`).

## Security model

- **Only the publishable key** is in the page (`config.js`); it identifies the project and grants nothing by itself.
  No service-role key or other secret is ever shipped.
- **Server-side checks.** Every `hq_*` RPC is `SECURITY DEFINER` and refuses (`42501`) unless the caller has a row in
  `hq_admins` (not revoked, with a pinned factor) **and** the request's session still exists in `auth.sessions`,
  is `aal2`, and was raised to aal2 by that pinned factor (so sign-out, factor removal and revocation end access at
  once, not when the access token expires). `hq_admins` and `hq_audit_log` have
  RLS on and no grants to `anon`/`authenticated`. The page's own checks are only for guidance.
- **Aggregates only**: counts, sums and job rows; no emails, user ids or learner text leave the database.
- **One audited write**: `hq_set_config` changes an existing `remote_config` key only, keeps its type, needs a
  reason, uses optimistic concurrency (`40001` when the row changed since it was loaded), and writes the audit row in
  the same transaction. The page asks for the reason and shows old → new before every change; store mode also needs
  the word STORE typed.
- **Session per tab**: supabase-js keeps the HQ session in `sessionStorage`, so other okiri.app pages (other tabs)
  can't read its refresh token, and closing the tab ends it on that device. A separate origin (`hq.okiri.app`) would
  isolate it fully; see `docs/okiri-hq.md`.
- **Session hygiene**: idle sign-out after 30 minutes (`IDLE_SIGN_OUT_MINUTES`), a sign-out button on every
  signed-in screen, a `42501` from any RPC sends the page back through the access check.
- **Headers for `/hq/*`** (`web/build.mjs`, Cloudflare `_headers`): the site CSP is detached and replaced with
  `default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:; connect-src <SUPABASE_URL>;
  base-uri 'none'; form-action 'none'; frame-ancestors 'none'` (the origin is read from `config.js`), plus
  `X-Robots-Tag: noindex, nofollow`, `Cache-Control: no-store`, `X-Frame-Options: DENY`,
  `Referrer-Policy: no-referrer`. `/hq/` is disallowed in `robots.txt` and never in the sitemap. No inline scripts
  or styles; every value is inserted with `textContent`.

## Cost assumptions

The Spend tab's budgets and prices are named constants in `config.js` (`COSTS`), each citing its source
(`backend/supabase/functions/_shared/config.ts`, `docs/costs-and-pricing.md`). Prices are list-price estimates and
are labelled "estimate" in the page; LLM dollars are what the backend booked in `llm_ledger`. Update them when the
backend caps or prices change.

## Preview and test locally

```
node web/build.mjs --draft && python3 -m http.server -d web/dist 8080   # then http://localhost:8080/hq/
node web/test.mjs                                                         # build checks, incl. the /hq/* headers
node web/hq/test/smoke.mjs [--shots <dir>]                                # headless Chromium, fake Supabase
```

A local preview talks to the real project, so sign-in works only if `http://localhost:8080/hq/` is also an allowed
allowed origin for the `hq-logs` function (`HQ_ALLOW_LOCALHOST=1`); the Cloudflare headers (CSP) apply only once deployed.
`smoke.mjs` instead answers every Supabase request from `test/fixtures.json` (shapes from the migration), serves the
build with the real `/hq/*` headers, and walks sign-in → TOTP enrolment → every tab → a store-mode change → a stale
write → hq-logs not connected → lost access → sign out → a non-admin account, failing on any console or CSP error.
