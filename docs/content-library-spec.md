# The content library: collect once, derive many formats

Status: **spec for review, 8 December 2026.** Nothing here is deployed. It turns the owner's
principle of 8 December ("collect and normalise the content once, then derive many surface formats
from it") into a design the autonomous waves can build. Migration numbers and function names are
placeholders (`<NNNN_…>`, `<fn_…>`); the wave that builds a package picks them.

Evidence tags as elsewhere in `docs/`: **[V]** measured or read on 8 December 2026 while building
the catalogue manifests; **[V-doc]** taken from another Okiri document (named); **[I]** inferred or
estimated. Licence readings are not legal advice.

**Builds on, not repeated here:**
- `content-sources/by-language/README.md`: the 44-language plan, the ranked pipelines (§2) and the
  21-point legal checklist L1–L21 (§3).
- `read-and-library-spec.md`: licence tiers A/B/C/X (§6.2), the strict PD rule (§6.3), the level
  pipeline (§3), excerpts (§4), comics (§5), the RD packages (§12).
- `okiri-kids-spec.md`: kids content rules (§3.2, §4.3–4.4), the K waves (§6.3), the separate kids
  backend (§6.4).
- `content-sources/beyond-youtube.md` §5 and `open-archives.md` §3–4: rights flags, evidence rows,
  the media worker, takedown within 48 hours.
- `feed-engine-build-plan.md`: FeedItem v2 (Appendix A), the composer (FE-11), official items
  (task #35, migration `0023_official_items.sql`).
- `costs-and-pricing.md`: Supabase prices, TTS routing, LLM price profiles.
- **The manifests built with this spec:** `backend/seed/catalogue/` (one JSONL per collection,
  metadata only; its README has the counts and how to regenerate them).

---

## 0. Summary

| Question | Answer |
|---|---|
| What is it? | One durable library under every reading, listening, Kids, Rhymes & tales and marketing surface: **SOURCE → WORK → EDITION → ATOMS**, plus **derived assets** linked to the atoms they came from. |
| What is an atom? | The smallest reusable piece with its own provenance: a chapter, page, paragraph, line or verse, quote candidate, image with caption, audio span, comic panel (with bubbles). Every atom carries language, locator, licence tier, rights flags and a structured attribution. |
| What is derived? | Level versions, excerpts, quote and page cards, card renders, TTS audio, alignments, comic level text, kids cuts, marketing shorts. Each derived asset records the atom ids, the generator version and the checks it passed. |
| What is never stored? | Video media (embed only: metadata and player ids), anything tier X, NC or ND items, and anything not verified A/B at item level. |
| Where does it live? | Supabase Postgres for metadata and text atoms of activated works; Supabase Storage for normalised edition text (compressed), images and audio. Year one is ~25–75 GB, **inside the Pro plan's included 100 GB**; audio egress is the cost to watch (≈ $1.50–4.50 a month at 1,000 daily listeners) [I, §3.6]. |
| What runs it? | Idempotent, resumable ingest jobs: Edge Functions for discovery, rights and small fetches; the media worker for archives, EPUB, images and audio. Per-host politeness with Retry-After; a checkpoint row per job. |
| What does a takedown do? | Withdraws the source item and, through the lineage table, **every derived asset**: cards, TTS, level versions, renders, feed items, Kids copies, official items. 48-hour target; content hash blocklisted so re-ingest cannot bring it back. |
| Storefronts? | Availability is computed per storefront from the rights record (Spain life + 80, Mexico life + 100, France war extensions…). An unknown storefront gets the most restrictive answer. |
| Catalogue today | 13 manifests, metadata only, about 72,000 rows covering 40 of the 44 launch languages (§3.4; exact counts in the catalogue README). |
| Build | 9 packages, LB-0 to LB-8, about 30–40 engineering days, replacing RD-1/RD-2's storage half and feeding RD, K1 and the feed (§11). |

---

## 1. Principle and scope

**Owner, 8 December 2026:** collect and normalise the content once, then derive many surface
formats from it. A Perrault tale fetched once becomes a book page, a levelled chapter, a quote card,
a read-along snippet, a rhyme card, a Kids picture page and a Rhymes & tales short, all credited
from the same rights record and all withdrawn together if that record changes.

Rules that follow from it:
1. **One rights decision per edition**, made at ingest by code (§6.2), inherited by every atom and
   every derivative. No surface re-decides rights; surfaces only read flags.
2. **No surface fetches from a source.** Feed, Read, Kids, Rhymes & tales and marketing read the
   library. Only ingest jobs talk to the outside world.
3. **Derivatives are cheap to rebuild and cheap to delete.** Lineage is stored as rows, not
   inferred, so a withdrawal or a generator upgrade finds every affected asset with one query.
4. **Text Okiri shows comes only from source atoms, checked level versions, cuts of either, or
   checked generation** (`read-and-library-spec.md` §3.4). The library enforces this by giving
   every target-language string an `origin`.
5. **Video stays embed-only.** The library stores video metadata (platform, id, channel, duration,
   captions availability, rights notes) so cards can reference it; it never stores the media. The
   exception already decided elsewhere (open-archives `ok:` clips) keeps its own pipeline and R2
   storage.

Out of scope: user data (My books, progress and bookmarks stay in the RD user tables), news
ingest (the news pipeline keeps its own tables; CC BY news can be mirrored as a library source
later, §7), and YouTube discovery.

---

## 2. The object model

```
lib_sources        one per collection (Gutenberg, Aozora, ASb, LibriVox, Okiri recordings…)
 └─ lib_works      the abstract work (Perrault, "Le Petit Chaperon rouge", first published 1697)
     └─ lib_editions   one per source item = the thing we can actually fetch (+ rights record)
         ├─ blob: normalised full text / page images / audio files (Storage, content-addressed)
         └─ lib_atoms  chapter · page · paragraph · line · quote · image · audio_span · panel
               └─ lib_derivatives  level_version · excerpt · card_render · tts · alignment ·
                                    bubble_levels · kids_cut · marketing_short
                    (lineage rows: derivative ← atoms, derivative ← derivative)
```

### 2.1 Source

A collection with one adapter: `id` (`gutenberg`, `aozora`, `asb`, `gsb`, `librivox`, `wl`,
`dbnl`, `kalliope`, `hindawi`, `standard_ebooks`, `wikisource_<lang>`, `pepper_carrot`,
`okiri_recordings`…), terms URL and snapshot hash, the **default tier** from
`backend/seed/content_seeds/texts.json`, the host politeness policy (§6.3), a kill switch (remote
config, FE-19) and `rechecked_at`. A source with default tier X cannot be created: the insert
check refuses it.

### 2.2 Work

The abstract work, used for dedup and for "same story, other languages". `work_key` is a stable
slug from the first creator's surname, the normalised original title and the original language,
plus external ids where known (Wikidata QID, Gutenberg id, LibriVox project, ASb story id, the
Global Storybooks source story). A translated ASb story and its 30 translations share one work;
each language is an edition.

### 2.3 Edition and its rights record

The unit we fetch and the unit rights attach to: a given source item in a given language, with
its creators (author, translator, illustrator, editor, narrator, each with a death year where
known), first publication year and country, the licence string as read, the tier, the rights
flags (`may_show_text`, `may_rewrite`, `may_ai`, `may_tts`, `may_cache`, `share_alike`), the rule
that passed (`strict_pd`, `cc_by`, `cc_by_sa`, `cc0`, `permission`), the evidence (page snapshot
hash, licence text, fetched-at, checked-by: `code` or a person), and the storefront blocks.

An edition is **immutable by content**: the normalised text and media are stored under their
sha256. A re-fetch that yields a different hash makes a new `edition_version`; atoms and
derivatives of the old version stay valid until the new one is atomised and the old is retired
(§5).

### 2.4 Atoms

| Atom kind | Locator | Text / payload | Typical source |
|---|---|---|---|
| `chapter` | chapter number, title | title only (its children carry text) | books |
| `page` | page number; image key | text lines on the page | storybooks, comics, scans |
| `paragraph` | chapter, paragraph number; char span in the edition blob | 1–4 sentences (the Read spec's *segment*) | prose |
| `line` | stanza, line number | one verse line or one proverb | poems, rhymes, pantun, chengyu |
| `quote` | paragraph range + char span | 1–3 sentences, ≤ 30 words, verbatim | selected from paragraphs (§7) |
| `image` | page or figure number; image key; caption | caption text (from the source, never generated) | storybooks, illustrated editions, Commons |
| `audio_span` | audio key; start and end ms | transcript or the aligned text atom ids | LibriVox, Global Storybooks, Wolne Lektury, Okiri recordings |
| `panel` | page, panel index, rect 0–1, reading order | bubbles `[{rect, speaker, type, text_source}]` | comics |

Every atom row carries: `edition_id`, `edition_version`, `kind`, `seq` (order within the
parent), `parent_atom_id`, `language`, `text` (nullable), `media_key` (nullable), `tier` (equal to
the edition's, or **narrower**: an illustration with its own licence, L5), `flags` (copied from
the edition, narrowed where needed), `attribution` (structured, §2.6), `content_hash`, `lex`
(lexical profile, FE-5), `topics`, `safety` (never-auto and period-prejudice flags),
`audience` (`adult`, `all`, `kids`) and `status`.

### 2.5 Derived assets

| Derivative kind | Made from | Stored as | Shared by |
|---|---|---|---|
| `level_version` | paragraphs of a chapter (or the lines of a poem, or a storybook page) | text in Postgres, per (atom range, level) | everyone at that level |
| `excerpt` | a paragraph or line range + its level versions | spans (cuts) per level | feed cards |
| `card_render` | an excerpt / quote / image atom + a template | PNG/WebP in Storage | share sheet, marketing, site pins |
| `tts` | a level version or source atoms | AAC in Storage + word timings | every listener of that text |
| `alignment` | an `audio_span` + text atoms | timings JSON | read-along |
| `bubble_levels` | a panel's bubbles | text per level | comic cards |
| `kids_cut` | atoms or derivatives that passed the kids judge | a copy record for the kids backend | Okiri Kids |
| `marketing_short` | a rhyme or tale's atoms + Okiri's own performance | a published video (YouTube) → `official_items` row | social accounts and the feed |
| `gloss_pack` | a span's lemmas | lemma ids and glosses (native language) | tap-to-learn, packs |

Each derivative row records `kind`, `language`, `level` (nullable), the **generator version**
(`prompt_version`, `checker_version`, `template_version`, `voice_id` for TTS; never a model name
in stored config), `checks` (deterministic results), `judged` (judge verdict ids), `cost_micro_usd`,
`status` (`queued`, `ready`, `failed`, `superseded`, `withdrawn`) and its lineage rows.

### 2.6 Attribution is data

The credit line is built at render time from structured fields: title, creators with roles,
year, source name (never "Project Gutenberg" in the product, L10), licence and the change note
("Adapted for learners by Okiri"). No model writes an attribution. CC BY-SA derivatives carry the
share-alike licence and are excluded from marketing compositions (`read-and-library-spec.md`
§6.2).

---

## 3. What to fetch, and when

### 3.1 Three tiers of presence

| Presence | What is stored | When |
|---|---|---|
| **Catalogued** | The manifest row only: ids, title, creators, years, licence as listed, tier guess, strict-rule result, formats | Now: `backend/seed/catalogue/`, loaded into `lib_editions` with `status = 'catalogued'` |
| **Fetched** | The normalised edition blob (text, page images, audio files) and the rights record | Only after the per-item rights gate passes (§6.2) and the edition is selected (§3.2) |
| **Activated** | Atoms in Postgres, lex, topics, safety, excerpt candidates | When a surface needs the work: a starter shelf, a K1 batch, a Rhymes & tales piece, a learner opening a vetted book |

### 3.2 The fetch rule

| Licence certainty at item level | Size | Decision |
|---|---|---|
| Tier A/B **verified per item** (strict rule `true`, or per-item CC BY / BY-SA read from the item) | text (< 2 MB) | **Fetch in full now** (first runs, §8.4) |
| Verified per item | images or audio of a selected work | **Fetch with the work** when it is activated; storybooks fetch page images with the text |
| Verified per item | large audio (LibriVox books, > 50 MB) | **On demand**: when the text edition is activated and matched (Read §7) |
| Strict rule `unknown` (a creator's death year or first-publication year missing) | any | **Catalogue only.** A resolver job looks up the missing years (Wikidata, the source's own record); the row moves to verified or refused |
| Strict rule `false` but PD-US or PD at home | any | **Catalogue only**, with the year it passes; the 1 January job re-runs the rule |
| Collection default A/B but item not yet read (ASb books whose back cover was not read, Let's Read, Bloom, StoryWeaver) | any | **Catalogue only** until the item's licence is read |
| Tier C (Pepper&Carrot) | SVG + text layers | Fetch verbatim for the comic card after the courtesy reply; `may_ai = false` blocks every AI derivative by code |
| Tier X, NC, ND, no licence, uploader claims | — | **Never fetched.** The manifest builders already drop them; the rights gate refuses them again |

Never bulk-copy anything not verified tier A or B at item level. A collection's default tier is a
hint for the order of work, never permission.

### 3.3 Sizes [I]

| Content | Unit size | Starter volume | Raw total |
|---|---|---|---|
| Normalised text, Latin script | ~300 KB a novel, ~30 KB a short story; ~3× smaller gzipped | 6,000 editions in the first year | ~1 GB raw, ~0.35 GB in Storage |
| Text atoms in Postgres (activated works only) | raw text × ~2.5 with indexes, lex and jsonb | 1,500 activated works | ~1 GB |
| Storybook page images (WebP, 1,200 px) | ~120 KB a page, ~12 pages a book | 4,000 books (ASb CC BY + Global Storybooks); **ASb translations share illustrations**, so ~1,500 unique image sets | ~2 GB |
| Storybook and recorded audio (AAC 64 kbps) | ~0.5 MB a minute | 1,000 stories × 3 min | ~1.5 GB |
| LibriVox chapters (re-encoded AAC 48 kbps) | ~21 MB an hour | 300 matched books × 8 h | ~50 GB |
| TTS of level versions and snippets | ~0.4 MB a minute | grows with listening | ~10 GB in year one |
| Card renders | ~150 KB | 50,000 | ~7.5 GB |

### 3.4 What the manifests hold today

Built on 8 December 2026 from public catalogues (exact URLs in the catalogue README). Metadata
only. Counts are rows kept after the filters stated there.

| Manifest | Rows | Languages | Filter |
|---|---|---|---|
| `aozora_bunko.jsonl` | 4,449 | ja | Work flag "no copyright" **and** every person on the work died by 1955 **and** first appearance (or an edition year, as an upper bound) by 1930 |
| `project_gutenberg.jsonl` | 16,064 | 24 launch languages besides English | Type Text; all rows, strict result per row |
| `project_gutenberg_en.jsonl` | 13,638 | en | Strict `true` and (literature LoCC P* or a children's shelf) |
| `standard_ebooks.jsonl` | 1,551 | en | All; death years matched from Gutenberg records (581 strict `true`) |
| `librivox.jsonl` / `librivox_en.jsonl` | 2,516 / 12,704 | 26 / en | All non-English projects; English strict `true` only |
| `dbnl_pd.jsonl` | 7,447 | nl | DBNL's own PD list |
| `hindawi.jsonl` | 1,745 | ar | The Gothenburg corpus (PD or CC BY 4.0 per colophon) |
| `wolne_lektury.jsonl` | 7,693 (1,703 with audio) | pl | The API catalogue with author death years (translators not listed: `unknown`) |
| `kb_adl.jsonl` | 253 | da | KB's Public Domain Mark dataset (metadata CSV only) |
| `african_storybook.jsonl` | see the README (the back-cover run was still going; the survey measured 1,587 CC BY in these languages) | sw zu am af ha so tw ln pcm kea | Back cover read per book; CC BY only (NC and unlabelled refused) |
| `global_storybooks.jsonl` | 326 | ht jam sw so am af fr es pl el zu pcm tw ha | Story page read; CC BY only (121 NC refused) |
| `kalliope.jsonl` | 1,149 | da nb sv | Work-level rows of poets who died by 1955 |

Not catalogued, with the reason: StoryWeaver (its search endpoint is for counts only and carries no
per-item licence; wait for the partner export, outreach #4), Let's Read and Bloom (JavaScript
sites; ask for exports), Wikisource (too large to list; the adapter discovers per work through the
API, L21), 공유마당 (needs an API key from data.go.kr).

### 3.5 Storage choice

- **Supabase Postgres:** sources, works, editions, rights records, atoms of activated works,
  derivatives' text, lineage, jobs. The Pro plan includes 8 GB of database; the library's year-one
  share is about 2–3 GB [I].
- **Supabase Storage:** three buckets, all keyed by content hash.
  - `lib-editions` (private): normalised edition blobs, gzipped. Never served to clients.
  - `lib-media` (public read behind the CDN): page images, illustrations, storybook and LibriVox
    audio, TTS files, timings.
  - `lib-renders` (public read): card renders.
- **Keys, not URLs**, are stored (`media_key`), so hot media can move to R2 behind the same keys
  if egress grows (owner decision 3). `open-archives.md` §3.3 already shows video must not go out
  through Supabase egress; audio and images are smaller but the same rule applies at scale.

### 3.6 Cost of storage [V-doc `costs-and-pricing.md` §3]

Supabase Pro: 100 GB of Storage included, then $0.0213 per GB-month; 250 GB egress included, then
$0.09 per GB uncached and $0.03 cached; database $0.125 per GB over 8 GB.

| Year-one library | Size | Monthly |
|---|---|---|
| Editions, images, story audio, renders, TTS | ~25 GB | inside the included 100 GB |
| With 300 LibriVox books | ~75 GB | still inside the included 100 GB |
| At 200 GB | 200 GB | ≈ $2.10 over the included storage |
| Database share | ~3 GB | inside the included 8 GB |
| Egress: a listener streams 20 min of audio a day (~10 MB) | 1,000 daily listeners ≈ 300 GB a month | ≈ $1.50–4.50 a month over the included 250 GB; at 10,000 listeners ≈ $80–250, the point to move audio to R2 |

---

## 4. Dedup

| Level | Key | Action |
|---|---|---|
| Work | `work_key` + external ids (Wikidata, ASb source story, the LibriVox `url_text_source`) | Editions of the same work across sources and languages attach to one work |
| Edition | sha256 of the normalised text (NFC, whitespace folded, boilerplate removed) | Identical text from two sources: keep one blob, two provenance rows |
| Near-duplicate edition | MinHash of 5-word shingles, Jaccard ≥ 0.9 | Same text, different transcriptions (Gutenberg, Standard Ebooks, Wikisource): pick the preferred edition per §4.1, keep the others catalogued |
| Image | perceptual hash (pHash, Hamming ≤ 6) | ASb and Global Storybooks translations reuse the same illustrations: one stored image, many `image` atoms (one per language edition, each with its caption) |
| Audio | sha256 of the file | LibriVox chapters reused across projects |
| Derivative | (kind, atom range, level, generator version) | Never written twice; a request for an existing one returns it |

### 4.1 Preferred edition per work and language

1. Tier A over tier B (an identical Gutenberg text beats the CC BY-SA Wikisource transcription).
2. Proofread and validated editions: Standard Ebooks > DBNL > Aozora > Gutenberg > Wikisource
   proofread pages > OCR.
3. The PD first edition over any modernised edition (L6). Okiri writes its own modern-spelling
   level versions.
4. An edition with aligned audio available (LibriVox source match) wins a tie.

---

## 5. Versioning

- **Editions** are content-addressed. A changed blob makes `edition_version + 1`; the old
  version's atoms stay readable until the new version is atomised and its derivatives are mapped.
- **Atom mapping between versions:** paragraphs are matched by text hash, then by fuzzy match
  within the same chapter. Derivatives of unmatched atoms are marked `superseded` and regenerated
  on demand.
- **Generator versions:** every derivative stores its `prompt_version`, `checker_version`,
  `template_version` and TTS `voice_id`. Raising a version does not rewrite the library: new
  requests use the new version, old derivatives stay `ready` until a backfill job (capped by the
  daily budget) replaces the most-used ones.
- **Lexicon versions:** `lex` stores `lexicon_version`; a lexicon change re-profiles atoms in a
  background job (cheap, deterministic).
- **Rights versions:** a rights record is never edited in place. A re-check writes a new record;
  the edition points to the newest. History is kept for audit.

---

## 6. Rights enforcement, storefronts and withdrawal

### 6.1 The rights gate

One pure module (`_shared/<library_rights>.ts`) used by every adapter and re-run by the yearly
job. Input: the edition's rights facts. Output: tier, flags, rule, storefront blocks, or a refusal
with a reason code. It implements the strict rule (died ≤ 1955 and first published ≤ 1930 in
2026; both move every 1 January) and the checklist below.

### 6.2 The 21-point checklist in code

| Check | Stage | How the library enforces it |
|---|---|---|
| L1 strict global rule | rights gate | `strict_pd` rule needs every creator's death year and the first-publication year; a missing year is `unknown` → catalogue only |
| L2 storefront blocks | rights gate | `storefront_blocks` computed: ES for deaths 1946–1955; MX for deaths after 1925 (literal life + 100, lawyer may narrow); FR war extensions and RU wartime +4 from a curated list |
| L3 shorter national terms | rights gate | Never unlock globally; `pd_at_home` is stored as a fact for owner decision 5 |
| L4 US 1930 cut-off | rights gate | First publication > 1930 fails the strict rule |
| L5 illustrations separate | atomiser | `image` atoms get their own tier from the illustrator's death year; text-only editions keep `image` atoms out |
| L6 modernised editions | adapter | Source allowlists of edition types; editor and modern-introduction detection; front matter after 1930 dropped |
| L7 translations | rights gate | A translator without a death year makes the edition `unknown` |
| L8 NC/ND per item | adapter + gate | Per-item licence string required for mixed collections; NC, ND, none → refused |
| L9 restrictive portals | source registry | Tier X sources cannot be created |
| L10 Gutenberg | normaliser + renderer | Header and footer stripped; the name never appears in product strings (a renderer test) |
| L11 Pepper&Carrot | flags | `may_rewrite = may_ai = false`; derivative kinds that need AI refuse at enqueue |
| L12 government works | source registry | KOGL 1 text only; US-government items flagged `pd_us_only` |
| L13 scan licence tags | adapter | The scan's own licence is read; NC scans refused, use another scan |
| L14 permission items | rights gate | `rule = permission` needs the stored permission text and URL; re-checked before release |
| L15–L16 broadcasters, YouTube | not library | Video is metadata only; no broadcaster media is stored |
| L17 Russian state entities | source registry | Never a library source |
| L18 VOA | adapter | Only items "produced exclusively" by VOA; wire credits refused (the archive pipeline) |
| L19 period prejudice | activation | A human check before a work is activated; excerpts never from flagged passages |
| L20 songs and tunes | rhyme intake | Only the PD printed text from a cited edition; Okiri's own performance; tune copyright noted |
| L21 Wikimedia APIs | host policy | Bot User-Agent, 1 request a second, backoff, cache (§8.3) |

### 6.3 Per-storefront availability

The device sends its App Store storefront (StoreKit's storefront country code) with content
requests. Content functions drop atoms and derivatives whose edition lists that storefront in
`storefront_blocks`. An absent or unknown storefront gets the union of all blocks. Marketing uses
the union too: a short is published worldwide, so a blocked work never becomes a marketing short.

### 6.4 Withdrawal and takedown

A withdrawal is a row (`lib_withdrawals`: scope `source | work | edition | atom`, reason
`complaint | licence_change | rights_error | owner | safety`, opened, closed, evidence) and one
job, `<fn_library_withdraw>`:
1. Marks the scope `withdrawn` and every atom under it.
2. Walks the lineage table to every derivative, at any depth, and marks it `withdrawn`.
3. Deletes their Storage objects (media, renders, TTS, timings); removes feed candidates; sets
   `official_items.status = 'withdrawn'` for any marketing short built on them (the publisher then
   unpublishes on the platforms through its own guard).
4. Queues the kids backend's copy for deletion (the kids export reads withdrawals first).
5. Adds the content hashes to `lib_blocklist`, so a re-ingest cannot bring them back.
6. Logs the run with counts. Target: complete within 48 hours of a valid report; the job itself
   runs in minutes.

A licence change found by the monthly source re-check (a story turning NC, a page taken down)
opens a withdrawal automatically. The yearly rule re-run only adds works; it never withdraws.

---

## 7. The transformation catalogue

Every surface format is a recipe: input atoms, generation and check steps, cost, and the
composer kind it maps to. Recipes only read flags; a recipe that needs AI refuses atoms with
`may_ai = false`, one that rewrites refuses `may_rewrite = false`, one that speaks refuses
`may_tts = false`.

### 7.1 The formats

| Format | Input atoms | Generation and checks | Cost per unit [I] | Surface / composer kind |
|---|---|---|---|---|
| **Quote card** | 1–3 `line` or a `quote` atom (verbatim); optional "Easier:" line from the paragraph's A1–A2 level version | Quote selection (hook, self-contained, fame) from the chapter analysis; safety and spoiler gates; never re-worded; template render | Selection ≈ $0.0005 a candidate; render ≈ $0 (CPU) | Feed `excerpt`, subtype `quote` (Read §1.1) |
| **Page card** (passage) | 1–6 `paragraph` atoms; their level versions | Excerpt scoring (Read §4.1); span rewrite per level with the faithfulness and language judges; lex per level | ≈ $0.001 an excerpt for four levels | Feed `excerpt`, subtype `passage` |
| **Image-with-caption card** | 1 `image` atom + its caption (source text only) + optional 1–2 `line`/`paragraph` atoms | The image's own tier checked (L5); caption verbatim or a level version; crop to 4:5 with a safe-area check; no generated captions | ≈ $0 + storage | Feed `excerpt`, subtype `picture` (new subtype; LB-0 adds the rule that clients skip an unknown subtype, as they skip an unknown kind) |
| **Read-along snippet** (audio snippet) | `paragraph` atoms + an `alignment` over an `audio_span`, or a `tts` derivative | Alignment confidence ≥ threshold; LibriVox preamble dropped; native narrator preferred; else cached TTS of the level version | Alignment ≈ $0 (CPU); TTS ≈ $0.002–0.005 a snippet once, shared | Feed `excerpt`, subtype `readAlong` |
| **Comic strip** | 2–6 `panel` atoms with bubbles | Bubble text from the source (SVG layers, transcriptions); `bubble_levels` only where `may_rewrite`; panel crops from the page image | ≈ $0.0003 a bubble level set | Feed `comic` (Read §5) |
| **Rhyme card** | The `line` atoms of a rhyme, proverb, pantun or chengyu; Okiri's own recording as an `audio_span` | Text from a cited PD edition only (L20); a literal gloss line per line (native language, checked generation); two independent target-language reviews | Gloss ≈ $0.0005; recording: owner's budget | Feed `excerpt`, subtype `rhyme` (new subtype); Kids rhyme page |
| **Book page** | The work, the preferred edition, chapter atoms, quotes | Native-language premise and A1 target line (checked generation, stored once per native language); cover from an `image` atom or a typographic cover | ≈ $0.002 a book a native language | Read book page (RD-6); smart search `book` rows |
| **Levelled chapter** | All `paragraph` atoms of a chapter | Read §3: bible, chapter analysis, segment-batch rewrite, deterministic checks, two judges, lex | ≈ $0.006–0.015 a chapter-level | Read reader (RD-7), not a feed card |
| **Kids picture page** | A storybook `page` atom (image + 1–2 lines) or a rhyme's lines + an illustration | Kids suitability judge (topic allowlist, no fear, violence, romance, brands); adult human check (Kids D6); "Read to me" audio from the story's CC BY audio or TTS | Judge ≈ $0.0003 a page; human check is the cost | Okiri Kids storybook player (K1 content, K3 player), through the kids export (§10.2) |
| **Marketing short** | A rhyme or tale's atoms (or a quote, or a storybook's pages) + Okiri's performance | The `social-rhyme` / `social-story` pipelines, their checks (`social-checks`), publication; only tier A, never share-alike, never a storefront-blocked work | The marketing pipeline's own cost | YouTube upload → `official_items` (0023) → feed `short` from the Okiri Stories account |
| **News line** (later) | A CC BY or PD news article mirrored as a source (Global Voices, VOA) | The existing news rewrite and guard; the original shown with credit and change note (licence tier `cc_by`) | as news today | Feed `news` (existing kind) |
| **Gloss and word pack** | Lemmas of an excerpt's span | Lexicon lookup only; a pack drill for "Words from your book" | ≈ $0 | Learning slot packs (FE-13) |

### 7.2 Common steps

1. **Select:** the atoms come from an activated work; spans never cross a chapter or a story.
2. **Gate:** flags, storefront, audience and safety checked before any generation is queued.
3. **Generate** (only where the recipe needs it), with the shared caps and ledger kinds of the
   Read spec (§3.6): one version per (atom range, level, generator version), shared by everyone.
4. **Check:** deterministic checks first, then the judges; Kids recipes add the kids judge and the
   human check.
5. **Store and link:** the derivative row, its lineage rows, its Storage object if any.
6. **Publish:** a feed candidate row (or a Read or Kids row) pointing at the derivative; item ids
   `book:<excerptId>:<level>` and `comic:<stripId>:<level>` (Read §2), plus
   `pic:<excerptId>:<level>` and `rhyme:<excerptId>:<level>` for the two new subtypes.

### 7.3 Composer mapping

| Wire kind / subtype | Old clients | Composer rule |
|---|---|---|
| `excerpt` / `passage`, `quote`, `readAlong`, `story` | skip unknown kinds (contract rule) | Read §8.3 share and spacing (`feedReadShare*`, `feedReadSpacing`) |
| `excerpt` / `picture`, `rhyme` (new) | skip | Count as reading cards; at most 1 rhyme card in 24 content cards until affinity is known |
| `comic` | skip | `feedComicSpacing` |
| `short` from the Okiri Stories account | already supported | Task #35 official share caps |
| `news` | already supported | unchanged |

---

## 8. Ingest pipelines

### 8.1 Stages

| # | Stage | Runs on | Idempotency key | Output |
|---|---|---|---|---|
| 1 | **Load manifests** | Edge Function (manual or weekly) | (source, source item id) | `lib_editions` rows with `status = 'catalogued'`; upsert, never deletes |
| 2 | **Resolve** missing years | Edge Function, 1 request a second to Wikidata | edition id + resolver version | Creator death years and first-publication years filled; the rights gate re-run |
| 3 | **Rights gate** | Edge Function (pure module) | edition id + rights-rule version | A rights record; `status` → `cleared` or `refused` (with the reason code) |
| 4 | **Fetch** | Edge Function for single files < 5 MB; the media worker for zips, EPUB, scans, audio | edition id + source URL + ETag/Last-Modified | The raw file in a private staging bucket (deleted after normalising) |
| 5 | **Normalise** | Media worker | sha256 of the raw file | The edition blob (UTF-8 NFC, boilerplate stripped, ruby kept as data, page images as WebP) under its content hash |
| 6 | **Atomise** | Media worker | (edition version, atomiser version) | `lib_atoms` rows; chapter detection, segmentation (wave 6 plug-ins for non-Latin scripts), images with captions, audio spans |
| 7 | **Enrich** | Edge Function or worker | (atom hash, lexicon version) | `lex`, topics, safety flags, period-prejudice flags, excerpt and quote candidates |
| 8 | **Activate** | Owner or reviewer page, or a rule (K1 batch, starter shelf) | edition id | `status = 'active'`; the human L19 check is recorded here |
| 9 | **Derive** | `<fn_library_derive>` cron (every 10 minutes) | (kind, atom range, level, generator version) | Derivatives within the daily caps and the ledger |
| 10 | **Publish** | Edge Function | derivative id | Feed, Read and Kids candidate rows |

Every stage is a pure step over rows: running it twice changes nothing.

### 8.2 Jobs and checkpoints

- `lib_jobs`: one row per run of an adapter or stage (`job_key`, `stage`, `source_id`, `cursor`
  jsonb, `leased_until`, `heartbeat_at`, `attempts`, `status`, counts, `last_error`).
- A worker **leases** a job (`update … where leased_until < now() returning`), heartbeats every
  30 s, and **writes the cursor after every batch** (a page of a listing, 50 editions, one zip).
  A stopped run is picked up by the next lease from the last cursor.
- Batches are small (≤ 50 items or ≤ 60 s of work) so an Edge Function never runs into its time
  limit, and a session or machine that stops loses at most one batch.
- Items that fail three times go to `lib_dead_letter` with the error; they never block the cursor.
- The manifest builders of `backend/seed/catalogue/` follow the same pattern on a laptop: every
  fetched page is cached as a file and every builder re-runs from the cache.

### 8.3 Politeness

- One `lib_host_policy` row per host: requests per second, burst, `robots` notes, the User-Agent,
  and `blocked_until`. A shared token bucket in Postgres serialises requests per host across jobs.
- **429 and 503:** honour `Retry-After` (seconds or a date); without it, back off 10 s, 20 s, 40 s…
  capped at 15 minutes; after five in a row, set `blocked_until` an hour ahead and record it.
- A 403 or a bot wall stops that source's job and records `blocked` for a human; never rotate
  agents or addresses to get around it.
- Conditional requests (ETag, If-Modified-Since) on re-checks.
- Defaults: Wikimedia 1 a second with a bot User-Agent (L21); African Storybook 1 every 1.3 s (no
  official API: ask Saide first, outreach #2); Gutenberg through its mirror or cache files, never
  by crawling the website (its robot policy); LibriVox pages of 500 with 2 s between them;
  Wolne Lektury and Kalliope about 1 a second.

### 8.4 The order of runs

| Run | What | Why first |
|---|---|---|
| **1. Storybooks for K1 and the thinnest languages** | Global Storybooks (CC BY stories: text, images, audio in sw, so, am) and African Storybook CC BY books for the 11 African and Creole languages + af | Small (a few GB), item licences already read, feeds K1's "50 stories per language", the storybook card (RD-13) and the languages with nothing else |
| **2. Strict-rule text for the starter shelves** | Aozora strict (4,449), DBNL strict (4,393), Standard Ebooks strict, Gutenberg strict for fr, de, es, it, pt, nl, fi, sv, da, hu, el, zh; Wolne Lektury where the author died by 1955 | Text only (≈ 1 GB raw); unblocks RD-2/RD-3 and the French pilot; Japanese waits for wave 6 to activate but can be fetched now |
| **3. Hindawi children's and literature, Kalliope, LibriVox matching** | Hindawi (167 children's stories first), Kalliope poems for Rhymes & tales and quote cards, LibriVox project ↔ edition matching (metadata only; audio fetched when a book is activated) | Arabic's best source; poems feed quote and rhyme cards cheaply; audio matching prepares RD-8 without downloading hours of audio |

Then: Wikisource per language (discovery by category, proofread pages only), Pepper&Carrot after
the courtesy reply, comics (RD-9), and the `unknown` resolver backlog.

---

## 9. Data model

Migration `<NNNN_content_library>`, additive. **All tables: RLS on, no policies, service role
only** (like `official_items`). Clients never read library tables; they read content functions
that apply storefront, audience and status filters.

| Table | Key columns | Indexes |
|---|---|---|
| `lib_sources` | `id` text PK, `name`, `kind` (`text`, `storybook`, `audio`, `comic`, `poems`, `recordings`), `default_tier` check in (A, B, C), `terms_url`, `terms_hash`, `host`, `enabled`, `rechecked_at` | — |
| `lib_works` | `id` uuid PK, `work_key` unique, `original_language`, `title`, `creators` jsonb, `first_published`, `external_ids` jsonb | `work_key`; GIN on `external_ids` |
| `lib_editions` | `id` uuid PK, `source_id`, `source_item_id`, unique (`source_id`, `source_item_id`), `work_id`, `language`, `title`, `creators` jsonb `[{name, role, died}]`, `first_published`, `formats`, `status` (`catalogued`, `cleared`, `refused`, `fetched`, `active`, `withdrawn`), `refusal_code`, `edition_version`, `blob_key`, `blob_sha256`, `rights_id`, `strict_pd_pass`, `audience`, `kids_guess`, `manifest_row` jsonb | (`language`, `status`); `work_id`; `blob_sha256` |
| `lib_rights` | `id` uuid PK, `edition_id`, `version`, `licence`, `tier`, `rule`, `flags` jsonb, `storefront_blocks` text[], `evidence` jsonb (URL, snapshot hash, licence text, fetched-at), `checked_by`, `checked_at`, `rule_version` | (`edition_id`, `version` desc) |
| `lib_atoms` | `id` bigint PK, `edition_id`, `edition_version`, `kind`, `seq`, `parent_atom_id`, `locator` jsonb, `language`, `text`, `media_key`, `tier`, `flags`, `attribution` jsonb, `content_hash`, `lex` jsonb, `lexicon_version`, `topics` jsonb, `safety` jsonb, `audience`, `status` | (`edition_id`, `edition_version`, `kind`, `seq`); `content_hash`; partial on `status = 'active'` by `language`, `kind` |
| `lib_derivatives` | `id` uuid PK, `kind`, `language`, `level`, `recipe` (§7), `generator` jsonb (`prompt_version`, `checker_version`, `template_version`, `voice_id`), `payload` jsonb (text, spans, timings, gloss), `media_key`, `checks`, `judged`, `cost_micro_usd`, `status`, unique (`kind`, `atom_from`, `atom_to`, `level`, `generator_hash`) | (`kind`, `language`, `level`, `status`) |
| `lib_lineage` | (`derivative_id`, `input_type` `atom|derivative`, `input_id`) PK | `input_id` (the withdrawal walk) |
| `lib_media` | `key` PK (sha256 + extension), `bucket`, `bytes`, `mime`, `width`, `height`, `duration_ms`, `phash`, `ref_count` | `phash` |
| `lib_jobs`, `lib_dead_letter`, `lib_host_policy` | §8.2–8.3 | (`stage`, `status`, `leased_until`) |
| `lib_withdrawals`, `lib_blocklist` | §6.4 | `content_hash` |

Size guards: `text` ≤ 8 KB per atom; `payload` ≤ 64 KB (checked with `pg_column_size`); blobs never
in Postgres.

**Read's tables.** RD-1's `books`, `book_segments`, `book_level_versions`, `book_excerpts`,
`book_audio` and `comic_pages` become views (or thin tables keyed to library ids) over
`lib_editions`, `lib_atoms` and `lib_derivatives`, so RD-3 to RD-9 keep their contracts while the
storage is shared. The user tables (`user_books`, `user_reading_progress`, `user_bookmarks`,
`book_usage`) stay as the Read spec defines them.

**Account deletion is unaffected.** No library table holds a user id, an install id or free text
from a user. `delete_user_data` and `user_data_coverage()` need no change; the RD user tables are
covered by RD-1 as specified. A learner's "report a problem" goes through the existing report
route; the withdrawal row stores the reason, not the reporter.

---

## 10. Who consumes the library

### 10.1 Read (RD packages)

- RD-1 builds on LB-1's schema instead of its own catalogue tables (§9); its rights rule is LB-1's
  rights gate.
- RD-2's ingest becomes the LB-3 adapters plus the LB-4 normaliser and atomiser.
- RD-3 (levels), RD-4 (excerpts), RD-8 (audio), RD-9 (comics) and RD-13 (storybooks) write
  `lib_derivatives` with lineage; their item ids and wire types do not change.
- RD-10 smart search reads `lib_editions` where `status = 'active'`; "Not in Okiri yet: suggest
  it" looks up the catalogue and queues the rights gate for a matching `catalogued` row.

### 10.2 Okiri Kids (K waves)

- K1 content draws on activated storybooks and rhymes with `audience in ('kids', 'all')`, and the
  kids recipes (§7.1) add the kids judge and the human check.
- The kids backend is a separate project (Kids §6.4). A **kids export** job copies, read-only, the
  atoms, derivatives and media keys that passed the kids checks, with their attribution, and reads
  `lib_withdrawals` on every run so a withdrawal reaches the kids project within a day.
- No adult classics, no quote cards from them, no period-prejudice content in the export.

### 10.3 Rhymes & tales

- The `social-rhyme` skill and its intake (`marketing/ideas/data/rhymes/<code>.json`) take the
  piece's text from `line` atoms of an activated PD edition, with the citation from the rights
  record. Okiri's recording comes back as an `audio_span` of an `okiri_recordings` source (tier A,
  ours), the published video as a `marketing_short` derivative and an `official_items` row.
- The Kids kid cut is a `kids_cut` derivative of the same atoms and recording.

### 10.4 The feed

- A `read` candidate source (Read §8.3) selects `ready` excerpt, quote, picture, rhyme and comic
  derivatives by language, level window, topics and storefront, not seen in 30 days.
- Video is not in the library; video cards keep the existing pool.

### 10.5 Events

- **Ops (server, not analytics):** each `lib_jobs` run logs stage, source, counts (fetched,
  refused by reason code, atomised, derived), bytes stored, cost and errors. A dashboard view per
  source and language: catalogued, cleared, refused, fetched, active, derivatives ready, cost per
  derivative kind.
- **Client:** none new. Feed card events carry the new item ids; Read events are the Read spec's
  (§11.3); share events carry the derivative id so renders can be counted. `targetLanguage` on
  every event, no free text.

---

## 11. Build packages

Sized for the autonomous waves (S ≤ 2 days, M 3–5, L 6–10). Each package ends with harness tests,
fixtures in French and the neutral test language "xx", a pg-check of its migration, and a "Kids
impact" line.

| # | Package | Size | Depends on | Delivers |
|---|---|---|---|---|
| LB-0 | **Contracts and fixtures** | S | — | Types for source, work, edition, rights, atom, derivative, lineage; the `picture` and `rhyme` subtypes with the old-client-skips test; fixtures |
| LB-1 | **Schema and rights gate** | M | LB-0 | `<NNNN_content_library>`; the pure rights module (strict rule with dated edge cases, L1–L14 checks, storefront blocks, refusal codes); RLS service-role only; deletion-coverage test showing no user columns |
| LB-2 | **Jobs, checkpoints and politeness** | M | LB-1 | `lib_jobs` leasing, cursors, dead letter; the per-host token bucket; Retry-After handling; a fake-host harness that injects 429, 503, timeouts and a mid-batch stop |
| LB-3 | **Manifest loader and resolver** | M | LB-2 | Loads every `backend/seed/catalogue/*.jsonl` into `lib_editions`; the Wikidata year resolver; the yearly rule job |
| LB-4 | **Fetch, normalise, atomise (text)** | L | LB-3, media worker | Adapters for Global Storybooks, African Storybook, Aozora, DBNL, Standard Ebooks, Gutenberg (mirror), Wolne Lektury, Hindawi, Kalliope; boilerplate stripping (L10); paragraph and line atoms; image atoms with captions; dedup (§4) |
| LB-5 | **Media: images and audio** | M | LB-4 | WebP pages, pHash dedup, story audio, LibriVox chapter fetch on activation; `lib_media` with reference counts |
| LB-6 | **Derivatives framework** | M | LB-1 | `lib_derivatives` and lineage writers, recipe registry (§7), caps and ledger kinds, card-render templates (quote, page, picture, rhyme) |
| LB-7 | **Withdrawal, storefronts, kids export** | M | LB-6 | `<fn_library_withdraw>` with the lineage walk, Storage deletes, `official_items` withdrawal, blocklist; storefront filter in content functions; the kids export job |
| LB-8 | **Ops dashboard and runbook** | S | LB-2 | Views per source and language; the runbook for the three first runs (§8.4) |

**Order.** LB-0 → LB-1 → LB-2 and LB-6 in parallel → LB-3 → LB-4 → LB-5 and LB-7 → LB-8. RD-1 and
RD-2 shrink to their Read-specific parts once LB-1 and LB-4 land; K1's storybook ingest is LB-4's
storybook adapters. About 30–40 engineering days [I].

---

## 12. Risks

| Risk | Mitigation |
|---|---|
| A wrong licence slips in through a collection default | Per-item licence or strict-rule pass required before fetch; defaults only order the work |
| Missing death years keep good works out | The resolver job; a reviewer page for high-value `unknown` works |
| A source blocks us | Per-host policy, Retry-After, stop on 403 or bot walls; outreach for exports (Saide, Pratham, Hindawi, Asia Foundation) |
| Egress from audio grows with listening | Keys, not URLs; move `lib-media` to R2 behind the same keys when audio egress passes the included 250 GB |
| A withdrawal misses a derivative | Lineage rows written in the same transaction as the derivative; a nightly orphan check (derivatives with no live input) |
| Library and Read diverge | RD tables as views over the library; one rights module |
| Kids copies outlive a withdrawal | The kids export reads withdrawals first on every run; a daily reconciliation |

---

## 13. Owner decisions

1. **Adopt the library as the storage for Read, Kids content and Rhymes & tales** (RD-1/RD-2 build
   on LB-1/LB-4 instead of their own tables). Proposed: yes.
2. **First three ingest runs** as in §8.4: storybooks first (K1 and the thinnest languages), then
   strict-rule text, then Hindawi, Kalliope and LibriVox matching. Or swap runs 1 and 2 if the
   French Read pilot is the critical path.
3. **Media host:** Supabase Storage now, as decided; move audio to R2 when its egress passes the
   included 250 GB a month (about 1,000 daily listeners). Proposed: keys, not URLs, from day one.
4. **Mexico life + 100:** block every death after 1925 (literal and conservative, as built in the
   manifests) until the lawyer narrows it to the works Mexico actually protects.
5. **`unknown` works:** pay for a resolver pass by a person for high-value authors (a few hundred
   names cover most of the `unknown` rows), or wait for Wikidata matching only.
6. **African Storybook:** the manifest reads each back cover through the site's own reader
   endpoint, one request every 1.3 s. Keep that for re-checks, or ask Saide for the export first
   (outreach #2) and pause the endpoint.
7. **StoryWeaver, Let's Read, Bloom:** no catalogue until a partner export arrives (outreach #4 and
   #6). Agree?
8. **Card renders for marketing:** only tier A, never share-alike, never storefront-blocked
   works; a human check for every marketing render. Agree?
9. **Kalliope's database right and Wolne Lektury's share-alike editions:** Kalliope is treated as
   PD text (Tier A); Wolne Lektury's editions as Tier B (CC BY-SA / Free Art Licence), with share-alike
   level versions. Confirm with the lawyer alongside owner decision 3 of the by-language plan.
