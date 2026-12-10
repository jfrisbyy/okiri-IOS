# Brief: "From X" posts and videos in the feed (launch feature)

Owner decision (10 Dec 2026): Okiri launches with real posts and videos from X (Twitter) in every language, shown in the feed. This is the main app (18+) only, **never Okiri Kids**. It is a new text and video source.

## Hard rules
- **Official X API v2 only** (`api.x.com`), with the bearer token in the Supabase edge secret `X_BEARER_TOKEN`, which the owner sets.
  - Never twitterapi.io, never scraping, never multiple developer accounts or apps to multiply quota.
  - Reason: App Store guideline 5.2.2 requires us to be permitted under X's terms.
- Never in Kids, never for under-18 accounts. The Kids-impact note says: excluded.
- Constants go in `config.ts` / `Tuning.swift`. The engine stays view-free. Hot files get minimal edits. Only F1 writes `main`. Only the deploy steward deploys. Migrations are additive only. Never modify `expo/`.

## Step 0: compliance note first (`docs/x-posts-compliance.md`)
Read X's Developer Agreement, Developer Policy and display requirements, and write down what we must do. In particular:
- attribution;
- how to display media, and whether in-app video playback from X's media URLs is allowed or must use the official embed;
- caching and retention limits;
- deletion and protected-account sync;
- rate and cost per endpoint on pay-per-use.

If something the owner wants is not allowed (for example native in-app video playback), choose the compliant variant and **flag it to the coordinator** in `docs/plan-24h-status.md`. Do not silently drop it.

## Backend (`backend/`)
1. **Migration (additive): `x_posts` table.** Columns:
   - `post_id` (primary key), `lang`;
   - author id, handle, name and avatar URL, verified flag;
   - text, entities;
   - media (type, preview URL, video variants, duration);
   - public metrics, `possibly_sensitive`, `created_at`, `fetched_at`, `last_checked_at`;
   - screening status and reasons, estimated CEFR band, topic nodes;
   - a `hidden` flag (reports, owner).

   Add an `x_post_reports` table. Use RLS like the other tables, and add the tables to the user-data registry if they hold user data.
2. **Edge function `x_posts_ingest`**, cron via the vault secret and `x-okiri-cron-secret`, like the other jobs.
   - For each launch language, run recent search: `lang:<code> -is:retweet -is:reply` with media or high engagement. Rank by engagement velocity ("trending").
   - Use the trends endpoint as well if pay-per-use offers it.
   - Per-language daily read caps, a global daily spend cap and a kill switch, all in `config.ts`. Log reads and estimated spend per run.
3. **Screening** (reuse what exists: `guardrails.ts` moderation, `topics.ts` `isSensitive`, the news-quality and never-auto lists). Drop:
   - `possibly_sensitive` posts;
   - sexual, violent, hateful, self-harm, political-campaign or crisis-topic posts;
   - spam and promotional posts;
   - posts whose language does not match;
   - posts with personal data.

   Estimate the level with the lexicon and comprehensibility code. Where no paid LLM is funded, use the existing moderation path or rules. **Do not invent French** (or any target language): keep the posts' text verbatim.
4. **Deletion and retention sync:** recheck stored posts with a lookup on a schedule and remove any that were deleted, made protected or withheld. Keep the retention window short (per the compliance note).
5. **Feed merge:** merge screened posts into the v2 feed response after assembly, on their own small share cap, like `official_accounts.ts` does, with `origin.source = "x"`. Add a remote-config flag `x_posts_enabled` (default on, with an HQ switch) and make it respect store mode if review needs it.
6. Tests in `backend/supabase/functions/tests/` using fixtures (no live calls in tests).

## iOS (`ios/`)
- A new `FeedKind` for a social post card: avatar, name and @handle, an "on X" label, and the text with tap-to-gloss (reuse Gloss).
  - Media: an image, or a video played as permitted by the compliance note, otherwise a thumbnail with "Watch on X".
  - A "View on X" link, plus Report and "Hide this account" (App Store guideline 1.2 for user-generated content). Reports go to `x_post_reports`.
- Add a toggle in feed settings. Exclude the card in Kids builds and when the remote flag is off.
- The engine counts its topics and taste like other cards.
- Follow the new native-kit look (`design/native-kit/`) on `claude/p24-native-ui` / `main`.
- Tests: decode, filter and exclusion logic with the Linux harness where possible, plus the simulator workflow.

## Owner actions (needed for live data; build against fixtures until then)
1. Create an X developer account and app at console.x.com and buy a small amount of starting credit.
2. Add the app's Bearer token as the Supabase edge function secret `X_BEARER_TOKEN` (Dashboard → Edge Functions → Secrets). Never paste it into chat.
3. Note the per-read rate shown in the console so the caps can be set.

## Deadline
Hand over to F1 by **14 Dec** (`HANDOVER <branch> @ <sha>` in `docs/plan-24h-status.md`), so it is in the ~18 Dec submission build. Split into backend and iOS handovers if that is faster.
