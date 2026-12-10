# Offline content library intake

This Python 3.10+ tool imports the metadata snapshot under `backend/seed/catalogue`, models each collection, groups abstract works, preserves separately attributed editions and optionally splits a supplied local edition into versioned atoms. Source data stays in place. Outputs go under `/tmp/content-library-out`. No network, database client, application credential or installation is needed.

```sh
python3 -m unittest discover -s backend/tools/content-library/tests -v
python3 backend/tools/content-library/cli.py build
```

Read the snapshot ID in `/tmp/content-library-out/CURRENT`. Each snapshot contains compressed JSONL files named sources, works, editions, atom-manifests and atoms, plus summary.json, sample.jsonl and checksums.json. The manifest is written last. A failure before publication leaves the previous CURRENT pointer intact. Identical inputs and code reproduce identical snapshot bytes. Select a specific snapshot for any plan.

```sh
python3 backend/tools/content-library/cli.py takedown \
  --snapshot /tmp/content-library-out/SNAPSHOT_ID \
  --source global_storybooks --item fr/0008 --plan /tmp/withdrawal.json
```

Omit `--item` to evaluate the whole collection. Supply `--derivatives path.jsonl` for additional lineage: each row has a unique `id`, a `kind`, an optional `content_hash`, and `inputs` with `type` (atom or derivative) and `id`. A plan returns the exact affected editions, atoms, transitive derivatives and content hashes. Shared abstract work membership never withdraws a sibling edition. Review referenced blobs for other live provenance before storage reclamation. Nothing is unpublished or deleted by the tool.

## How each specification section maps to the implementation

[V-doc] References below are to `docs/content-library-spec.md` (8 Dec 2026), `docs/read-and-library-spec.md` §§6 and 10, the catalogue README and the Kids spec §§3.2 and 4.3–4.4.

| Sections | C3 implementation |
|---|---|
| 0–1, principle | Metadata enters once. Every output keeps stable source identifiers. The tool never publishes or evaluates a learner. |
| 2, object model | Reader yields one source-item envelope. `sources.jsonl.gz` records collections; a work owns separate editions; atoms carry item-specific attribution and revision. A collection-wide default never confers item rights. |
| 3, presence and fetching | Default imports metadata only. The input row SHA and original per-item URL are provenance. Every edition has an atom manifest. Its list stays empty until verified local bytes yield actual spans. A title creates no text atom. Optional strictly local input is described below. |
| 4, deduplication | Global Storybooks explicitly references African Storybook; LibriVox sometimes links the exact Gutenberg work. Otherwise use NFC/case-folded title, reviewed leading articles, language and all named authors. When multiple editions in a collection have the same name or external IDs conflict, retain them separately. Missing authors never trigger a title-only merge. |
| 5, versioning | Deterministic UUIDs for works and source editions. Separate normalized-content SHA for local texts. Changed bytes create different atoms. Snapshot hashes identify the exact complete run. |
| 6, rights and takedown | Review classes are PUBLIC_DOMAIN, OPEN_LICENSED, BLOCKED and UNKNOWN. Per-item evidence stays attached. Publication and all creator dates are both required for PD. Storefront blocks remain attached; absent or unrecognized storefront receives the union. Withdrawal traverses actual lineage and returns a plan. |
| 7, transformations | The plain splitter supports chapter/paragraph prose and line atoms for poems and rhymes. Inferred quotes, rewrites, media and generated learning content are outside this importer. |
| 8, ingest | Sorted local files and line validation. Unknown input, malformed rows, duplicates, bad local-text hashes or an interrupted run do not replace a prior complete snapshot. |
| 9, persistence | Review-only schema under sql-draft. No migrations or database writes. |
| 10, surfaces | Read/Feed eligibility, approved school and Kids supply, source-specific media grants and marketing publication require their consuming systems. `guess_yes` remains a source hint. |
| 11–13, roadmap | C3 covers offline candidate modelling. Automated host fetching, scheduling, activation, hosted withdrawals and downstream rights review remain separate stages. |

## Catalogue field mapping

All 13 JSONL files use the documented common schema. File/line and SHA-256 preserve the original row. `collection,id` identify the edition. Title/creators/language inform work grouping. Licence, dates, tier and storefront blocks inform rights. Every record retains declared formats, URL, attribution and Kids guess.

| File | Source-specific interpretation |
|---|---|
| african_storybook | An item ID can anchor related translations. Unversioned CC BY is held. |
| global_storybooks | Keep the language-specific source item. Recognize the ASb original URL in notes and preserve edition credits. |
| aozora_bunko | Keep zero-padded item IDs. Read creator roles and dates; supplied early edition dates can establish an upper bound. |
| dbnl_pd | Group by title and named authors; test edition date and every creator even for a DBNL PD row. |
| hindawi | A collection-level “PD or CC BY” statement leaves the book colophon unresolved. |
| kalliope | A row is a collection or published work; poetry metadata identifies no individual verse text. |
| kb_adl | An edition publication later than the cutoff leaves original publication unresolved. |
| librivox | Keep the recording as a distinct edition; a Gutenberg source link can join works. Underlying translation and recording evidence still need review. |
| librivox_en | Uses the same collection namespace; detect ID collisions across the two input files. |
| project_gutenberg | PD-US and the source's lifetime inference cannot supply a missing publication year. |
| project_gutenberg_en | Uses the same namespace, with a separately filtered English sample. |
| standard_ebooks | Source-owned CC0 additions do not clear the entire book. Every creator and first publication are checked. |
| wolne_lektury | Edition/audio credit and underlying text/translation can have different grants. Hold for per-edition evidence. |

## Local atom demonstration

Supply `--text-manifest path.json`. Use a JSON array of entries with collection, id, path relative to the manifest, sha256 of the exact bytes, evidence_url equal to the item URL, and form (prose, poem or rhyme). Supply only locally authorized text for that edition. The default run fetches nothing. Local atomisation checks rights class, declared text format and hash; it creates review records without activating an edition. Its evidence URL is a provenance assertion from the caller. Binding a URL and digest cannot authenticate an external licence.

UTF-8 input is normalized to NFC and LF; offsets are half-open Unicode code-point ranges in that representation. Hash-prefixed chapter headings are explicit; text without one can have unparented paragraphs. Blank lines separate prose paragraphs and each nonempty verse line is its own atom. Oversized atoms fail the build rather than truncating text. A production source-specific splitter would additionally strip boilerplate and validate aligned media, exact-use rights and licensed format.


## Territorial evidence

An edition qualifying on dates retains conservative FR and RU holds pending curated wartime-extension determinations. Optional `--territory-evidence path.json` takes an array of separately reviewed records. Each names the exact collection, id, source row_sha256, storefront (FR or RU), decision (clear or block), evidence_url and ISO checked_on date. Stale, duplicate or unmatched determinations fail the run. Clearing an extension hold preserves any other explicit restriction in that edition's catalogue record. Unknown storefronts receive the union rule. French, Russian and other territorial eligibility can change with new evidence without rewriting the catalogue.

## Repeat the optional Danish edition check

From a full checkout, first run the default build above. This separate command checks the source declaration, fetches one pinned member of the Royal Danish Library's public-domain Danish dataset with HTTP Range and runs both the full build and dry-run withdrawal. Give each concurrent run its own scratch directory outside the checkout. It fails if the recorded rights, archive or exact text no longer match.

```sh
python3 backend/tools/content-library/replays/baggesen.py \
  --catalogue backend/seed/catalogue \
  --baseline /tmp/content-library-out/cb0de27e4eeb5785460c9c8060156f69bd9b2aef8664486db16c47c0a765ed74 \
  --scratch /tmp/content-library-baggesen
```

The run report records the pre-1931 print, author, edition, complete selected poem, projection, digests, territorial holdbacks and withdrawal result. The command writes the selected poem in plain text and in the compressed snapshot only in the requested scratch directory.
