# Read: book excerpts in the feed, books at your level, and a personal library

Status: **spec for review, 8 December 2026.** Nothing here is built. It turns the owner's idea of
8 December ("Okiri Kids, a Read section, and every language used to the fullest",
`redesign-pass3-notes.md`) into a design the autonomous waves can build. Migration numbers and
function names are placeholders (`<NNNN_…>`, `<fn_…>`); the wave that builds a package picks them.

Evidence tags as elsewhere in `docs/`: **[V-doc]** taken from another Okiri document (named);
**[I]** inferred or unverified (licence readings, estimates). Licence readings are not legal
advice; §6.3 and §14 name what the lawyer must confirm.

**Builds on, not repeated here:** `content-sources/beyond-youtube.md` §3.1 (LibriVox +
Gutenberg/Wikisource read-along), §4.1 (Pepper&Carrot), §4.2 (open storybooks), §5 (the per-source
rights flags `may_show_text`, `may_rewrite`, `may_cache`, `may_ai`); `content-sources/open-archives.md`
§3 (R2 for media, the media worker, rights evidence rows, takedown); `feed-engine-build-plan.md`
§2–3 and Appendix E (contracts, composer, vocabulary model); `_shared/rewrite_service.ts` and
`level_versions` (shared level versions); the magazine reader (`ContentScreens.swift`,
`ArticleMagazineViews.swift`, `ArticleLayout.swift`, `Theme/Magazine.swift`); `smart-search.md`
(the unbuilt "Books" source); `costs-and-pricing.md` (price profiles, TTS routing).

---

## 0. Summary

| Question | Answer |
|---|---|
| What is it? | A reading strand across the app: **excerpt, quote and comic cards** in For you; a **book page**; a **reader** that serves each chapter at the learner's level with the original one tap away; a **"My books" shelf** in Profile and the Learn tab's Read tile; **read-along audio** where a public-domain recording exists. |
| What text may we use? | Only **public domain, CC0, CC BY and CC BY-SA** works, with a rights evidence row per book, checked by code. NC, ND, unknown and "all rights reserved" are refused by code (§6.2). |
| Who writes the levels? | The shared level-version pipeline, extended for books: **one version per (book, chapter, level), written once, checked, shared with everyone**. Rewritten levels A1–B2; C1 and C2 read the original (owner decision 3). |
| What may Okiri show in the target language? | Only (a) the source text verbatim, (b) level versions that passed the checks, (c) cuts of (a) or (b). Never a quote, hook or summary written freely and attributed to the author (§3.4). |
| Cost? | **About $0.35–0.90 of LLM per 50,000-word book for all four rewritten levels**, about a cent per chapter-level [I, §3.6]. Sampled human audit is the larger cost. Cloud TTS of level versions is shared and cached: a few dollars per book at most, paid only for chapters someone listens to. |
| On demand or pre-generated? | **Excerpts and the first chapters of a starter shelf are pre-generated; everything else is written on demand**, prefetched one chapter ahead, inside daily caps (§3.5). |
| Comics? | **Yes, panel by panel with tappable bubbles.** Bubble text comes from the source's own text (SVG layers, existing transcriptions), never from OCR of a copyrighted work. Pepper&Carrot is shown verbatim (author's "AI derivation prohibited"). Public-domain manga is scarce; Japan first needs a rights rule (§5). |
| Store mode? | **No effect.** All text and audio here are ours to show (§9). |
| Kids? | Reuse: storybooks, read-to-me, the picture-book page view, the catalogue with `audience` and `age_band`. Exclude: adult classics and quote cards from them (§10). |
| Build size | 14 packages, about 55–70 engineering days in waves, French first (§12). |

---

## 1. User experience

### 1.1 The feed cards

All reading cards are **content cards** (not learning slots), new content kinds that old clients
skip (`feed_v2_contract.ts` rule). Each card shows the source credit from structured fields
("*Le Comte de Monte-Cristo* · Alexandre Dumas, 1844 · public domain"), the level chip ("A2", or
"≈ B2 · original"), a Save (+ My books) button and the share button. Every target-language word is
tappable with the existing tap-to-learn (`GlossSheet`, `lookedUpWord` with the item's `lex.forms`).

| Card | What the learner sees | Built from | Kinds / levels |
|---|---|---|---|
| **Passage** (excerpt) | A full-bleed period illustration or a generated colour field from the cover palette, dark scrim, a large serif first line, then 40–120 words in the magazine body style. "2 min" and "Keep reading →". A soft fade at the bottom with "…" so the card ends on tension. | A selected excerpt (§4) in the learner's level version, or the original from B2 up. | `excerpt`, A1–C2 |
| **Quote** | One to three short lines as a typographic poster (huge serif, quote marks, the author's public-domain portrait small at the foot). Swipe sideways for up to 3 quotes from the same book. Long-press saves a quote to Library → Phrases. | **Verbatim** lines of the original only. Below A2 the card adds "Easier:" with the matching line of the level version, labelled Okiri's (§3.4). | `excerpt` (subtype `quote`), A2–C2 |
| **Read-along** | The passage card with a play button: the sentence lights up as the narrator reads; tap a word to pause and look it up. | An excerpt whose span has aligned audio: the LibriVox native recording for the original, cached TTS for a level version (§7). | `excerpt` (subtype `readAlong`) |
| **Comic strip** | 2–6 panels, one at a time, swiped sideways, each zoomed to fill the card (guided view). Tapping a bubble shows its text in a reading strip under the panel, every word tappable; long-press plays it. "Read the episode →". | A comic episode's panels and bubbles (§5). | `comic`, A1–B2 |
| **Storybook page** | A picture-book page with 1–2 lines under the art, "Read to me". | Open storybooks (African Storybook CC BY, Global Storybooks, StoryWeaver books, Let's Read) [V-doc `beyond-youtube.md` §4.2]. | `excerpt` (subtype `story`), A1–A2; also Kids |
| **Continue reading** | "*Les Misérables* · Chapter 4 · 6 min left", the cover, the last line read, "Continue". | The learner's own progress. At most once a day, never in the first 8 cards. | device card, no server item |

**Design rules for every reading card.**
- **Stop the scroll in the first line.** The first line is the hook (§4.1): large type, no
  preamble. Kicker and credit sit small at the top, never above the fold of the hook.
- **Short.** A passage card is readable in 30–90 seconds at the learner's level; the composer's
  dwell signal expects that (§8.3).
- **The headline sandwich applies to the book, not the text.** The book title and a one-line
  premise appear in the learner's native language on the book page; the card itself is target
  language only (no dual text: "No dual subtitles" decision of 8 December).
- **Light and dark.** Passage and quote cards follow the appearance (warm white ground in Light);
  illustration-led and comic cards stay dark, like video cards.

### 1.2 The book page

Opened from "Keep reading", a card's title, search, a source page or My books.

1. **Header:** cover (the edition's own public-domain cover or illustration, or a typographic
   cover in Okiri's style), title, author and year, "Public domain" / licence chip, reading time
   at the learner's level ("≈ 3 h at A2"), the original's level ("original ≈ C1").
2. **Premise:** the native-language premise (two lines, no spoilers) and one A1 target-language
   line under it (the headline sandwich, flipping as the learner progresses).
3. **Primary action:** "Start reading" or "Continue · Chapter 4", and "+ Add to my books".
   Adding is optional: opening a chapter already keeps progress.
4. **Your level:** the level chip with "Make it easier / harder", and "Read the original".
5. **Listen:** "Read-along available" when chapters have aligned audio; the narrator's name.
6. **Chapters:** list with titles, minutes at the learner's level, a tick for finished ones, and a
   small "being written" spinner for chapters whose level version is not ready yet.
7. **Quotes from this book:** the quote cards, horizontally.
8. **About this book:** author, original publication, the source edition, the licence line and
   the change note ("Adapted for learners by Okiri; original: …"), all from structured fields.

### 1.3 The reader

The reader extends the magazine `WordReader` (serif body, drop cap per chapter, tap and
press-and-hold, phrase capture) with what long text needs. `smart-search.md` notes the app has no
book model, chapter navigation or long-text paging today; this package adds them.

- **One chapter per scroll view**, loaded segment by segment, with "Next chapter" at the end. No
  page-curl pagination in v1 (it fights Dynamic Type and tap targets).
- **Top bar (auto-hides while scrolling):** book and chapter title, the level chip (A2 ▾),
  **Original** toggle, Aa (text size, serif/sans, Sepia/Light/Dark), bookmark.
- **Original always available.** Level versions are stored per source segment, so the toggle
  keeps the place: the segment on screen maps to the same segment in the other version. A
  press-and-hold menu on a paragraph adds **"See the original"** (a sheet with that segment's
  original text, every word tappable).
- **Level switch** per book, remembered. If the next level's chapter is not written yet, the
  reader shows the original or the current level with "Your A2 version is being written (about a
  minute)"; segments appear as they finish.
- **Audio bar** at the bottom when audio exists: play, 0.75–1.25×, sentence back, "follow along"
  (auto-scroll). Background playback with lock-screen controls: a chapter can be listened to like
  an audiobook (counts as listening minutes).
- **Progress:** a thin bar of the chapter and "Chapter 4 of 23 · 18%". Position saved on every
  pause, scroll stop and exit.
- **End of chapter:** "Chapter 4 done · 12 min · 9 words looked up", up to 5 of those words to
  save in one tap, an optional two-question check (§8.1), the first line of the next chapter as
  a teaser, and "Next chapter".
- **Archaic words.** At original level, words the lexicon marks as archaic or unknown get a
  dotted underline; their gloss says "old-fashioned" and gives the modern word where known.
- **Script and direction.** Ruby (furigana) from Aozora's ruby markup for Japanese, RTL for Arabic,
  vertical Japanese text deferred (horizontal in v1) [I]. These depend on wave 6's non-Latin
  foundation.

### 1.4 My books (the personal library)

**Naming.** The app's **Library** already exists (words, phrases, concepts, saved clips:
`LibraryModel.swift`). Books become a fifth segment of it, **Books**, and a shelf on Profile
called **My books**. They are the same data (owner decision 2).

- **Profile:** a "My books" row under "Saved": covers with a progress ring, the one in progress
  first with "Continue". Tapping the row opens Library → Books.
- **Library → Books:** Reading, Want to read, Finished; sort by recently opened; swipe to remove;
  bookmarks per book.
- **Learn tab:** the **Read** practice tile (today "Stories and news at your level") opens a Read
  hub: Continue reading, My books, shelves (Easy stories, Classics, Comics, Read-along, Poems
  and tales) and the existing curated pieces (`ReadingLibrary`). When a book is in progress, a
  slim "Continue reading" row sits under Continue / Mix it up.
- **Shelves** are per target language and level-aware: "Easy for you" first, as on source pages.

### 1.5 Continue-reading entry points

| Where | When |
|---|---|
| Feed "Continue reading" card | A book opened in the last 14 days and unfinished; ≤ 1 a day; not in the first 8 cards; never two days running if ignored twice. |
| Learn: slim row | Whenever a book is in progress. |
| Profile: My books | Always. |
| Book page | "Continue · Chapter 4". |
| Smart search | Library matches include My books. |
| Local notification | Optional, inside `NotifyPolicy` limits: "Chapter 5 of *Le Tour du monde* is waiting" (no more than one a week per book). |
| Lock screen | Now Playing while listening. |

---

## 2. Content model at a glance

```
work (book | comic | storybook | poem collection)
 └─ chapters (or episodes / pages)
     └─ segments: 1–4 sentences of source text, the unit of rewriting, toggling and alignment
         ├─ level versions: A1, A2, B1, B2 (C1, C2 = original)  ← shared by everyone
         ├─ audio spans: original narration (LibriVox) or TTS of a level, with timings
         └─ excerpts: a segment range chosen for the feed, at every level
comic pages
 └─ panels (rect, order) └─ bubbles (rect, speaker, text from the source, level texts if allowed)
```

Item ids: `book:<excerptId>:<level>` for excerpt and quote cards, `comic:<stripId>:<level>` for
comic strips (beside `yt:` and `news:`).

---

## 3. The level-rewrite pipeline

### 3.1 Principles

1. **Public domain and open licences only**, checked by code from the book's rights flags:
   `may_rewrite` and `may_ai` must both be true (§6.2). Pepper&Carrot and anything similar get
   `may_rewrite = false`.
2. **Written once, shared.** One version per (book, chapter, level), stored, served to every guest,
   free and paid learner at that level, like `original_level_versions`. No per-learner rewrite
   of books in v1 (a personal rewrite would multiply cost with no shared reuse).
3. **Faithful.** Same events, same people, same outcome, same narrator, nothing added. A judge
   verifies each version against an event list extracted from the original (§3.3).
4. **Checked generation only** (§3.4).
5. **The original is always one tap away**, mapped segment by segment.

### 3.2 Steps

| # | Step | Where | Notes |
|---|---|---|---|
| 1 | **Ingest and clean** | `<fn_book_ingest>` (cron) + media worker for heavy parsing | Strip the Gutenberg header and footer and every mention of the name [V-doc §3.1]; use only proofread or validated Wikisource pages [I]; keep Aozora ruby as reading-aid data; drop prefaces and editor's notes that are not PD (modern introductions!). |
| 2 | **Chapterise and segment** | worker | Chapter detection from headings; sentence segmentation with the language's segmenter (wave 6 plug-ins for non-Latin scripts); segments of 1–4 sentences, never across a dialogue turn. |
| 3 | **Chapter analysis** (once per chapter, language-neutral) | `<fn_book_levels>` | Event list (who does what), characters present with canonical spellings, places, register (tu/vous, du/Sie), a spoiler position, sensitive-content flags, and excerpt candidates (§4). Stored on the chapter. |
| 4 | **Book bible** (once per book) | same | Character list and how each is named, proper-noun glossary, narrator person and tense, period terms with modern equivalents. Passed to every rewrite call so chapters agree. |
| 5 | **Rewrite per level** | same | Segment batches (about 300–600 source words per call) with the bible and the previous batch's rewritten tail. Each output segment carries the source segment range it covers (A1 may merge segments: `[from, to]`). |
| 6 | **Deterministic checks** | `_shared/<book_rewrite_checks>.ts` (pure) | Sentence length per level (reuse `sentenceMaxWordsByLevel`); length ratio window per level (A1 15–30%, A2 25–45%, B1 45–65%, B2 70–95% of the source) [I]; lexical coverage at the level from the server lexicon (share of tokens above the level's band ceiling ≤ a per-level limit); no proper noun absent from the bible; target language detected on every segment; no native-language leakage; no labels, links or credits inside the text; every source segment covered by exactly one output range. |
| 7 | **Faithfulness judge** | same, a separate judge call | Against the chapter's event list and source text: no added event, no dropped plot event (condensing is allowed at A1–A2 and listed), no changed outcome, speaker attribution kept, names consistent. Verdict stored (`judge_verdicts`, as today). |
| 8 | **Language-quality judge** | same, independent of step 7 | Grammar, naturalness and level fit in the target language. Two independent checks, as for every target-language text Okiri produces. |
| 9 | **Lexical profile** | existing lexicon (`lexicon.ts`) | `lex` per chapter-level and per excerpt span; never ranks. |
| 10 | **Store and publish** | `book_level_versions` | Status `ready`; a failed version retries up to `maxAttempts`, then is left to the original with a "not available at this level" note. |
| 11 | **Human audit (sampled)** | review page | A native reviewer reads a sample per language (§3.6); disagreement with the judges is logged and tightens thresholds. Every new language starts at a higher sample rate until judge–human agreement is measured, as `judge_verdicts` sampling already does. |

**What differs from news rewriting.** News rewrites must never be word for word (copyright on
the source); books are public domain, so **no overlap limit** applies, and B2 may keep most of the
original sentences while modernising spelling and archaic forms. Length limits are per chapter,
not the article's `bodyWordsByLevel`. The non-Latin rewrite targets wait for wave 6, as the
existing `originalsLanguages.targets` scope already does.

### 3.3 Faithful meaning: what the judge checks

| Check | Fails when |
|---|---|
| Events | An event in the chapter's event list has no counterpart, unless the level allows condensing and the event is minor (the analysis marks plot-critical events) |
| Additions | A fact, action, line of dialogue or description appears that the source does not support |
| Outcome | Who lives, dies, wins, marries, leaves or learns what differs |
| People | A name, gender, relationship or speaker changes; a character is merged with another |
| Voice | First person becomes third, tense flips without reason, register (tu/vous) changes between chapters |
| Tone | Irony or humour of the original is lost so the meaning flips; violence or sexual content is made more explicit than the source |
| Quotes | Any line presented as the author's that is not verbatim source |

### 3.4 No invented target-language text

Every target-language string a learner sees in Read comes from one of these, and the renderer
checks the origin field before drawing it:

| Origin | Examples | Allowed |
|---|---|---|
| `source` | Original chapter text, quote cards, original bubbles | Always (rights permitting) |
| `level_version` | Chapter text at A1–B2, "Easier:" line under a quote | Only with status `ready` (passed steps 6–8) |
| `cut` | Excerpts and teasers | Only as a span of `source` or `level_version`; never re-worded |
| `checked_generation` | The A1 premise line on the book page; chapter-end questions | Only after the language-quality judge passes; stored, shared |
| anything else | A model's free summary shown as the book, a made-up hook, an invented "quote" | **Never** |

Native-language text (premise, chapter titles' translations, glosses) follows the existing
native-language rules; book premises avoid spoilers (judge) and are stored once per native
language.

### 3.5 On demand vs pre-generated

| What | When it is written | Why |
|---|---|---|
| Book bible, chapter analysis | At ingest, for every vetted book | Cheap; needed for excerpts and every level |
| **Excerpts at A1–B2** | At ingest, as **span-only rewrites** of the excerpt's segments plus one segment of context either side | The feed needs every level at once; a span costs a fraction of a chapter |
| **Starter shelf**: first 2 chapters at A2 and B1 | At ingest, for the ~30–40 starter books per launch-ready language | "Keep reading" from the feed opens instantly for most learners |
| Other chapters and levels | **On demand**: when a learner opens a chapter, and **prefetched** for the next chapter when the learner passes 50% of the current one, or when an excerpt card is dwelt on for more than 8 s or "Keep reading" is tapped | Cost follows reading, not catalogue size |
| Chapter audio (TTS of a level version) | On the first "Listen" for that chapter-level, then cached for everyone | Shared text, so one synthesis serves all |
| Original narration alignment | At ingest for books with a matched LibriVox project | CPU only |

**Latency.** A chapter is written segment batch by segment batch (about 20–60 s for a
3,000-word chapter [I]); the reader shows the original meanwhile and swaps segments in as they
land, keeping the scroll position. Prefetch means most learners never see this.

### 3.6 Cost per book and caps

**Assumptions** [I]: a 50,000-word novel (≈ 70,000 tokens; 15 chapters); rewritten levels A1, A2,
B1, B2 at 20%, 35%, 55% and 80% of the source length; two judge calls per chapter-level; 25%
retries on rewrites and judges. Price profiles from `costs-and-pricing.md` §1.1: cheap tier
$0.10 / $0.50 per million tokens, the "controlled" blend $0.20 / $1.13, the "uncontrolled"
profile $0.25 / $1.50, plus the 5.5% credit fee.

| Item | Input tokens | Output tokens |
|---|---|---|
| Bible and chapter analysis | ~90k | ~15k |
| Rewrites, four levels | ~440k | ~133k |
| Judges (faithfulness + language), four levels | ~1.0M | ~64k |
| **Total with retries** | **≈ 1.9M** | **≈ 0.27M** |

| Profile | LLM per book (four levels) | Per chapter-level |
|---|---|---|
| Cheap tier | ≈ $0.34 | ≈ $0.006 |
| Controlled blend | ≈ $0.72 | ≈ $0.012 |
| Uncontrolled | ≈ $0.92 | ≈ $0.015 |

This agrees with the existing per-article estimate (about $0.00085 a ~200-word version with its
judge [V-doc `beyond-youtube.md` §3.1]: 1,000 such units ≈ $0.85).

| Other cost | Estimate [I] |
|---|---|
| Excerpts (span rewrites + safety judge), ~20 per book | ≈ $0.02 per book |
| Cloud TTS of level versions, if every chapter-level were played once | ≈ 570k characters ≈ $2.30 (standard voice, $4/M) to $9 (neural, $16/M); self-hosted ≈ $0. Real spend is lower: only listened chapters. Premium voices are not used for books. |
| Alignment on the CPU worker | ≈ $0 |
| Storage (text in Postgres, audio on R2) | Pennies per book |
| **Human audit**: 1 chapter-level in 20, 20 minutes of a native reviewer at $15–20/h | **≈ $15–20 per book**: the dominant cost. Falls as judge–human agreement is proven (owner decision 9). |

**Caps (config, `CONFIG.books`):**

| Cap | Proposed start |
|---|---|
| New chapter-levels per UTC day, all languages | 600 (≈ $9 a day at the uncontrolled profile) |
| Books LLM line of the daily LLM budget | $5 a day at beta; its own ledger kind so it never starves news |
| Learner-triggered new chapter-levels per day | guest 0 (pre-generated and original only), free 2, paid 15; already-written ones are free for all |
| Prefetch | 1 chapter ahead per book, at most 2 books per learner per day |
| New TTS chapter syntheses per day | 200 |
| Starter shelf | 40 books × 2 chapters × 2 levels per launch-ready language |
| Book admission | Only vetted books (§6) enter the pipeline; no live fetch of unvetted texts from search |

When a cap is hit the reader falls back to the nearest ready level, then the original, with an
honest note; nothing breaks.

---

## 4. Excerpt selection

### 4.1 What makes a great feed excerpt

The chapter analysis proposes candidates; a selection pass scores them; the best 10–25 per book
are kept, spread across the first 60% of the book.

| Signal | What it means | Weight [I] |
|---|---|---|
| **Hook** | Tension, a question raised, a surprise, a vivid image, a funny line, a sharp aphorism, a strong first sentence | high |
| **Self-contained** | Understandable cold: no unresolved "he" in the first sentence, no reliance on an earlier scene, names introduced | gate |
| **Ends on pull** | The cut ends before the payoff, or the aphorism is complete | high |
| **Level fit** | At each level, coverage in the comfort window for that level (FE-6 coverage on the span's `lex`) | high |
| **Length** | 40–120 words at the level; quotes 1–3 lines, ≤ 30 words | gate |
| **Dialogue** | Two-voice exchanges score well (and read well aloud) | medium |
| **Fame** | Famous lines and openings ("Longtemps, je me suis couché de bonne heure") | medium for quotes |
| **No spoilers** | From the first 60% of the book unless the line is an aphorism; never reveals a death, twist or ending | gate |
| **Topic** | Tagged to the topic tree so taste can match (sea, war, love, food, cities, animals…) | for ranking |
| **Audio** | Aligned narration exists for the span | bonus |

Each kept excerpt stores its segment range, per-level span texts (cuts of level versions), `lex`,
topics, hook score, spoiler position and safety verdict.

### 4.2 Safety and tone

Classics carry period content. Every excerpt and every book passes:
- **Never-auto list** (reuse the social-checks and `news_guard` lists): graphic violence, sexual
  content, self-harm, cruelty to children or animals, slurs.
- **Period prejudice:** racist, antisemitic, colonial or misogynist passages are **never excerpted**
  into the feed. In the reader they stay as written (faithful) with a one-line native-language
  content note on the book page where the analysis flags them; the owner decides which books are
  excluded outright (owner decision 12).
- **Tone fit for the feed:** no excerpt that only works as distress (a death scene out of context);
  sensitive themes count toward the composer's `feedSensitivePerWindow`.
- **Age rating:** the catalogue's adult tier must stay inside the app's App Store rating; anything
  beyond it is excluded, not hidden.
- **Human spot check** of the first 50 excerpts per language, then a 5% sample.

---

## 5. Comics and manga

### 5.1 Sources and rules

| Source | Licence | Handling |
|---|---|---|
| **Pepper&Carrot** | CC BY 4.0, "AI derivation prohibited" stated by the author [V-doc §4.1] | Verbatim only: `may_rewrite = false`, `may_ai = false`. Text from the SVG text layers per language (exact). Glosses from the existing lexicon only. **TTS and comprehension questions wait for the author's answer** to the courtesy email (`beyond-youtube.md` §7.2 #10). |
| **Public-domain comics** (e.g. Wilhelm Busch's *Max und Moritz*, Winsor McCay's *Little Nemo*, Christophe's *La Famille Fenouillard*) | PD where every creator died ≥ 71 years ago and first publication passes the US rule (§6.3) [I] | Text from an existing transcription (Wikisource) where one exists; else from OCR **of the PD scan only**, with mandatory human correction. Level versions of bubbles allowed. |
| **Public-domain manga** | Japan: authors who died in 1967 or earlier are PD in Japan (the 2018 extension was not retroactive) [I]; the US status of works published after 1930 needs the lawyer | Small catalogue (early 20th-century strips such as Kitazawa Rakuten's, from National Diet Library Digital Collections items marked reusable) [I]. Deferred until the rights rule is settled (owner decision 5). |
| **Open storybooks** (picture books) | CC BY per story, filtered | Treated as comics without bubbles: page image + text lines. |
| **Okiri-commissioned comics** | Ours | Optional (owner decision 10): short strips in the paper cut-out house style, drawn for learners, CC-free and fully ours. |

**Never:** OCR or ingestion of any work without a rights record that permits it; a "scan your
manga" or upload feature; webtoon or scanlation sites; AI-generated images presented as a book's
art; altering the artwork in v1 (owner decision 8).

### 5.2 Panels and bubbles

| Step | How |
|---|---|
| Page images | From the source (SVG rendered at 2× for Pepper&Carrot; PD scans as provided), stored on R2 with the credit. |
| **Panel segmentation** | Media worker: gutter detection (binarise, projection profiles, connected components) → panel rects, normalised 0–1. SVG layout groups where the source has them. A review page shows the rects for a one-click fix. |
| **Reading order** | Left-to-right, top-to-bottom; right-to-left for manga (`reading_direction`); manual override per page. |
| **Bubbles** | Rect, panel index, speaker (for voice choice), and `text_source`: the exact text from the SVG layer or transcription, matched to the bubble in the review tool. Captions and sound effects are bubbles of type `caption` / `sfx` (SFX not tappable by default). |
| **Level text** | Where allowed: a level version per bubble (short, cheap; same checks), shown in the reading strip as "Easier wording", never painted over the art. |
| **Audio** | Per bubble, cached TTS, one voice per main character (when allowed). |
| **Lex** | Per panel and per strip, for comprehensibility and tap-to-learn. |

### 5.3 iOS

- **Comic card** (feed): guided view, one panel at a time (zoom to the panel rect, a short eased
  pan between panels), the reading strip under it, "Read the episode".
- **Comic reader:** guided view by default, page view toggle, RTL paging for manga, bubble tap
  shows the strip, double-tap zooms, end-of-episode screen like the chapter end.

---

## 6. Catalogue building per language

### 6.1 Sources

The per-language survey (`docs/content-sources/by-language/`, owner decision of 8 December) is
the source of truth for what each culture offers; this table is the starting map. Counts are
[V-doc `beyond-youtube.md` §3.1]; everything else is [I] until the survey or lawyer confirms it.

| Language group | Text sources | Audio | Notes |
|---|---|---|---|
| French | Gutenberg (4,252), Wikisource fr (largest after English) | LibriVox fr 324 books, ~2,450 h | **Pilot language.** Avoid Gallica digitisations for commercial reuse; check war extensions (§6.3). |
| Spanish, German, Dutch, Portuguese, Italian | Gutenberg, Wikisource; national portals (Domínio Público BR, Biblioteca Virtual Miguel de Cervantes, Liber Liber, DBNL) per their terms [I] | LibriVox 595 / 878 / 214 / 112 / 93 books | **Avoid Projekt Gutenberg-DE** (a separate site with restrictive terms) [I]. Liber Liber licences vary per text [I]. |
| Polish, Czech, Finnish, Swedish, Danish, Hungarian, Romanian, Greek, Catalan, Croatian | Wikisource; Wolne Lektury (Polish, open licences with recordings) [I]; Gutenberg Finnish 3,697; Projekt Runeberg [I]; MEK (Hungarian) per its terms [I] | LibriVox small; Wolne Lektury audio [I] | Good second wave. |
| Russian | Wikisource ru (637k pages); classic authors long PD | LibriVox 85 | Avoid unlicensed mirrors. |
| Japanese | **Aozora Bunko** (filter to works marked out of copyright; prefer modern-orthography editions) [I]; NDL Digital Collections for PD illustrated works [I] | LibriVox 38 | Needs wave 6 (segmenter, furigana). Kamishibai and rakugo are separate formats (per-language survey). |
| Chinese, Korean, Arabic, Hindi | Wikisource zh / ko / ar (95k) / hi; StoryWeaver books (CC BY); Global Storybooks (Arabic, Chinese) | thin | Avoid NC sites (e.g. some classical-text archives) [I]. Non-Latin rewrite after wave 6. |
| Indonesian, Malay, Vietnamese, Tagalog, Cebuano | Wikisource vi (19k), id; Let's Read (Asia Foundation, CC BY) [I]; Bloom [I] | — | Storybook-heavy. |
| Swahili, Lingala, Somali, Hausa, Amharic, Zulu, Twi, Afrikaans | **African Storybook (CC BY filter only)**, Global Storybooks (Swahili with audio), Bloom, StoryWeaver | Some per story (CC BY only) | The only sizeable written source for several of these [V-doc §4.2]. |
| Haitian Creole, Jamaican Patwa, Cape Verdean, Nigerian Pidgin, Galician | Storybooks Jamaica (CC BY) [V-doc]; little else | — | Rely on commissioned stories or translated retellings (owner decision 4). |

**Translated retellings (owner decision 4).** For languages with no public-domain literature, a
retelling *into* the target language of a PD work from another language (*Aesop*, *Grimm*,
*Sherlock Holmes*) would fill shelves fast. It is generation of new target-language text, so it
needs the same checks plus a human native review of every chapter before release. Proposed: off
for v1; on per language once a reviewer is in place.

### 6.2 Licence tiers (enforced by code)

| Tier | Licences | Flags | Our level versions |
|---|---|---|---|
| **A** | Public domain (§6.3 rule), CC0, CC BY | show, rewrite, AI, TTS, cache: all true | Ours; credit line "Adapted for learners by Okiri" |
| **B** | CC BY-SA | all true; `share_alike = true` | Licensed CC BY-SA with the change note; not used in marketing compositions |
| **C** | Open licence plus a binding or respected author wish (Pepper&Carrot) | `may_rewrite = false`, `may_ai = false`, TTS per author | None; verbatim only |
| **X** | NC, ND, unknown, uploader claims without evidence, restrictive portals, non-PD translations or modern introductions | refused at ingest | — |

The rights record per book (reusing the evidence-row idea of `open-archives.md` §3.2): source
URL and edition, snapshot hash, licence text, author / translator / illustrator death years,
first publication year and country, the rule that passed, checked-by and checked-at, and the
storefronts where it is blocked (if any).

### 6.3 The public-domain rule

**Proposed (strict, global):** a work is Tier A when **every** contributing creator in the edition
we use (author, translator, illustrator) died **≥ 71 calendar years ago** (in 2026: 1955 or
earlier) **and** it was first published **≥ 96 years ago** (in 2026: 1930 or earlier, the US
rule) [I]. Both cutoffs move forward every 1 January; a yearly job re-runs the rule and adds the
newly free works.

Traps the rule and review must catch [I]:
- **Translations:** a PD novel in a translation by a translator who died in 1980 is not PD. Use the
  original-language text, or a PD translation.
- **Modern editions:** introductions, notes and modernised spellings by living editors.
- **France's war extensions** (up to +30 years for authors "mort pour la France"): *Le Petit
  Prince* is the classic trap.
- **Longer national terms** (e.g. Mexico life + 100): either the strict rule plus a per-storefront
  block list, or a stricter global cutoff (owner decision 5).
- **Japan's non-retroactive extension** and works published after 1930 (US): lawyer.

---

## 7. Audio

| Text | Audio | Alignment |
|---|---|---|
| Original, LibriVox match | The PD recording, copied to R2 per chapter [V-doc §3.1] | Speech worker `POST /v1/align` per chapter → word and sentence timings; spans below a confidence threshold (skipped or added text, the LibriVox preamble) are dropped and those segments play without highlight |
| Level version | TTS, routed as `costs-and-pricing.md` §2.3: the device voice by default and instantly; a cloud or self-hosted voice for "Natural voice", synthesised once per chapter-level and cached for everyone | Timings from the TTS engine where it returns them; else `/v1/align` on the synthesised audio |
| Comic bubble | Cached TTS per bubble (where allowed) | Not needed (one bubble at a time) |
| Storybook | The story's own audio when CC BY; else TTS | `/v1/align` |

**Matching LibriVox to text.** The LibriVox API gives `url_text_source`; prefer projects whose
source is the same Gutenberg or Wikisource edition. Check by aligning the first and last minute of
each section; a match rate under the threshold rejects the section.

**Narrator quality.** Prefer solo readers who are native speakers; score each recording on
alignment confidence, a sampled recognition error rate, loudness and noise; a human listens to
the first two minutes of each narrator once. Poor recordings are kept off the read-along card and
the original toggle falls back to TTS.

**Player.** Sentence highlight always; word highlight only above the confidence threshold;
background playback and lock-screen controls; tapping a word pauses; "repeat sentence".

---

## 8. Learning: mastery, vocabulary and the composer

### 8.1 Vocabulary and mastery

- **Taps** go through the existing `lookedUpWord(form:on:lex:…)` with the chapter's or excerpt's
  `lex.forms`: one "unknown" observation, a `word_tap` event with band and `knownBefore`. Not
  tapping is never evidence (FE-6 rule kept).
- **Saving** a word or phrase files it in Library with the book sentence as its example and the
  book as its source (`CaptureBuilder`), stamped with its lemma.
- **End-of-chapter words** become planner candidates: the next learning slot may offer "Words from
  your book" (a pack-shaped drill of 3–5 looked-up words), scoring the existing context bonus
  (`+0.2` when the words were in the last item) and core-word need.
- **Chapter questions** (optional, two per chapter-level, checked generation, stored and shared)
  count as **reading** evidence for the Profile's reading skill bar; they never move vocabulary
  bands unless a question is tied to a lemma and graded.
- **Activity.** Reading and listening minutes count toward the streak and "time in <language>".

### 8.2 Level drift

The book's chosen level is a reading level, separate from the learner's CEFR band. If taps per
100 words stay above the struggle signal for two chapters, the reader offers "Try A2 for this
book?"; if nearly no taps for three chapters, "Try B2?". Never automatic.

### 8.3 The composer's share of reading cards

| Rule | Proposed value | Tuning name (placeholder) |
|---|---|---|
| Reading cards (excerpt, quote, comic, storybook) as a share of content cards | First session 1 in 12 (an A1 quote, story or comic); A1 0.06, A2 0.08, B1 0.10, B2+ 0.12 | `feedReadShare*` |
| Personal adjustment | Format affinity from taste v2 (skips, dwell, saves, "Keep reading") moves the share within 0.03–0.20 | `feedReadShareMin/Max` |
| Spacing | At least 5 content cards between reading cards; never adjacent to a news card | `feedReadSpacing` |
| Comics | At most 1 in 24 content cards until comic affinity is known | `feedComicSpacing` |
| Continue reading | ≤ 1 a day, not in the first 8 cards | `feedContinueReadingDaily` |
| Level mix | Reading cards join the comfort / easy / stretch mix through their `lex` | existing |
| Kind run, creator spacing (same book = same creator), sensitive window | apply unchanged | existing |

**Engagement signals for scoring.** A reading card is "complete" when dwell ≥ 0.6 × its expected
reading time at the level; "Keep reading" counts like a share; "+ My books" like a save; a fast
skip as for video. Taps are difficulty signals, as today. The server adds a `read` candidate
source with its own quota (unused share flows to `interest`), eligible by language, band window,
topics and not seen in 30 days.

---

## 9. Store mode

**None for this feature.** Store mode (the YouTube compliance switch of 8 December) changes only
how YouTube videos play. Every text here is public domain or openly licensed and our level
versions are ours; LibriVox audio is public domain; TTS is ours. Tap-to-learn, rewrites and
audio stay on in both modes, as the store-mode decision already allows for "public-domain
sources". What Read needs instead: a **per-book and per-source kill switch** (FE-19 remote
config), a `withdrawn` status with a 48-hour takedown route (as `open-archives.md` §4.2), and the
per-storefront block list of §6.3.

---

## 10. Okiri Kids alignment (Kids impact note)

| Element | Kids | How |
|---|---|---|
| Catalogue tables | **Reuse** | `audience` (`adult`, `all`, `kids`) and `age_band` columns; Kids reads a filtered view. A book can be in both. |
| Storybooks, picture-book page view | **Reuse** | Same storybook card and page reader; larger type; "Read to me" default for the youngest band. |
| Read-aloud with highlight | **Reuse** | Same player; word highlight on by default. |
| Age bands | **Adapt** | Proposed 3–5 read-to-me, 6–8 read-along, 9–12 chapter books; aligned with `docs/okiri-kids-spec.md` when it lands. |
| Level versions | **Adapt** | A1 / A2 versions pass an extra child-tone check; no adult classics in Kids. |
| Comics | **Adapt** | Kids-vetted strips only (no *Struwwelpeter*-style cruelty). |
| Quote cards from adult classics, period-prejudice content notes | **Exclude** | Not in Kids. |
| My books | **Adapt** | A "My books" shelf without the Profile social parts; parental view of reading time. |
| Notifications | **Exclude** | No reading notifications to children. |

---

## 11. Data model and API

### 11.1 Tables (migration `<NNNN_books_catalogue>`, additive)

| Table | Key columns | Notes |
|---|---|---|
| `books` | `id`, `work_key`, `language`, `kind` (`book`, `comic`, `storybook`, `poems`), `title`, `author`, `year`, `source`, `source_url`, `edition_id`, `licence`, `tier`, `may_show_text`, `may_rewrite`, `may_ai`, `may_tts`, `may_cache`, `share_alike`, `rights_evidence_id`, `blocked_storefronts`, `audience`, `age_band`, `reading_direction`, `original_level`, `word_count`, `cover_url`, `cover_credit`, `topics`, `sensitive`, `content_note`, `status` (`candidate`, `vetted`, `live`, `withdrawn`) | Public read of `live` rows |
| `book_premises` | `book_id`, `native_language`, `premise`, `target_line`, `checks` | The headline sandwich for books |
| `book_rights_evidence` | as §6.2 | Service role only |
| `book_chapters` | `book_id`, `chapter_no`, `title`, `word_count`, `analysis` (events, characters, flags, spoiler position), `bible_version`, `status` | Analysis is service-only |
| `book_segments` | `book_id`, `chapter_no`, `seg_no`, `text`, `sentence_count` | The original, segment by segment |
| `book_level_versions` | PK (`book_id`, `chapter_no`, `level`); `status` (`queued`, `writing`, `ready`, `failed`), `segments` jsonb `[{from, to, paragraphs}]`, `lex`, `lexicon_version`, `checks`, `judged`, `prompt_version`, `requested`, `attempts`, `cost_micro_usd`, `last_error` | Mirrors `original_level_versions`; size checks on jsonb |
| `book_excerpts` | `id`, `book_id`, `chapter_no`, `seg_from`, `seg_to`, `subtype` (`passage`, `quote`, `readAlong`, `story`), `levels` jsonb (per level: text cut, `lex`), `topics`, `hook_score`, `spoiler_pos`, `safety`, `status` | Feed items |
| `book_audio` | `book_id`, `chapter_no`, `level` (or `original`), `kind` (`librivox`, `tts`, `story`), `narrator`, `voice`, `audio_url` (R2), `timings_url`, `confidence`, `status` | |
| `comic_pages` | `book_id`, `page_no`, `image_url`, `width`, `height`, `panels` jsonb, `bubbles` jsonb (rect, panel, speaker, type, `text_source`, `levels`), `status` | |
| `user_books` | `user_id`, `book_id`, `shelf` (`reading`, `want`, `finished`), `level`, `added_at`, `last_opened_at` | RLS: own rows |
| `user_reading_progress` | `user_id`, `book_id`, `chapter_no`, `seg_no`, `offset`, `level`, `percent`, `updated_at` | One row per book; latest-updated wins, `furthest` kept separately |
| `user_bookmarks` | `user_id`, `book_id`, `chapter_no`, `seg_no`, `created_at` | No free-text notes in v1 |
| `book_usage` | `subject` (`u:` / `i:`), `day`, `chapter_levels_triggered` | Per-learner caps; no FK, like `rewrite_usage` |

**Deletion coverage.** `delete_user_data` deletes `user_books`, `user_reading_progress`,
`user_bookmarks` by user, and `book_usage` by the user's and installs' subjects;
`user_data_coverage()` lists all four (the 0028 lesson: every new user table is listed the day
it is added). Shared catalogue rows hold no user data.

**Account sync.** Guests keep My books, progress and bookmarks on the device; `GuestMigration`
moves them at sign-up (tested end to end, including a book added before the account). Signed in,
the device writes through to the three user tables (like follows), merging per book by
`updated_at`; the furthest position is never lost. The cloud progress snapshot gains only a
`booksSyncedAt` marker, not the data.

### 11.2 Functions (names are placeholders)

| Function | Kind | Does |
|---|---|---|
| `<fn_books>` `GET /catalogue` | public, CDN-cached | Shelves per language, level and kind, "Easy for you" first |
| `<fn_books>` `GET /book/{id}` | public | Book page: metadata, premise for the native language, chapters with per-level readiness, audio |
| `<fn_books>` `GET /book/{id}/chapter/{n}?level=` | public read; queues if missing | The level version (ready segments) or the original, `lex`, audio and timings URLs, status and ETA |
| `<fn_books>` `POST /book/{id}/chapter/{n}/request` | signed in or install, capped | Queues a chapter-level (and the prefetch) |
| `<fn_books>` `GET /search?q=` | public | Title and author search over the vetted catalogue, for smart search's Books rows |
| `<fn_library>` `GET/PUT/DELETE` | own rows | My books, progress (batched), bookmarks |
| `<fn_book_ingest>` | cron | Source discovery per language, rights rule, candidates |
| `<fn_book_prepare>` | cron + worker | Clean, chapterise, segment, bible, analysis, excerpts |
| `<fn_book_levels>` | cron, every 10 min | Writes queued chapter-levels and excerpt spans; checks, judges, lex; caps and budget |
| `<fn_book_audio>` | cron + speech worker | LibriVox matching, R2 copy, alignment, TTS chapter synthesis |
| `<fn_comic_ingest>` | cron + worker + review page | Pages, panels, bubbles |
| `feed` (existing) | — | New `read` source and the `excerpt` and `comic` kinds |

### 11.3 Events (added to `events_v2.json`; `targetLanguage` on every one; no free text)

`book_open` (from: feed / search / library / source), `book_library_add`, `book_library_remove`,
`reader_session` (bookId, chapterNo, level, mode `read|listen|both`, seconds, segments, taps),
`chapter_complete`, `reader_level_switch` (from, to), `reader_original_toggle`,
`reader_audio_play` (kind `librivox|tts`), `bookmark_add`, `excerpt_continue` (excerptId),
`comic_bubble_tap`, `chapter_question_answer` (correct). Feed card events (`feed_card_exit`,
`feed_card_action`) carry the new kinds unchanged. Dashboard: reading share, continue rate from
cards, chapters per reader per week, level switches, judge pass rates per language, cost per
chapter-level.

---

## 12. Build plan

Sized for the autonomous waves (S ≤ 2 days, M 3–5, L 6–10). French first; other Latin-script
languages follow by configuration; non-Latin after wave 6. Each package ends with harness tests,
fixtures and a "Kids impact" line.

| # | Package | Size | Depends on | Delivers |
|---|---|---|---|---|
| RD-0 | **Contracts and fixtures** | S | — | Wire types for catalogue, book, chapter, excerpt and comic items; `excerpt` and `comic` content kinds with the old-client-skips test; events; fixtures in French and the neutral test language |
| RD-1 | **Rights rule and catalogue schema** | M | RD-0 | `<NNNN_books_catalogue>`; the pure PD rule with dated edge cases (translators, war extensions, storefront blocks); tiers and flags enforced in one gate; deletion coverage |
| RD-2 | **Ingest and text preparation** | L | RD-1 | Gutenberg and Wikisource ingest, header stripping, proofread-only filter, chapteriser, segmenter, front-matter removal; Aozora parser behind a flag |
| RD-3 | **Level-rewrite service for books** | L | RD-2 | Bible, chapter analysis, segment-batch rewrite, deterministic checks, faithfulness and language judges, lex, caps and ledger kind, `<fn_book_levels>` job, review-page sampling |
| RD-4 | **Excerpt selection** | M | RD-3 | Candidate scoring, span rewrites per level, safety and spoiler gates, `book_excerpts` |
| RD-5 | **Feed integration** | M | RD-4 | `read` candidate source and quota; composer share, spacing, first-session rule; scorer signals; continue-reading card |
| RD-6 | **Book page, My books, entry points, sync** | L | RD-0, RD-1 | Book page; Library → Books; Profile row; Learn Read hub and slim row; `<fn_library>`; guest migration; local notification |
| RD-7 | **Reader** | L | RD-3, RD-6 | Chapter loading and progressive segments; level chip; Original toggle and "See the original"; Aa; bookmarks; end-of-chapter; offline cache of opened chapters |
| RD-8 | **Audio and read-along** | L | RD-7, speech worker | LibriVox matching, R2 copy, alignment, narrator scoring, cached TTS chapters, player with highlight and background playback |
| RD-9 | **Comics** | L | RD-1, media worker | Page, panel and bubble model; Pepper&Carrot SVG ingest (after the author's reply); PD comic ingest with the review tool; comic card and reader with RTL |
| RD-10 | **Smart search Books** | S | RD-6 | `book` rows (kind already in `SmartSearchKind`) from `<fn_books>/search`; "Not in Okiri yet: suggest it" queues an ingest candidate |
| RD-11 | **Learning hooks** | M | RD-7 | Captures with book source, "Words from your book" planner candidate, chapter questions, reading minutes, Profile reading skill |
| RD-12 | **Measurement** | S | RD-5, RD-7 | Events, dashboard views, cost per chapter-level |
| RD-13 | **Storybooks** | M | RD-1, RD-9 page view | African Storybook / Global Storybooks / StoryWeaver / Let's Read ingest with the CC BY filter, storybook card, the African languages' first shelves |
| — | **Content track (not engineering days)** | — | — | Per language: starter shelf of 30–40 books picked from the survey, rights review, first-50-excerpt check, narrator listening, sampled audits |

**Suggested order.** One wave: RD-0 → RD-1 → RD-2 → RD-3 with RD-6 in parallel; next wave: RD-4,
RD-5, RD-7, RD-10, RD-11, RD-12 (the French Read section is then usable end to end, without
audio); then RD-8, RD-13, RD-9. About 55–70 engineering days in total [I].

---

## 13. Risks

| Risk | Mitigation |
|---|---|
| **A rights mistake** (non-PD translation, modern introduction, war extension, a 100-year country) | Code-enforced tiers, the dated PD rule, evidence rows, storefront blocks, takedown within 48 h, lawyer review of the rule before launch |
| **Meaning drift in rewrites** (names, outcomes, invented detail) | Bible, event list, faithfulness judge, sampled human audits, original always one tap away, "report a problem" on every paragraph |
| **Poor target-language quality** in less-resourced languages | Independent language judge, higher audit rate per new language, per-language readiness gate; translated retellings off by default |
| **Cost runaway from on-demand writing** | Global and per-learner caps, own ledger line, prefetch limits, fallbacks that never break the reader |
| **Old texts feel old** (19th-century topics, archaic language) | Storybooks, comics, poems and tales, Okiri's own stories, commissioned strips; modern-spelling level versions; shelves led by short, funny and adventurous works |
| **Period prejudice** in classics | Never excerpted; content notes; owner exclusion list |
| **LibriVox quality and alignment failures** | Narrator scoring, low-confidence spans dropped, TTS fallback |
| **Pepper&Carrot author objects** | Ask first; build comics on PD strips if the answer is no |
| **Scarce PD manga** sets wrong expectations | Do not promise manga at launch; Japanese starts with Aozora text and kamishibai-style storybooks |
| **Feed fatigue** from text cards | Composer share by affinity, spacing, comics and read-along variety |
| **Name clash with the existing Library** | Books as a Library segment plus "My books" in Profile (owner decision 2) |
| **Non-Latin rendering** (ruby, RTL, vertical) | Depends on wave 6; horizontal Japanese in v1 |

---

## 14. Owner decisions

1. **Free vs paid.** Proposed: guests and free learners get every feed card, every book's first
   two chapters at their level and the original of any vetted book; Plus unlocks whole books at
   every level, chapter audio in the natural voice and unlimited My books.
2. **Where books live.** Proposed: a "Books" segment of the existing Library, shown as "My books"
   on Profile and through the Learn Read tile.
3. **Which levels are rewritten.** Proposed A1–B2; C1 and C2 read the original with archaic-word
   glosses (saves roughly a third of the LLM cost [I] and keeps advanced readers on the real text).
4. **Translated retellings** into languages with no PD literature: off for v1, on per language
   with a native reviewer?
5. **The public-domain rule:** strict global (life + 70 and US 1930) with per-storefront blocks,
   or a stricter single cutoff with no blocks? And whether to wait for the lawyer on Japan.
6. **Pepper&Carrot:** send the courtesy email now; build verbatim-only until the reply.
7. **Budget:** the books LLM line (proposed $5 a day at beta) and the TTS synthesis cap.
8. **Comic art:** never alter artwork (proposed) vs overlaying level text in redrawn bubbles for
   PD works.
9. **Human audit rate** and a paid native reviewer per pilot language (≈ $15–20 per book at a 1 in
   20 sample).
10. **Okiri-commissioned stories and comics** in the house style to fill modern and
    under-served shelves.
11. **Feed share** of reading cards (proposed 6–12% of content cards by level).
12. **Period-prejudice policy:** exclude specific books, or keep them with a content note and never
    excerpt them.
