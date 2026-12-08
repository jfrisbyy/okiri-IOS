# Content seeds (per-language candidates for ingest)

Machine-readable seeds distilled from the per-language content surveys
(`docs/content-sources/by-language/*.md`, `beyond-youtube.md`, `open-archives.md`,
`podcasts-radio.md`, 8 December 2026). The plan that uses them is
`docs/content-sources/by-language/README.md`.

**Seeds are candidates, never approvals.** Each file is a hint list for discovery and for
pre-filling a rights record. Ingest code checks every item again, exactly as it checks an
item found any other way. No row in these files lets anything skip a check.

All three files share: `schema_version`, `generated`, `about` (the rules in one paragraph),
`languages` (the 44 launch codes, as in `docs/curriculum/`; French is `fr`). Every row has a
`language`, plus a `source` or `notes` pointing back to the survey section.

## `channels.json`: YouTube channel seeds

Row fields: `language`, `handle_or_url` (a handle, a `youtube.com/c/...` path, or `null` when
the survey gave only a name), `name`, `kind` (`broadcaster | creator | official_anime |
official_cartoon | news | education | music | film`), `audience` (`main | kids`),
`made_for_kids_expected`, `note`, `verified`, `source`.

How ingest code treats it:

1. **Main app (`audience: "main"`):** add the channel to discovery polling only. Every video
   still passes the per-video checks of the "vet the content, not a list of sources" decision
   (`docs/redesign-pass3-notes.md`): safety and tone, **not made for kids**, embeddable and
   playable, target language, level, captions. A seed gets no head start in channel standing:
   it is demoted and skipped like any channel whose videos keep failing.
2. **Okiri Kids (`audience: "kids"`):** these rows are **candidates for the owner-approved
   allowlist**, nothing more. They never feed the main app (its `admit()` rejects
   `madeForKids = true`). Okiri Kids admits only `madeForKids = true` videos from channels the
   owner approved after confirming the rights holder (`docs/okiri-kids-spec.md` §4.1–4.2), and
   YouTube in Kids is wave K7 (v2) at the earliest.
3. **`made_for_kids_expected`** is a prediction. YouTube's own per-video flag decides. A few
   rows (Jeugdjournaal, Klokhuis, Ultra Nyt, EJEN ALI, Yeralash) can land on either side; the
   flag routes each video, never the seed.
4. **`verified: true`** means the survey read this channel's page or search result on
   8 December 2026. It is **not** proof that the channel belongs to the rights holder.
   `verified: false` covers names copied from a readiness brief, `[I]` official status, or a
   missing handle. Resolve `null` handles through the YouTube Data API and keep the row
   unverified until a person confirms it.
5. **Russian state-owned studios** (e.g. Soyuzmultfilm): embed official uploads only. No
   partnership, payment or licence request (`docs/languages/ru.md` §6).
6. **`excluded` entries must never be imported**, whatever their `status`:
   - `excluded`: wrong or unsafe. Corrections such as `@ertkids` (not ERT), `@VoaLakay` (not
     VOA) and `@EasyDanish` (unrelated), plus fan uploads and dubbed re-uploads.
   - `hold`: ownership unconfirmed. A person may move a `hold` row into `channels` after
     confirming the rights holder; code never does.

   The import should fail loudly if a handle in `excluded` also appears in `channels`.

## `news.json`: news outlet seeds for the auto-vetted news agent

Row fields: `language`, `name`, `domain`, `kind` (`national | regional | public_broadcaster |
easy_language | kids`), `licence_note`, `reuse` (`link_only | rewrite_ok | licence_needed`),
`domain_verified`. The file also carries top-level `rules` and an `excluded` list.

How the news agent treats it:

- **These are hints, not an approval list.** Following the 8 December decision, the agent vets
  every domain itself once (a real news organisation; not satire, a content farm, AI spam, a
  look-alike or propaganda), caches the verdict with an expiry, and runs every article
  through the tone, fact and level checks. Seeds may pre-warm the search and the domain cache;
  they never bypass a verdict, and the owner's block list wins.
- **`reuse`:**
  - `rewrite_ok`: a facts-only rewrite in Okiri's own words, with a link. For CC BY outlets
    (Global Voices, SINC, korea.kr text under KOGL 1, VOA public domain) the original text may
    also be shown and levelled with the credit line and a change note.
  - `link_only`: never fetch, analyse or rewrite the text (NHK NEWS WEB and EASY).
  - `licence_needed`: do not use the text until a written licence exists. This covers
    easy-language services and kids' news (partnership targets) and Radio Okapi.
- **ND sources** (Agência Pública, UN News): never level their text.
- **`domain_verified: false`** means the domain is the synthesizer's best knowledge, not
  fetched by the survey. The agent resolves the real domain and vets it as usual.
- Never import a row from `excluded` (the Voa Lakay look-alike domain, learner-news
  competitors).

## `texts.json`: catalogues for Read, storybooks, comics and Rhymes & tales sources

Row fields: `language`, `collection`, `media` (`text | audio | storybook | comic | folk_source
| image | video | course | dictionary`), `url`, `licence`, `commercial_ok`, `api_or_bulk`,
`approx_count`, `tier`, `notes`.

How ingest code treats it:

- **`tier` is the collection default from `docs/read-and-library-spec.md` §6.2:**
  - A: public domain under the strict rule, CC0 or CC BY.
  - B: CC BY-SA (`share_alike = true`).
  - C: verbatim only, `may_rewrite = false`, `may_ai = false` (Pepper&Carrot).
  - X: refused.
- **Every item is still checked.** The default tier never replaces the per-item rights
  record (source URL and edition, snapshot hash, licence text, the death year of every
  creator, translator, illustrator and editor, first publication year and country, the rule
  that passed, storefront blocks). Where a collection mixes licences (African Storybook,
  Global Storybooks, Let's Read, Finna, Bloom), the per-item licence decides and NC, ND or
  missing licences are refused.
- **X rows are listed on purpose:** they record portals and editions the surveys found that
  must not be used (MEK, Bokselskap, Cervantes Virtual, Liber Liber editions and audio,
  Projekt Gutenberg-DE, Gallica, StoryWeaver read-alongs, the NC Hindawi set, Parsons 1933–43,
  Beckwith 1924, Toyekola lingala 1937 …). **Never ingest an X collection.** Most are
  outreach targets; a written licence moves one to another tier, never code.
- Wikisource defaults to **B**: the site's transcriptions are CC BY-SA. Whether a faithful
  transcription of a PD text is Tier A is a lawyer question (see the plan).

## Provenance and upkeep

- The files were built from the survey tables by a one-off script (not committed). Edit the
  JSON by hand from now on, and keep `generated` and `source` honest.
- Counts are as measured on 8 December 2026 and age quickly. The public-domain cutoffs move
  every 1 January (in 2027: died 1956 or earlier, published 1931 or earlier). Re-run the rule,
  not this file.
- Validate after any edit: `python3 -m json.tool backend/seed/content_seeds/<file>.json`.
