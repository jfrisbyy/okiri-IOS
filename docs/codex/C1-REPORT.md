# P24 frequency lexicons

[V] By the current curriculum, 42 primary baselines built. One additional real-source build is an internal Cebuano FLEURS companion. The current Cebuano primary and Egyptian Arabic remain blocked. The measurements describe the pinned source and morphological coverage of each build. A language can have a working builder and still lack sufficient coverage for learner-facing use.

[V] The package used no database, paid API, production credentials, deployments or curriculum changes. The edition evidence was checked on 2026-12-09. The per-language reports identify every source digest, licence quotation, measurement and limitation. The coverage denominator includes primary tokens with no eligible mapping where the source supplies that mass. Different registers, tokenizers and denominators limit direct comparisons between targets.

| Target and evidence | Inputs | Declarations | Build | Lemmas | Coverage at 1,000 | Scope |
|---|---|---|---|---:|---:|---|
| [es](../../backend/tools/lexicon/languages/es/BUILD-REPORT.md) | FrequencyWords 2018 + Spanish-AnCora | CC-BY-SA-4.0, CC-BY-4.0 | BUILT | 21,289 | 80.39% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [de](../../backend/tools/lexicon/languages/de/BUILD-REPORT.md) | FrequencyWords 2018 + German-GSD | CC-BY-SA-4.0 | BUILT | 27,490 | 79.03% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [it](../../backend/tools/lexicon/languages/it/BUILD-REPORT.md) | FrequencyWords + Morph-it! + Italian-TWITTIRO | CC-BY-SA-4.0, CC-BY-SA-2.0 | BUILT | 28,380 | 83.29% | Morph-it! covers many inflections. TWITTIRO corroborates ambiguous readings where available. Remaining unsupported clitic splits, elision and editorial band overrides can affect ranking. Local form tables are internal pending the Italian curriculum’s licensing decision. |
| [pt-BR](../../backend/tools/lexicon/languages/pt-BR/BUILD-REPORT.md) | FrequencyWords 2018 + Portuguese-Bosque | CC-BY-SA-4.0 | BUILT | 14,971 | 81.01% | The frequency list is Brazilian. The Bosque treebank mixes varieties. Regional differentiation and the loader target predicate both require resolution before release. |
| [nl](../../backend/tools/lexicon/languages/nl/BUILD-REPORT.md) | FrequencyWords 2018 + Dutch-Alpino | CC-BY-SA-4.0 | BUILT | 13,400 | 83.54% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [sv](../../backend/tools/lexicon/languages/sv/BUILD-REPORT.md) | Språkbanken Twitter Mix | CC-BY-4.0 | BUILT | 75,702 | 62.49% | Counts attested SALDO/Sparv lexical readings under the permitted POS prefixes. The first source lemgram supplies the reading when several exist. |
| [pl](../../backend/tools/lexicon/languages/pl/BUILD-REPORT.md) | FrequencyWords + NKJP 1M 1.2 | CC-BY-SA-4.0, CC-BY-3.0-PL | BUILT | 37,569 | 74.14% | NKJP supplies observed contextual readings. A form absent from that 1M-word sample may still be ordinary Polish. This does not generate every SGJP paradigm or apply manually forced teaching bands. |
| [tr](../../backend/tools/lexicon/languages/tr/BUILD-REPORT.md) | FrequencyWords 2018 + Turkish-BOUN | CC-BY-SA-4.0 | BUILT | 9,844 | 69.52% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [id](../../backend/tools/lexicon/languages/id/BUILD-REPORT.md) | FrequencyWords 2018 + Indonesian-GSD | CC-BY-SA-4.0 | BUILT | 8,169 | 76.60% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [ca](../../backend/tools/lexicon/languages/ca/BUILD-REPORT.md) | FrequencyWords 2018 + Catalan-AnCora | CC-BY-SA-4.0, CC-BY-4.0 | BUILT | 11,794 | 81.25% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [gl](../../backend/tools/lexicon/languages/gl/BUILD-REPORT.md) | FrequencyWords 2018 + Galician-PUD | CC-BY-SA-4.0 | BUILT | 3,335 | 64.55% | Galician-PUD form coverage limits this edition. |
| [ro](../../backend/tools/lexicon/languages/ro/BUILD-REPORT.md) | FrequencyWords 2018 + Romanian-RRT | CC-BY-SA-4.0 | BUILT | 13,642 | 72.98% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [en](../../backend/tools/lexicon/languages/en/BUILD-REPORT.md) | FrequencyWords 2018 + English-EWT | CC-BY-SA-4.0 | BUILT | 12,630 | 83.42% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [nb](../../backend/tools/lexicon/languages/nb/BUILD-REPORT.md) | FrequencyWords 2018 + Norwegian-Bokmaal | CC-BY-SA-4.0 | BUILT | 15,736 | 84.54% | The no subtitle pool is not a variety label. The mapping is constrained to Bokmål treebank keys. Actual subtitle variety remains mixed. |
| [da](../../backend/tools/lexicon/languages/da/BUILD-REPORT.md) | FrequencyWords 2018 + Danish-DDT | CC-BY-SA-4.0 | BUILT | 10,072 | 83.61% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [fi](../../backend/tools/lexicon/languages/fi/BUILD-REPORT.md) | FrequencyWords 2018 + Finnish-TDT | CC-BY-SA-4.0 | BUILT | 12,755 | 70.32% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [af](../../backend/tools/lexicon/languages/af/BUILD-REPORT.md) | FrequencyWords 2018 + Afrikaans-AfriBooms | CC-BY-SA-4.0 | BUILT | 2,315 | 75.97% | Only corpus-attested Afrikaans-AfriBooms readings match the subtitle inventory. |
| [hu](../../backend/tools/lexicon/languages/hu/BUILD-REPORT.md) | FrequencyWords + Wiktionary | CC-BY-SA-4.0 | BUILT | 28,515 | 62.51% | Coverage is limited to unambiguous dictionary headwords or explicitly attested inflections. |
| [cs](../../backend/tools/lexicon/languages/cs/BUILD-REPORT.md) | CNC SYN2015 lemma list | CC-BY-4.0 | BUILT | 122,139 | 63.53% | CNC ranks on observed tokens (column 3). Only citation forms are mapped. Common Czech inflected forms and the spoken companion require separate admission. |
| [sk](../../backend/tools/lexicon/languages/sk/BUILD-REPORT.md) | FrequencyWords 2018 + Slovak-SNK | CC-BY-SA-4.0 | BUILT | 11,714 | 74.49% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [hr](../../backend/tools/lexicon/languages/hr/BUILD-REPORT.md) | FrequencyWords 2018 + Croatian-SET | CC-BY-SA-4.0 | BUILT | 14,930 | 74.01% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [ru](../../backend/tools/lexicon/languages/ru/BUILD-REPORT.md) | FrequencyWords 2018 + Russian-GSD | CC-BY-SA-4.0 | BUILT | 12,840 | 65.39% | Unmatched subtitle surfaces have no attested reading in this treebank. The source register remains subtitle dialogue. |
| [el](../../backend/tools/lexicon/languages/el/BUILD-REPORT.md) | FrequencyWords 2018 + Greek-GUD | CC-BY-SA-4.0 | BUILT | 2,601 | 70.27% | The Greek-GUD surface inventory limits mapping. |
| [ja](../../backend/tools/lexicon/languages/ja/BUILD-REPORT.md) | wordfreq + Japanese-GSD | CC-BY-SA-4.0 | BUILT | 15,732 | 70.34% | Treebank conventions surface citation spellings such as 為る. Ranking alone cannot select the preferred learner-facing spelling. |
| [ko](../../backend/tools/lexicon/languages/ko/BUILD-REPORT.md) | FrequencyWords 2018 + Korean-GSD | CC-BY-SA-4.0 | BUILT | 4,355 | 21.93% | Joined only exact lexical readings. Unsegmented eojeol or compound lemma representations frequently fail the join. |
| [zh](../../backend/tools/lexicon/languages/zh/BUILD-REPORT.md) | wordfreq | CC-BY-SA-4.0 | BUILT | 297,111 | 59.81% | Wordfreq segmented written spellings are identity form→lemma keys, with POS X. Script varieties and full dictionary segmentation still require review. |
| [hi](../../backend/tools/lexicon/languages/hi/BUILD-REPORT.md) | wordfreq + Wiktionary | CC-BY-SA-4.0 | BUILT | 8,201 | 60.56% | Coverage is limited to unambiguous dictionary headwords or explicitly attested inflections. |
| [ar](../../backend/tools/lexicon/languages/ar/BUILD-REPORT.md) | MASC transcripts | CC-BY-4.0 | BLOCKED | — | — | Missing exact Egyptian segment decisions and readings. |
| [ms](../../backend/tools/lexicon/languages/ms/BUILD-REPORT.md) | FrequencyWords + Wiktionary | CC-BY-SA-4.0 | BUILT | 5,407 | 63.53% | Coverage is limited to unambiguous dictionary headwords or explicitly attested inflections. |
| [vi](../../backend/tools/lexicon/languages/vi/BUILD-REPORT.md) | FrequencyWords 2018 + Vietnamese-VTB | CC-BY-SA-4.0 | BUILT | 2,082 | 85.47% | Only exact lexical keys join. Whitespace-separated source forms cannot represent the full Vietnamese multisyllabic lexicon in this edition. |
| [tl](../../backend/tools/lexicon/languages/tl/BUILD-REPORT.md) | FLEURS + Tagalog-TRG | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 112 | 39.83% | Tagalog-TRG has limited surface observations. Voice and focus paradigms need wider admitted readings. |
| [ceb](../../backend/tools/lexicon/languages/ceb/BUILD-REPORT.md) | FLEURS + Cebuano-GJA (companion) | CC-BY-4.0, CC-BY-SA-4.0 | PRIMARY BLOCKED / COMPANION BUILT | 229 | 50.75% | Cebuano-GJA provides few compatible observed forms. The grammar sample and the read-speech source have different vocabulary. |
| [sw](../../backend/tools/lexicon/languages/sw/BUILD-REPORT.md) | Wikimedia + Wiktionary | CC-BY-SA-4.0 | BUILT | 8,182 | 36.08% | Article namespace from Swahili Wikipedia. Written topics and names bias the sample. Only unambiguous dictionary mappings enter. |
| [ln](../../backend/tools/lexicon/languages/ln/BUILD-REPORT.md) | WAXAL + Wiktionary | CC-BY-SA-4.0 | BUILT | 208 | 50.18% | 300 WAXAL transcription rows, the first 100 of each split. Repeated image-description vocabulary can dominate the results. Full projection hit HTTP 429. |
| [ht](../../backend/tools/lexicon/languages/ht/BUILD-REPORT.md) | VOA Kreyòl + Wiktionary | public-domain, CC-BY-SA-4.0 | BUILT | 73 | 51.53% | Two original credited newsroom editions and nine accepted narrative paragraphs. Tiny register-specific sample. |
| [jam](../../backend/tools/lexicon/languages/jam/BUILD-REPORT.md) | Wikimedia + Wiktionary | CC-BY-SA-4.0 | BUILT | 509 | 35.03% | Article namespace from Jamaican Wikipedia. Source and reference dictionary overlap only partly, and variant spellings remain distinct. |
| [pcm](../../backend/tools/lexicon/languages/pcm/BUILD-REPORT.md) | NaijaSynCor | CC-BY-SA-4.0 | BUILT | 4,074 | 93.74% | NaijaSynCor provides 4,074 observed citation keys. Its 100% coverage at 5,000 measures only accepted lexical tokens in this treebank. |
| [so](../../backend/tools/lexicon/languages/so/BUILD-REPORT.md) | FLEURS + Wiktionary | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 382 | 17.51% | FLEURS read speech joined to explicit dictionary forms. Limited Somali surface and inflection coverage. |
| [tw](../../backend/tools/lexicon/languages/tw/BUILD-REPORT.md) | WAXAL + Wiktionary | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 267 | 48.62% | 300 WAXAL transcription rows, the first 100 of each split. Domain and sample size constrain ranks. Full projection hit HTTP 429. |
| [kea](../../backend/tools/lexicon/languages/kea/BUILD-REPORT.md) | FLEURS + Wiktionary | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 278 | 24.94% | FLEURS unique prompt IDs joined to explicit dictionary readings. This small overlap cannot establish Santiago variety throughout. |
| [ha](../../backend/tools/lexicon/languages/ha/BUILD-REPORT.md) | FLEURS + Hausa-NorthernAutogramm | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 42 | 12.05% | FLEURS and Hausa-NorthernAutogramm yield a particularly sparse lexical intersection. The corpus-to-treebank overlap is too small to support a teaching progression. |
| [am](../../backend/tools/lexicon/languages/am/BUILD-REPORT.md) | FLEURS + Amharic-ATT | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 481 | 20.35% | FLEURS read speech shares only a small lexical intersection with Amharic-ATT. Prefix and suffix segmentation remain outside this baseline. |
| [zu](../../backend/tools/lexicon/languages/zu/BUILD-REPORT.md) | FLEURS + Wiktionary | CC-BY-4.0, CC-BY-SA-4.0 | BUILT | 1,080 | 38.26% | A single read-speech source and explicit dictionary entries leave noun and verb inflections unassigned. |
| [fr](../../backend/tools/lexicon/languages/fr/BUILD-REPORT.md) | Lexique 4.15 | CC-BY-SA-4.0 | BUILT | 65,141 | 88.45% | Uses the existing frequency builder, lexical flags and French sanity checks. Its fixed builtAt is a reproducibility label. |


## Replay and maintainer load commands

[V-doc] Build in a new scratch directory from a full checkout, e.g. `python3 -I backend/tools/lexicon/build_lexicon.py es --out /tmp/lex-es --dry-run`. A verified cache can be supplied via `--source-cache /path/to/digest-cache`. A changed input must fail its original pin. Retain authorized source snapshots for repeatability when a publisher replaces its download. WAXAL sample sizes are edition pins. Increasing a sample is a new reviewed edition.

[V-doc] A maintainer with an approved target, registered matching band edges, reviewed release decision and configured DATABASE_URL sets APPROVED_VERSION to the target’s authorized positive version. Run the corresponding line in that target’s shell. All commands below are handoffs; none was executed against a database. A fresh store and an upgrade may require different version numbers. Additional configuration and deployment are owned by the release maintainer. [Loader](../../backend/tools/lexicon/load_lexicon.sh) · [Migration](../../backend/migrations/0010_lexicon.sql)

```sh
bash backend/tools/lexicon/load_lexicon.sh es "${APPROVED_VERSION:?set the authorized version for es}" /tmp/lex-es
bash backend/tools/lexicon/load_lexicon.sh de "${APPROVED_VERSION:?set the authorized version for de}" /tmp/lex-de
# Italian form distribution remains under review. Keep the dry-run result internal.
bash backend/tools/lexicon/load_lexicon.sh nl "${APPROVED_VERSION:?set the authorized version for nl}" /tmp/lex-nl
bash backend/tools/lexicon/load_lexicon.sh sv "${APPROVED_VERSION:?set the authorized version for sv}" /tmp/lex-sv
bash backend/tools/lexicon/load_lexicon.sh pl "${APPROVED_VERSION:?set the authorized version for pl}" /tmp/lex-pl
bash backend/tools/lexicon/load_lexicon.sh tr "${APPROVED_VERSION:?set the authorized version for tr}" /tmp/lex-tr
bash backend/tools/lexicon/load_lexicon.sh id "${APPROVED_VERSION:?set the authorized version for id}" /tmp/lex-id
bash backend/tools/lexicon/load_lexicon.sh ca "${APPROVED_VERSION:?set the authorized version for ca}" /tmp/lex-ca
bash backend/tools/lexicon/load_lexicon.sh gl "${APPROVED_VERSION:?set the authorized version for gl}" /tmp/lex-gl
bash backend/tools/lexicon/load_lexicon.sh ro "${APPROVED_VERSION:?set the authorized version for ro}" /tmp/lex-ro
bash backend/tools/lexicon/load_lexicon.sh en "${APPROVED_VERSION:?set the authorized version for en}" /tmp/lex-en
bash backend/tools/lexicon/load_lexicon.sh nb "${APPROVED_VERSION:?set the authorized version for nb}" /tmp/lex-nb
bash backend/tools/lexicon/load_lexicon.sh da "${APPROVED_VERSION:?set the authorized version for da}" /tmp/lex-da
bash backend/tools/lexicon/load_lexicon.sh fi "${APPROVED_VERSION:?set the authorized version for fi}" /tmp/lex-fi
bash backend/tools/lexicon/load_lexicon.sh af "${APPROVED_VERSION:?set the authorized version for af}" /tmp/lex-af
bash backend/tools/lexicon/load_lexicon.sh hu "${APPROVED_VERSION:?set the authorized version for hu}" /tmp/lex-hu
bash backend/tools/lexicon/load_lexicon.sh cs "${APPROVED_VERSION:?set the authorized version for cs}" /tmp/lex-cs
bash backend/tools/lexicon/load_lexicon.sh sk "${APPROVED_VERSION:?set the authorized version for sk}" /tmp/lex-sk
bash backend/tools/lexicon/load_lexicon.sh hr "${APPROVED_VERSION:?set the authorized version for hr}" /tmp/lex-hr
bash backend/tools/lexicon/load_lexicon.sh ru "${APPROVED_VERSION:?set the authorized version for ru}" /tmp/lex-ru
bash backend/tools/lexicon/load_lexicon.sh el "${APPROVED_VERSION:?set the authorized version for el}" /tmp/lex-el
bash backend/tools/lexicon/load_lexicon.sh ja "${APPROVED_VERSION:?set the authorized version for ja}" /tmp/lex-ja
bash backend/tools/lexicon/load_lexicon.sh ko "${APPROVED_VERSION:?set the authorized version for ko}" /tmp/lex-ko
bash backend/tools/lexicon/load_lexicon.sh zh "${APPROVED_VERSION:?set the authorized version for zh}" /tmp/lex-zh
bash backend/tools/lexicon/load_lexicon.sh hi "${APPROVED_VERSION:?set the authorized version for hi}" /tmp/lex-hi
bash backend/tools/lexicon/load_lexicon.sh ms "${APPROVED_VERSION:?set the authorized version for ms}" /tmp/lex-ms
bash backend/tools/lexicon/load_lexicon.sh vi "${APPROVED_VERSION:?set the authorized version for vi}" /tmp/lex-vi
bash backend/tools/lexicon/load_lexicon.sh tl "${APPROVED_VERSION:?set the authorized version for tl}" /tmp/lex-tl
bash backend/tools/lexicon/load_lexicon.sh sw "${APPROVED_VERSION:?set the authorized version for sw}" /tmp/lex-sw
bash backend/tools/lexicon/load_lexicon.sh ln "${APPROVED_VERSION:?set the authorized version for ln}" /tmp/lex-ln
bash backend/tools/lexicon/load_lexicon.sh ht "${APPROVED_VERSION:?set the authorized version for ht}" /tmp/lex-ht
bash backend/tools/lexicon/load_lexicon.sh jam "${APPROVED_VERSION:?set the authorized version for jam}" /tmp/lex-jam
bash backend/tools/lexicon/load_lexicon.sh pcm "${APPROVED_VERSION:?set the authorized version for pcm}" /tmp/lex-pcm
bash backend/tools/lexicon/load_lexicon.sh so "${APPROVED_VERSION:?set the authorized version for so}" /tmp/lex-so
bash backend/tools/lexicon/load_lexicon.sh tw "${APPROVED_VERSION:?set the authorized version for tw}" /tmp/lex-tw
bash backend/tools/lexicon/load_lexicon.sh kea "${APPROVED_VERSION:?set the authorized version for kea}" /tmp/lex-kea
bash backend/tools/lexicon/load_lexicon.sh ha "${APPROVED_VERSION:?set the authorized version for ha}" /tmp/lex-ha
bash backend/tools/lexicon/load_lexicon.sh am "${APPROVED_VERSION:?set the authorized version for am}" /tmp/lex-am
bash backend/tools/lexicon/load_lexicon.sh zu "${APPROVED_VERSION:?set the authorized version for zu}" /tmp/lex-zu
bash backend/tools/lexicon/load_lexicon.sh fr "${APPROVED_VERSION:?set the authorized version for fr}" /tmp/lex-fr
```

[V-doc] The loader currently accepts only `^[a-z]{2,3}$` and verifies that the requested target matches provenance. There is no accepted command for `pt-BR` at this revision. Proposed owner change: admit a registered regional target consistently across the registry, staging and application. Once admitted, use `bash backend/tools/lexicon/load_lexicon.sh pt-BR "$APPROVED_VERSION" /tmp/lex-pt-BR`. Egyptian Arabic and the current Cebuano primary have no load commands. The 229-lemma Cebuano FLEURS companion is restricted to internal cross-checks and can be built explicitly with --companion.

[V-doc] Curriculum alignment was rechecked against langs-a e88933bdc7e328dbf73e7a464f3a3d930e5593fa and langs-b cd099a1da3b7ae549aa89448cc62e19ea8acbbcd. The Cebuano primary moved from FLEURS to FineWeb-2. The project-wide standard admits ODC-By-1.0, while the narrower uploaded C1 grant list omits it. The primary manifest records the publisher's SHA-256 for both Parquet editions, the source declaration and the actual licence.

## Rights questions for distribution

- [I] For FineWeb-2, confirm ODC-By-1.0 admission for this package and evaluate Common Crawl’s terms and rights in the underlying web pages. The FLEURS results do not measure FineWeb-2.
- [I] Verify upstream rights for the precise register and delivery channel. FrequencyWords grants CC BY-SA on its content; the underlying subtitles derive from heterogeneous titles and contributors. Confirm permitted redistribution of derived tables and the publication/attribution method for iOS and hosted use.
- [I] Confirm which layers of FLEURS, upstream FLORES translations, WAXAL text projections, and linguistic treebank annotations carry separate attribution, adaptation or database obligations. Only textual inputs selected in the manifests enter these builds.
- [I] Confirm the distribution arrangement for wordfreq, including bundled corpus-specific notices and any source-database conditions. Preserve notice files. Review compatibility with Wiktionary and Wikimedia share-alike obligations and DB/DRM terms before packaging derived tables.
- [I] Confirm how Wiktionary contributor history, Kaikki extraction credit, Wikipedia revision attribution, and CC BY-SA 4.0 publication obligations should be exposed. Exact Wiktionary resource hashes are required when an upstream export URL is mutable.
- [I] Confirm the territorial scope of US federal public-domain treatment and the status of each Haitian reporting contribution before distributing a derivative. Third-party or wire items require independent permission. Corpus-wide approval cannot be inferred from two staff-credited editions.
- [I] Confirm Språkbanken's statistical release terms and platform-specific rights for the Swedish source, including the correct citation and share-alike delivery, before shipping any derived tables. Confirm French Lexique credits against its included grant.
- [I] For Arabic, confirm source/channel rights and approved dialect evidence before admitting any derived Egyptian list. Legal clearance does not in itself resolve the missing track labels.

## Checks

[V] `python3 -m unittest discover backend/tools/lexicon/tests` exercises integrity, TSV rendering, normalization, source-specific formats, script admission, MASC refusal, projected transcription and per-language adapter registrations. Every built target ran through the real source parser. French delegated to the existing reviewed builder and its original sanity checks. Local outputs and corpora were left out of Git.

[V] A later real-source recheck upgraded Italian and Polish from small UD-backed baselines. Italian now uses Morph-it! 0.4.8 with observed TWITTIRO readings. Polish uses the exact source licence included in NKJP 1M 1.2. The package regression suite passed 19 tests including both original archive layouts, alternate readings and an Italian noun whose singular and plural coincide with verb forms.
