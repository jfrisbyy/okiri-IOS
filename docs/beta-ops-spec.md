# Beta operations, support and observability: launch-readiness spec

Prepared 8 December 2026 for the live beta this week and the 49-language public launch after
it. This is a spec only: no code was changed. It becomes engine-wave packages OPS-0 to OPS-8
(§13).

**Tags.** [V] means read today (8 December 2026) at the URL given, or read today from the live
Supabase project through its management API. [V-7Dec] means read on a vendor page on
7 December and quoted from `docs/costs-and-pricing.md`. [I] means inferred, from memory, or an
assumption. Every usage figure (characters per learner, taps, testers who stay active) is [I].

**Inputs read:** `docs/beta-plan.md`, `docs/redesign-pass3-notes.md` (monetization 7 Dec;
"free means not committed yet" 8 Dec; ElevenLabs 8 Dec; the $5 budget kept 8 Dec),
`docs/costs-and-pricing.md`, `docs/growth-plan.md`, `docs/marketing-automation-plan.md` §5,
`docs/monetization-spec.md` §5.4, `docs/app-store-submission-kit.md` §1.5 and §10,
`docs/security-audit-2026-12-08.md`, `docs/deploy-2026-12-08.md`, `docs/backend-key-proxies.md`,
`docs/feed-engine-build-plan.md` FE-19, plus the code cited in each section.

---

## 0. Summary

**What exists today (code facts):**
- **Usage limits.** `MeteredLlm` (`_shared/metered_llm.ts`) enforces one estimated $5/day
  ceiling (`CONFIG.costCaps.llmDailyBudgetMicroUsd`). It covers the server tasks only: rewrite,
  piece, story, research, ideate, judge and classify. YouTube and Supadata pool spend goes into
  `quota_ledger`. Each key proxy limits calls per user in `proxy_usage` (migration 0013).
- **Logging.** Scheduled jobs log each run to `ingest_runs` (`runtime.ts`). Errors go only to
  `console.error`, which Supabase keeps for 7 days on Pro [V].
- **App telemetry.** The app sends batched v2 events to the `events` function
  (`Services/Telemetry.swift`, `TelemetryTransport.swift`).
- **Missing:**
  - an in-app feedback channel;
  - MetricKit or any crash capture (the app uses `print`, with no `Logger`);
  - a health endpoint;
  - alerts of any kind;
  - remote config and kill switches (FE-19 is specced, not built; no `remote_config` or
    `ranker_config` migration exists);
  - a support page;
  - a support inbox.

**Five findings that change the beta plan:**
1. **ElevenLabs, not the LLM, is the beta's binding cost.**
   - Per-tap TTS goes through `tts-proxy` every time. The shared server cache that the owner
     decided on ("generate once, share forever") is not built yet.
   - At about 3,000 characters per daily learner [I], the Pro plan's roughly 1.24M characters
     a month [V-7Dec] carries only about **14 daily learners**.
   - Guardrails in §6:
     - a global daily character cap derived from the plan;
     - the Flash model for read-aloud;
     - the shared cache before the beta grows past about 30 daily learners.
   - The app already falls back to the system voice (`DialoguePlayer.fallBack`), so the cap
     degrades the voice gracefully.
2. **$5/day of server LLM is enough on expected values, but too fragile.**
   - Expected use is about $3.0–3.7/day at 50–250 daily learners (§6.2).
   - It is a single pool, though, and it books estimates rather than real cost. The capped
     worst case of the shared jobs (about $8/day) exceeds it, and running out turns off every
     LLM feature until UTC midnight.
   - Recommendation:
     - raise it to $8, split into sub-budgets;
     - give `llm-proxy` its own $5 line;
     - set a $20/day hard limit with a daily reset on the OpenRouter key.
3. **YouTube's quota page today says `search.list` costs 1 unit and has its own bucket of 100
   calls a day [V].**
   - The code assumes 100 units a search (`CONFIG.quota.searchCost`).
   - Either way, about 100 searches a day is the ceiling for the whole project: ingest, user
     search and `youtube-proxy` (60 searches/day per user) together.
   - Alert at 70% of searches and 70% of units, and check the real numbers on the Cloud
     console quota page.
4. **The Supabase organisation is on Pro [V].**
   - It is enough for the beta and the first ~10k daily learners. Keep the spend cap on.
   - Before the external beta, add custom SMTP, because email sign-in is on.
   - Add PITR at public launch, when paying users exist.
5. **There is no alert path to the owner.** Every guardrail in the security audit fails silently
   today. One small `ops_watch` cron plus a Discord webhook and email (§5.4) is the cheapest fix
   that covers spend, errors, stale jobs, crashes and feedback marked S0.

**Minimum before the first external TestFlight build:** OPS-0 (owner, no code, about 1 hour),
OPS-1, OPS-2, OPS-4 (server half) and OPS-5. That is about 5 engineering days in wave 4.
Everything else goes in wave 5. See §13.

---

## 1. Beta shape

| | Value | Tag |
|---|---|---|
| First beta languages | French, Spanish, Swahili, Lingala (early beta). Haitian Creole as a second group once its pipeline is ready | `app-store-submission-kit.md` §10.3, `launch-languages.md` wave A |
| TestFlight groups | "Diaspora beta: Lingala / Swahili / Haitian Creole", "French and Spanish beta", "Friends and family", each with a capped public link | kit §1.5 |
| Feedback email in TestFlight | `beta@okiri.app` (the domain is **not bought yet**) | kit §1.5, pass-3 notes |
| Backend | Supabase project Okiri, us-east-1, Postgres 17, organisation on **Pro** | [V] management API, 8 Dec |
| Distribution | Rork builds from `main`; external TestFlight after Beta App Review | `beta-plan.md` |
| Duration | At least 14 days of external beta before the exit review (§9) | proposed |

**Target size:**
- **about 150 invited, about 100 installed, 50–70 weekly active testers** [I];
- **daily learners about 30–60**, which is the figure the cost guardrails are sized for, with
  headroom to 250.

---

## 2. Tester recruitment per language community

### 2.1 Targets

| Language | Invite | Install (target) | Weekly active (target) | Native or heritage speakers among the active testers | Paid native reviewers |
|---|---|---|---|---|---|
| French | 40 | 25 | 12 | ≥ 4 | 2 |
| Spanish | 40 | 25 | 12 | ≥ 4 | 2 |
| Swahili | 30 | 20 | 10 | ≥ 6 (heritage and diaspora learners) | 2 |
| Lingala | 30 | 20 | 10 | ≥ 6 | 2 |
| Friends and family (any language) | 15 | 12 | 6 | — | — |
| Haitian Creole (second group, when ready) | 25 | 15 | 8 | ≥ 5 | 2 |
| **Total (first four plus F&F)** | **155** | **102** | **50** | | **8** |

**Why these numbers [I]:**
- About 10 weekly active testers per language surface the large and medium issues in a two-week
  loop. Typical beta attrition from invite to active is 50–70%.
- The native or heritage share matters most for Swahili and Lingala. Those learners are mostly
  diaspora and heritage speakers (pass-3 notes, 8 Dec night), and they are the people who can
  judge the language.
- The two **paid** reviewers per language are separate from the testers. They are the "two
  independent language reviews" the content system already requires. The beta gives them
  concrete items to check: the reports in the `language` category (§4.3).

**Later, for the 49-language public launch:** a **smoke cohort** for every launch language.
- At least 5 native or heritage testers per language for one week, about 250 people in all,
  recruited in waves that follow the language plumbing waves (wave 7).
- This is the per-language part of the exit bar (§9.4).

### 2.2 Where to find testers [I unless marked]

Rules for every channel are in `growth-plan.md` §2.2:
- disclose that you are the maker;
- ask a moderator first;
- give before you ask;
- at most one post per group per month;
- no fake accounts.

Claude drafts the posts and the owner posts them. Nothing is posted automatically.

| Language | Diaspora and community groups | Reddit | Universities and associations | Discord and others |
|---|---|---|---|---|
| **French** | Alliance Française chapters (members' newsletters); Francophone meetups | r/French, r/learnfrench (check each sub's rules on self-promotion; some allow it only in weekly threads) | US, UK and Canadian French departments: email the language coordinator or the student French club | Large French-learning and language-exchange servers; post only in a "projects" or "resources" channel with moderator approval |
| **Spanish** | Instituto Cervantes events; Latino community centres | r/Spanish, r/learnspanish | Spanish departments and heritage-speaker programmes (many US universities run "Spanish for heritage speakers" courses) | Large Spanish–English exchange servers |
| **Swahili** | Kenyan and Tanzanian diaspora Facebook groups; East African churches and cultural associations (US, UK) | r/Swahili, r/Kenya, r/Tanzania (diaspora threads) | US African-language programmes that teach Swahili, plus their Swahili tables or clubs; **ALTA (African Language Teachers Association)** and **NCOLCTL** mailing lists reach Swahili instructors | WhatsApp groups only through a member who vouches |
| **Lingala** | Congolese diaspora Facebook groups (Kinshasa, Brazzaville; Belgium, France, US, Canada); Congolese churches and music fan pages | r/Lingala (small), r/Congo / DRC diaspora threads | The few US programmes teaching Lingala (verify, via NCOLCTL); Congolese student associations (campuses in Belgium and France) | WhatsApp through a member; Congolese music fan communities |
| **Haitian Creole** | Haitian diaspora groups (Miami, New York, Boston, Montréal); Haitian churches | r/haiti | Haitian Creole courses (Florida and Massachusetts universities; verify); Haitian student associations | Haitian community Discords |
| **All** | The pre-launch waitlist (`growth-plan.md` §4), with an invitation to 20+ testers from it | r/languagelearning (weekly self-promo thread only) | — | **Okiri's own beta Discord** (private), which also hosts `#ops-alerts` (§5.4) |

**Paid reviewers:** found through the same university programmes (graduate students and
instructors) or a vetted freelance marketplace. Brief, rate and hours are an owner decision
(§12, D2).

### 2.3 Invite links and source codes

- **One TestFlight public link per group,** each with a **tester cap** [I that ASC public links
  take a cap]. The caps are the throttle on cost: raise a cap only when §6 shows headroom.
- **Source codes.** One public link cannot tell where a tester came from. Each post therefore
  carries a short **beta code**, typed once in onboarding in TestFlight builds only. Examples:
  `LN-FB`, `SW-UNI`, `FR-REDDIT`, `ES-DISCORD`, `FF`.
  - The code maps to a row in `beta_codes` (§10). The device sends it once as the v2 event
    `beta_code_entered`.
  - Exit metrics (§9) are reported per language and per source.
  - **Detecting a TestFlight build [I]:**
    `Bundle.main.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"`. Verify on a
    TestFlight install; on iOS 18 the StoreKit 2 `AppTransaction.environment == .sandbox` check
    is the better route [I].
- **The roster.**
  - Tester emails stay in App Store Connect (TestFlight keeps them) and in the owner's private
    sheet, never in the repo.
  - `beta_codes` holds counts only.

### 2.4 Message templates

**A. Community post** (owner's voice; ask a moderator first; translate for the group's language)

> Hi all, I'm [first name], and I'm building **Okiri**, a free-to-try iPhone app for learning
> [Lingala] from real videos, music and news, with an AI tutor you can text. Full disclosure:
> I'm the maker.
>
> I'm looking for about 20 people who speak or are learning [Lingala] to try the beta for two
> weeks and tell me honestly what's wrong, especially where the [Lingala] isn't how people
> actually talk.
>
> What you get: early access, a free year of the paid plan when we launch, and your
> corrections in the app.
> What it takes: about 10 minutes a day, and shaking the phone when something looks off. That
> opens a feedback form.
>
> iPhone only for now. Link: [TestFlight public link] · beta code **[LN-FB]**
> Questions here or at beta@okiri.app. Thank you, [melesi mingi]!

**B. Moderator request** (sent before any post)

> Hello [name], I'm building a language app that teaches [Swahili] from real media. I'd like to
> invite about 20 members to a free two-week beta, and I'd especially value native and heritage
> speakers' corrections. Would a single post be OK under your rules? I'm happy to share a free
> one-page phrase sheet with the group first, with no download needed. If it's not a fit, no
> problem at all.

**C. University department or student association email**

> Subject: Free beta of a [Swahili] learning app: student testers and instructor feedback
>
> Dear [Professor / coordinator name],
>
> I'm the developer of Okiri, an iPhone app that teaches [Swahili] through real videos, songs and
> news at the learner's level. Few apps support [Swahili] well, and I'd like the people who teach
> and speak it to shape this one.
>
> Would you be willing to share a two-week beta invitation with your students or your [Swahili]
> club? Testers get early access and a free year at launch. I'd also welcome 30 minutes of your
> feedback on the language, and I can pay for a few hours of native-speaker review (details on
> request).
>
> Invitation text and link: [link to post A]. Thank you for considering it.
> [Name] · beta@okiri.app

**D. Welcome email** (sent by hand to testers who give an address, or as a pinned Discord post)
- what to test this week;
- how to report: shake the phone, or Profile → Help & feedback;
- "Purchases in TestFlight are free test purchases";
- the privacy promise: no ads and no tracking; screenshots only when you send them;
- a 2-minute check-in survey on day 7 and day 14 (§9.3).

### 2.5 Keeping testers active

- **Weekly "what changed" note,** built from the fix-round file (§4.5):
  - "You reported X; it's fixed in build N";
  - posted in Discord and as TestFlight "What to Test".
- **Day 7 and day 14 surveys,** each with 5 questions (§9.3).
- **Incentive (D3):**
  - 12 months of Plus through offer codes at launch, for testers who either send 3 or more
    useful reports or are active in 3 of the 4 weeks;
  - a public thank-you list in the app's About page (opt-in).

---

## 3. The in-app feedback channel

### 3.1 Entry points

| Entry | Where | Source tag |
|---|---|---|
| **Shake to report** | Any screen. A `UIWindow.motionEnded(.motionShake)` override posts a notification, and a root `.onShake` modifier opens the sheet. It can be turned off in Settings and is on by default in TestFlight builds. In App Store builds the default is an owner decision (D4) | `shake` |
| **Profile → Help & feedback** | A new row in `ProfileView.settingsSection` (`ProfileView.swift:432`). It opens a small menu: FAQ, Send feedback, Email us | `settings` |
| **Report a Kiri reply** | Long-press on a Kiri or scene message → "Report this reply" (kit §10.2 calls it `ai_reply_reported`). Built by the AI-guardrails task; it posts to the same `feedback` function with `category: safety` | `ai_reply` |
| **"This looks wrong"** on learning cards | Already wired to `lessons op:"outcome" report:true` (`LessonLibraryClient.report`). Keep that counter, which the security patch H4 moves to once per user. **Also** open the feedback sheet pre-filled with `category: language`, item id and card kind, so the report can carry a sentence | `content` |
| **After a crash** | On the next launch, when MetricKit has delivered a crash diagnostic (§5.1): a one-time banner, "Okiri closed unexpectedly. Tell us what you were doing?" | `crash_prompt` |
| **Outside the app** | TestFlight screenshot feedback, App Store reviews and the support inbox, imported by the triage job (§4.2) | `testflight`, `store_review`, `email` |

### 3.2 The sheet (`Views/FeedbackSheet.swift`)

- **Category:** a segmented list: Something's broken · The [language] is wrong · Content problem ·
  Unsafe or upsetting · Billing · Idea · Other. Each maps to a fixed enum (§10).
- **Message:** a free-text field, 4,000 characters at most. Placeholders are specific to the
  category (for the language category: "What does it say, and what would a native speaker say?").
- **Screenshot:**
  - captured **at the moment of the shake or tap, before the sheet appears**, with
    `UIGraphicsImageRenderer` drawing the key window (`drawHierarchy(in:afterScreenUpdates:false)`);
  - shown as a thumbnail with a toggle, **on by default**, and a "Remove" button;
  - YouTube's `WKWebView` may draw blank [I], which is acceptable: the card id identifies the
    video;
  - JPEG quality 0.6, long side ≤ 1,600 px, ≤ 600 KB.
- **"Include diagnostics":**
  - a toggle, **on by default**;
  - "Show what's sent" expands the exact JSON (below).
- **"You can contact me about this":** a toggle, **off by default**. When it is on, the server
  attaches the account's email for the reply; the app never sends the address.
- **Send:**
  - the report is queued and the sheet closes at once with "Thanks, we read every report";
  - the queue survives relaunch and retries with backoff, like the telemetry queue
    (`Tuning.telemetryRetryBaseSeconds` and `telemetryRetryMaxSeconds`);
  - signed-out users can report: the report carries the install id.

**Diagnostics JSON (exact contents; nothing else):**

```json
{
  "app": { "version": "1.0", "build": "57", "testflight": true },
  "device": { "model": "iPhone16,2", "os": "18.2", "locale": "fr_FR", "lowPower": false, "freeDiskMB": 2100 },
  "learner": { "targetLanguage": "ln", "nativeLanguage": "en", "band": "A2", "signedIn": true, "plan": "trial" },
  "context": { "screen": "feed", "cardKind": "textScene", "itemId": "orig_…", "requestId": "uuid", "rankerConfigVersion": 3, "arms": { "paywall_default": "B" } },
  "flags": { "ttsCloud": true, "kiriVoice": false },
  "log": [ "12:01:03.120 feed: request ok 312ms 18 items", "12:01:09.402 tts: 503 → system voice", "…" ],
  "recentEvents": [ "feed_card_view", "word_tap", "learning_card_answer", "…" ]
}
```

- `log` is the last **200 lines** of the in-memory ring buffer (§5.2). Each line is at most 300
  characters. Lines are written only through `OkiriLog`, whose call sites never log typed text,
  transcripts, Kiri messages or tokens. A lint check (§11) enforces this.
- `recentEvents` holds the **names** of the last 50 telemetry events, never their properties.
- Typed answers, Kiri text, recordings and transcripts are **never** included. The one
  exception is a Kiri-reply report where the user ticks "include the message", as kit §10.2
  specifies.

### 3.3 Server: `feedback` Edge Function (new)

`POST /functions/v1/feedback` takes `multipart/form-data`:
- `report`: JSON, ≤ 64 KB;
- `screenshot`: optional, `image/jpeg`, ≤ 1.5 MB.

**Auth:**
- the user JWT, via `callerUserId`;
- or the anon key plus the `installId` in the body;
- `verify_jwt = false` in `config.toml`, as for the other functions.

**Validation (`_shared/feedback_contract.ts`, pure):**
- enum values;
- sizes;
- `installId` is a UUID;
- `diagnostics` keys come from an allow-list; unknown keys are dropped;
- `message` is trimmed and control characters are removed;
- the JPEG magic bytes are checked.

**Limits:**
- per user, or per install when signed out: 10 an hour and 30 a day, through `daily_counters`
  kinds `feedback:<id>:h<hour>` and `feedback:<id>:d`, using the security patch's
  `consume_daily_amount`;
- global: 2,000 a day;
- `ops.features.feedback = false` turns the function off (503 `feature_off`).

**Storage:**
- the screenshot goes to the **private** bucket `feedback-screens`, at
  `yyyy/mm/dd/<report_id>.jpg`, written with the service role. There are no client storage
  policies.
- The report goes in a `feedback_reports` row.

**Answers:**
- `201 { id }`;
- `400` with a reason;
- `413` when the body is too large;
- `429 { retryAfter }`;
- `503` when the feature is off.

**Retention:**
- screenshots: 90 days (the `ops_housekeeping` cron deletes the objects and clears
  `screenshot_path`);
- reports: 12 months;
- both are deleted with the account. The account-deletion function from the submission kit must
  call `delete_feedback_for_user(uid)`, which removes the rows and the storage objects.

**Privacy label:**
- adds "Diagnostics → Crash Data, Performance Data, Other Diagnostic Data" and "User Content →
  Customer Support";
- linked to the user when signed in; not used for tracking.

Give this to the privacy-label audit in the submission kit.

### 3.4 Acceptance criteria (feedback)

1. Shaking on any tab opens the sheet within 300 ms, with a screenshot of the screen as it was
   before the sheet appeared.
2. With the network off, Send closes the sheet. The report is delivered within 60 s of
   reconnection and survives an app kill in between.
3. A signed-out report is stored with `user_id null`. After sign-in, the next report carries the
   user id.
4. The 11th report in an hour gets a 429. The app keeps it queued and retries after
   `retryAfter`; it is not lost.
5. Turning "Include diagnostics" off sends `diagnostics = {}`. Turning the screenshot off stores
   no object.
6. Deleting the account removes the user's reports and screenshots (verified by a pg-check query
   and a storage listing).
7. A test that greps the encoded payload finds no Kiri text, typed answer or transcript in
   `log`, built from a fixture session that contains all three.

---

## 4. Automated triage: feedback → deduplicated issues → fix-round input

### 4.1 Pipeline

```
feedback_reports (new) ─┐
ops_crash_reports ──────┼─► feedback_triage (cron, every 30 min)
TestFlight / reviews /  │      1. classify: category, area, language, severity, summary, repro
  support inbox ────────┘      2. dedupe: crash signature (exact) or LLM match against open issues
                               3. upsert feedback_issues; link reports; recompute counts
                               4. escalate (rubric §4.3) → ops_alerts for S0/S1
                                         │
                                         ▼
          export_fix_round (lead, before each wave-8+ fix round)
          → docs/fix-rounds/<date>-r<n>.json + .md  →  beta-fix-round workflow
          → language items → language review queue (paid reviewers)
```

**1. Classify** (`_shared/triage.ts`, pure apart from the LLM port)
- **One LLM call per report:**
  - through `MeteredLlm`, task `triage`, with `estimatedMicroUsd.triage = 300`;
  - its own sub-budget of $0.25/day (§6.3);
  - model `openai/gpt-4o-mini`, the only allowed model today.
- **Input:**
  - the category the user chose;
  - the message;
  - the diagnostics `context`;
  - the last 20 log lines;
  - `appVersion`;
  - a 30-line **area map**: the audit-round areas `lesson`, `firstrun`, `read`, `talkmedia`,
    `feed`, plus `backend`, `billing`, `language:<code>` and `content`, each with a one-line
    scope taken from `docs/workflows/audit-round.js`.
- **Strict JSON output:**
  - `{ category, area, language, severity, title (≤ 100 chars), summary, repro[], isSpam, needsInfo, quote }`;
  - the result is validated; when it fails, the report stays `new` and is retried once, then
    left for the owner.
- **The screenshot is not sent to the LLM** in the beta. This keeps the cost and the privacy
  surface small. Owner decision D11.

**2. Dedupe**
- **Crashes:** an exact `signature` match (§5.1) within the same `build` gives a single issue
  per signature, across builds.
- **Everything else:**
  - candidates are the open issues with the same `area` (and `language`, for language and
    content issues), at most 40, pre-filtered by `pg_trgm` similarity on title and summary;
    enable `pg_trgm` in the migration;
  - one LLM call with the report summary and the candidate titles and summaries answers
    `{ match: <issue id> | null, confidence }`;
  - a match at `confidence ≥ 0.75` links the report; otherwise a new issue is created;
  - fingerprint: `area:language:slug(title)`.
- **The owner can merge:**
  `select ops_merge_issues('OKI-41','OKI-12')` moves the reports and keeps the higher severity.

**3. Counts.** `report_count`, `user_count` (distinct `coalesce(user_id, install_id)`),
`app_versions`, `languages`, `first_seen` and `last_seen` are recomputed per touched issue.

**4. External sources** (OPS-6b, after the core works):
- **TestFlight feedback:**
  - screenshot and crash feedback through the App Store Connect API (`betaFeedbackScreenshotSubmissions`,
    `betaFeedbackCrashSubmissions`) [I: confirm the resource names and that the team key can
    read them];
  - pulled daily into `feedback_reports` with `source = 'testflight'`.
- **App Store reviews:** through the ASC customer reviews API [I]. Only reviews of 3 stars or
  fewer become reports.
- **Support inbox:** see §8.2.

### 4.2 Data model

See §10 for the SQL. In summary:
- `feedback_issues` has a stable id `OKI-<n>` and is referenced from commits and the weekly
  note.
- Issue status: `open → in_fix_round → fixed (fixed_in_build) | wont_fix | duplicate`.
- Each report links to one issue.

### 4.3 Severity rubric

| Severity | Definition | Examples | Response (§8.3) |
|---|---|---|---|
| **S0 Critical** | Harm to users, money or data, or the app unusable for a cohort | Crash on launch or a crash loop; progress or vocabulary wiped; another user's data visible; a key or secret exposed; charged without the entitlement; Kiri produces sexual content, mishandles self-harm, or is unsafe with a minor; runaway spend; backend down; a video gated or blocked by the paywall (YouTube III.F.3) | Kill switch or rollback within 4 hours; fix build within 24–48 hours |
| **S1 High** | A core flow broken for a language, a cohort or a device class; no workaround | Feed empty for Swahili; sign-in fails; lessons fail to load; a crash in > 1% of sessions or seen by ≥ 3 users in 24 hours; a shared pack teaches a systematically wrong form; paywall shown before a paid-feature tap | Next build (≤ 72 hours) |
| **S2 Medium** | Degraded, with a workaround, or one wrong content item | One wrong translation in a shared item; a layout broken on the SE screen size; slow feed (> 3 s); TTS falls back too often; a typo in learning content | Within 2 fix rounds |
| **S3 Low** | Cosmetic, copy, or an idea | Spacing, wording, "add dark mode for X", feature requests | Weekly review; ideas go to the backlog |

**Automatic escalation** (`_shared/triage.ts` `escalate()`, pure):
- **To S1:**
  - S2 with ≥ 5 distinct users in 48 hours;
  - S2 in ≥ 3 languages;
  - any crash signature with ≥ 3 users in 24 hours;
  - crash-free sessions < 99% for the latest build (§5.1).
- **Proposed S0** (the owner confirms, because a false S0 is noisy):
  - the LLM says S0;
  - or category `safety` or `billing`, unless it is clearly spam;
  - or the message matches the high-risk lexicon (charged, refund, deleted, lost my progress,
    someone else's, unsafe, suicide; in en, fr, es and sw at first).
- **Downgrade:** never automatic. Only the owner lowers a severity, through
  `severity_source = 'owner'`.
- **Language and content issues** (`area` is `language:*` or `content`) also go to the
  **language review queue**: a view `language_review_queue` that the paid reviewers read through
  a simple shared page, or a CSV export in the beta.
  - A reviewer's verdict ("correct as is" or a corrected form) closes the issue, or turns it
    into a content fix. A content fix retires the shared item through the lesson library's
    retire path, or corrects a concept-map entry.
  - These never go to a code fix round unless the cause is in code (a grader rule, for
    example).

### 4.4 The mapping to the engine waves

The fix-round file uses the **audit-round finding schema** (`docs/workflows/audit-round.js`
lines 95–118), so the existing fix agents can consume it. Two fields are added: `issueId` and
`reports`.

| Issue field | Finding field |
|---|---|
| S0, S1 | `severity: "high"` |
| S2 | `"medium"` |
| S3 | `"low"` (included only when `user_count ≥ 3`) |
| `bug` / `crash` / `performance` | `category: "functionality"`, or `"compile"` for a crash at launch |
| `content` / `language` | `"learning"` (only when code is the cause) |
| `ux` | `"ux"` |
| `file`, `line` | empty from triage; filled by the **localise** step (below) |

### 4.5 The fix-round input file and workflow

**`backend/tools/ops/export_fix_round.ts`** is a Deno script that the lead session runs with
`SUPABASE_URL` and the service key in the environment. It is never deployed.

- It selects issues with `status = 'open'` and severity ≥ S2, plus S3 issues with ≥ 3 users,
  ordered by severity, then `user_count`, then `last_seen`.
- It writes:
  - `docs/fix-rounds/<YYYY-MM-DD>-r<n>.json`: the findings array, plus per issue the
    `issueId`, the counts, the languages, the versions, the repro steps, up to 5 report ids and
    log excerpts (no screenshots, no user ids, no emails);
  - `docs/fix-rounds/<YYYY-MM-DD>-r<n>.md`: the same for a human, with a summary table.
- It sets the exported issues to `in_fix_round` and records `fix_round = '<date>-r<n>'`.

**`docs/workflows/beta-fix-round.js`** is a new workflow. It reuses the structure of
`audit-round.js`:
1. **Localise:** one agent per area reads its issues and the code, and fills `file`, `line`,
   `evidence` and `fix`. It may answer `cannot_reproduce`, which sends the issue back as
   `needs_info`.
2. **Refute:** for high and medium findings, as in the audit round.
3. **Fix** in waves over disjoint files, then the harness, lints and the validator.
4. Write `docs/fix-rounds/<…>-r<n>.result.json` with `{issueId, status: fixed | not_fixed, commit}`.

Then `backend/tools/ops/close_fix_round.ts` marks the issues `fixed` with `fixed_in_build`.
That build number is filled when the owner's Rork build reports it; the `app_version` and build
of the first report after the release confirm it.

### 4.6 Acceptance criteria (triage)

1. A fixture of 30 synthetic reports with 9 planted duplicates triages into the expected 21
   issues. The tolerance is one wrong merge, and S0 items are never merged wrongly.
2. Two MetricKit crashes with the same top frames on different devices give one issue.
3. A report saying "I was charged and it still says free trial" is proposed as S0 and raises an
   `ops_alerts` row within one triage run.
4. `export_fix_round` output validates against the audit finding schema (with `file` and `line`
   optional) and contains no email, no user id and no screenshot URL.
5. Triage spend is booked as task `triage` and stops at its sub-budget without touching the
   others.

---

## 5. Crash and error monitoring without ad SDKs

No third-party SDK. Everything is Apple MetricKit, our own tables, and two free external
monitors for uptime and the dead man's switch.

### 5.1 MetricKit diagnostics uploaded to Supabase

**Device (`Services/OpsDiagnostics.swift`, new):**
- An `MXMetricManagerSubscriber` registered at launch in `OkiriApp.swift`. iOS 18 is the
  deployment target (`project.pbxproj`), so all payload types are available.
- `didReceive(_ payloads: [MXDiagnosticPayload])`:
  - crash, hang, CPU exception, disk-write exception and app-launch diagnostics;
  - on iOS 15 and later they are delivered on the next launch rather than once a day [I];
  - each `jsonRepresentation()` is wrapped with app version, build, device model, OS, the
    target language and `signedIn`, then queued and uploaded.
- `didReceive(_ payloads: [MXMetricPayload])`, about once a day [I]: uploads a **summary only**:
  - launch time p50;
  - hang time histogram buckets;
  - peak memory;
  - cellular and Wi-Fi MB;
  - foreground and background exit counts by reason (`MXAppExitMetric`);
  - CPU time.
- **Crash-free sessions:** the denominator is the `session_start` count from telemetry and the
  numerator is crash diagnostics. Each crash also sends a v2 event `app_crash_reported`
  (signature only), so the rate can be computed in SQL without joining the raw payloads.
- **The after-crash prompt** (§3.1) fires once per signature per install.

**Server (`diagnostics` Edge Function, new):**
- `POST /functions/v1/diagnostics`, JSON, ≤ 512 KB;
- limits: 20 a day per install, 5,000 a day globally;
- the anon key or a JWT.
- **Signature** (`_shared/metrickit.ts`, pure):
  `sha1(exceptionType | signal | terminationReason-prefix | top 6 frames of the crashed thread
  as binaryName+offsetIntoBinaryTextSegment)`.
  - Frames from `Okiri` are kept. System frames are kept by binary name only, because their
    offsets vary by OS.
  - The signature is stable per build. A separate `signature_any_build` drops the offsets
    (binary and frame count only), so the same crash can be linked across builds.
- Writes `ops_crash_reports`. Kind `crash` or `launch` with ≥ 3 users in 24 hours triggers the
  escalation in §4.3.
- **Symbolication:**
  - Offsets are not symbolicated on the server.
  - If Rork exposes the dSYMs (owner decision D9), `backend/tools/ops/symbolicate.ts` runs
    `atos` on a Mac for the top signatures before a fix round [I].
  - Without dSYMs, the fix agents use the binary offsets together with the report's log lines
    and screen context. Xcode Organizer and App Store Connect also show TestFlight crashes,
    symbolicated when the dSYMs were uploaded [I], as a cross-check.

### 5.2 Non-fatal app errors

- **`Services/OpsLog.swift` (new),** a thin wrapper:
  - `OkiriLog.info/warn/error(area:, _ message:)`;
  - writes to `os.Logger(subsystem: "app.okiri", category: area)` and to an in-memory ring
    buffer of 500 lines, which the feedback sheet reads;
  - `error` also records the v2 event **`app_error`** with properties
    `{ area, code, httpStatus?, function? }`;
  - sampled at most 20 per session and 1 per `(area, code)` a minute.
- **First call sites** (wave 5; small edits):
  - `ProxyClient` (non-2xx and timeouts);
  - `PoolFeedService` (feed failures, decode errors);
  - `TelemetryTransport` (`.discarded`);
  - `ElevenLabsTTS` (`.unavailable`);
  - `SpeechToText`, `LessonLibraryClient`, `NewsRewriteClient`;
  - YouTube player errors (`YouTubeEmbedView`).
- The 10 `print(` call sites become `OkiriLog` calls.
- **Catalogue:**
  - add `app_error`, `app_crash_reported`, `feedback_sent`, `beta_code_entered` and
    `kill_switch_fallback` to `tests/fixtures/events_v2.json` first, then to
    `_shared/events_v2_catalog.ts`, then to `TelemetryEventName`;
  - `events_v2_validation_test.ts` fails when they drift, as designed.

### 5.3 Edge Function error logging

**`_shared/ops_log.ts` (new):**
- `opsError(db, { fn, code, message, status?, provider?, requestId?, userId? })`:
  - calls RPC `record_ops_error`, which upserts on `(fn, fingerprint, hour)` and increments
    `count`;
  - stores the first and last messages, truncated to 500 characters with secrets redacted by
    pattern (`sk-`, `Bearer `, 32+ hex runs);
  - the fingerprint is `fn:code:normalized(message)` with numbers and ids stripped.
- `withOps(fn, handler)`:
  - wraps a `Deno.serve` handler;
  - on a throw it returns `500 {"error":"internal"}` and calls `opsError`;
  - for every response it increments `ops_requests (fn, hour, status_class)` and records the
    duration (sum and max);
  - one upsert per request is fine at beta scale; above about 1M invocations a month, switch to
    sampling (1 in 10) through `ops.requestSampling`.
- **Provider errors:** each proxy handler calls `opsError` with `provider` on an upstream 4xx or
  5xx, a timeout, or a refused limiter (`proxy.ts` already logs these at lines 58 and 100;
  replace those with `opsError`).
- **Scheduled jobs:** `runScheduled` (`runtime.ts:145`) already catches and logs a failure. Add
  `opsError(fn = job)`. `finishRun` with `status = 'error'` is enough for the stale-job rule.
- **Adoption:** every `index.ts` switches from `Deno.serve(handler)` to
  `Deno.serve(withOps("<name>", handler))`. That is a one-line change in each of the 25
  functions.
- **Retention:** `ops_errors` and `ops_requests` are kept 30 days. This is longer than the 7-day
  Pro log retention [V], and it avoids a $60/month log drain [V].

### 5.4 Alerts: `ops_watch` (cron, every 5 minutes)

- **Rules** are pure functions in `_shared/ops_alerts.ts`, configured in `CONFIG.ops.alerts`.
- **Each run:**
  - evaluates every rule;
  - opens or updates rows in `ops_alerts`, unique on `(rule, key)` while open;
  - resolves the rows whose condition has cleared;
  - sends notifications through `_shared/ops_notify.ts`;
  - finally pings the dead man's switch.

| Rule | Condition (defaults) | Severity |
|---|---|---|
| `edge_5xx` | A function with ≥ 20 5xx in 15 min, or a 5xx rate > 5% on ≥ 50 requests | S1 (S0 if ≥ 3 functions) |
| `edge_new_error` | A fingerprint first seen in the last 5 min with ≥ 10 a hour | S2; otherwise it goes in the daily digest |
| `job_stale` | No `ok` run of `ingest` in 3 h, `enrich` 1 h, `level_versions` 1 h, `news_ingest` 3 h, `discover_agent` 12 h (only once the cron job is scheduled) | S2 |
| `llm_budget` | Metered spend ≥ 70% of the day's budget before 18:00 UTC; any `BudgetExceeded` | S2; S1 |
| `llm_subbudget` | Any sub-budget at 100% | S2 |
| `provider_spend` | §6.4 thresholds (OpenRouter, ElevenLabs, Supadata, YouTube) | S2 / S1 |
| `user_cost_outlier` | Estimated cost of one user today > $1 (trial expectation about $0.08) | S2 (S1 if > $5) |
| `crash_spike` | A new signature with ≥ 3 users in 24 h; crash-free sessions < 99% on the latest build with ≥ 200 sessions | S1 |
| `feedback_critical` | An issue proposed or set as S0, or a new `safety` or `billing` report | S1 immediately (S0 once the owner confirms) |
| `signup_spike` | > 50 new auth users an hour (security finding M5) | S2 |
| `kill_switch_tripped` | Any automatic trip (§6.5) | S1 |

**Channels (owner decision D5; recommended):**
- **S0 and S1:** right away, to a **private Discord channel `#ops-alerts` through a webhook**
  (free, pushes to the phone, the same server as the testers' community) and to email.
  - S0 repeats every 30 min and S1 every 4 h until acknowledged.
- **S2:** batched hourly in Discord.
- **S3:** the daily digest at 08:00 in the owner's time zone, by email: issues, spend, crash-free
  rate and the queue.
- **Email** goes through the transactional provider chosen for auth SMTP (§7.3), so there is one
  vendor and one key (`OPS_EMAIL_API_KEY`).
- **Acknowledge:** each alert carries a signed link,
  `GET /functions/v1/ops_watch?ack=<id>&sig=<hmac(OPS_ACK_SECRET)>`, which sets `acked_at`.
  `select ops_ack(<id>)` in SQL works too.

### 5.5 Uptime checks

- **`health` Edge Function (new):**
  - `GET /functions/v1/health` (public) answers `200 {"ok":true}` or `503 {"ok":false}`, without
    details;
  - the checks: `select 1` in under 1 s; `languages` readable; no open S0 alert from rule
    `edge_5xx`;
  - with the header `x-okiri-cron-secret` it adds details: the database latency, the last
    successful run per job, the budget left and the flags that are off.
- **External monitor:** UptimeRobot or Better Stack free tier [I], every 5 min, on:
  1. `/functions/v1/health`;
  2. `/auth/v1/health` [I: the GoTrue health route];
  3. `GET /functions/v1/feed?…` with a fixed anon request (a feed-shaped 200);
  4. the help page and the privacy and terms URLs, once they exist.

  The monitor alerts by email and through its own phone app, independently of Supabase. That
  matters because `ops_watch` runs inside Supabase.
- **Dead man's switch:** Healthchecks.io free tier [I]. `ops_watch` pings it at the end of each
  run, and if no ping arrives for 15 minutes it emails the owner.
- **Target:** ≥ 99.5% availability over the beta's last 14 days (§9).

---

## 6. Cost guardrails

### 6.1 What exists, and the gaps

| Guard | Today | Gap |
|---|---|---|
| Server LLM budget | `MeteredLlm`, $5/day estimated, a single pool; override secret `LLM_DAILY_BUDGET_MICRO_USD` | `llm-proxy` is not in it; it books estimates; it races (audit M2); it has no sub-budgets, so lesson generation can starve news |
| Per-user proxy caps | `proxy_usage` per service and window | No global caps (audit C1); the TTS cap is 800 calls × 2,500 characters a day per user |
| YouTube | `quota_ledger` for ingest and refresh (unit-based) | `youtube-proxy` is outside the ledger (M1); a search-call bucket is not modelled (§0) |
| Supadata | `enrich.dailyTranscriptCap` = 100 | The proxy and lessons are outside it (M1, H3) |
| Provider-side hard limits | Not set (audit "fix before beta", step 1) | Owner, OPS-0 |
| Alerts | None | §5.4 |
| Kill switches | None (FE-19 not built) | §6.5 |

The security audit's C1, M1, H3 and H4 patches are the **caps**. This section adds **sizing,
visibility, alerts and switches** on top of them, and does not repeat them.

### 6.2 Is $5 a day enough for a beta of N learners?

Unit estimates come from `CONFIG.llm.estimatedMicroUsd` (rewrite 700, judge 150, research 6,000,
piece 900, story 1,400). The news search budget of about $1.40 a day is the owner's decision.
Usage is [I].

| Line (server, metered) | Expected per day | Cap-bounded worst case | Scales with |
|---|---|---|---|
| News search and summaries | $1.40 | $1.40 (the decided budget) | Languages, not learners |
| Discover: 80 research calls + 40 pieces with judge | $0.55 | $0.55 (`researchDailyCalls`, `discoverDailyPieces`) | Fixed |
| Level versions, about 360 a day × $0.00085 | $0.31 | $1.70 (`levelVersions.dailyCap` 2,000) | Originals × levels in demand |
| Lesson library fill, about 500 a day × about $0.0015 | $0.75 | **$4.50** (global `lesson_generate` 3,000) | Concepts × levels × native languages, front-loaded in week 1 |
| Personal rewrites (open week), 3 per learner a day × $0.00085 | $0.0026 per learner | 30 per learner a day (`rewriteUserDaily`) | Learners |
| Triage (new) | $0.05 | $0.25 | Reports |
| **Total at 50 / 100 / 250 daily learners** | **$3.2 / $3.3 / $3.7** | **≈ $8.5 + rewrites** | |

`llm-proxy`, outside the budget today:
- Kiri turns, scene turns with the judge, glosses and lesson questions on `gpt-4o-mini` cost
  about $0.011 per typical learner a day and $0.035 per heavy learner [I, from
  `costs-and-pricing.md` §3.1 units];
- that is **$0.55 / $1.10 / $2.75 a day** at 50 / 100 / 250 daily learners.

**Verdict:**
- **On expected values, $5 covers the server LLM for a beta of up to about 250 daily learners.**
- **It is still the wrong setting:**
  1. One pool: the lesson-library fill in week 1, or an abuse burst (audit H3), can use it up,
     and then *every* LLM feature fails until UTC midnight.
  2. It books estimates. Swahili and Lingala tokenise 2–3 times heavier [I], and Sonar's
     per-request fee is not modelled, so real cost can run about 1.5–2 times the estimate.
  3. The proxy's spend is invisible to it.

**Recommendation (D6):**

| Budget | Beta value | Holds |
|---|---|---|
| `llm.shared` | $5.00 a day | News, discover, level versions, lesson library (lesson generation also capped at **800 a day** during the beta: `LESSON_GLOBAL_DAILY_CAP`) |
| `llm.personal` | $2.00 a day | Personal rewrites |
| `llm.ops` | $0.25 a day | Triage |
| `llm.reserve` | $0.75 a day | Usable by `shared` after 18:00 UTC if unused |
| **Metered total** (`LLM_DAILY_BUDGET_MICRO_USD`) | **$8.00 a day** | |
| `llm.proxy` (new ledger line, audit M2 step 3) | $5.00 a day | Kiri, scenes, glosses and translations through `llm-proxy`; about 450 typical daily learners |
| **OpenRouter key hard limit** | **$20 a day, daily reset** (`limit_reset`, [V] `openrouter.ai/docs/api-reference/limits`) | The real backstop for every path, including estimate error and races |

- The expected LLM total for the beta is about **$4–6 a day (about $150 a month)**.
- Revisit when daily learners pass 250, or when `ops_spend` shows real cost per learner above
  1.5 times the model's.

### 6.3 Sub-budgets in code (OPS-5, coordinated with the audit's M2 fix)

- `CONFIG.costCaps.llmBudgets` is a map
  `{ shared, personal, ops, proxy, reserve }` in micro-USD.
- `MeteredLlm` takes a `pool`:
  - the `task → pool` map is in config (`rewrite → personal`; `triage → ops`; `piece`, `story`,
    `research`, `ideate`, `judge`, `classify`, `level_version` and lesson tasks → `shared`);
  - `llm_ledger` gains a `pool` column; `llm_spent_micro_usd(day, pool)`;
  - the atomic reserve with an advisory lock and real cost from OpenRouter's `usage.cost` are
    the audit's M2 steps 1–2 and land in the same package.
- `handleLlm` in `proxy.ts` books `pool = proxy` from the response's `usage.cost`.
- New overrides in `CONFIG_OVERRIDES`:
  - `LLM_SHARED_BUDGET_MICRO_USD`;
  - `LLM_PERSONAL_BUDGET_MICRO_USD`;
  - `LLM_PROXY_BUDGET_MICRO_USD`;
  - `LESSON_GLOBAL_DAILY_CAP`.

### 6.4 ElevenLabs, YouTube and Supadata spend alerts

**`ops_spend` (cron, every 15 minutes, new)** writes `ops_spend_snapshots`:

| Provider | Source | Fields | Tag |
|---|---|---|---|
| OpenRouter | `GET https://openrouter.ai/api/v1/key` | `usage_daily`, `limit`, `limit_remaining`, `limit_reset` | [V] openrouter.ai/docs/api-reference/limits |
| ElevenLabs | `GET https://api.elevenlabs.io/v1/user/subscription` | `character_count`, `character_limit`, `next_character_count_reset_unix` | [V] elevenlabs.io/docs/api-reference/user/subscription/get |
| Supadata | `GET https://api.supadata.ai/v1/me` | `usedCredits`, `maxCredits`, `plan` | [V] docs.supadata.ai/api-reference/endpoint/account/me |
| YouTube | Our ledgers: `quota_ledger` units plus a new `youtube_search_calls` counter in `daily_counters` (ingest, search and `youtube-proxy`) | Units today, search calls today | [V] developers.google.com/youtube/v3/determine_quota_cost: `search.list` 1 unit, its own default of 100 calls a day; 10,000 units for the rest |
| Internal | `llm_ledger` per pool, `daily_counters` (`tts_chars`, `stt_calls`, `supadata_credits`, per the audit's C1), `proxy_usage` | Today and the 7-day trailing average | — |

**Thresholds (`CONFIG.ops.spend`; S2 at the first number, S1 at the second):**
- **OpenRouter:** `usage_daily` ≥ 70% / 90% of the daily key limit.
- **ElevenLabs:**
  - characters this period ≥ 70% / 90% of `character_limit`;
  - **or** the projection (the 24-hour burn × the days to reset) exceeds the limit (S2).
- **Supadata:** `usedCredits` ≥ 70% / 90% of `maxCredits`. Auto-recharge stays **off**.
- **YouTube:** units ≥ 70% / 90% of 10,000; search calls ≥ 70 / 90 of 100.
- **Burn anomaly:** any provider's last-hour spend > 3 times its 7-day hourly average and
  > $1 gives S2.

**Sizing ElevenLabs for the beta [I usage, V-7Dec prices]:**

| Daily learners | Characters a day, no shared cache (3,000 each) | Monthly equivalent | Fits plan | With shared cache (70% hit) and Flash for read-aloud (0.5 credits a character [I]) |
|---|---|---|---|---|
| 15 | 45k | 1.35M | Pro (about 1.24M) only just | about 0.25M |
| 50 | 150k | 4.5M | Over Scale (about 3.74M) | about 0.8M (Pro) |
| 100 | 300k | 9M | No plan; about $720 a month at list price | about 1.6M (Scale) |

**Guardrails:**
1. **A global daily character cap** in the `tts-proxy` patch (audit C1):
   `globalDailyChars = floor(0.9 × character_limit / days_in_period)`, recomputed by `ops_spend`
   and written to `remote_config.ops.caps.ttsGlobalDailyChars`.
   - Past it, `tts-proxy` answers 503 `feature_off`, and the app plays the system voice (an
     existing path).
   - The live Kiri and Talk minutes (the Flash model) get their own reserved slice:
     `ttsLiveReserveChars`.
2. **Allow the Flash or Turbo model** (`eleven_flash_v2_5` [I id]) in
   `CONFIG.proxy.tts.allowedModels` for read-aloud and live use, as the owner decided ("long
   read-aloud uses the cheaper, faster model").
3. **The shared server-side TTS cache** (audit C1 follow-up; the owner's "generate once, share
   forever"):
   - a hash of (voice, model, text) maps to a Storage object;
   - `tts-proxy` checks it first;
   - this is not in this spec's packages but is **the dependency** for growing the beta: owner
     decision D7.

### 6.5 Kill switches per feature (FE-19 remote config)

**Data model.** A single `remote_config` table with **sections** (§10), shared by FE-19
(`ranker`), the monetization spec (`paywall`) and this spec (`ops`):
- one row per section: `version`, `config jsonb`, `updated_by`, `note`;
- every change is copied to `remote_config_history` by a trigger;
- only the service role writes;
- **this replaces FE-19's `ranker_config` table name.** FE-19's migration name
  `0012_ranker_config.sql` is stale (0012 is taken), so the lead assigns the number.

**The `ops` section:**

```json
{
  "version": 7,
  "features": {
    "kiriText": { "on": true },
    "kiriVoice": { "on": true, "languagesOff": ["ln"] },
    "talkScenes": { "on": true }, "textScenes": { "on": true },
    "ttsCloud": { "on": true }, "readAloud": { "on": true }, "sttCloud": { "on": true },
    "personalRewrites": { "on": true }, "levelVersions": { "on": true },
    "discoverAgent": { "on": true }, "newsIngest": { "on": true }, "lessonGeneration": { "on": true },
    "webSearch": { "on": true }, "userSearch": { "on": true }, "transcripts": { "on": true },
    "translateLlm": { "on": true }, "speakingJournal": { "on": true }, "pronunciation": { "on": true },
    "feedback": { "on": true }, "feedbackScreenshots": { "on": true }, "signups": { "on": true }
  },
  "providers": { "openrouter": true, "elevenlabs": true, "supadata": true, "youtubeSearch": true, "ttsModel": "eleven_multilingual_v2" },
  "caps": { "ttsGlobalDailyChars": 40000, "ttsLiveReserveChars": 10000, "capScale": 1.0 },
  "app": { "minSupportedBuild": 0, "banner": null }
}
```

**The server side (`_shared/ops_flags.ts`, new):**
- `flags(db)` reads the `ops` section through `db.from("remote_config")`. It is cached per
  isolate for 30 s, and the last good value is kept on a read error.
- `featureOn(name, language?)` is true when `on` is true and the language is not in
  `languagesOff`. It **fails open** for the core feed and **fails closed** for paid providers
  when the config cannot be read and no cached value exists.
- **Enforcement:**

| Where | Flags checked |
|---|---|
| `llm-proxy` | `kiriText`, `textScenes` and `translateLlm` by the caller's `feature` header (added by OPS-4b); `providers.openrouter` |
| `tts-proxy` | `ttsCloud`, `readAloud`, `providers.elevenlabs`, `caps.ttsGlobalDailyChars`; it forces `providers.ttsModel` |
| `stt-proxy` | `sttCloud` |
| `transcript-proxy`, `lessons` (transcript fetch) | `transcripts` |
| `youtube-proxy` search, `search` | `userSearch`, `providers.youtubeSearch` |
| `rewrite` | `personalRewrites` |
| Scheduled jobs | `level_versions`, `discover_agent`, `news_ingest`, `lesson_starter` with the matching flag (a skipped run is logged as `partial` with `stopped: "flag"`) |
| `feedback` | `feedback`, `feedbackScreenshots` |
| A signup hook (or the app) | `signups`: when off, the app hides "Create account". Server enforcement uses a `before_user_created` auth hook if the plan allows it [I], otherwise the app only |
| `caps.capScale` | Multiplies every per-user proxy cap (0.5 halves them all at once) |

- A refusal answers `503 {"error":"feature_off","feature":"ttsCloud"}` with `retry-after`.

**The device side (OPS-4b, with FE-19's config fetch):**
- `Services/RemoteFlags.swift` decodes the `ops` section from the FE-19 config response:
  - it is cached on disk;
  - it is refreshed at launch, on foreground, and every 15 min while active;
  - the defaults are all on.
- Each feature reads `RemoteFlags.isOn(.kiriVoice, language:)`, as `LanguageReadiness` gates
  cards today. When a feature is off, its cards are **not composed** (the feed never shows a
  dead card), and the entry points show a quiet "Taking a short break, back soon" state.
- A `503 feature_off` from any proxy maps to the existing fallbacks:

| Off | Fallback |
|---|---|
| TTS | System voice (`DialoguePlayer.fallBack`) |
| LLM glosses | Apple Translation or the cached gloss |
| Rewrite | The shared level version |
| Kiri voice | Kiri text |

  - Each fallback logs `kill_switch_fallback`.
- `app.minSupportedBuild` shows a blocking "Please update" screen; it is for S0 data bugs only.
- `app.banner` shows a dismissible message: "Voice is limited today."

**Automatic trips (`ops_watch`):**
- rules may flip a flag **only** for spend features: `ttsCloud` (and `readAloud`) at 100% of the
  character cap, `lessonGeneration`, `discoverAgent`, `webSearch` and `providers.supadata`;
- each trip writes `ops_flag_trips (flag, reason, tripped_at, expires_at)` and raises an S1;
- it reverts at UTC midnight, or when the owner clears it;
- core paths (feed, sign-in, telemetry, the paywall) are **never** tripped automatically.

**Manual runbook** (in the package's PR description and in `docs/deploy-*.md`):

```sql
-- turn TTS off now
update public.remote_config set config = jsonb_set(config, '{features,ttsCloud,on}', 'false'),
  version = version + 1, updated_by = 'owner', note = 'ElevenLabs burn' where section = 'ops';
-- halve every per-user cap
update public.remote_config set config = jsonb_set(config, '{caps,capScale}', '0.5'), version = version + 1 where section = 'ops';
```

The effect is within 30 s on the server and within 15 min on devices (immediately for any
device that hits a 503).

### 6.6 Acceptance criteria (cost)

1. With `ttsCloud` off, `tts-proxy` answers 503 within 30 s of the update, and the app plays the
   system voice with no error UI.
2. `lessonGeneration` at its sub-budget stops only lesson generation. News, level versions and
   rewrites keep working (test with the sub-budget set to $0.01).
3. `ops_spend` against stubbed provider responses at 71% and 91% opens S2, then S1. They resolve
   when the stub drops back.
4. A user who exceeds $1 of estimated cost in a day appears in `ops_user_cost_today` and raises
   one S2 (not one per request).
5. The OpenRouter key limit is set ($20, daily) and confirmed by `ops_spend` reading `limit` and
   `limit_reset`.

---

## 7. The Supabase plan and limits for the beta

### 7.1 Current state

- **Organisation plan: Pro.**
- **Project:** Okiri, `ACTIVE_HEALTHY`, us-east-1, Postgres 17.6.

Both are [V], from the Supabase management API on 8 December 2026.

Pro includes [V] supabase.com/pricing:
- $25 a month and $10 of compute credit (covers one Micro instance);
- **spend cap on by default**;
- 100,000 MAU;
- an 8 GB disk per project;
- 250 GB egress;
- 100 GB storage;
- **2M Edge Function invocations** ($2 per 1M over);
- **7-day log retention**;
- daily backups kept 7 days;
- PITR as an add-on at $100 a month per 7 days;
- log drains at $60 a month per drain;
- custom SMTP included.

Team ($599 a month) adds 28-day logs, 14-day backups, SOC 2, SSO, access roles and an SLA [V].

### 7.2 Beta load against the limits [I usage]

At 150 testers and 60 daily learners:

| Resource | Beta estimate a month | Pro limit | Headroom |
|---|---|---|---|
| Edge invocations | 60 daily learners × 60 calls × 30 = 108k, plus cron (about 30k) plus ops (about 15k) = **about 155k** | 2M | 13 times |
| Database | `events`: 60 × 200 × 30 = 360k rows ≈ 0.4 GB with indexes; pool, lexicon and lessons ≈ 1–2 GB | 8 GB | about 3 times |
| Storage | Screenshots (about 600 × 0.4 MB = 0.25 GB); the TTS cache once built (about 1–3 GB) | 100 GB | Large |
| Egress | 60 × 10 MB × 30 = 18 GB | 250 GB | 14 times |
| MAU | ≤ 200 | 100k | — |
| Compute | Micro, with pg_cron jobs every 5–10 min | — | Watch CPU (below) |

### 7.3 Settings for the beta

- **Keep the spend cap on.** Over quota, Supabase restricts rather than bills [I]. The alerts at
  70% (rule `supabase_usage`, read from the management API's usage endpoint [I]) give warning
  before that happens.
- **Custom SMTP now** (Resend or Postmark [I]).
  - "Continue with email" sends magic links and confirmations. The built-in sender is limited to
    a few emails an hour [I], which an invite wave of 30 testers exceeds.
  - The same provider sends the ops emails (§5.4).
  - It needs the domain (D8).
- **Leaked-password protection on** (audit L2; available on Pro).
- **Compute: Micro.** The upgrade triggers are below.
- **No PITR, no log drain, no Team** for the beta.

### 7.4 Upgrade triggers

| Trigger | Action |
|---|---|
| CPU > 70% p95 for 1 h, or waits on database connections in `ops_errors` | Compute Small ($15) → Medium ($60) [V] |
| Disk > 5 GB | `events` retention (raw 13 months, then roll up) and partitioning; then disk over 8 GB at $0.125/GB [V] |
| Invocations > 1.4M a month | No change needed ($2 per M [V]); switch `ops_requests` to sampling |
| First paying (non-sandbox) subscriber | **PITR, 7 days ($100 a month)** [V]: entitlements and progress are now money |
| More than one person needs dashboard access with roles, a 28-day log need, SOC 2 or an enterprise request | Team ($599) [V]; not expected before about 10k daily learners |
| Egress > 175 GB a month | Check for thumbnails served from Storage that should come from YouTube's CDN, then accept the overage ($0.09/GB [V]) |

---

## 8. The support plan

### 8.1 Channels

| Channel | Purpose | Owner time |
|---|---|---|
| **In-app Help & feedback** (§3) | Primary. Every report carries context | — |
| **Help/FAQ page** `okiri.app/help` | Self-serve answers; linked from the app, TestFlight, the App Store support URL and email signatures | Written once by Claude, reviewed by the owner |
| **`support@okiri.app`** (with `beta@` as an alias) | Account, billing, deletion, press | Daily |
| **Beta Discord** (private) | Tester community, weekly notes, quick questions; `#ops-alerts` is owner-only | 10 min a day |
| **App Store reviews** | Replies through App Store Connect (Claude drafts them) | Weekly |

**Before the domain exists:** a public Notion or GitHub Pages page for the help, privacy and
terms URLs (kit §7), and a forwarding Gmail address for TestFlight's feedback email.

### 8.2 The support inbox

- **Recommended:** a shared mailbox on the domain's mail host (D8), with Claude drafting replies
  that the owner sends. No help desk tool is needed at beta volume (< 20 emails a week [I]).
- **Inbound to triage (OPS-7b):**
  - an inbound-email webhook (Postmark Inbound or Cloudflare Email Routing to a Worker [I])
    posts to `feedback` with `source = 'email'`;
  - the body is ≤ 4,000 characters, attachments are dropped, and the sender address is stored in
    `contact_email` only;
  - the email then dedupes with the in-app reports.
- **Reply templates** (`docs/support/templates.md`, written in OPS-7):
  - acknowledge;
  - need more information;
  - fixed in build N;
  - won't fix (with the reason);
  - refund (Apple handles App Store refunds: point to Apple's report-a-problem page [I]; Okiri
    cannot refund directly);
  - account deletion confirmed;
  - a safety report received.

### 8.3 Response SLAs

During the beta the owner runs support alone, and the times below are waking hours.

| Type | First response | Resolution target |
|---|---|---|
| S0 (safety, billing, data loss, outage) | 2 hours | Kill switch or workaround in 4 hours; fix build in 24–48 hours; affected testers told when it's fixed |
| S1 | 24 hours | Next build (≤ 72 hours) |
| S2 | 48 hours (or the weekly note, if there is no contact consent) | Within 2 fix rounds |
| S3 and ideas | Weekly note | Backlog |
| Support email (general) | 24 hours on weekdays during the beta; 48 hours at public launch | — |
| Account deletion requests | 24 hours (in-app deletion is instant) | Done within 7 days (GDPR allows up to a month [I]) |
| Kiri reply reports (`safety`) | 24 hours review | Prompt or guardrail change in the next build if confirmed |

### 8.4 FAQ contents (`okiri.app/help`; first version written in OPS-7)

1. What is free, and what does the subscription add? (Videos and YouTube captions are always
   free; Okiri's learning layer is paid after the open week.)
2. How does the trial work, and how do I cancel? (Apple Settings → Subscriptions.)
3. How do I get a refund? (Apple's process.)
4. Restore purchases on a new phone.
5. Which languages are available? What does "early beta" mean for Lingala?
6. Why can't I see live calls or pronunciation scoring in my language? (Features switch on per
   language as they are ready.)
7. How does Okiri choose my level? Can I change it?
8. Does my progress sync across devices?
9. A video won't play, or is unavailable in my country.
10. Kiri said something wrong or upsetting. How do I report it?
11. A translation or a word is wrong. How do I report it? (Native speakers review every report.)
12. Is my voice recorded or stored?
13. What data does Okiri collect? (No ads, no cross-app tracking; link to the privacy policy.)
14. How do I delete my account and data?
15. Change my native language or the language I'm learning.
16. Notifications.
17. Microphone and speech permissions.
18. Contact us.

Also, in the app: the Help & feedback menu opens the FAQ in `SFSafariViewController`, together
with "Send feedback" and "Email us". "Email us" pre-fills the subject with the app version and a
short diagnostics id. It never sends a log by email.

---

## 9. Beta-exit checklist: the bar for public launch

All metrics are measured over the **last 14 days** of the external beta, per language where
marked, from the `beta_exit_report` view (OPS-8). The funnel metrics follow
`marketing-automation-plan.md` §5 and `growth-plan.md` §5.

### 9.1 Stability and backend

- [ ] Crash-free sessions ≥ **99.5%** overall and ≥ 99.0% in every beta language, on the release
      candidate build (≥ 500 sessions).
- [ ] No open S0 or S1 issues. At most 10 S2 open, and none older than 14 days.
- [ ] Hangs over 2 s in < 1% of sessions (MetricKit).
- [ ] `/health` availability ≥ **99.5%**; Edge 5xx rate < 0.5% per function; scheduled jobs
      ≥ 95% `ok`.
- [ ] Feed request p95 < 1.5 s from `ops_requests` (server side) [I target].
- [ ] An alert fire drill has been done: every rule in §5.4 forced once and received on the
      owner's phone, and the dead man's switch tested by pausing the `ops_watch` cron job.

### 9.2 Cost

- [ ] Security audit C1, H1–H5 and M1 closed (before beta); M2 (real-cost booking) closed before
      launch.
- [ ] Measured cost per daily learner within 1.5 times the model:
  - trial learners about $0.08 a day;
  - free learners about $0.004 a day;
  - with `ops_spend` showing real provider cost reconciled with the ledgers within 15%.
- [ ] No `BudgetExceeded` and no automatic trip in the last 7 days at the beta's peak load.
- [ ] The shared TTS cache is live, and ElevenLabs characters per daily learner are ≤ 1,000.
- [ ] Every kill switch in §6.5 tested once in production with the fallback confirmed
      ("game day", 30 min).

### 9.3 Learners and product

- [ ] First-session completion ≥ **60%** (`measurement_first_session_completion`).
- [ ] D1 ≥ **30%** and D7 ≥ **15%**. Testers inflate these, so report them per source code and
      treat friends and family separately.
- [ ] Weekly active learners (≥ 3 learning moments a week) ≥ 50% of installed testers in week 2.
- [ ] Concepts mastered per active learner per week > 0 in every language, and trending up
      (learning proof, `marketing-automation-plan.md` §5.2).
- [ ] The paywall, trial, purchase, restore and entitlement work end to end in the TestFlight
      sandbox (monetization spec acceptance). The paywall never appears over a video.
- [ ] The day-14 survey:
  - **≥ 30% "very disappointed"** if they could no longer use Okiri (the Sean Ellis test [I]);
  - median "the [language] sounds natural" ≥ 4 out of 5 from native and heritage testers.
- [ ] **Survey (5 questions, day 7 and day 14):**
  - how disappointed would you be without it;
  - what do you use it for;
  - the most annoying thing;
  - how natural the language sounds (1–5);
  - would you pay (and which plan).

### 9.4 Language quality (per language; the 49-language gate)

- [ ] Beta languages: language-category reports < **1 per 100 learning cards answered**; every
      S1 language issue resolved by both paid reviewers.
- [ ] For each of the 49 launch languages, before its launch flag turns on:
  - the readiness checks pass (FE-21 `LanguageReadiness`, plus the server's half);
  - judge pass rate ≥ the language's threshold;
  - a **smoke cohort week** with ≥ 5 native or heritage testers, no open S0 or S1, and ≥ 3 of 5
    rate the language as natural.
  - A language that misses the gate ships with the feature in question **off** (owner decision,
    8 Dec: "launch broad, features per language by readiness"), not held back.

### 9.5 Operations and compliance

- [ ] The help page, `support@` and the SLAs are live; replies to the beta's reports have met
      the SLA ≥ 90% of the time.
- [ ] The privacy policy and terms are published and linked; the privacy label includes the
      diagnostics and support data (§3.3).
- [ ] Account deletion removes feedback, screenshots, crash rows and events (§3.4 #6).
- [ ] Custom SMTP; leaked-password protection on; PITR on before the first paying user.
- [ ] The runbook exists: kill-switch SQL, rollback (resubmit the previous build, redeploy a
      function), and who to email for each provider's limits.
- [ ] At least **2 builds shipped through the full loop**: feedback → triage → fix-round file →
      fix → "fixed in build N" note.

---

## 10. Data model (migration `00NN_beta_ops.sql`; the lead assigns the number after 0018 and the security patch)

```sql
begin;
create extension if not exists pg_trgm with schema extensions;

-- Remote config (FE-19 sections: ranker, paywall, ops)
create table public.remote_config (
  section    text primary key check (section ~ '^[a-z_]{2,32}$'),
  version    integer not null default 1,
  config     jsonb not null check (jsonb_typeof(config) = 'object' and pg_column_size(config) <= 65536),
  updated_at timestamptz not null default now(),
  updated_by text not null default 'system',
  note       text
);
create table public.remote_config_history (
  id bigint generated always as identity primary key,
  section text not null, version integer not null, config jsonb not null,
  updated_at timestamptz not null, updated_by text, note text
);
-- trigger: copy OLD/NEW into history on insert/update
create table public.ops_flag_trips (
  id bigint generated always as identity primary key,
  flag text not null, reason text not null, tripped_at timestamptz not null default now(),
  expires_at timestamptz, cleared_at timestamptz, cleared_by text
);

-- Feedback and issues
create sequence public.feedback_issue_seq;
create table public.feedback_issues (
  id            text primary key default 'OKI-' || nextval('public.feedback_issue_seq'),
  fingerprint   text not null unique,
  kind          text not null check (kind in ('bug','crash','performance','language','content','safety','billing','ux','idea')),
  area          text not null,                 -- lesson|firstrun|read|talkmedia|feed|backend|billing|content|language:<code>
  title         text not null check (length(title) <= 120),
  summary       text, repro jsonb not null default '[]',
  languages     text[] not null default '{}',
  severity      text not null check (severity in ('S0','S1','S2','S3')),
  severity_source text not null default 'auto' check (severity_source in ('auto','owner')),
  status        text not null default 'open'
                check (status in ('open','needs_info','in_fix_round','fixed','wont_fix','duplicate')),
  duplicate_of  text references public.feedback_issues(id),
  report_count  integer not null default 0, user_count integer not null default 0,
  app_versions  text[] not null default '{}',
  first_seen    timestamptz not null default now(), last_seen timestamptz not null default now(),
  fix_round     text, fixed_in_build text, owner_note text
);
create index feedback_issues_open_idx on public.feedback_issues (area, status, severity);
create index feedback_issues_trgm on public.feedback_issues using gin ((title || ' ' || coalesce(summary,'')) extensions.gin_trgm_ops);

create table public.feedback_reports (
  id              uuid primary key default gen_random_uuid(),
  created_at      timestamptz not null default now(),
  user_id         uuid references auth.users(id) on delete cascade,
  install_id      uuid not null,
  source          text not null check (source in ('shake','settings','ai_reply','content','crash_prompt','testflight','store_review','email')),
  category        text not null check (category in ('bug','language','content','safety','billing','idea','other')),
  message         text check (length(message) <= 4000),
  contact_ok      boolean not null default false,
  contact_email   text,                        -- set server-side only (from auth, or the inbound sender)
  screenshot_path text,
  diagnostics     jsonb not null default '{}' check (pg_column_size(diagnostics) <= 65536),
  app_version text, build text, os_version text, device_model text, locale text,
  target_language text, native_language text, screen text, item_id text, request_id uuid,
  status          text not null default 'new'
                  check (status in ('new','triaged','duplicate','needs_info','in_fix_round','fixed','wont_fix','spam')),
  issue_id        text references public.feedback_issues(id),
  triage          jsonb, triaged_at timestamptz, triage_attempts smallint not null default 0, replied_at timestamptz
);
create index feedback_reports_new_idx on public.feedback_reports (created_at) where status = 'new';
create index feedback_reports_issue_idx on public.feedback_reports (issue_id);

-- Crashes and device metrics
create table public.ops_crash_reports (
  id bigint generated always as identity primary key,
  received_at timestamptz not null default now(),
  install_id uuid not null, user_id uuid references auth.users(id) on delete cascade,
  kind text not null check (kind in ('crash','hang','cpu','disk','launch')),
  signature text not null, signature_any_build text not null,
  exception_type text, signal text, termination_reason text,
  app_version text, build text, os_version text, device_model text, target_language text,
  payload jsonb not null check (pg_column_size(payload) <= 262144),
  issue_id text references public.feedback_issues(id)
);
create index ops_crash_sig_idx on public.ops_crash_reports (signature, build, received_at);
create table public.ops_metric_days (
  install_id uuid not null, day date not null, build text not null,
  summary jsonb not null check (pg_column_size(summary) <= 16384),
  primary key (install_id, day, build)
);

-- Server errors, requests, spend, alerts
create table public.ops_errors (
  fn text not null, fingerprint text not null, hour timestamptz not null,
  code text not null, provider text, count integer not null default 0,
  first_message text, last_message text, last_seen timestamptz not null default now(), sample_request_id text,
  primary key (fn, fingerprint, hour)
);
create table public.ops_requests (
  fn text not null, hour timestamptz not null, status_class text not null check (status_class in ('2xx','3xx','4xx','5xx')),
  count integer not null default 0, total_ms bigint not null default 0, max_ms integer not null default 0,
  primary key (fn, hour, status_class)
);
create table public.ops_spend_snapshots (
  id bigint generated always as identity primary key,
  taken_at timestamptz not null default now(),
  provider text not null, metric text not null, value numeric not null, limit_value numeric,
  period_reset timestamptz, raw jsonb
);
create index ops_spend_idx on public.ops_spend_snapshots (provider, metric, taken_at desc);
create table public.ops_alerts (
  id bigint generated always as identity primary key,
  rule text not null, key text not null, severity text not null check (severity in ('S0','S1','S2','S3')),
  opened_at timestamptz not null default now(), last_sent_at timestamptz, acked_at timestamptz,
  resolved_at timestamptz, hits integer not null default 1, detail jsonb
);
create unique index ops_alerts_open_uq on public.ops_alerts (rule, key) where resolved_at is null;

-- Beta source codes (counts only; no emails)
create table public.beta_codes (
  code text primary key check (code ~ '^[A-Z]{2,5}(-[A-Z0-9]{2,12})?$'),
  language text, channel text not null, note text, created_at timestamptz not null default now()
);

-- RPCs (service_role only): record_ops_error, record_ops_request, ops_ack, ops_merge_issues,
--   delete_feedback_for_user(uuid), ops_housekeeping() (screenshots 90 d, ops_errors/requests 30 d,
--   spend snapshots 90 d, crash payloads 180 d, resolved alerts 90 d)
-- Views (service_role only): ops_user_cost_today, crash_free_sessions_by_build, language_review_queue,
--   beta_exit_report, fix_round_queue

-- RLS on every table; revoke all from anon, authenticated (clients go through the functions only).
commit;
```

**The `llm_ledger` change** (with the audit's M2 fix): add `pool text not null default 'shared'`
and `actual_micro_usd bigint`; `llm_spent_micro_usd(day, pool)`.

**Storage:** the bucket `feedback-screens` is private with no client policies, file size limit
1.5 MB, and allowed MIME type `image/jpeg`.

**pg_cron** (scheduled through the existing `*_invoke` helper pattern; needs the Vault secrets
from the deploy doc):

| Job | Schedule | Calls |
|---|---|---|
| `ops-watch` | `*/5 * * * *` | `ops_watch` |
| `ops-spend` | `4,19,34,49 * * * *` | `ops_spend` |
| `feedback-triage` | `11,41 * * * *` | `feedback_triage` |
| `ops-housekeeping` | `52 4 * * *` | SQL `ops_housekeeping()` |

---

## 11. API and files

**New Edge Functions** (each wrapped in `withOps`; `verify_jwt = false` in `config.toml`, and
the code authorises):

| Function | Method | Auth | Purpose |
|---|---|---|---|
| `feedback` | POST multipart | JWT or anon + install id | §3.3 |
| `diagnostics` | POST JSON | JWT or anon | §5.1 |
| `health` | GET | Public; details with the cron secret | §5.5 |
| `ops_watch` | POST (cron); GET `?ack=` (signed) | Cron secret; HMAC for ack | §5.4 |
| `ops_spend` | POST (cron) | Cron secret | §6.4 |
| `feedback_triage` | POST (cron) | Cron secret | §4.1 |
| `config` (FE-19) | GET | Anon or JWT | Returns `ranker`, `paywall` and `ops` (device-safe subset: `features`, `app`) with an ETag |

**New shared modules** (pure where possible, tested with the Node shim and Deno):
- `_shared/ops_log.ts`
- `_shared/ops_flags.ts`
- `_shared/ops_alerts.ts`
- `_shared/ops_notify.ts`
- `_shared/metrickit.ts`
- `_shared/feedback_contract.ts`
- `_shared/triage.ts`
- `_shared/spend_sources.ts`

**Edited backend files:**
- `_shared/config.ts`:
  - an `ops` section (alerts, spend thresholds, feedback limits, triage);
  - `costCaps.llmBudgets`;
  - the `triage` task estimate;
  - new `CONFIG_OVERRIDES`.
- `_shared/metered_llm.ts`: pools.
- `_shared/proxy.ts`: flag checks and `opsError`.
- `_shared/runtime.ts`: `opsError` in `runScheduled`.
- `config.toml`.
- Every `index.ts`: the `withOps` one-liner.
- `_shared/events_v2_catalog.ts` and `tests/fixtures/events_v2.json`.

**New iOS files:**
- `Services/OpsLog.swift`
- `Services/OpsDiagnostics.swift`
- `Services/FeedbackService.swift` (build, queue, send)
- `Services/RemoteFlags.swift`
- `Views/FeedbackSheet.swift`
- `Components/ShakeDetector.swift` (the `UIWindow` extension and the `.onShake` modifier)
- `Views/HelpMenu.swift` (FAQ in `SFSafariViewController`, feedback, email)

**Edited iOS files:**
- `OkiriApp.swift`: MetricKit registration, the shake overlay, flags refresh.
- `ProfileView.swift`: the Help & feedback row.
- `Telemetry.swift`: the new event names.
- `Tuning.swift`: feedback, queue and flag refresh constants.
- The feature entry points that read `RemoteFlags`.
- The `print` call sites.

**Tools:**
- `backend/tools/ops/export_fix_round.ts`
- `backend/tools/ops/close_fix_round.ts`
- `backend/tools/ops/symbolicate.ts` (Mac only)
- `docs/workflows/beta-fix-round.js`
- `backend/tools/pg-check/ops_check.sql`
- `ios/tools/log_privacy_lint.py`: flags `OkiriLog.*(` calls whose message interpolates
  identifiers named `text`, `answer`, `transcript`, `message` or `prompt`.

### Tests

| Test | Covers |
|---|---|
| `tests/feedback_contract_test.ts` | Enums, sizes, allow-listed diagnostics keys, control-character stripping, JPEG magic bytes, 413 and 429 mapping |
| `tests/metrickit_test.ts` | Signature from fixture payloads (`fixtures/metrickit_crash_*.json`, built from Apple's documented JSON shape [I]); the same crash on two devices gives one signature; system-frame offset independence |
| `tests/ops_alerts_test.ts` | Every rule at, below and above its threshold; open, update and resolve; no duplicate open alert; repeat intervals |
| `tests/ops_flags_test.ts` | Defaults when the row is missing; `languagesOff`; fail-open for core and fail-closed for paid providers; the 30 s cache; `capScale` clamped to 0.1–2 |
| `tests/triage_test.ts` | LLM output parsing and validation; dedupe on the 30-report fixture (§4.6 #1); escalation; the high-risk lexicon; budget pool booking |
| `tests/spend_sources_test.ts` | Parsing of the OpenRouter, ElevenLabs and Supadata responses (fixtures from the documented fields); projections |
| `tests/fix_round_export_test.ts` | Schema conformance, no PII, ordering |
| `tests/proxy_test.ts` (extended) | 503 `feature_off` per flag; TTS global character cap; `ttsModel` forced |
| `pg-check/ops_check.sql` | RLS on and no anon grants; `record_ops_error` increments; the `ops_alerts` unique index; `delete_feedback_for_user` cascade |
| iOS `FeedbackReportTests` | Payload built from fixture state; toggles; 4,000-character cap; no Kiri, typed or transcript text in `log` (§3.4 #7) |
| iOS `OpsLogTests` | Ring buffer cap and order; sampling of `app_error` |
| iOS `RemoteFlagsTests` | Decode, defaults, a cache round-trip, per-language gating; feed composition drops an off feature's cards |
| iOS `MetricKitMapperTests` | Fixture JSON to the upload body; the once-per-signature crash prompt |

---

## 12. Owner decisions (each with a recommendation)

| # | Decision | Recommendation |
|---|---|---|
| D1 | **Beta size and languages** | About 155 invited across French, Spanish, Swahili, Lingala and friends and family (targets in §2.1). Haitian Creole is a second group when its pipeline is ready. Raise the TestFlight link caps only when §6 shows headroom |
| D2 | **Paid native reviewers** | 2 per beta language, about 4 hours a week at about $20–25 an hour [I], for 4 weeks: about $1,300–1,600 in all for 4 languages. They review `language` issues and spot-check shared items |
| D3 | **Tester incentive** | 12 months of Plus by offer code for testers with ≥ 3 useful reports or 3 of 4 active weeks, plus an opt-in thank-you list. No cash |
| D4 | **Shake to report in App Store builds** | On in TestFlight; **off by default** in App Store builds (an accidental shake opening a form annoys people), with a Settings toggle. The Help & feedback row is always present |
| D5 | **Alert channel** | A private Discord server: `#ops-alerts` through a webhook (free, phone push) plus email for the S0/S1 copy and the daily digest. The same server hosts the testers |
| D6 | **LLM budget** | Raise the metered budget to **$8 a day** in sub-budgets (shared $5, personal $2, ops $0.25, reserve $0.75); `llm-proxy` gets its own $5 line; the **OpenRouter key hard limit is $20 a day with a daily reset**. Lesson generation is capped at 800 a day during the beta |
| D7 | **ElevenLabs during the beta** | Today: set a key credit limit, turn usage-based billing off, and cap global characters a day at 90% of the plan ÷ days. Allow Flash for read-aloud and live use. **Build the shared TTS cache before growing past about 30 daily learners**, and buy Scale only if the beta must exceed that before the cache ships |
| D8 | **Domain and mail** | Buy `okiri.app` this week. It blocks `support@`, `beta@`, custom SMTP for sign-in emails, the help page and the TestFlight feedback email. Mail host: any (Fastmail or Google Workspace); transactional mail through Resend or Postmark |
| D9 | **dSYMs from Rork** | Ask Rork whether builds upload dSYMs to App Store Connect or can export them. If yes, symbolicate the top crash signatures before each fix round. If not, rely on offsets plus logs |
| D10 | **Automatic kill-switch trips** | Allow them for spend features only (TTS, lesson generation, discover, web search, Supadata), reverting at UTC midnight. Never for the feed, sign-in, telemetry or the paywall |
| D11 | **Feedback privacy defaults** | Screenshot on (with a preview), diagnostics on, contact off. Screenshots are never sent to the triage LLM; they are kept 90 days |
| D12 | **SLAs** | As in §8.3. Publish only the "within 24 hours on weekdays" line on the help page |
| D13 | **Supabase** | Stay on Pro with the spend cap **on** and Micro compute; custom SMTP and leaked-password protection now; PITR at the first paying user; Team not before about 10k daily learners |
| D14 | **Sign-ups during the beta** | Keep them open (the app itself is TestFlight-only), with `signup_spike` alerts and the `signups` kill switch. Invite-only accounts are not worth the build this week |
| D15 | **Beta exit bar** | The thresholds in §9: crash-free 99.5%, availability 99.5%, first session 60%, D7 15%, "very disappointed" 30%, no open S0 or S1, and the per-language gate for each of the 49 languages |
| D16 | **TestFlight and App Store review import** | Yes, in OPS-6b, if an App Store Connect API key with the right role can be created. Until then the owner forwards anything important to `support@` |

---

## 13. Engine-wave packages

Packages touch disjoint files so that they can run in parallel. The order inside a wave
follows the dependencies.

| Package | Wave | Contents | Main files | Depends on | Effort |
|---|---|---|---|---|---|
| **OPS-0** (owner, no code) | Now | Provider hard limits: OpenRouter $20/day daily reset; ElevenLabs credit limit and usage billing off; Supadata auto-recharge off; YouTube key restricted. Create the Discord server and webhook; UptimeRobot on `/auth/v1/health` until `/health` exists; a Healthchecks.io check; buy the domain; TestFlight groups with capped links; the beta codes list | — | — | About 1–2 hours |
| **OPS-1 Ops foundation** | 4 | The migration (all tables, RPCs, views, bucket), `_shared/ops_log.ts` (`opsError`, `withOps`), `health` function, `withOps` in every `index.ts`, `runScheduled` hook, `pg-check/ops_check.sql` | migration, `_shared/ops_log.ts`, `functions/health/`, every `index.ts` (one line each), `runtime.ts` | The security patch (shares `daily_counters` and `consume_daily_amount`) | 1 day |
| **OPS-2 Feedback channel** | 4 | `feedback` function and contract; iOS `FeedbackSheet`, `ShakeDetector`, `FeedbackService` (queue), `OpsLog` ring buffer (minimal), the Profile Help & feedback row; `delete_feedback_for_user` called from account deletion; events `feedback_sent`, `beta_code_entered`; the onboarding beta-code field (TestFlight only) | `functions/feedback/`, `_shared/feedback_contract.ts`, iOS files in §11, `ProfileView.swift`, `Telemetry.swift`, fixture | OPS-1 | 2 days |
| **OPS-4a Kill switches (server)** | 4 | `remote_config` seed rows (`ops`, plus empty `ranker` and `paywall`), `_shared/ops_flags.ts`, flag checks in the proxies, `rewrite`, `lessons`, `search` and the scheduled jobs; the TTS global character cap and `ttsModel` (with the audit's C1 patch); the runbook SQL | `_shared/ops_flags.ts`, `proxy.ts`, job `index.ts` files, `config.ts` | OPS-1, the C1 patch | 1.5 days |
| **OPS-5 Spend and alerts** | 4 | `ops_spend` (OpenRouter, ElevenLabs, Supadata, YouTube counters), `ops_watch` with all of §5.4's rules, `ops_notify` (Discord, email), the ack link, LLM sub-budgets and the proxy pool (with the audit's M2), automatic trips, cron jobs | `functions/ops_spend/`, `functions/ops_watch/`, `_shared/ops_alerts.ts`, `_shared/ops_notify.ts`, `_shared/spend_sources.ts`, `metered_llm.ts`, `config.ts` (ops and costCaps blocks) | OPS-1, OPS-4a | 1.5–2 days |
| **OPS-3 Crash and error capture** | 5 | `OpsDiagnostics` (MetricKit), the `diagnostics` function and `_shared/metrickit.ts`, the `app_error` and `app_crash_reported` events, `OkiriLog` call sites and `print` replacement, the after-crash prompt, `crash_free_sessions_by_build`, `log_privacy_lint.py` | `functions/diagnostics/`, `_shared/metrickit.ts`, `OpsDiagnostics.swift`, `OpsLog.swift`, call-site edits (one line each) | OPS-1, OPS-2 (ring buffer) | 1.5 days |
| **OPS-4b Kill switches (device)** | 5 | `RemoteFlags.swift` on top of FE-19's `config` fetch (build the `config` function here if FE-19 has not), gating in feed composition and entry points, `feature_off` fallbacks, `kill_switch_fallback` event, `minSupportedBuild` screen, banner | `RemoteFlags.swift`, `functions/config/`, feed composer gating, entry-point views | OPS-4a, FE-19 (coordinate; whichever lands first owns `config`) | 2 days |
| **OPS-6 Triage and the fix-round loop** | 5 | `feedback_triage` (classify, dedupe, escalate), `_shared/triage.ts`, `language_review_queue`, `export_fix_round.ts`, `close_fix_round.ts`, `docs/workflows/beta-fix-round.js`, the 30-report fixture. **6b:** TestFlight and App Store review import | `functions/feedback_triage/`, `_shared/triage.ts`, `backend/tools/ops/`, `docs/workflows/beta-fix-round.js` | OPS-2, OPS-3, OPS-5 (pool `ops`) | 2 days (+1 for 6b) |
| **OPS-7 Support** | 5 | The FAQ page content (§8.4) as a static page in the site pipeline, or an interim public page; `docs/support/templates.md`; `HelpMenu.swift`; "Email us" with a diagnostics id. **7b:** inbound email to `feedback` | `HelpMenu.swift`, `docs/support/`, the site page (marketing agent's tree; hand it over rather than editing `marketing/`) | OPS-2, domain (D8) | 1 day (+0.5 for 7b) |
| **OPS-8 Beta dashboard and exit report** | 5 | Views `beta_exit_report` (§9 metrics per language and source), `ops_user_cost_today`; the daily digest content; a `beta-exit` checklist generator that writes `docs/beta-exit-<date>.md` from the view | Migration (views only), `backend/tools/ops/beta_exit.ts` | OPS-3, OPS-5, OPS-6 | 1 day |

**The critical path for the external beta:** OPS-0 → OPS-1 → (OPS-2 ∥ OPS-4a) → OPS-5. That is
about 5 engineering days, run in parallel within wave 4, beside the security patches (C1, H1–H5,
M1), which OPS-4a and OPS-5 build on.

**Deploy notes for the lead:**
- One migration.
- Seven new functions: `feedback`, `diagnostics`, `health`, `ops_watch`, `ops_spend`,
  `feedback_triage`, `config`.
- New secrets:
  - `OPS_DISCORD_WEBHOOK_URL`;
  - `OPS_EMAIL_API_KEY`;
  - `OPS_EMAIL_TO`;
  - `OPS_ACK_SECRET`;
  - `OPS_HEALTHCHECK_URL`;
  - `OPENROUTER_MGMT_KEY`, only if `/api/v1/key` needs more than the inference key [I: it
    reads the calling key's own usage, so the existing `OPENROUTER_API_KEY` should be enough].
- Four cron jobs (§10).
- None of it is destructive. Everything waits for the owner's go-ahead, like the other deploys.
