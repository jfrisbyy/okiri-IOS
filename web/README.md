# okiri.app: home, legal and support pages

A tiny static site for **https://okiri.app**: the home page, `/privacy`, `/terms`, `/support`,
`/delete-account`, and for Okiri Kids `/kids` and `/kids/privacy` (Kids pages have their own header and footer,
without the YouTube line). The app links to these URLs (`Tuning.legalPrivacyPolicyURL`, `legalTermsURL`,
`legalSupportURL`), and App Store Connect and the YouTube quota form need them live.

No dependencies, no JavaScript on the pages, no cookies, no analytics.

## Commands

```
node web/build.mjs            # production build → web/dist/ (fails while any {{PLACEHOLDER}} is unfilled)
node web/build.mjs --draft    # preview build: unfilled values highlighted, pages noindex
node web/test.mjs             # builds into temp folders and checks pages, links, headers
```

Options: `--out <dir>`, `--company <file>`, `--include <dir>` (see "One domain, two sites"), `--quiet`.

Preview locally: `node web/build.mjs --draft && python3 -m http.server -d web/dist 8080`, then open
http://localhost:8080/. (Cloudflare's `_headers` and `_redirects` only apply once deployed.)

## Where the words live

| Page | Source |
|---|---|
| `/privacy/` | `docs/legal/privacy-policy.md` |
| `/terms/` | `docs/legal/terms.md` |
| `/support/` | `web/content/support.md` |
| `/delete-account/` | `web/content/delete-account.md` |
| `/kids/` (Okiri Kids stub) | `web/content/kids.md` |
| `/kids/privacy/` (Okiri Kids privacy policy and COPPA notice; the Kids app links here) | `docs/legal/kids-privacy-policy.md` |
| `/` (home), header, footer, 404 | `web/build.mjs` (`homeBody`, `layout`) |
| Owner-specific values | `web/company.json` |

Edit the Markdown, not the HTML. The Markdown is a small subset: `#` headings (add `{#id}` for a stable anchor),
paragraphs (a trailing `\` is a line break), `-` and `1.` lists, `|` tables, `>` quotes, `**bold**`,
`` `code` ``, `[links](url)` and bare `https://` links.

**Placeholders.** `{{LEGAL_NAME}}` in any source is replaced by `legal_name` from `web/company.json` (the key in
lower case). Links to `https://okiri.app/...` become site-relative, so previews work locally.

When the policy changes in a way that matters, bump `Tuning.legalTermsVersion` in the app (it asks learners to
accept the new version) and update `last_updated` in `company.json`.

## Deploy (Cloudflare Pages)

| Setting | Value |
|---|---|
| Framework preset | None |
| Build command | `node web/build.mjs` |
| Build output directory | `web/dist` |
| Root directory | (leave empty: the repository root) |
| Environment variable | `NODE_VERSION` = `20` |

Every push to the production branch redeploys. Step-by-step: `docs/launch-kit/owner-setup.md`, step 5.

What the build writes besides the pages:
- `_headers`: HSTS (`max-age=63072000; includeSubDomains; preload`; `.app` is HTTPS-only anyway), a strict
  Content-Security-Policy (`default-src 'none'`, our own CSS and images only), `nosniff`, `X-Frame-Options`,
  `Referrer-Policy`, `Permissions-Policy`. Draft builds add `X-Robots-Tag: noindex`.
- `_redirects`: `/privacy-policy`, `/tos`, `/help`, `/delete` and similar go to the right page.
- `robots.txt` and `sitemap.xml` (a draft build disallows all crawling).
- `404.html`, which Cloudflare Pages serves for unknown paths.

`www.okiri.app` → `okiri.app` is a Cloudflare redirect rule, not part of this build (owner-setup step 5).

## The App Store badge

The home page shows "Coming soon to the App Store" until `app_store_url` is set in `company.json`, then a
"Download on the App Store" button. To use Apple's official badge artwork instead, download it from Apple's
marketing resources (https://developer.apple.com/app-store/marketing/guidelines/), put the SVG in `web/static/`,
and swap it into `homeBody` in `build.mjs`. Don't draw your own version of the badge.

YouTube attribution is text ("Developed with YouTube", linking to youtube.com) in every footer. If you later want
YouTube's logo, use only the official artwork from YouTube's Branding Guidelines.

## One domain, two sites

`marketing/site/` builds the per-language learning pages (`/french/`, `/french/...`) into `marketing/out/site/`.
The two coexist on okiri.app like this:

- **Today:** deploy only this build. It owns `/`, `/privacy/`, `/terms/`, `/support/`, `/delete-account/`,
  `/static/`, `404.html`, `robots.txt`, `sitemap.xml`, `_headers` and `_redirects`.
- **When the marketing pages go live:** build them first, then merge them in:

  ```
  (cd marketing && npm ci && node site/cli.mjs build --mode production --no-raster) && node web/build.mjs --include marketing/out/site
  ```

  and change the Cloudflare build command to that line. The merge copies the marketing folder, then writes the
  legal site on top. Our home page, 404, robots and redirects win; the marketing `sitemap.xml` is kept as
  `sitemap-learn.xml` and listed in `robots.txt`; its `_headers` rules are kept, except its catch-all, and the
  strict CSP then applies only to the legal pages so the learning pages' scripts and embeds keep working.
  Paths don't collide: marketing pages live under `/<language>/`, `/go/`, `/assets/` and `/subscribed/`.
- The marketing site's endpoints (`/api/*`, server-side `/go/*`) are a Pages Function
  (`marketing/site/endpoints/worker.mjs`) and need their own wiring when they go live.
- The newsletter footer needs a postal address too: use the same value as `mailing_address`
  (`OKIRI_POSTAL_ADDRESS`, `marketing/newsletter/COMPLIANCE.md`).
