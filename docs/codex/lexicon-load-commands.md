# Lexicon loads: exact commands for the deploy steward

From the Codex integration session (`claude/p24-codex-integration`), 9 December 2026. **Nothing here has been run against a database.** The steward runs these, from `main`, after the owner's go-ahead per language. The French path this follows is in `docs/deploy-2026-12-08.md` ("French lexicon and cleanup").

## What must be true before any load

1. **The owner has accepted the source's rights for that language.** C1 read and quoted every licence (the `BUILD-REPORT.md` and `manifest.json` under `backend/tools/lexicon/languages/<code>/`), but its report lists open distribution questions marked `[I]` (share-alike on derived tables, attribution in the app, subtitle-derived counts). They are in `docs/codex/C1-REPORT.md`, "Rights questions for distribution". A load puts derived tables on the server only; it does not ship them in the app.
2. **C1 is on `main`** (handed over at `b36ea14e`).
3. **The language has a row in `public.languages` with `band_edges`.** `lexicon_apply` raises `language … is not in languages` or `has no band_edges` otherwise (migration 0010). Production has rows for `fr` and `en` only, as far as the migrations show; check with the first query below. The registration statements below create a row that is **not enabled and not feed-ready**: no request or job is served for it.
4. **The build is done in a scratch folder outside the repository** and never committed (word lists stay out of git).

## Steps for one language

```sh
# 0. Is the language registered, and is a version already loaded?
psql "$DATABASE_URL" -c "select code, enabled, feed_ready, tokenizer_id, band_edges, lexicon_version from public.languages order by code;"

# 1. Build from the pinned sources (every input is SHA-256 checked; a changed input fails its pin).
#    Where urllib is refused by a proxy, fetch with curl first; the builder still verifies each digest.
WORK=$(mktemp -d)
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" <code>      # optional
python3 -I backend/tools/lexicon/build_lexicon.py <code> --out "$WORK/lex-<code>" --dry-run --source-cache "$WORK/cache"

# 2. Register the language row if step 0 showed none (statement per language below).

# 3. Load, one transaction (a failure rolls everything back). Version 1 for a first load.
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh <code> 1 "$WORK/lex-<code>"

# 4. Confirm.
psql "$DATABASE_URL" -c "select code, lexicon_version, (select count(*) from public.lemmas l where l.language = languages.code) as lemmas from public.languages where code = '<code>';"
```

5. **Afterwards, in the repository** (a commit for session F1 to land, not a deploy step): set `lexiconVersion: 1` in that language's block of `CONFIG.gatedLanguages` in `backend/supabase/functions/_shared/config.ts`. That turns check R3 of `python3 ios/tools/languages/acceptance.py --lang <code>` green. It does not serve the language: `gatedLanguages` is read by no job and no request.

If there is no database URL in the session (as on 9 December for French), the French record used a one-off function with a one-time token to stream the TSVs into `lexicon_stage_*` and then called `lexicon_apply('<code>', 1, 1)`. `tmp_lexicon_load` is being removed; ask the owner for a database URL instead of rebuilding it.

## Group A: the C2 content languages (load these first, in this order)

Rebuilt from this tree on 9 December 2026 with the commands above; lemma and form counts match C1's report. The digests are of the built `lemmas.tsv` and `forms.tsv`; compare them after your own build (`sha256sum`).

| Code | Source | Licence as declared | Lemmas | Forms | Coverage at 1,000 | lemmas.tsv SHA-256 | forms.tsv SHA-256 |
|---|---|---|---:|---:|---:|---|---|
| es | FrequencyWords 2018 + Spanish-AnCora | CC-BY-SA-4.0, CC-BY-4.0 | 21,289 | 35,750 | 80.39% | `ac883b3da3563aa69553876a08964158d2161c00a2540a6958c3d42cc759c336` | `0a02f921ad1c411e2e14dddcdfab65a2c1c2805edfd6f6d4e25794caacf100cf` |
| de | FrequencyWords 2018 + German-GSD | CC-BY-SA-4.0 | 27,490 | 36,269 | 79.03% | `01395d54378df2e29d491c318b7c2d1886db7e3b6312c2075d71d0c8fdbc9071` | `4d0a2698324a34e930165b618438c6265b734b0b391345673242218ae86da2f4` |
| nl | FrequencyWords 2018 + Dutch-Alpino | CC-BY-SA-4.0 | 13,400 | 17,952 | 83.54% | `6b9ade4373c9475b7d6248eb0cc57eaf9a8351113cac4fde9fdd642802be587d` | `6eee074df47fdfe490ae2e748fdc33620831cc7950f24f3f6d99cef519e04484` |
| sv | Språkbanken Twitter Mix | CC-BY-4.0 | 75,702 | 249,564 | 62.49% | `778e6396446ddf6598d87509fc8239553a8ba31b03350472bd4d776f2ccec2f8` | `32d29ab881b3c8268ad9d59ca8423393287ec007528c781fedfb4439a1d221e7` |
| pl | FrequencyWords + NKJP 1M 1.2 | CC-BY-SA-4.0, CC-BY-3.0-PL | 37,569 | 108,809 | 74.14% | `53ab54850651012823502a1c082e2cdf266f8b4c0120b3edbb3a2a8ea53d2c36` | `18ec7ea662465ab8dcad64a6db5f0435ca39e0f5ad600a45a7d11a9add74c3de` |
| tr | FrequencyWords 2018 + Turkish-BOUN | CC-BY-SA-4.0 | 9,844 | 30,768 | 69.52% | `87df4c92fa16f9e1eb05992abc505179f4f1591b4f99b2bb37804f02a7b05a3e` | `576d722cc05173a2096e3cbb0fcbbeec849d8d70c8435d5e7197821e499ad287` |
| id | FrequencyWords 2018 + Indonesian-GSD | CC-BY-SA-4.0 | 8,169 | 10,830 | 76.60% | `45f4c607cbdfd03c21cb368d5b86e7aeda5474103c7c725cfa69b6204346138b` | `3e4665fea6060c8d62d647d48a55a6c9ab7a3c33cb3522863fe5c16b8d7078b2` |

The `de` digests differ from the ones in `docs/codex/C2-final-verification.md` (`3fcf006a…`, `63a9246b…`); the other six match it. The German tables give the same frequency-screen counts as that receipt (251 mixed, 464 above, 378 unmatched), so the difference is in rows that the A1–A2 content does not touch; C2's receipt was taken against an earlier C1 revision.

### es (Spanish)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" es
python3 -I backend/tools/lexicon/build_lexicon.py es --out "$WORK/lex-es" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh es 1 "$WORK/lex-es"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('es', 'Spanish', false, false, 'spanish', 'es-pending-v0', '{latin-american-general}', '{MX}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### de (German)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" de
python3 -I backend/tools/lexicon/build_lexicon.py de --out "$WORK/lex-de" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh de 1 "$WORK/lex-de"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('de', 'German', false, false, 'german', 'de-pending-v0', '{german-standard}', '{DE}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### nl (Dutch)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" nl
python3 -I backend/tools/lexicon/build_lexicon.py nl --out "$WORK/lex-nl" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh nl 1 "$WORK/lex-nl"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('nl', 'Dutch', false, false, 'dutch', 'nl-pending-v0', '{netherlands-standard}', '{NL}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### sv (Swedish)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" sv
python3 -I backend/tools/lexicon/build_lexicon.py sv --out "$WORK/lex-sv" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh sv 1 "$WORK/lex-sv"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('sv', 'Swedish', false, false, 'swedish', 'sv-pending-v0', '{central-standard-swedish}', '{SE}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### pl (Polish)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" pl
python3 -I backend/tools/lexicon/build_lexicon.py pl --out "$WORK/lex-pl" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh pl 1 "$WORK/lex-pl"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('pl', 'Polish', false, false, 'simple', 'pl-pending-v0', '{standard-polish}', '{PL}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### tr (Turkish)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" tr
python3 -I backend/tools/lexicon/build_lexicon.py tr --out "$WORK/lex-tr" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh tr 1 "$WORK/lex-tr"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('tr', 'Turkish', false, false, 'turkish', 'tr-pending-v0', '{standard-turkish}', '{TR}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

### id (Indonesian)

```sh
python3 backend/tools/lexicon/prefetch_sources.py "$WORK/cache" id
python3 -I backend/tools/lexicon/build_lexicon.py id --out "$WORK/lex-id" --dry-run --source-cache "$WORK/cache"
DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh id 1 "$WORK/lex-id"
```

Registration, if the row is missing (values are this language's `CONFIG.gatedLanguages` block):

```sql
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, allowed_varieties, chart_region_codes, band_edges)
values ('id', 'Indonesian', false, false, 'indonesian', 'id-pending-v0', '{standard-indonesian}', '{ID}', '{500,1000,2000,3000,5000,8000,12000}')
on conflict (code) do update set band_edges = excluded.band_edges where public.languages.band_edges is null;
```

`pl`, `tr` and `id` get their `CONFIG.gatedLanguages` and `TargetLanguageConfig.gated` entries on this branch (they had none); the registration values above are those entries. `textSearchConfig` is `simple` for Polish because Postgres ships no Polish stemmer; `turkish` and `indonesian` exist in Postgres 12 and later.

## Group B: built, but held

- **it** (FrequencyWords + Morph-it! + Italian-TWITTIRO; 28,380 lemmas, 154,319 forms, 83.29% at 1,000; `lemmas.tsv` `88c4029ca5713f45…`, `forms.tsv` `dcd2beccc3cbbbbf…`). C1 holds it: the Morph-it! form tables are "internal pending the Italian curriculum's licensing decision" (C1-REPORT). Build and check only.
- **pt-BR** (FrequencyWords 2018 + Portuguese-Bosque; 14,971 lemmas, 23,501 forms, 81.01% at 1,000; `lemmas.tsv` `f06e5df8fb99a173…`, `forms.tsv` `b861cf9e1d454c54…`). `load_lexicon.sh` accepts only `^[a-z]{2,3}$` and checks the target against `PROVENANCE.json`, which says `pt-BR`; the app and server config use `pt`. No accepted command exists until one side changes (proposal below).

**Proposal for `pt-BR`** (an owner or lead decision, not applied): keep `pt` as the database and config code, and let `load_lexicon.sh` accept a provenance language that equals the target or begins with the target plus a hyphen (`pt-BR` for target `pt`). The change is one line in the provenance check of `load_lexicon.sh`; the load would then be `bash backend/tools/lexicon/load_lexicon.sh pt 1 "$WORK/lex-pt-BR"`, with the `pt` registration row from `CONFIG.gatedLanguages.pt` (`'pt', 'Portuguese (Brazil)', … 'portuguese', 'pt-pending-v0', '{brazilian}', '{BR}'`). C1 also notes that the Bosque treebank mixes Brazilian and European Portuguese.

## Group C: the other gated languages with a server config

Same three commands with the code substituted; each has a `CONFIG.gatedLanguages` block to take the registration values from. Not rebuilt in this session (counts are C1's).

| Code | Source | Licence as declared | Lemmas | Coverage at 1,000 | Note |
|---|---|---|---:|---:|---|
| ca | FrequencyWords 2018 + Catalan-AnCora | CC-BY-SA-4.0, CC-BY-4.0 | 11,794 | 81.25% |  |
| gl | FrequencyWords 2018 + Galician-PUD | CC-BY-SA-4.0 | 3,335 | 64.55% | Small: Galician-PUD limits the forms. |
| ro | FrequencyWords 2018 + Romanian-RRT | CC-BY-SA-4.0 | 13,642 | 72.98% |  |
| nb | FrequencyWords 2018 + Norwegian-Bokmaal | CC-BY-SA-4.0 | 15,736 | 84.54% |  |
| da | FrequencyWords 2018 + Danish-DDT | CC-BY-SA-4.0 | 10,072 | 83.61% |  |
| fi | FrequencyWords 2018 + Finnish-TDT | CC-BY-SA-4.0 | 12,755 | 70.32% |  |
| af | FrequencyWords 2018 + Afrikaans-AfriBooms | CC-BY-SA-4.0 | 2,315 | 75.97% | Small: only corpus-attested readings. |
| hu | FrequencyWords + Wiktionary | CC-BY-SA-4.0 | 28,515 | 62.51% | Dictionary headwords and attested inflections only. |

`en`: production already has an `en` row from migration 0030 (reverse videos: tokenizer `reverse-native`, no `band_edges`). A load would fail on `has no band_edges`, and setting them changes a row the reverse feed uses. Leave English until someone decides how the learner-English target and the reverse-pool row share it.

## Group D: built, no server config, and mostly too small to teach from

C1 says so itself: "A language can have a working builder and still lack sufficient coverage for learner-facing use." These have no `CONFIG.gatedLanguages` or `TargetLanguageConfig` entry (R1 and R2 fail), so there is no registration row to write yet. The build command works; do not load them in this push.

| Code | Source | Lemmas | Coverage at 1,000 |
|---|---|---:|---:|
| cs | CNC SYN2015 lemma list | 122,139 | 63.53% |
| sk | FrequencyWords 2018 + Slovak-SNK | 11,714 | 74.49% |
| hr | FrequencyWords 2018 + Croatian-SET | 14,930 | 74.01% |
| ru | FrequencyWords 2018 + Russian-GSD | 12,840 | 65.39% |
| el | FrequencyWords 2018 + Greek-GUD | 2,601 | 70.27% |
| ja | wordfreq + Japanese-GSD | 15,732 | 70.34% |
| ko | FrequencyWords 2018 + Korean-GSD | 4,355 | 21.93% |
| zh | wordfreq | 297,111 | 59.81% |
| hi | wordfreq + Wiktionary | 8,201 | 60.56% |
| ms | FrequencyWords + Wiktionary | 5,407 | 63.53% |
| vi | FrequencyWords 2018 + Vietnamese-VTB | 2,082 | 85.47% |
| tl | FLEURS + Tagalog-TRG | 112 | 39.83% |
| sw | Wikimedia + Wiktionary | 8,182 | 36.08% |
| ln | WAXAL + Wiktionary | 208 | 50.18% |
| ht | VOA Kreyòl + Wiktionary | 73 | 51.53% |
| jam | Wikimedia + Wiktionary | 509 | 35.03% |
| pcm | NaijaSynCor | 4,074 | 93.74% |
| so | FLEURS + Wiktionary | 382 | 17.51% |
| tw | WAXAL + Wiktionary | 267 | 48.62% |
| kea | FLEURS + Wiktionary | 278 | 24.94% |
| ha | FLEURS + Hausa-NorthernAutogramm | 42 | 12.05% |
| am | FLEURS + Amharic-ATT | 481 | 20.35% |
| zu | FLEURS + Wiktionary | 1,080 | 38.26% |

No command exists for **ar** (Egyptian Arabic: blocked, missing segment decisions and readings) or for the **ceb** primary (the 229-lemma FLEURS companion is an internal cross-check, built only with `--companion`). **fr** is already loaded (version 1, 65,141 lemmas).

## What a load changes, and what it does not

- It fills `lemmas` and `lemma_forms` for the language and stamps `languages.lexicon_version`. Lemma ids are kept across versions; a second load of the same version is an upsert.
- It does not enable the language, does not make it feed-ready and does not change any function. Lexical profiles start only when the language is in `CONFIG.languages` with its `lexiconVersion`, which is the promotion step after the whole runtime gate is green (`docs/languages/STANDARD.md` §4.2).
- To undo: `delete from public.lemma_forms where language = '<code>'; delete from public.lemmas where language = '<code>'; update public.languages set lexicon_version = null where code = '<code>';` (destructive; owner approval).
