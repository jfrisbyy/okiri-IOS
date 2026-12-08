---
name: social-newsletter
description: Okiri's daily phrase email, one list per language. It builds the issue only from site pages that passed the site gate (the day's phrase with its register and example, the story, the daily game, one more page), renders HTML and plain text in the Okiri look, runs the unsubscribe and footer compliance checklist (one-click unsubscribe, postal address, sender identity, honest subject, https links, tracked app link, one issue per list per day, double opt-in), and sends through the Buttondown or Beehiiv adapter, dry-run by default. Use it after the daily site run, or to preview, check or send an issue.
---

# Okiri daily phrase newsletter

Code: `marketing/newsletter/` (`README.md`, `COMPLIANCE.md`). Constants: `marketing/config/pipeline.json` → `newsletter`. Contract: `marketing/contracts/newsletter-issue.schema.json`. Run `social-site` first: the issue only uses `published` site pages, so it never contains target-language text that has not passed two language reviews.

**Safe by default.** `send` without `--live` writes the email to `out/newsletter/<lang>/outbox/` and sends nothing. Live sends need `--live`, the provider key in the env var named in `newsletter.providers.<provider>.key_env`, and the postal address in `OKIRI_POSTAL_ADDRESS` (or the env var named in `newsletter.postal_address_env`). Never put an address or a key in code or config.

## Daily run (stage 2 of the plan; stage 1 the owner approves first)
```bash
cd marketing
node newsletter/cli.mjs build --lang fr --day 2026-12-09         # out/newsletter/fr/2026-12-09.{html,txt,json} + checklist
node newsletter/cli.mjs send --lang fr --day 2026-12-09          # dry run: outbox only
node newsletter/cli.mjs send --lang fr --day 2026-12-09 --live   # real send, once per list per day
```
1. Read the checklist. Every required item must be ✓; a ✗ blocks the send. Fix the cause (usually: no published page that day, or the postal address env var is missing). Never edit the checklist to pass.
2. Open the HTML once in a browser (or `node site/cli.mjs shots` style screenshot) before the first live send of a new language.
3. `--include-unpublished` builds a preview from seeds and drafts; such an issue always fails the `gated_content` item and cannot be sent.

## Provider notes
- `newsletter.provider` picks the adapter (`buttondown` default, `beehiiv`). Lists are per language: a tag (`languages/<code>.json` `newsletter.list`, default the code) on Buttondown, a publication or custom field on Beehiiv.
- The site's email form posts to `/api/subscribe` (`site/endpoints/worker.mjs`), which calls the adapter's `subscribe` with the language and the page it came from. Double opt-in must be on at the provider.
- Before the first live send, check the provider's current API docs against `newsletter/lib/provider.mjs` (endpoints and fields move); the tests pin the request shapes we send.
- Weekly digest option: `newsletter.weekly_digest_option`; offer it in the provider's preferences page.
