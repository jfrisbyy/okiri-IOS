# Full catalogue run

[V] Two local CPython replays of the checked-in catalogue inputs on 9 December 2026 produced the same SHA-256 snapshot. The classification uses the 2026 cutoffs. No sources were downloaded and local atom fixtures were excluded from the full run.

- Input repository revision `efee6dba8c60aa9cf6b05e11511801ed14cb69db`; catalogue subtree `cf7e5a654e750aea8fb324336e7bd433e01ac92c`.
- Snapshot `cb0de27e4eeb5785460c9c8060156f69bd9b2aef8664486db16c47c0a765ed74`. Recorded elapsed times were 11.173 and 11.672 seconds.
- 13 catalogue shards; 11 collections; 40 languages; 71,437 source items and distinct editions.
- 65,999 work groups. 3,865 contain multiple editions, with 5,438 editions beyond one per work. These are deterministic associations under the documented conservative matching rules.
- 71,437 edition atom manifests. 0 source-text atoms. 0 learner-visible or Kids-approved releases. No source bytes were bundled.
- The committed sample contains 200 metadata projections interleaved by catalogue in sorted file order.

## By catalogue

| Catalogue | Rows | PUBLIC_DOMAIN | OPEN_LICENSED | BLOCKED | UNKNOWN |
|---|---:|---:|---:|---:|---:|
| african_storybook | 1902 | 0 | 1826 | 0 | 76 |
| aozora_bunko | 4449 | 4449 | 0 | 0 | 0 |
| dbnl_pd | 7447 | 4393 | 0 | 6 | 3048 |
| global_storybooks | 326 | 0 | 326 | 0 | 0 |
| hindawi | 1745 | 0 | 0 | 0 | 1745 |
| kalliope | 1149 | 660 | 0 | 58 | 431 |
| kb_adl | 253 | 241 | 0 | 0 | 12 |
| librivox | 2516 | 0 | 0 | 0 | 2516 |
| librivox_en | 12704 | 0 | 0 | 0 | 12704 |
| project_gutenberg | 16064 | 0 | 0 | 1257 | 14807 |
| project_gutenberg_en | 13638 | 0 | 0 | 0 | 13638 |
| standard_ebooks | 1551 | 0 | 0 | 305 | 1246 |
| wolne_lektury | 7693 | 0 | 0 | 0 | 7693 |
| Total | 71437 | 9743 | 2152 | 1626 | 57916 |

## By language

| Language | Rows | PUBLIC_DOMAIN | OPEN_LICENSED | BLOCKED | UNKNOWN |
|---|---:|---:|---:|---:|---:|
| af | 279 | 0 | 262 | 6 | 11 |
| am | 312 | 0 | 311 | 0 | 1 |
| ar | 1751 | 0 | 0 | 0 | 1751 |
| ca | 109 | 0 | 0 | 17 | 92 |
| ceb | 3 | 0 | 0 | 1 | 2 |
| cs | 13 | 0 | 0 | 6 | 7 |
| da | 1360 | 852 | 0 | 54 | 454 |
| de | 3332 | 0 | 0 | 328 | 3004 |
| el | 283 | 0 | 29 | 4 | 250 |
| en | 27893 | 0 | 0 | 305 | 27588 |
| es | 1516 | 0 | 29 | 73 | 1414 |
| fi | 3714 | 0 | 0 | 495 | 3219 |
| fr | 4575 | 0 | 29 | 73 | 4473 |
| gl | 3 | 0 | 0 | 0 | 3 |
| ha | 139 | 0 | 139 | 0 | 0 |
| hi | 2 | 0 | 0 | 0 | 2 |
| hr | 1 | 0 | 0 | 0 | 1 |
| ht | 29 | 0 | 29 | 0 | 0 |
| hu | 656 | 0 | 0 | 12 | 644 |
| id | 1 | 0 | 0 | 0 | 1 |
| it | 1201 | 0 | 0 | 27 | 1174 |
| ja | 4508 | 4449 | 0 | 14 | 45 |
| jam | 29 | 0 | 29 | 0 | 0 |
| kea | 5 | 0 | 5 | 0 | 0 |
| ko | 3 | 0 | 0 | 0 | 3 |
| ln | 26 | 0 | 26 | 0 | 0 |
| nb | 87 | 12 | 0 | 4 | 71 |
| nl | 8779 | 4393 | 0 | 156 | 4230 |
| pcm | 24 | 0 | 24 | 0 | 0 |
| pl | 7786 | 0 | 29 | 2 | 7755 |
| pt-BR | 765 | 0 | 0 | 17 | 748 |
| ro | 8 | 0 | 0 | 0 | 8 |
| ru | 90 | 0 | 0 | 1 | 89 |
| so | 100 | 0 | 100 | 0 | 0 |
| sv | 344 | 37 | 0 | 26 | 281 |
| sw | 638 | 0 | 638 | 0 | 0 |
| tl | 62 | 0 | 0 | 4 | 58 |
| tw | 156 | 0 | 154 | 0 | 2 |
| zh | 463 | 0 | 0 | 1 | 462 |
| zu | 392 | 0 | 319 | 0 | 73 |
| Total | 71437 | 9743 | 2152 | 1626 | 57916 |

## Missing evidence

| Reason | Editions |
|---|---:|
| `first_publication_missing` | 27647 |
| `underlying_text_translation_and_audio_evidence` | 15220 |
| `edition_and_underlying_text_evidence` | 7693 |
| `creator_death_missing` | 5523 |
| `per_item_colophon_required` | 1745 |
| `per_item_licence_or_version_missing` | 76 |
| `edition_year_above_cutoff_first_publication_unknown` | 12 |

[V-doc] The catalogue README identifies Turkish, Indonesian, Korean and other thin collections in its per-language table. In these inputs tr, sk, ms and vi had no catalogue rows. The classifications describe source-item metadata under the library spec. Edition licence text, any needed publisher confirmation, territorial checks and downstream approval remain separate evidence.

## Reproduction

From a full checkout of the named branch, use the commands in README.md. Check the digest against CURRENT after each run, validate every stored file against checksums.json and compare sample-200.jsonl to sample.jsonl. The sample omits third-party text.

## Optional real-text replay

[V] On 9 December 2026, a second full-catalogue run supplied one selected poem from the 1889 Danish volume *Eventyr og Fortællinger*. The library's 2025 machine-readable transcription dataset identifies the Royal Danish Library and the Society for Danish Language and Literature as producers. Its item metadata says “Public Domain Mark 1.0”. The publication statement inside the exact archived TEI names the printing in Copenhagen in 1889. The portal identifies the volume within an 1889–1903 series. Its author Jens Baggesen died in 1826. The transcript used here comes from the dataset the rights statement describes. The portal's general copyright notice covers additional material. [Dataset and rights](https://loar.kb.dk/handle/1902/49121) · [Machine-readable declaration](https://loar.kb.dk/server/api/pid/find?id=1902/49121) · [Exact volume](https://tekster.kb.dk/text/adl-texts-baggesen01val-root) · [Author biography](https://tekster.kb.dk/text/adl-authors-baggesen-p-root)

[V] Source item `kb_adl/baggesen01val` qualifies under the 2026 strict-date rule in DK and US. The default FR and RU territorial holds still apply. HTTP 206 returned only bytes 2,669,788–3,029,250 inclusive of the pinned 36,270,732-byte ZIP. Its single extracted member `mekuni_adl_dataset/baggesen01val.xml` was 1,378,858 bytes, SHA-256 `aa3d4dfc013a7b3021e895f744d8e689b0611de9262f3d072814f058d23ee1ba`. The example takes every verse line of *Det fortvivlede Mord*, TEI section `workid56682`, whose page markers are 6–8. It selects the body, flattens inline typography and XML whitespace, preserves the archived spelling, joins the 99 lines with LF and normalizes to NFC. The projected text weighs 3,956 UTF-8 bytes, SHA-256 `7ae927cfe565bd05d2009052ccdf9a3ee7978dc1b22ab4409180da203bf38419`. This extraction covers one complete poem within the volume. All remaining texts and the source files stay outside Git. [Poem in the volume](https://tekster.kb.dk/text/adl-texts-baggesen01val-shoot-workid56682) · [Archived dataset bitstream](https://loar.kb.dk/server/api/core/bitstreams/039e07ee-b9ba-48f8-8ff5-dee1acefdfc9/content)

| Verified output | Result |
|---|---|
| Optional snapshot | `a73833fc1cf2b2cb4ea06e420d95846257f5a25a390f52b5d3f44ff1addb1f47` |
| Source row SHA-256 | `41c56d5ba1c39cb9fb72d377002aa16676ffdfdbe30668a374aff84fe127ea71` |
| Work / edition | `c1cb99c1-0e69-5202-ba97-7b989430e42d` / `199184cf-5414-577c-a293-bbddac3206ab` |
| First / last line atom | `97116adf-2cda-5420-8634-038cf5c6aca9` / `12104b29-8bda-5a6d-bd2d-c64afae44c6c` |
| Dry-run withdrawal SHA-256 | `ad9f241880f5b3fb4ca2e2d04a623b45cd3995511992b5aa63ab4f9ec287cb30` |

[V] All 99 UTF-8 atom hashes matched the exact projected substrings at their recorded Unicode offsets. The plan selected one edition, its 99 real atoms, their hashes, the projected edition hash, and two synthetic transitive consumers that referenced the first real atom. An independent control consumer was excluded. All other 71,436 edition **and** manifest records matched the default snapshot, including Baggesen's 1890 volume. Two full builds with the local text reproduced this snapshot and plan in 10.491 and 10.659 build seconds. Every output remains in local review. This exercise produced zero learner or Kids releases.
