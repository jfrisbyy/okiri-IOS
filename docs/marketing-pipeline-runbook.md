# Marketing pipeline runbook

How the automated marketing pipeline in `marketing/` runs: every day, every week and every month. It covers who
does what, which scheduled cloud tasks exist, which keys are needed, and what is still waiting on the owner. The plan and
the owner's decisions are in `docs/marketing-automation-plan.md`. Each package has its own skill in
`.claude/skills/social-*`, and the commands below come from those skills.

Times are in the owner's time zone. The time zone is **still open**: `ideas.schedule.timezone` and
`publish.schedule.timezone` in `marketing/config/pipeline.json` hold placeholders (UTC and America/New_York). A
language can set its own `publish.timezone`.

## 0. The rehearsal: one full day in dry-run

```bash
cd marketing
export OKIRI_EXAMPLES_DIR=<scratch>/social-examples   # engine output: review-queue.json + rendered MP4s
export OKIRI_RENDER_WORKROOT=<scratch>/render          # their render workdirs (spec.json, voice, media)
npm run daily -- --day 2026-12-09 --langs fr,es        # node pipeline/daily.mjs …; add --fast to skip media work
```
(`OKIRI_EXAMPLES_DIR` / `OKIRI_RENDER_WORKROOT` are read before the secret scrubber runs; until 9 December they
were silently dropped and the rehearsal produced nothing. `--examples` / `--workroot` do the same.)

The rehearsal runs every package in order on a simulated clock: scout, the engagement digest, board, simulated picks,
cutoff, Studio, variants, carousels, checks, schedule (with the comments section on the review page and a simulated
owner posting, editing and skipping), site, pins, newsletter, fast lane, posts, analytics, the engagement attribution
hook and the weekly report.
Rendered examples stand in for new renders, and `es` is a fixture language (`pipeline/fixtures/languages/es.json`).

What it guarantees:
- **Nothing leaves the machine.** An offline guard blocks and counts every network attempt from this process, from
  child processes (through a trap proxy) and from headless Chromium. The run fails if anything tried.
- **No keys.** Secrets are removed from the environment for the run.
- **No real posts.** Upload-Post is an in-memory mock. Every publish request is marked `order_mode: dry-run` and carries
  the mock judge mode, so the live publisher would refuse it twice over.
- **Nothing reaches git.** State and output go to `out/pipeline-dry-run/<day>/`.

The Studio stage writes a check item per produced video with its post caption inside (from the copy sidecar
`content/<lang>/<nn-type>/variants.json`), the variants get their 2–3 trial Reels from the same sidecar, and the
schedule stage goes through the review page: `out/pipeline-dry-run/<day>/review/review-<day>.html` is built, a
simulated owner approves everything approvable, and `review/approvals.mjs` turns the approvals into publish requests.
The posts and analytics stages then decide trial winners and route them to the grid and TikTok.

It prints one line per stage and writes `summary.json`. Run it after any change to a package, and as the smoke test
before switching anything to live. Tests: `npm run test:all`. This runs all six suites: ideas, publish+analytics,
site+newsletter, checks+variants+engine sound (Python), review, engage and pipeline.

`daily.mjs` refuses `--live`. Live days run step by step, as below. Each step can be resumed: state is in
`marketing/state/`, committed.

## 1. Daily (live)

| When | Scheduled task | What runs | Owner |
|---|---|---|---|
| 05:00 | **Listener** (later) | Comment questions from `publish/run.mjs comments --live` go to `state/comments/<lang>.jsonl`. Reddit and Quora come later, and posting there stays human. | None |
| 06:00 | **Studio + checks** | Make each produced idea (below), its variants and its carousels, then every gate | None |
| 07:00 | **Morning publish** | Approved items → publish requests → scheduled posts | **Approve the batch** (~5–10 min) |
| 09:00 | **Site** | Pages: plan, draft, two reviews, gate, publish within quota, build, deploy; pins | Optional spot check |
| 09:30 | **Newsletter** (stage 2) | Issue from the pages published that day; compliance checklist; send | None |
| 12:00 | **Fast lane** | Same-day news and trends board | Optional picks |
| 17:00 | **Evening ideas** | Scout, pitch, two reviews, tomorrow's board | **Swipe the board** (~5 min) |
| 17:30 | **Engagement digest** | Posts by other accounts → 3 checked comments each → the review page's comments section | **Post the comments you like, by hand** (~10–15 min, with the morning review) |
| 23:00 | **Cutoff** | Picks in, auto-fill, production order with the trial plan | None |
| 23:30 | **Analytics** | Metrics, winners, routing, trial capacity, best times, the taste model | None |

**Evening ideas, 17:00** (skill `social-ideas`)
```bash
node ideas/run.mjs scout --live
node ideas/run.mjs export-pending --live      # the session pitches, then two independent reviewer subagents review
node ideas/run.mjs pitch --live
node ideas/run.mjs board --live               # out/ideas/board-<tomorrow>.html
```
Publish the board as a private page, or run `node ideas/run.mjs serve --live` on a host the phone can reach. Then
send the owner the link, in the form `…/board/<day>#token=<OKIRI_IDEAS_PICKS_TOKEN>`.

**Engagement digest, 17:30** (skill `social-engage`; plan §14). A person posts every comment: there is no posting
code, no browser automation and no unofficial API (Instagram's API cannot comment on others' media, TikTok has no
comment API, and bots get new accounts banned).
```bash
node engage/run.mjs gather --live             # pasted links + Instagram hashtag search (30 unique / 7 days) + the Scout's finds
node engage/run.mjs export-pending --live     # the session drafts out/engage/llm/drafts.json (engage/prompts/draft.md);
                                              # two reviewer subagents review target-language options
node engage/run.mjs draft --live --reviews file   # out/engage/digest-<day>.json + engage-<day>.html
```
The morning `review/run.mjs build` adds the digest as "Comments to post by hand" per account; `review/run.mjs serve`
also takes `POST /engage` (picks, edits, posted, skipped). Download fallback:
`node engage/run.mjs import-decisions <file> --live`. Then `node engage/run.mjs prune --live` and commit
`marketing/state/engage/`.

**Cutoff, 23:00**
```bash
node ideas/run.mjs import-picks <picks.json> --live   # if the board's POST did not arrive (download fallback)
node ideas/run.mjs cutoff --live                      # state/ideas/orders/<tomorrow>.json
node ideas/run.mjs prune --live
```

**Studio and checks, 06:00** (skills `social-engine`, `social-<type>`, `social-checks`). For each idea in the
order, in rank order (spares only when something fails):
1. Make the video with the type skill: script, the two-review `REVIEW.md`, the ElevenLabs voice through the connector
   (one generation, never retried), `engine/run.sh`.
2. Make the variants from the trial plan:
   - `python3 -I variants/cli.py derive <script> --out … --trial <order entry>`;
   - then `build`, then the render.
3. Make the carousels: `variants/cli.py carousel` + `node variants/carousel/render.mjs`.
4. Check every item: `python3 -I checks/cli.py check …` with `OKIRI_JUDGE_MODE=live`. Only items whose reports say
   `publishable: true` go on.

**Morning publish, 07:00** (skills `social-publish`; review page: `marketing/review/`)
- Studio writes each produced item's check item with its caption inside (`check-item.schema.json` → `caption`,
  from the copy sidecar), checks it live, and lists the day's items in an entries file.
- Build the review page and serve it (same model as the board: static page + endpoint + file fallback):
```bash
node review/run.mjs build --day <today> --entries <entries.json> --live   # out/review/batch-<day>.json + review-<day>.html
node review/run.mjs serve --live                                          # /review/<day>, previews, POST /approvals
```
- Send the owner `…/review/<day>#token=<OKIRI_REVIEW_TOKEN>`. Per account: video (or slides), caption, hashtags,
  check results; approve or reject per item, per account or everything approvable. Items that are not
  publishable (failed gates, mock reviews, no caption, expired) cannot be approved. A caption edited after its check
  is refused. If the endpoint is unreachable the page downloads `approvals-<day>.json`:
  `node review/run.mjs import-approvals <file> --live`.
- Every POST rewrites `out/review/requests-<day>.json` through the `pipeline/requests.mjs` builders (owner
  approval, order_mode live only from live, publishable reports). Then:
```bash
node publish/run.mjs enqueue <requests.json> --live
node publish/run.mjs schedule --live          # caps, best-time slots, idempotency keys, AI + brand flags
node publish/run.mjs sync --live              # later, unless the webhook is deployed
```

**Site, 09:00** (skill `social-site`)
```bash
node site/cli.mjs questions import out/site-events/search.log.jsonl --live
node site/cli.mjs generate --lang <code> --adapter file --dir <drafts> --live   # drafts written by the session
node site/cli.mjs publish --lang <code> --mode live --live                     # gate + quota; never-auto pages → review
node site/cli.mjs build --mode production --base-url https://<domain>          # deploy out/site/
node site/cli.mjs pins --lang <code> [--deck <deck.json> …]                     # then checks/cli.py check <pin>.item.json
```

**Newsletter, 09:30** (stage 2; skill `social-newsletter`)
```bash
node newsletter/cli.mjs build --lang <code>
node newsletter/cli.mjs send --lang <code> --live   # once per list per day, only if the checklist passes
```

**Fast lane, 12:00**
```bash
node ideas/run.mjs fastlane --live   # then the pitch + two-review steps for new finds
```

**Analytics, 23:30**
```bash
node analytics/run.mjs daily --live                  # metrics → winners → routing → capacity → best times → perf file
node ideas/run.mjs perf <perf file> --live           # trains the taste model and the trial stats
node publish/run.mjs comments --live                 # comment spike check (the webhook does it when deployed)
```

Each scheduled task ends by committing `marketing/state/` (compact JSON/JSONL), so the next ephemeral session
resumes from it.

**Long-form series** (skill `social-series`; plan §12): one explainer and one story episode, phased in. Script +
`REVIEW.md` first, then one ElevenLabs take per take id (no retries, ~3–3.5k credits per 4–5 min episode), then
`engine/series_run.sh` → full episode (YouTube), TikTok parts, the trial-Reel cut, the check sheet. Music beds:
`python3 -I engine/music.py fetch` once per machine (CC0, sha256-checked).

## 2. Weekly (Monday 06:00)

```bash
node analytics/run.mjs weekly --live        # Monday report (Markdown + HTML) + format rows
node analytics/run.mjs promote --live       # promotion proposals: promotable, cleared music, budget
python3 -I checks/cli.py retire             # format retirement (probation, retire, retest)
node publish/run.mjs prune --live
```
Owner: read the report (~10 min) and **approve or decline the promotion spend**. Promotion is proposals only; nothing
spends money on its own.

## 3. Monthly (1st of the month, 06:00)

```bash
node analytics/run.mjs monthly --live                                        # strategy one-pager
python3 -I checks/cli.py audit <YYYY-MM> --mode live --apply --md <file>      # 20 published items per language, re-checked
```
Owner: the strategy review (~30–60 min).
- An audit miss on the rubric, duplicates or technical gates tightens that gate on its own.
- A miss on language, facts, sensitivity or rights goes to the owner.

## 4. Scheduled cloud tasks to create

Create each one as a scheduled task that starts a fresh session per run, on the repo's environment. Each prompt names
the skill and the step above.

| Task | Schedule (owner time) | Prompt in short |
|---|---|---|
| `marketing-evening-ideas` | daily 17:00 | social-ideas evening run; post the board link to the owner |
| `marketing-engage` | daily 17:30 | social-engage gather, drafts, two reviews, digest; commit `marketing/state/engage/` |
| `marketing-cutoff` | daily 23:00 | social-ideas cutoff + prune; commit `marketing/state/` |
| `marketing-studio` | daily 06:00 | Studio for the order (social-engine + type skills), variants, carousels, social-checks; review queue ready |
| `marketing-publish` | daily 07:30, again 10:00 | after approvals: enqueue + schedule; sync |
| `marketing-site` | daily 09:00 | social-site daily run, pins |
| `marketing-newsletter` | daily 09:30 (stage 2) | social-newsletter build + send |
| `marketing-fastlane` | daily 12:00 | social-ideas fast lane |
| `marketing-analytics` | daily 23:30 | social-publish analytics daily + ideas perf + comments |
| `marketing-weekly` | Monday 06:00 | analytics weekly + promote, checks retire, publish prune |
| `marketing-monthly` | 1st, 06:00 | analytics monthly + checks audit |
| `marketing-rehearsal` | daily 04:00 (optional) | `npm run test:all` and `npm run daily -- --fast`; alert on failure |

Notes:
- Don't create the live tasks until the matching blocker in §7 is cleared. Until then, only the rehearsal makes sense.
- Avoid exact :00 minutes when creating them, so the runs aren't delayed.

## 5. What the owner does

- **Evening (~5 min):** open the board link on the phone.
  - Swipe right or tap ✅ to post, up or ⭐ to star, left or ✖ to skip.
  - Picks go to the picks endpoint. If it is unreachable, the page offers a download, which goes to `import-picks`.
  - Nothing picked by the cutoff means auto-fill: starred ideas, then top evergreen low-risk ideas. News and sensitive
    ideas are never auto-filled.
- **Morning (~5–10 min, stage 1):** approve the day's batch on the review page.
  - News and anything `owner_review_required` (death, politics, crime, war, violence, tragedy) always need you, in
    stage 2 as well.
  - The review page (`node review/run.mjs serve --live`, link `…/review/<day>#token=…`) is the approval; the
    engine's `review-queue.html` remains a per-render preview.
- **Morning, comments (~10–15 min):** on the review page, "Comments to post by hand", per account: tap an option,
  edit it if you like, Copy, "Open in TikTok/Instagram", post it in the app, tap Posted; or Skip. Skip anyone who looks
  under 18. Paste TikToks worth a comment during the day: `node engage/run.mjs paste <lang> <url> "<what it is about>"`.
  The brand voice per account is a draft in `marketing/config/voice/<lang>.json`: edit it freely.
- **Weekly:** read the Monday report and approve promotion spend.
- **Monthly:** strategy review; any language or facts misses from the audit.
- **When alerted:** a paused account, a takedown, a copyright claim or an expired login.
  - Re-log in through the Upload-Post connect link.
  - `node publish/run.mjs resume <lang> <platform> --live`. A reconnect lifts login pauses only.
  - Kill switch: `node publish/run.mjs kill on "<reason>" --cancel-scheduled --live`, or set `OKIRI_PUBLISH_KILL=1`.
- **Reddit and Quora: later.** About 25 suggested threads a day with drafted replies. You post the ones you like; nothing
  posts there automatically.

## 6. Secrets and environment variables

Every key goes in through the secure environment-secrets form, never in code, config values or chat. Config only
names the variables.

| Service | Variables | Used by |
|---|---|---|
| **Upload-Post** | `UPLOAD_POST_API_KEY`; `UPLOAD_POST_WEBHOOK_SECRET` (+ `UPLOAD_POST_WEBHOOK_SECRET_PREVIOUS` during rotation) | publisher, analytics, guard webhook |
| Alerts (optional) | `OKIRI_ALERT_WEBHOOK_URL` (ntfy or Slack incoming webhook); `OKIRI_PUBLISH_KILL` (kill switch) | guard |
| **ElevenLabs** | No env var: voices are made through the ElevenLabs connector in the Studio session (`creative_generate_speech`). The connector must be connected on the account that runs the Studio task. | engine step 6 |
| **LLM** | `ANTHROPIC_API_KEY` and `OKIRI_JUDGE_MODE=live`. The key is for the live language reviewers, the rubric judge and the topic classifier, and for the optional `anthropic` adapters of ideas and site. Without the key, the session itself writes pitches and drafts (`file` adapters) and live judges cannot run, so nothing becomes publishable. | checks, ideas, site |
| **Newsletter** | `BUTTONDOWN_API_KEY` (default provider) or `BEEHIIV_API_KEY` + `BEEHIIV_PUBLICATION_ID`; `OKIRI_POSTAL_ADDRESS` (required by law in the footer); `OKIRI_NEWSLETTER_REPLY_TO` | newsletter |
| **Site hosting** | `OKIRI_SITE_BASE_URL` (the domain). The deploy itself is the Cloudflare Pages or Vercel Git integration, or their CLI token in the hosting account, not in this repo. The `/api/*` worker (`site/endpoints/worker.mjs`) needs a Supabase sink and the newsletter subscriber wired when deployed. | site |
| App Store links | `OKIRI_APP_STORE_ID`, `OKIRI_APP_STORE_PROVIDER_TOKEN` (campaign links `ct=<lang>-<channel>`) | site `/go/` pages |
| Ideas scouts | `OKIRI_NEWS_SEARCH_URL` + `OKIRI_NEWS_SEARCH_TOKEN`; `OKIRI_DISCOVER_URL` + `OKIRI_DISCOVER_TOKEN`; `OKIRI_IDEAS_PICKS_TOKEN` (board picks endpoint) | ideas |
| Review page | `OKIRI_REVIEW_TOKEN` (bearer for POST /approvals, POST /engage and preview media) | `review/server.mjs` |
| Instagram hashtag search | `OKIRI_IG_GRAPH_TOKEN` (Graph API token of the business accounts; read-only hashtag search, no comment permission); per language `accounts.instagram.ig_user_id` in `languages/<code>.json` (not a secret) | engage |
| Rehearsal only | `OKIRI_EXAMPLES_DIR`, `OKIRI_RENDER_WORKROOT` (not secrets) | `pipeline/daily.mjs` |

Network hosts a live environment needs:
- `api.upload-post.com`;
- `api.anthropic.com`;
- the newsletter provider's API host;
- `api.dailymotion.com` (the viral scout);
- `graph.facebook.com` (Instagram hashtag search, engage);
- the backend's news and discover endpoints;
- the alert webhook host, if set.

## 7. Blocked on the owner

1. **Domain.** Buy it (plan: `okiri.app`). Then:
   - set `OKIRI_SITE_BASE_URL`;
   - set up hosting (Cloudflare Pages or Vercel);
   - (also decide where the review endpoint runs: `review/server.mjs`, like the picks endpoint)
   - verify the site in Google Search Console.

   Until then the site builds in preview only, and pins have no real link.
2. **Accounts.** Per language:
   - TikTok, Instagram, YouTube and Pinterest, used by hand for a few days;
   - then `node publish/run.mjs profiles --live` and the 48 h connect links;
   - set `accounts.<platform>.started_on` in `languages/<code>.json`, which drives the new-account ramp.

   Pinterest is connected in the Upload-Post dashboard, and needs `publish.pinterest_board_id` in the language file.
   French has none yet, so French pins are blocked with that reason.
3. **Keys.**
   - Upload-Post (plan, key, webhook secret);
   - Anthropic (live judges);
   - Buttondown or Beehiiv;
   - the postal address;
   - App Store Connect campaign links (app id, provider token);
   - the backend tokens for the news and discover scouts.
4. **Decisions.**
   - The owner's time zone.
   - Where the picks endpoint lives (a reachable host for `ideas/server.mjs`, or a hosted function taking
     `contracts/picks.schema.json`).
   - Engagement digest: the brand voice per account (`config/voice/<lang>.json`, a draft), the Instagram hashtags per
     language (`engage.sources.instagram.hashtags`, English only so far), and who posts the comments (the owner, or a
     named person with the accounts' logins; never a bot).
   - Whether trial-Reel winners are re-posted, which is the current default, or graduated by Instagram
     (`SHARE_TO_FOLLOWERS_IF_LIKED`).
5. **Still to build (not owner tasks, listed so nothing is assumed):**
   - ~~the review page that turns approvals into publish requests~~ built 9 December (`marketing/review/`);
   - the Listener digest;
   - the Shorts cutter;
   - a Supabase adapter for the state store;
   - the funnel tables the weekly report reads (`analytics/funnel/<week>`).
6. **Long-form pilots (9 December):** both need the two live language reviewers; the Haitian Revolution episode also
   needs a native Haitian Creole reviewer (the ⚠ in its `REVIEW.md` blocks it) and the owner (sensitive topic).
7. **Content gaps found by the gates (French):**
   - 02-news: each article fact has one source; two are needed.
   - 03-story: three facts are single-source, and the spoken line "Se casser la jambe." is missing from `REVIEW.md`.
   - 05-song: the open ⚠ on lyric line 2 in `REVIEW.md`.

   Fix these before any of them is posted.
