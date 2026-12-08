---
name: social-rhyme
description: Make an Okiri "Rhymes & tales" video (45–90 s, vertical, paper cut-out style) from a language's own nursery rhymes, songs, fables, poems, proverbs and folk tales (French: Frère Jacques, Au clair de la lune, a La Fontaine fable; Haitian Creole: proverbs, Bouki and Malice). A hook, the piece performed (recited, chanted or sung) with target-language captions and a literal English gloss line by line, what it really means, and where it comes from (two sources, hedged). Public-domain text from a cited source only, our own performance, a CC0 bed and cues. The same video goes to TikTok, Reels and Shorts AND into the app as an official Okiri item (Okiri Stories). Use it when given a rhyme, fable, song, proverb or tale (or an item from ideas/data/rhymes) and a target language. Load social-engine first.
---

# Rhymes & tales (45–90 s)

Load `social-engine` first: its **Writing and pacing** rules and the **Editor pass** apply in full. The renderer is
the long-form Series engine (`engine/series_spec.py`, `engine/series_run.sh`, `src/Series.jsx`), so read the script
fields in `social-series` too. Pilot: `marketing/content/fr/rhyme/01-corbeau-renard/` (La Fontaine, *Le Corbeau et
le Renard*). Backlog: `marketing/ideas/data/rhymes/<lang>.json` (the `rhymes` scout pitches from it). Owner decision:
`docs/marketing-automation-plan.md` §15.

## What it looks like (≈ 45–90 s)
| Beat | Time | What |
|---|---|---|
| Hook | 0–3 s | One narrator line that promises something (`"point": true`), over the first cut-out scene. No "Imagine…", no question you then answer yourself. |
| The piece | ≈ 3–60 s | Performed whole (or a marked excerpt), in the target language, a short breath at each line end. Each line is a big caption in the target language with its **literal** English gloss under it and a speaker tag (« La fable · FR · 1668 »). A second voice may speak a character's lines (the fox). A riser lands on the first line. |
| What it really means | ≈ 6–8 s | The key phrase tapped with a card (« vivre **aux dépens** de quelqu'un »), then one plain narrator line. |
| Where it comes from | ≈ 6–8 s | Origin and date, two sources each, hedged where uncertain ("credited to Aesop", "the earliest printed version we found"). A chalk number for the year. |
| End card | ≈ 4 s | Credits: the text's source and licence, "Performance: Okiri", "Illustrations: generated", the bed. |

Style: paper cut-out collage scenes (layered textured paper, soft shadows, warm muted palette), a change every
1.5–2.6 s (`"pacing": {"shot_max_s": 2.6}`), chapters shown only as the chip (`"chapter_cards": false`), banner
"Rhymes & tales". Generated scenes show animals, objects and places only: no real person's likeness, no readable
text. A public-domain period illustration (Wikimedia Commons, with author and licence) is welcome for the origin beat.

## Rules
**Rights (the type gate fails otherwise).**
- Only texts and melodies in the **public domain**, or traditional with no copyrighted arrangement. Record the source
  and licence per item: `text_source {title, author, edition, url, license, transcription_license, retrieved, text}`;
  for a sung piece `melody {license, url, arrangement: "ours"}`.
- The text comes from a **cited public-domain source** (Wikisource, Project Gutenberg, archive.org, a national
  library such as Gallica or the BnF), opened in this session and copied line by line into `text_source.text`:
  **never written from memory**, never from a lyrics site, never "the version everyone knows". Wikisource's
  transcription is CC BY-SA 4.0: credit it on the end card. A scan whose OCR is garbled (Bigelow 1877) is copied
  from the page image, not the OCR.
- **Our own performance**: ElevenLabs voices (or our own recording). Never a commercial recording, never a
  karaoke or YouTube backing track, never someone's arrangement of the tune.
- The bed is CC0 (`assets/music/beds.json`, `rhyme` → `story-warm` by default) and the cues are our own
  (`engine/sfx_synth.py`).

**Language ("Do not invent").**
- The target-language text is the sourced text, **verbatim and in order**, period spelling included; the type gate
  compares every performed line (`"perform": true`) with `text_source.text`. A line heard again later (the moral, for
  its card) carries `"replay": true`. A partial performance sets `text_source.excerpt`.
- The literal glosses (`en` on every performed line), the meaning, the card and every narrator line are **ours**:
  they go through the author's REVIEW.md, the second cold pass and the two independent language reviews like any
  other format. A literal gloss that would be a false friend gives the meaning instead and says so in REVIEW.md
  (« confus » = embarrassed, not "confused").
- Non-standard languages and spellings (Haitian Creole, a dialect, an old orthography) keep the **⚠ native-review
  block** in REVIEW.md until a native reviewer confirms; a modern-spelling version of an old text is ours and is
  marked so. The ⚠ keeps the item blocked.

**Sensitive content.** Many old rhymes and fables have violent, sexual or otherwise offensive content or origins (Il
était une bergère kills the cat; Perrault's wolf eats the girl; some proverbs come out of slavery). Set
`"sensitivity": {"origin_flag": true, "notes": "…"}`: the check report then sets `owner_review_required` and the
item is never auto-filled or auto-posted. The backlog carries the same flags (`sensitivity` per item). Never soften
a sourced text by rewriting it: perform a marked excerpt, or pick another piece.

**Pacing** (`social-engine` → "Writing and pacing"): the hook by 2–3 s (the gate fails a short whose point line
starts after 3 s), narrator 165–185 wpm, the performance brisk (140–160 wpm, a short breath per line, not a slow
reading), a picture change every 1.5–2.6 s, no lecture: one meaning line, one origin line. Editor pass before any
credit (it cuts our words only, never the sourced text).

## Audio
- **Recited or chanted (default):** the account narrator recites; a second voice from `creative_list_voices` may take
  a character's lines. Direct with punctuation and line breaks and at most one tag per take (e.g. `[storytelling]`);
  never a tag inside a verse line. One generation per take, never retried; `voice_tempo` (≤ 1.15) if a take is slow.
- **Sung (only when the melody is public domain and the owner wants it):**
  1. The tune: a public-domain score (the Wikisource editions often include the score, e.g. *Rondes populaires
     enfantines*; IMSLP for traditional tunes). Record it in `melody` (`license`, `url`) and check the score is not
     a modern edition with its own copyright (use a pre-1900 print).
  2. The accompaniment: **our own rendition** from that score: type the melody into MuseScore (free) or a MIDI file
     and render it with FluidSynth and a soundfont whose licence allows commercial use (e.g. FluidR3_GM, MIT
     licence), or a simple instrument line synthesised with ffmpeg. Arrangement: `"ours"`.
  3. The voice. **First choice (owner, 8 Dec): an existing recording of people singing it, found online** — but
     only one we may use commercially. The song being public domain does NOT make a recording free: each recording
     has its own rights. Usable: recordings in the public domain (e.g. pre-1925 US recordings on the Internet
     Archive / Library of Congress National Jukebox where marked public domain, Wikimedia Commons files marked PD,
     CC0 or CC BY / CC BY-SA, Europeana items marked CC0/PDM/CC BY, Musopen, Free Music Archive CC BY tracks,
     field recordings in national archives with an open licence). Not usable: YouTube/TikTok/Spotify recordings,
     karaoke channels, kids' channels, anything NC or ND, anything with no stated licence. Record `recording
     {source_url, licence, performer, year, attribution}` and credit it on the end card and in the description;
     verify the licence on the file's own page in the session. Cut a short clip (the chorus or one verse).
     Second choice: a human singer recording it (the owner or a hired singer, on a work-for-hire release). An AI singing or music tool is only acceptable when its terms grant commercial use of the output and the
     prompt names no artist or recording; check the terms first and record them in REVIEW.md. Do not spend credits
     on this without the owner's go-ahead.
  4. The type gate fails a sung performance without a public-domain melody and `arrangement: "ours"`.
- Bed always on, ducked ~24 dB under the voices; cues: a riser into the performance, a sting on the meaning card
  (rate-limited, automatic).

## Script (`content/<lang>/rhyme/<nn-slug>/script.json`)
The Series fields (`cast`, `chapters`, `takes`, `cards`, `fx`, `endcard`, `visuals`, `facts`) plus:
`type: "rhyme"`, `kind` (`nursery_rhyme | song | fable | poem | proverb | folk_tale | lullaby | counting_rhyme`),
`level`, `text_source`, `performance {mode: recited | chanted | sung | spoken, recording: "ours", voices, rhythm}`,
`melody` (or null), `sensitivity {origin_flag, notes}`, `meaning {en, card}`, `official` (below),
`"chapter_cards": false`, `"pacing": {"gap_s": 0.15, "card_pause_s": 0.6, "shot_max_s": 2.6}`, `editor_pass`.
Facts used for the origin beat carry `"origin": true` (the type gate needs at least one; the fact gate needs two
independent sites for each, so two Wikipedia language versions count as one).
The card opens from a key on the **last line of a character (performer) take**: split a take so the key line ends
it (the pilot splits the fox's moral from « Cette leçon vaut bien un fromage »).

## Steps
1. **Pick** an item from `ideas/data/rhymes/<lang>.json` (or the owner's request). Its `source.url` must be verified
   (opened) and its sensitivity flags read.
2. **Fetch the text** from the source page (e.g. `curl …/w/index.php?title=<page>&action=render` with a descriptive
   User-Agent; Wikimedia rate-limits this egress, so space requests out) and copy the lines verbatim into
   `text_source.text`, with `retrieved` and how.
3. **Facts**: the origin (date, author, earlier versions) from two independent sources read in this session; hedge
   what is uncertain or contested; drop single-source anecdotes.
4. **Write** the hook, the literal glosses, the meaning line and card, the origin line; then `REVIEW.md`: the rights
   table, every performed line with its gloss and verdict, our own French, the facts table, sensitivity.
5. **Second cold pass** (native-level teacher), then the **editor pass**; record `editor_pass`.
6. **Check before credits**: `python3 -I marketing/checks/cli.py check <script> --pre-render` (type, pacing, facts,
   rights, language must pass; mock reviews never make it publishable).
7. **Voice**: `python3 -I engine/series_spec.py voice-plan <script>` lists the takes and characters (≈ 1 credit per
   character); generate each take once, import with `series_spec.py import-take`.
8. **Pictures**: generated paper cut-out scenes from the prompts in `visuals` (≈ 0.75 Higgsfield credits each at 9:16
   when quoted on 8 Dec 2026), or public-domain illustrations from Commons with author and licence.
9. **Render**: `DOWNLOADS=… OUT=… WORKROOT=… engine/series_run.sh <script> <nn-rhyme-slug>` (one file, no parts,
   no trial cut by default); look at stills at the hook, a performed line, the card and the end card; fix once.
10. **Check the render**: `checks/cli.py check <script> --video <mp4> --workdir <work>`.

## Publishing and the app
- **Social:** TikTok video and Instagram Reel as usual (review page → publish requests). The **YouTube Short** is the
  in-app source: request it with the `official` block (below) and, like every Short, `parent` = the item and
  `parent_published_at` = its first post (Shorts go 1–2 days later). Trial-Reel variants are not derived for rhymes
  yet (`variants/derive.py` reads beat-based scripts).
- **In the app (official item, Okiri Stories):** once the YouTube post is live, `publish/official.mjs` writes it with
  `rpc/upsert_official_item` (contract `backend/migrations/0023_official_items.sql`, docs/feed-engine-build-plan.md
  task #35). The mapping:

| `upsert_official_item(p)` key | From |
|---|---|
| `language` | the post's `lang` (the script's `lang`) |
| `marketingItemId` | the check report id (`fr-r01-corbeau-renard`) |
| `account` | `official.account` = `stories` (config `publish.official.accounts.rhyme`) |
| `marketingType` | `rhyme` |
| `format` | `video` |
| `videoId`, `channelId` | the YouTube post id (or its URL); `official.channel_id` if set |
| `durationSeconds`, `isShort` | the request's `duration_s`; a YouTube Short up to `publish.official.short_max_s` (180) |
| `title` | `official.title`: the reviewed target-language title (≤ 200 characters) |
| `thumbnailUrl` | `official.thumbnail_url`, else YouTube's `hqdefault` |
| `level` | `official.level` (A1–C2; the pilot is B1) |
| `topics` | `official.topics` ([] until the topic tree is mapped) |
| `targetLanguageAudio` | `official.target_language_audio` (true) |
| `rightsTier` | the report's tier (`licensed` for a public-domain text; the app serves original, licensed, clip_commentary) |
| `inApp` | true (only requests with `official.in_app: true` and a type in `publish.official.in_app_types`) |
| `status`, `publishedAt`, `expiresAt` | `live` (a takedown re-writes `withdrawn`), the post's publish time, `official.expires_at` |

  **Captions in the app:** the contract has no captions field. The captions are burnt into the video (target
  language big, literal English under it), so they show wherever it plays; `series_spec.py build` also writes
  `captions.vtt` (every caption with its English line) for the YouTube caption track and for a captions field if the
  contract grows one.

## Open questions for the owner
- **Length vs Shorts:** the pilot is ≈ 80 s; `publish.platforms.youtube_shorts.max_duration_s` is 60, so its YouTube
  Short (the in-app source) is refused today. Either keep rhymes ≤ 60 s (short pieces, or an excerpt) or raise the
  limit (YouTube accepts Shorts up to 3 minutes).
- Which voices perform (the account narrator for everything, or a second voice for characters, as in the pilot)?
- Sung pieces: a human singer, our own MIDI rendition under a chanted voice, or an AI singing tool after a terms check?
- Sensitive classics (Il était une bergère, Perrault, slavery-era proverbs): excerpt, context line, or skip?
