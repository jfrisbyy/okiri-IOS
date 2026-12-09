# C3 delivery

[V] C3 ingested 71,437 catalogue rows into 71,437 edition records, 65,999 abstract work groups and 71,437 edition-specific atom manifests. The source catalogues cover 40 languages. Each manifest records the available formats, provenance and actual atom IDs. The metadata-only run contains no text atoms or activated feed/Kids assets.

| Candidate classification | Editions |
|---|---:|
| Strict public-domain dates under the source's listed terms | 9,743 |
| Versioned, per-item open licence in the catalogue | 2,152 |
| Blocked | 1,626 |
| Unknown | 57,916 |

[V] Two equivalent full builds produced the same snapshot hash. See the [run report](../../backend/tools/content-library/RUN-REPORT.md) for counts by language and catalogue, missing evidence, timings and the exact snapshot. Fourteen offline tests cover malformed and duplicate inputs, territorial/date/credit cases, work matching and ambiguous titles, local text digest verification, Unicode locators, withdrawal, idempotent replay and retention of the previous snapshot on failure. A real metadata-only takedown scoped to Global Storybooks item `fr/0008` selected one edition and zero atoms or derivatives. A synthetic versioned-text run exercised multi-level dependent assets while preserving a sibling edition.

## Decisions and pending evidence

- [V-doc] The catalogue README calls source rows candidates. Retain the exact edition URL, licence line as listed and source row digest. Per-use rights evidence and receiving-surface approval still determine what learners may see.
- [V-doc] The simplified package names each item a “source”; the library spec §2.1 uses source for a collection. The reader retains both identities. A collection withdrawal includes every one of its editions, and an item-scoped withdrawal selects one edition. Dedupe never transfers rights.
- [V-doc] Under strict 2026 policy, an inferred publication date from a creator's death leaves publication unknown. Translator or contributor evidence can independently hold a work. French and Russian wartime extension cases require a versioned territorial determination. The exact evidence may narrow that hold without relaxing an explicit source block.
- [V-doc] Spec §2.4 defines line and paragraph atoms. Poem/rhyme here name the splitter form. Locators describe real source substrings. Audio spans, media and paragraph counts cannot be inferred from a title.
- [V-doc] A Kids suitability guess only describes the source listing. Kids, school, marketing and feed usage require the appropriate activation and media-specific permissions. The SQL is a draft. No code in this package installs a migration, connects to a database, grants access or publishes media.
- The next content owner can resolve missing edition-specific publication or rights evidence, supply locally approved text bytes, and rerun with their digest. The schema owner can review stable atom keys, immutable rights and edition versions, RLS, lifecycle and migration sequencing before any later integration.

## Run locally

```sh
python3 -m unittest discover -s backend/tools/content-library/tests -v
python3 backend/tools/content-library/cli.py build
```

See the [tool README](../../backend/tools/content-library/README.md) for the local rights-evidence and text interfaces and a read-only withdrawal-plan example.

[V] A separate optional full-catalogue run traced all 99 lines of one real poem from Jens Baggesen's 1889 Danish edition directly to the Royal Danish Library's marked public-domain transcription. The withdrawal plan selected the one edition, its 99 versioned line atoms and two synthetic downstream references. All 71,436 unrelated edition and manifest records matched the original output. The default import still emits zero source-text atoms. [Rights, digests and exact checks](../../backend/tools/content-library/RUN-REPORT.md#optional-real-text-replay) · [Replay command](../../backend/tools/content-library/README.md#repeat-the-optional-danish-edition-check)
