---
name: social-pipeline
description: The whole Okiri marketing day across every package (ideas, Studio, variants, checks, publish, site, pins, newsletter, analytics). Runs the offline dry-run rehearsal (marketing/pipeline/daily.mjs) and points to the live runbook (docs/marketing-pipeline-runbook.md) for the scheduled daily, weekly and monthly tasks. Use it to smoke-test the pipeline after a change, to set up the scheduled cloud tasks, or when unsure which package step comes next.
---

# Okiri marketing pipeline: the whole day

The live day is a sequence of package steps, each with its own skill (`social-ideas`, `social-engage`, `social-engine` + type
skills, `social-checks`, `social-publish`, `social-site`, `social-newsletter`). The schedule, commands, owner
tasks, secrets and blockers are in `docs/marketing-pipeline-runbook.md`. Read it before creating or changing a
scheduled task.

## Rehearsal (dry-run, offline)
```bash
cd marketing
npm run test:all                                     # every package's tests
npm run daily -- --day <YYYY-MM-DD> --langs fr,es --fast          # ~5 s: no media work
OKIRI_EXAMPLES_DIR=<scratch>/social-examples OKIRI_RENDER_WORKROOT=<scratch>/render \
  npm run daily -- --day <YYYY-MM-DD> --langs fr,es               # ~2-6 min: re-finish, carousels, OG images, pins
```
- One line per stage, then `network attempts blocked: N` and `OK` / `NOT OK`. The exit code is 1 if a stage
  failed or anything tried the network.
- Output and state go to `marketing/out/pipeline-dry-run/<day>/` (`summary.json`, boards, checks, reports, site,
  newsletter preview), never to `marketing/state/`.
- `es` is a fixture language (`pipeline/fixtures/languages/es.json`). It has no reviewed Spanish, so it produces
  nothing past the production order. That is the gate working, not a bug.
- Stand-ins are labelled:
  - rendered examples replace new renders;
  - mock judges stand in for the live reviewers (`report.simulated_publishable`);
  - a simulated owner picks and approves.
- Every publish request is `order_mode: dry-run` with the mock judge mode, so the live publisher refuses it.
- The engagement digest (`engage` stage, right after the Scout) builds comments for the owner to post by hand; the
  review page carries them, a simulated owner posts/edits/skips, and nothing is ever posted by code.

## Rules
- Never pass `--live` to `daily.mjs` (it refuses). Live steps run one by one, per the runbook.
- Do not loosen a gate to make the rehearsal pass. A failing item in the summary is information: report it.
- Captions only from reviewed text: the copy sidecar's caption (`content/<lang>/<nn-type>/variants.json`, listed in
  `REVIEW.md` → "Variant copy", checked by `variants/cli.py copy-check`), else the hook line on screen. It is written
  into the check item (`caption`) so both reviewers see it, and the review page refuses a caption changed later.
- Approvals go through the review page code (`marketing/review/`): batch → page → approvals → `requestsFromDecisions`
  → `pipeline/requests.mjs`. The rehearsal writes `review/review-<day>.html` and simulates the owner's approvals.
