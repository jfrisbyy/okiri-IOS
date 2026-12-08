# News quality, images and first-open content (wave 5, task #39)

Status: built in wave 5 (run `wf_096bc3d6-688`, package "news quality + content seeding"). Migration
**0034** (for review), functions **`news_quality`** (new, scheduled) and **`pack_pregen`** (new, run by
hand), changes to `news_ingest` and `feed`. Tests: `tests/news_quality_test.ts`,
`tests/article_image_test.ts`, `tests/pack_pregen_test.ts`; pg-check
`backend/tools/pg-check/run_news_quality_check.sh`.

## Why

On 8 December the live news was 46 stories, **none with an image**, about a third of them not
stories at all (homepages such as `bbc.co.uk/?hg=0`, section fronts, topic pages, daily
roundups, a Bluesky profile) and much of it grim (strikes, a downed jet, attacks on hospitals).
The search model's result images never arrived through OpenRouter and no stock key is set, so
every card was imageless. Discover had 9 pieces (8 with images) and A1 versions for 3; there were
no stories, and the French lexicon was empty, so the core-words track had no packs.

## 1. Only real articles (no model call)

`news_quality.pageProblem` refuses, before anything is stored (`news_ingest`) and again for stored
rows (the job):
- hosts that are not news pages: social networks, video sites, search and link aggregators,
  Wikipedia (`NEWS_QUALITY_CONFIG.url.nonNewsHosts`);
- homepages, language homes (`/en/`), section fronts, topic and tag pages, pagination and archives
  (`url.listingPathPatterns`);
- the owner's blocked outlets (§5).

## 2. A verdict per story: kind, tone, relevance

The `news_quality` job sends unjudged stories to a cheap classifier (task `classify`, four stories
a call, `news_classify` daily counter). Its stories are fenced as untrusted data; it answers from a
closed vocabulary:
- **kind** — `article`, `explainer`, `opinion`, `roundup`, `listing`, `press_release`, `other`. Only
  articles and explainers are served.
- **tone** — `tone_ok` true when the story is calm enough for a learner's first minutes; false with
  a reason (`violence`, `war`, `terrorism`, `crime`, `disaster`, `death`, `abuse`, `self_harm`,
  `graphic`). **Grim stories are left out of first sessions and A1** (gentle pages), and served
  from A2 up. An unknown reason fails safe (`other`, still not gentle).
- **relevance** 0–1 — how interesting and easy to follow for a general international audience of
  learners. Below `classifier.minRelevance` (0.35) a story is not served.

A story that is not served is **expired at once** (`save_news_verdicts`), so no reader (feed,
source pages, list, level versions) ever sees it. A story the classifier has not judged yet is not
served unless `ranking.allowUnclassified` is switched on (the job runs every 10 minutes, so new
stories wait at most that long). The verdict lives on `originals` (`tone_ok`, `tone_reason`,
`relevance`, `page_kind`, `quality_ok`, `quality_reason`, `classified_at`, `classifier_version`);
0029's `original_tone_flags` reads `tone_ok` from it.

## 3. Ranking, freshness and variety

`news_candidates_v2` (re-created by 0034 with 0014's signature and columns) now:
- scores `0.6 × freshness + 0.4 × relevance` (+0.15 for an owner-approved outlet), freshness halving
  every 36 hours as before;
- serves at most **`topicCap` (2) stories per primary topic** in one request (followed outlets are
  exempt);
- takes judged stories only, never a blocked outlet, and on gentle requests (`gentleLevels` = A1,
  and every `starter` page) only `tone_ok` stories.
The feed passes these as optional request params (`newsQualityParams`), so the weights are config,
not SQL.

## 4. Images: the article's own preview image

**Choice:** the image the outlet itself published for link previews — `og:image` (or
`og:image:secure_url`), else `twitter:image`, else `<link rel="image_src">` — **hotlinked, never
copied or stored**, credited **"Image: <outlet>"** and linked to the article (`creditUrl`), shown only
on Okiri's own summary of that article, which links to it too.

**Why this is defensible** (not legal advice; the owner should confirm per market before launch):
- it is the image the publisher designates for third-party display of a shared link, exactly what
  every messenger, social network and search engine shows next to a link;
- hotlinking leaves the outlet in control: a removed or changed image disappears from Okiri too, and
  no copy of the outlet's work is kept (no stored thumbnails);
- **robots.txt is obeyed** for the article's path (the group for `OkiriBot`, else `*`; an unreachable
  robots file counts as "disallow"), with an honest user agent (`OkiriBot/1.0 (+https://okiri.app/bot)`),
  never a browser's;
- the page's own opt-out is respected: `noimageindex` or `max-image-preview:none` in a robots meta
  tag means no image;
- only the page's `<head>` is read (at most 256 KB), once per story — never the article text;
- the image must load **without a Referer**, as the app loads it, so hotlink protection is respected
  rather than worked around (a server that refuses `HEAD` gets a one-byte ranged `GET`);
- an image narrower than `CONFIG.images.minLeadWidth` (600 px), or not https, is not used.
When any check fails the card falls back to licensed stock by topic (Unsplash/Pexels, when a key is
set; their terms require hotlinking), else no image; the lookup is retried after 24 hours.
`news_ingest` no longer takes stock at insert time (`deferStock`), so the article's own image is
always tried first. On the wire the image keeps the existing shape (`news.image`, origin
`search_result`, licence `source`): the iOS card already renders it with its credit line.

## 5. Outlets: the owner's switches

Okiri approves **no outlet on its own**. The owner (and only the owner) fills:
- `news_sources.approved = true` (0020) or `NEWS_QUALITY_CONFIG.outlets.preferredDomains` /
  `CONFIG.security.newsOutlets.allowedDomains` — the outlet ranks a little higher and may be searched
  as a followed outlet;
- `news_sources.blocked = true` with `blocked_reason` (0034) or `outlets.blockedDomains` — the outlet's
  stories are never stored or served, even for a learner who follows it.

```sql
-- approve / block an outlet (service role, SQL editor):
update public.news_sources set approved = true where id = 'example.com';
insert into public.news_sources (id, name, blocked, blocked_reason, blocked_at)
values ('spam.example', 'Spam', true, 'content farm', now())
on conflict (id) do update set blocked = true, blocked_reason = excluded.blocked_reason, blocked_at = now();
```

This is also the store that task #43 ("vet the content, not a list of sources", owner decision of
8 December, night) will fill automatically with a cached per-domain verdict; the owner's block list
and overrides stay on top of it.

## 6. The headline sandwich's lines

For every live served story, discover piece and story, the job writes once, for everyone
(`original_lines`, 0034):
- `native_headline` per native language (`lines.natives`, English today): a neutral headline in
  Okiri's own words. A discover piece or story written in that language keeps Okiri's own headline
  (no model call); a news headline is always re-written (the outlet's headline is never passed off
  as Okiri's).
- `target_line` per target language (every configured feed language): ONE short A1 sentence
  (≤ 12 words) saying what the story is about.
Both are written from the sourced notes and checked like the level versions: not copied (longest
copied run, trigram share), no outlet name, no label or link, within their length and word caps,
one sentence for the target line, two attempts, then the faithfulness judge (every line, recorded
in `judge_verdicts`). A line that fails three times is given up. The feed reads the page's lines in
one query and sets `nativeHeadline` / `targetLine` on each article item (`withHeadlineLines`); items
without lines keep the fields absent, as the contract allows.

## 7. First-open seeding

Each run the job queues the **A1 and A2 shared level versions** of every live served story (A1 only
for `tone_ok` stories), discover piece and story, for every configured feed language, before any
learner asks (`first_open_seed_ids` → `queue_level_versions`); the `level_versions` job writes them.

**Packs.** A signed-out learner (guest) only ever reuses saved library items (H3/H4), so the first
core word packs must exist before first open. `pack_pregen` walks the first `packsPerBand` (12)
packs of bands 1–2 and, per native language, asks the library exactly as a guest would; only when
nothing fits does it generate the shared pack (same rule checks, every lemma taught, judged).
Re-running is cheap.

## 8. The French lexicon

The live `lemmas` table was empty because the load had never been run. Everything needed was in the
repo except the data itself: the source (Lexique 4.15, CC BY-SA 4.0, chosen and licence-checked in
`docs/vocabulary-frequency-plan.md` §1), the builder (`ios/tools/build_frequency_resource.py`) and the
loader (`backend/tools/lexicon/load_lexicon.sh`). `backend/tools/lexicon/seed_lexicon.sh fr` now does
it in one idempotent command: download the pinned archive into a scratch folder, refuse it unless its
SHA-256 matches the pin, build (licence check, the 4.15 repair, French normalisations, sanity checks,
syllables from `SyllNb`), skip when the version is already loaded, load in one transaction. Tested
end to end on a throwaway Postgres 17: 65,141 lemmas (500 each in bands 1 and 2), 181,223 forms,
coverage 0.88 at 1,000 lemmas; a second run changes nothing. No French is written by hand.

The core track serves as soon as the lexicon is loaded (it reads `lemmas` directly). Lexical
profiles (enrich, the feed's `lex`, the `lexicon` function) need
`CONFIG.languages.fr.lexiconVersion = 1` plus a deploy; that switch is left to the lead/owner
because enrich then re-profiles the pool within its Supadata cap (and `lexicon_test.ts` asserts the
shipped value is null).

## Kids impact

Reuse with stricter settings: Okiri Kids takes the same pipeline with `gentleLevels` covering every
level (only `tone_ok` news), a higher `minRelevance`, and its own outlet allowlist instead of open
vetting. The image rules are unchanged.

## Post-deploy (lead)

1. Apply 0034 (after 0029, 0030); deploy `news_quality`, `pack_pregen`, `feed`, `news_ingest`.
2. Judge the backlog and fetch images now: `POST /functions/v1/news_quality?wait=1` with
   `x-okiri-cron-secret` (repeat until `judged` is 0; 46 stories need about 12 classifier calls).
3. Load the lexicon: `DATABASE_URL=… bash backend/tools/lexicon/seed_lexicon.sh fr`.
4. Pre-generate packs: `POST /functions/v1/pack_pregen?wait=1` with
   `{"language":"fr","bands":[1,2],"packsPerBand":12,"natives":["en"]}` (repeat until `generated` is 0).
5. Let `level_versions` drain the seeded queue (every 10 minutes), or call it with `?wait=1`.
