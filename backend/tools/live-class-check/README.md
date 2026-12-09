# Live Class signed-in transport check

Run from the repository root after integrating the Live Class SQL migration. Docker runs PostgreSQL 17, GoTrue v2.177.0 and PostgREST v12.2.3 with disposable credentials. Deno 2.9.6 mounts the production handler at `/functions/v1/live-class` on loopback.

```sh
bash backend/tools/live-class-check/run_signed_in.sh
```

Set `DENO_BIN` to an executable path if Deno is outside `PATH`. The runner applies the roster and lifecycle prerequisites and the odd-numbered Live Class migrations. It does not modify hosted services or apply migrations to an existing database.

The replay provisions synthetic signed-in adults, students with teen grants, a Kids-scoped class, and a separate B-only student. It checks teacher MFA, a concurrent command conflict, durable retries after restarting Deno, a withdrawn caption and a revoked student, scoped snapshot recovery after dropping live connections, 40 concurrent learner streams and submissions, separate poll and quiz results, the three-question exit ticket, age-limited board projections and display-token expiry. Browser and native client fallback behavior should be checked through those clients. This replay exercises the same SSE and polling endpoints with direct HTTP clients.

To run a local browser assertion during the same disposable stack, set `LIVE_CLASS_BROWSER_RUNNER` to an absolute executable path. The hook receives a fresh unused class and synthetic teacher via `LIVE_BROWSER_CLASS_ID`, `LIVE_BROWSER_EMAIL`, `LIVE_BROWSER_PASSWORD` and `LIVE_BROWSER_TOTP`. The class has two enrolled synthetic learners (`LIVE_BROWSER_STUDENT_TOKEN_A`, `LIVE_BROWSER_STUDENT_TOKEN_B`) and an approved shared card (`LIVE_BROWSER_SOURCE_ID`, `LIVE_BROWSER_SOURCE_REVISION`). It also receives `LIVE_AUTH_URL` (ending in `/auth/v1`), `LIVE_API_URL` (the full Live Class endpoint), `LIVE_SUPABASE_PUBLIC_KEY` and `PATH`. The runner passes `LIVE_PLAYWRIGHT_MODULE`, `LIVE_CHROMIUM` and `LIVE_BROWSER_CAPTURE_DIR` when set. Start the web host in the hook and set `LIVE_BROWSER_URL` for the browser assertion. Keep runner credentials out of URLs, output and artifacts.

The focused HTTP tests run from `backend/supabase/functions`.

```sh
deno check --frozen live-class/index.ts ../../tools/live-class-check/journey.ts
deno test --frozen tests/live_class_http_test.ts
```
