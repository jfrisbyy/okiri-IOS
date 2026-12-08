# Catalogue manifests (metadata only)

Built 8 December 2026 for the content library (`docs/content-library-spec.md`, §3). One JSONL
file per collection, one work or edition per line. **Metadata only: no full texts, images or
audio are in this directory.** The library's ingest jobs fetch content server-side into Supabase,
and only after the per-item rights gate passes (`docs/content-library-spec.md` §6).

**Rows are candidates, never approvals.** As with `../content_seeds/`, every row is checked again
by the rights gate before anything is fetched: the strict PD rule, the per-item licence, the
storefront blocks, L1–L21 of `docs/content-sources/by-language/README.md` §3. A row's `tier` is
what the listing says; it gives nothing a head start.

## Row format

```json
{"collection": "aozora_bunko", "id": "060357", "url": "https://…", "language": "ja",
 "title": "…", "creators": [{"name": "…", "role": "author|translator|illustrator|editor|…", "died": 1922}],
 "first_published": 1889, "licence": "…", "tier": "A|B|C", "strict_pd_pass": true,
 "storefront_blocks": ["ES", "MX"], "formats": ["text", "audio", "images"],
 "kids_suitable": "guess_yes|guess_no|unknown", "notes": "…"}
```

- `language`: the 44 launch codes of `docs/curriculum/` (Portuguese sources map to `pt-BR`, with
  a note when the edition is European; Norwegian to `nb`, with a note when it is Dano-Norwegian).
- `creators[].died`: a year, a negative year for BCE, or `null` when unknown or living. Aozora
  rows also carry `name_latin`.
- `first_published`: the first-publication year where the listing gives it (or an edition year
  that is an upper bound, said in `notes`); `null` otherwise.
- `strict_pd_pass` (the 2026 rule: every creator died by 1955 **and** first published by 1930):
  - `true`: passes on the listed facts. For Gutenberg and Standard Ebooks, which give no
    publication year, `true` means every creator died by 1930, so first publication in their
    lifetime was by 1930 (a posthumous first edition is the exception the ingest re-checks).
  - `false`: a creator died after 1955, or first publication was after 1930.
  - `"unknown"`: a death year, a translator or the first-publication year is missing.
  - `"n/a"`: the licence is CC BY or CC BY-SA, read per item; the PD rule does not apply.
- `storefront_blocks` (ISO 3166 codes, L2): `ES` when a creator died 1946–1955 (Spain keeps
  life + 80 for authors who died before 7 December 1987); `MX` when a creator died 1926–1955
  (Mexico's life + 100 read literally; conservative, for the lawyer to narrow). France's war
  extensions and Russia's wartime +4 need a curated list and are not computed here.
- `kids_suitable` is a **guess** from the listing (a children's class, shelf, genre or a storybook
  source), flagged as such; the kids judge and a person decide.

## Files and counts

13 files, 71,437 rows, 36.1 MB. Validated: every line parses as JSON and has every field (0 bad lines), every language is a launch code, and no (collection, id) repeats (0 duplicates).

| File | Rows | Strict true | Strict unknown | Strict false | n/a (licence-based) | Kids guess | With audio | Storefront-blocked | MB |
|---|---|---|---|---|---|---|---|---|---|
| `african_storybook.jsonl` | 1,902 | 0 | 0 | 0 | 1,902 | 1,902 | 7 | 0 | 1.11 |
| `aozora_bunko.jsonl` | 4,449 | 4,449 | 0 | 0 | 0 | 367 | 0 | 3,480 | 2.90 |
| `dbnl_pd.jsonl` | 7,447 | 4,393 | 3,048 | 6 | 0 | 1,358 | 0 | 67 | 3.70 |
| `global_storybooks.jsonl` | 326 | 0 | 0 | 0 | 326 | 326 | 207 | 0 | 0.20 |
| `hindawi.jsonl` | 1,745 | 0 | 1,745 | 0 | 0 | 167 | 0 | 0 | 1.14 |
| `kalliope.jsonl` | 1,149 | 660 | 431 | 58 | 0 | 0 | 0 | 279 | 0.58 |
| `kb_adl.jsonl` | 253 | 241 | 12 | 0 | 0 | 0 | 0 | 106 | 0.12 |
| `librivox.jsonl` | 2,516 | 1,949 | 515 | 52 | 0 | 0 | 2,516 | 440 | 1.22 |
| `librivox_en.jsonl` | 12,704 | 12,704 | 0 | 0 | 0 | 0 | 12,704 | 4,939 | 6.11 |
| `project_gutenberg.jsonl` | 16,064 | 8,662 | 6,145 | 1,257 | 0 | 664 | 0 | 5,381 | 7.43 |
| `project_gutenberg_en.jsonl` | 13,638 | 13,638 | 0 | 0 | 0 | 2,917 | 0 | 1,573 | 6.39 |
| `standard_ebooks.jsonl` | 1,551 | 581 | 665 | 305 | 0 | 0 | 0 | 527 | 0.84 |
| `wolne_lektury.jsonl` | 7,693 | 0 | 7,535 | 158 | 0 | 627 | 1,703 | 2,431 | 4.41 |
| **Total** | **71,437** | | | | | | | | **36.1** |

### Per launch language

| Lang | Rows | By collection |
|---|---|---|
| fr | 4,575 | PG 4,222, LV 324, GS 29 |
| es | 1,516 | PG 892, LV 595, GS 29 |
| en | 27,893 | PG 13,638, LV 12,704, SE 1,551 |
| pt-BR | 765 | PG 653, LV 112 |
| de | 3,332 | PG 2,454, LV 878 |
| it | 1,201 | PG 1,108, LV 93 |
| nl | 8,779 | DBNL 7,447, PG 1,118, LV 214 |
| tr | 0 | — |
| pl | 7,786 | WL 7,693, LV 34, PG 30, GS 29 |
| id | 1 | LV 1 |
| vi | 0 | — |
| cs | 13 | PG 12, LV 1 |
| sv | 344 | PG 255, Kalliope 75, LV 14 |
| nb | 87 | Kalliope 63, PG 23, LV 1 |
| da | 1,360 | Kalliope 1,011, ADL 253, PG 85, LV 11 |
| fi | 3,714 | PG 3,697, LV 17 |
| ro | 8 | PG 5, LV 3 |
| hu | 656 | PG 654, LV 2 |
| ms | 0 | — |
| hr | 1 | LV 1 |
| sk | 0 | — |
| af | 279 | ASb 233, GS 29, PG 17 |
| gl | 3 | PG 3 |
| ca | 109 | PG 97, LV 12 |
| sw | 638 | ASb 609, GS 29 |
| ln | 26 | ASb 26 |
| ht | 29 | GS 29 |
| tl | 62 | PG 57, LV 5 |
| ceb | 3 | PG 2, LV 1 |
| jam | 29 | GS 29 |
| pcm | 24 | ASb 17, GS 7 |
| so | 100 | ASb 71, GS 29 |
| tw | 156 | ASb 150, GS 6 |
| kea | 5 | ASb 5 |
| ja | 4,508 | Aozora 4,449, LV 38, PG 21 |
| ko | 3 | LV 3 |
| zh | 463 | PG 435, LV 28 |
| hi | 2 | LV 2 |
| ru | 90 | LV 85, PG 5 |
| ar | 1,751 | Hindawi 1,745, LV 5, PG 1 |
| el | 283 | PG 218, LV 36, GS 29 |
| ha | 139 | ASb 135, GS 4 |
| am | 312 | ASb 283, GS 29 |
| zu | 392 | ASb 373, GS 19 |

Languages with no rows have no catalogue-able open listing today; their content comes from
Wikisource discovery, folk sources, recordings and commissions (the by-language plan §1).

## How each file was built (exact sources) and how to regenerate it

The builder scripts were run once from a scratch directory and are not committed (as for
`../content_seeds/`). Each step below is enough to rebuild a file. Fetch politely: a bot
User-Agent naming the purpose, one request at a time with the pause given, `Retry-After` honoured
on 429 or 503, and stop a source that blocks you.

| File | Source (exact URL) | Method and filter |
|---|---|---|
| `aozora_bunko.jsonl` | `https://www.aozora.gr.jp/index_pages/list_person_all_extended_utf8.zip` (one request) | One row per 作品ID, persons grouped. Keep works with 作品著作権フラグ `なし`; every person's 没年月日 ≤ 1955; first appearance (初出, earliest year) ≤ 1930, else the earliest of 底本の親本初版発行年 / 底本初版発行年 as an upper bound (≤ 1930 passes; > 1930 is `unknown` and dropped). Kept: strict `true` only (17,840 works: 488 flagged copyrighted, 8,357 fail, 4,546 unknown, 4,449 kept). Years are read only in the `YYYY（era）` form, so issue numbers and page counts are never taken for years. Kids guess: NDC class K. The survey's 3,998 used the base edition only; this run also uses the parent edition's year, an earlier upper bound |
| `project_gutenberg.jsonl`, `project_gutenberg_en.jsonl` | `https://www.gutenberg.org/cache/epub/feeds/pg_catalog.csv.gz` (one request) | Type `Text`; first launch language in `Language`; creators parsed from `Authors` (`Name, birth-death [Role]`). Non-English: every row. English (62,128 rows): kept strict `true` **and** (LoCC starting with `P` or a children's shelf/subject): 13,638. Kids guess: `Children` bookshelf, `Juvenile` subject or LoCC `PZ`. The CSV has no rights column: Gutenberg's few copyrighted-with-permission items are caught at ingest |
| `standard_ebooks.jsonl` | `https://standardebooks.org/ebooks?per-page=48&page=N&sort=author-alpha`, N = 1… until a page repeats (33 pages, 2 s apart). The OPDS feed `https://standardebooks.org/feeds/opds` now answers 401 (patron login) | Title and author from the listing; translators and illustrators from the URL path (`/ebooks/<author>/<title>/<translators>/<illustrators>`); death years matched to the Gutenberg catalogue's creators by full name, else by a first name + surname pair that maps to a single death year (unmatched: `null`; a loose match can be wrong, so ingest re-checks) |
| `librivox.jsonl`, `librivox_en.jsonl` | `https://librivox.org/api/feed/audiobooks?format=json&limit=500&offset=K&fields={id,title,language,copyright_year,authors,url_librivox,url_text_source,totaltimesecs,num_sections}`, K = 0, 500, … (46 pages, 2 s apart; 22,552 projects) | Launch languages only (Multilingual skipped). `copyright_year` is LibriVox's year of the text, used as `first_published`; translators are not in the API fields. English (19,702): strict `true` only, 12,704. `notes` keeps the hours and the text source URL for matching |
| `dbnl_pd.jsonl` | `https://www.dbnl.org/extern/titels_pd.php` (one request; `sep=|` CSV, 9,113 rows) | One row per `ti_id` (7,447), persons and genres grouped; `first_published` = earliest of `jaar` / `_jaar`. Kids guess: genre `jeugdliteratuur`. Terms: https://www.dbnl.org/letterkunde/pd/index.php |
| `hindawi.jsonl` | `https://api.researchdata.se/dataset/2024-145/1/file/documentation/metadata.tsv` (SND dataset 2024-145, CC BY 4.0, sha256 `078a2762…2bd1`) | Every row (1,745). The corpus keeps only books whose original and translation are PD or CC BY 4.0; which of the two is per colophon, so `strict_pd_pass` is `unknown`. Translators are Hindawi's (named in the colophon, not the TSV). Kids guess: category `children.stories` |
| `kb_adl.jsonl` | Metadata CSV inside `https://loar.kb.dk/server/api/core/bitstreams/039e07ee-b9ba-48f8-8ff5-dee1acefdfc9/content` (`public_domain_adl_dataset.zip`, 36 MB, Public Domain Mark 1.0; record https://loar.kb.dk/handle/1902/49121) | Only `adl_dataset_metadata.csv` was kept (the zip and its TEI texts were deleted after reading); `year` is the edition's, so a year after 1930 with a death by 1955 is `unknown` |
| `wolne_lektury.jsonl` | `https://wolnelektury.pl/api/books/`, `https://wolnelektury.pl/api/audiobooks/`, `https://wolnelektury.pl/api/authors/` and each `https://wolnelektury.pl/api/authors/<slug>/` (579 requests, 1.2 s apart) for the death date (`Zm.`) | Every book (7,693, incl. parts of collections). Translators and first publication are not in the list, so a work whose authors died by 1955 is `unknown`; a later death is `false` but still usable under WL's own CC BY-SA / FAL edition licence (tier B). Kids guess: genre or title with *dla dzieci*, *bajka*, *baśń*, *kołysanka*, *wyliczanka*, *rymowanka* |
| `african_storybook.jsonl` | Book list `https://www.africanstorybook.org/booklistjs.php` (one request), then each book's back cover by `POST https://www.africanstorybook.org/read/readbook.php` with `id=<id>&d=0&a=0`, one every 1.3 s, in the order sw, zu, am, af, ha, so, tw (Asante, Akuapem, Fante), ln, pcm, kea, pt, ar, fr, en | The back cover gives the credits (author, translator, illustrator) and the licence line. Kept: CC BY (and BY-SA) only; NC, ND and no licence are refused (L8) and not written. Result on 8 December 2026: 5,816 books listed in these 14 languages; back covers read for 2,027; **1,902 kept** (CC BY), 125 refused as NC, 0 refused with no licence line or ND; 3,789 not read yet (this run stopped after the 10 African and Creole languages; pt, ar, fr and en are read by re-running the fetch, which resumes from `backcovers.jsonl`). Per language: sw 609 kept / 24 NC / 0 none or ND; zu 373 kept / 40 NC / 0 none or ND; am 283 kept / 13 NC / 0 none or ND; af 233 kept / 15 NC / 0 none or ND; ha 135 kept / 6 NC / 0 none or ND; so 71 kept / 21 NC / 0 none or ND; tw 150 kept / 4 NC / 0 none or ND; ln 26 kept / 1 NC / 0 none or ND; pcm 17 kept / 1 NC / 0 none or ND; kea 5 kept / 0 NC / 0 none or ND; pt-BR 0 kept / 0 NC / 0 none or ND / 221 not read; ar 0 kept / 0 NC / 0 none or ND / 66 not read; fr 0 kept / 0 NC / 0 none or ND / 317 not read; en 0 kept / 0 NC / 0 none or ND / 3185 not read. 76 kept books (73 isiZulu) carry the 2023 back-cover line 'Attribution CC BY' without a version; the survey counted them as unlabelled; they are kept with a note to confirm with Saide. No back cover carried audio |
| `global_storybooks.jsonl` | Story lists `<site>/stories/<code>/` and story pages `<site>/stories/<code>/<NNNN>/` (1.2 s apart) on `https://global-asp.github.io/storybooks-{haiti,jamaica,nigeria,ghana,french,spanish,poland,ellada,italian,portuguese,romanian,catalan,germany}` and `https://storybooksafricanlanguages.net` (sw, so, am, zu, af; `ln` answered 404) | Credits and licence from the page colophon; audio = the page has an `.mp3` and not "currently not available". Kept: CC BY / BY-SA only. Result: 447 story pages read across 15 language lists; **326 kept** (CC BY 3.0 or 4.0) and 121 refused (CC BY-NC 3.0). The lists for `it`, `pt`, `ro`, `ca`, `de` (global-asp.github.io) and `ln` (storybooksafricanlanguages.net) answered 404 on 8 December 2026: those sites may use other paths; re-check by hand. Audio among kept stories: sw 29, so 29, am 28, af 29, fr 29, es 29, pl 29, zu 5; none in ht, jam, pcm, ha, tw, el |
| `kalliope.jsonl` | `https://kalliope.org/da/poets/{dk,no,se}/name`, then `https://kalliope.org/da/works/<poet>` for each poet who died by 1955 (1.3 s apart); data from the pages' `__NEXT_DATA__` JSON | One row per published work (collection), not per poem; `first_published` from the work's year. Result: 591 poets listed (dk, no, se); 561 died by 1955 and their works pages were read; **1,149 works** with text (da 1,011, nb 63, sv 75); strict `true` 660, `unknown` 431 (no work year), `false` 58 (first published after 1930). Kalliope's own transcriptions are treated as PD text (tier A); see the library spec's owner decision 9 |

To regenerate: re-run the same requests, apply the same filters, write one compact JSON object per
line (UTF-8, no ASCII escaping), then validate:

```sh
python3 -c 'import json,sys,glob
for f in glob.glob("backend/seed/catalogue/*.jsonl"):
    n=sum(1 for l in open(f, encoding="utf-8") if json.loads(l))
    print(f, n)'
```

Keep the directory under about 40 MB: the English Gutenberg and LibriVox files are filtered
subsets for that reason (the filters above say how to rebuild the full lists).

## Not catalogued, and why

| Collection | Why |
|---|---|
| StoryWeaver | Its `books-search` endpoint is for counts only (the surveys) and carries no per-item licence; wait for the partner export (outreach #4) |
| Let's Read, Bloom | JavaScript-only sites; ask The Asia Foundation and SIL for exports (outreach #6) |
| Wikisource (all languages) | Too large to list; the library's adapter discovers works per language through the MediaWiki API, proofread pages only, with a bot User-Agent and 1 request a second (L21) |
| 공유마당 (Korea) | The open API needs a data.go.kr key: request it and catalogue then |
| Book Dash, Pepper&Carrot | Small: the adapters list them directly; Pepper&Carrot waits for the courtesy reply (tier C) |
| Folk sources on archive.org (Steere, Rattray, Callaway, Jekyll, Parsons…) | Single books, already listed in `../content_seeds/texts.json` |
| Tier X portals | Never catalogued (MEK, Bokselskap, Cervantes Virtual, Liber Liber, Gallica, Projekt Gutenberg-DE, the NC Hindawi set…) |

## Upkeep

- Counts age quickly; the PD cutoffs move every 1 January (in 2027: died by 1956, published by
  1931). Re-run the rule over the rows; rebuild a file when its source changes.
- Validate after any edit (above). Never hand-edit a row to change its licence or tier: rebuild
  it from the source, or let the rights gate decide.
