# Afrikaans (af): reviews and disagreement log

```gate
language: af
reviewer_a: reviewA:af workflow agent 2026-12-09
reviewer_b: reviewB:af workflow agent 2026-12-09
independent: yes
findings_a: 23
findings_b: 22
applied: 43
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 16
evidence_sources_unreachable: 1
evidence_tags_upgraded: 29
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviews of the four Afrikaans curriculum files (`docs/curriculum/af.md`,
`notes/af.md`, `phonology/af.md`, `frequency/af.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

What the resolver checked today (2026-12-09): the af.wiktionary entry for *pers*
(https://af.wiktionary.org/wiki/pers: adjective "rooiblou", /pɛrs/, no *pêrs*) [V]; Wikipedia
"Afrikaans grammar" (https://en.wikipedia.org/wiki/Afrikaans_grammar: "Modern Afrikaans also
lacks a pluperfect"; the diminutive rules; nothing on articles with professions) [V, secondary];
and the pinned FrequencyWords file (sha256 c3c0a0a2…cff9 matches the gate block): the eight
hyphenated forms in the top 3,000, *t* at rank 204 with 178 tokens, *hys* and *daars* with 4
tokens each [V, computed: scan of the pinned file].

Outcome counts: 45 findings (23 + 22); 43 applied, 2 owner, 0 rejected. The two `owner` findings
(A6, B9, the *pers* spelling) had their safe part applied, but the spelling decision is the
owner's. Every owner row in the log is also a numbered call in the map's "Judgement calls to
verify" (§6, calls 11–17).

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | `vowels-and-length` (A1 table and concepts block) | major | Says doubled vowel letters mark long vowels in open syllables; AWS doubles in closed syllables and writes a single letter in open ones, as the phonology and notes files say. | applied (description corrected in both places) |
| A2 | map | `g-sound` (A1 table and concepts block) | major | "a k sound only in a few loans and in -ng" is wrong: the non-fricative value is plosive [ɡ] (loans, between r and schwa), and ng is [ŋ]. | applied |
| A3 | map | §4 Consonants: g | major | Calls g velar with a uvular variant; WP "Afrikaans phonology" and the phonology/notes files make uvular [χ] the norm, velar the minority. | applied (§4 rewritten, tagged [V, secondary: WP]; judgement call 13) |
| A4 | map | §4 Vowels: Diphthongs | minor | Lists *oe* as a diphthong; *oe* is the monophthong /u/. | applied |
| A5 | map, notes | §4 "What can be scored automatically"; `compound-and-prefix-stress` | major | §4 claims stress, schwa and g allophones are reliably scored; the phonology file says transcript matching cannot hear them; the notes cite §4 to score stress. | applied (§4 list replaced by a pointer to the phonology file's Speech technology notes; stress is feedback only in the note) |
| A6 | phonology | `vowels-and-length`, `alphabet-and-spelling-aloud`, Speech technology notes (*pers* – *pêrs*) | major | The only /ɛ/–/ɛː/ pair contradicts the file's own neutralisation note and af.wiktionary (*pers* = purple), and conflicts with the notes. | owner (pair re-tagged disputed, removed from minimal pairs and the diacritic-scoring exception, *se* – *sê* used instead; spelling decision is judgement call 12) |
| A7 | notes | `diminutives` Form | major | Omits the default *-ie* after most consonants and says *-tjie* is for "most other cases", which would produce wrong forms; misses the -ng rule. | applied (full rule set; -ie default and stressed -ng tagged [I]; judgement call 17) |
| A8 | notes, map | `earlier-past`; coverage `g-anteriority-past` | major | Makes formal *had* + participle the written pluperfect; the cited WP page says Afrikaans lacks a pluperfect and uses the perfect. | applied (perfect with *al*/*klaar* default, *het ... gehad* marked, *had* archaic; map description and coverage row aligned; judgement call 16) |
| A9 | notes | `jobs-vocab`, `introducing-yourself` Pitfalls | major | "No article with jobs" and "English speakers add *'n*" look like a Dutch transfer; the article with a profession is normal in Afrikaans. | applied (both forms accepted, *'n* taught as default, English-speaker pitfalls deleted; judgement call 11) |
| A10 | notes | `perfect-past` Pitfalls | minor | Spanish and pt-BR have no être-type auxiliary; only French does. | applied |
| A11 | notes | `food-drink-vocab` Pitfalls | minor | "*g* in *braai* words" is meaningless: *braai* has no g. | applied (replaced by the *aai* glide pitfall, [I]) |
| A12 | notes | `vowels-and-length` Form | minor | Calls [eː] and [oː] long open vowels; uses symbols that conflict with the phonology file. | applied (*ê* /ɛː/, *ô* /ɔː/, long mid, with realisations, [V, secondary: WP]) |
| A13 | notes | `online-transactions` Pitfalls | minor | Calls *bestel*, *betaal* "unprefixed"; they are *be-* verbs, which is why they lack *ge-*. | applied |
| A14 | notes | A1–B1 entries: untagged Form, Use and Pitfalls claims | major | Many A1–B1 claims, including native-language pitfalls, carry no inline tag. | applied (header tagging rule: untagged claims are [I] unless their source is tagged in Sources; [I] added inline in the entries edited today) |
| A15 | notes | B2–C1 entries citing WP as bare [V] | minor | WP is tagged bare [V] in B2–C1 but [V, secondary] in A1–B1. | applied (all changed to [V, secondary: WP "Afrikaans grammar", read 2026-12-09]; header rule added) |
| A16 | notes | `weather-vocab` Form | minor | Contains invented clauses *dit reën*, *dit is warm/koud*. | applied (replaced by labels) |
| A17 | notes, map | `regional-lexis`, `regional-phonology-recognition`; map header | minor | *laaitie* gloss and Kaaps attribution rest on a URL slug; Swartland/Malmesbury localisation of uvular r is tagged [V-doc] but is untagged in the map. | applied (*laaitie* tagged [I, verify in Kaaps Woordeboek]; localisation [I] in notes and map header) |
| A18 | frequency | Build step 4 Abbreviations; Known data problems 4 | major | "Only non-alphabetic forms apart from 6de" is false: eight hyphenated forms are in the top 3,000, with no rule. | applied (resolver recounted: confirmed; sentence corrected; hyphen rule added) |
| A19 | frequency | Build step 3 apostrophe clitics | minor | *t* (rank 204) unhandled; part of *s* and *n* is split *s'n*; *hys*, *daars* exist. | applied (rules added; counts reconfirmed from the pinned file) |
| A20 | frequency, notes | Lessons and feed vs notes B2/C1/C2 vocabulary bands | minor | Notes give rank ranges tagged to the map that differ from the plan's bands. | applied (notes cite frequency/af.md and use its band numbers; see log row 3) |
| A21 | map | §3 "Frequency resources" | minor | Still gives the brief's source order; frequency/af.md supersedes it. | applied |
| A22 | phonology | Sources: TP entry | minor | TP vowel list misses /o/; the page is marked beta. | applied |
| A23 | frequency | Evidence tag "[V computed]" | minor | Non-standard tag name; figures reproduce. | applied (renamed "[V, computed: method]" throughout) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | 12 recognition-only concepts | major | Notes declare them recognition only but the map descriptions do not end "recognition only", so they count for level-up yet can never be proved. | applied (12 descriptions marked; header sentence lists all 13 and the FE-21 condition; judgement call 15) |
| B2 | notes | `jobs-vocab`, `introducing-yourself` | major | Treats the normal article with professions as an error (af.wikipedia counts favour *'n*). | applied (same fix as A9; judgement call 11) |
| B3 | notes | Teach and prove item types for A1–A2 word order and others | major | Tiles, picture match, map task, clock matching are not app item types; the primary proof cannot be built. | applied (notes header rule: those items are practice only; counted proof is typed transform or translate; judgement call 14) |
| B4 | map, notes | `basic-prepositions`, `directions-vocab`, `everyday-connectors` (*na ... toe*) | major | Postposed directional *toe* is only an [I] aside; no concept directs it to be taught or proved. | applied (description in table and implementation list; Form, Use, Teach and prove and pitfalls in three notes) |
| B5 | map, notes | A1 interaction: repair requests | major | No A1 concept teaches asking for repetition or slower speech. | applied (added to `greetings-politeness` description and note with a scene-target proof; no new concept) |
| B6 | map | `perfect-past` prerequisites | minor | Needs `verb-second` (the *het* ... participle bracket). | applied (validate.py passes) |
| B7 | map | §4 and `g-sound` description | major | Velar given as target; uvular is the standard per WP. | applied (same fix as A2, A3) |
| B8 | map | §4 Vowels: *oe* | minor | *oe* listed as a diphthong. | applied (same fix as A4) |
| B9 | notes, phonology | `colors-vocab`, `false-friends` vs `vowels-and-length` (*pers*/*pêrs*) | minor | Files teach different spellings of an A1 colour word. | owner (*pers* taught per af.wiktionary [V]; pair out of phonology; judgement call 12) |
| B10 | notes, map | `daar-is`, `weak-forms` (*dis*, *hy's*, *ek's*) | minor | Frequent contractions only taught at C1. | applied (recognition forms added to `daar-is` note and description) |
| B11 | map | coverage `r-informal-and-youth` | minor | Lists `kaaps-in-depth` under slang and youth language, against the Kaaps policy; no real youth content. | applied (moved to `v-variety-and-borrowing`; youth and slang scope added to `colloquial-afrikaans`) |
| B12 | frequency | Targets and bands; Lessons and feed | major | No level-to-band table; notes and plan bands disagree. | applied (owned-band table added; lessons table and notes restated) |
| B13 | frequency | A1 `clothing-vocab` and topic sets | minor | A1 topic sets draw from B1–B2 bands; no cap on out-of-band items. | applied (clothing pinned as a closed survival set; 30% cap per lesson *(judgement)*) |
| B14 | map, notes | `object-and-reflexive-pronouns` (*mekaar*) | minor | Reciprocal *mekaar* is missing. | applied (description, note Form, pitfalls, proof; coverage row) |
| B15 | map, notes | *te* + adjective level | minor | "Too" is needed at A2 but placed at B1. | applied (added to `quantity-words` at A2; *vir ... om te* stays B1) |
| B16 | map | `associative-plural`, `posture-verbs-en` placement | minor | Very frequent in A1–A2 speech but B1. | applied (alternative fix: A2 recognition pre-teaching in the A2 placement note and both notes; no re-level, see log row 5) |
| B17 | map | coverage `g-mood-intro` reason | minor | Omits optative *mag* and *as ... maar*. | applied (row reworded; optative *mag* added to `unreal-conditions-sou` note) |
| B18 | map | coverage `g-copula-existential` | minor | Omits `no-person-endings`, where *is*/*wees* are taught. | applied |
| B19 | map, notes | natural-gender person nouns | minor | No concept owns *-es*, *-in*, *-ster*. | applied (`word-building` description and note; `jobs-vocab` recognition; `g-nominal-classification` row) |
| B20 | notes | Pitfalls by native language (A2–C2 phrasing and register) | minor | Many entries name no native languages; the pt-BR *u* claim in `jy-u-and-titles` is likely backwards. | applied (language groups added [I] to the listed entries; pt-BR claim reversed) |
| B21 | notes, map | `was-and-past-modals` vs `past-modals` | minor | Unclear what A2 adds for *kon*/*wou*; evidence split. | applied (A1 recognition only, A2 production; both descriptions and notes) |
| B22 | map | §6 Judgement calls | minor | Open points (article with jobs, *pers*, g target, tile dependency, recognition-only count) are not listed. | applied (judgement calls 11–17 added) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Colour word *pers* / *pêrs* (A6, B9) | Re-tag the pair disputed, remove it from minimal pairs and diacritic scoring, use *se* – *sê* | Check AWS/WAT, pick one form, apply everywhere | Pair removed and re-tagged disputed; *se* – *sê* used; *pers* taught (af.wiktionary read today [V]); AWS check is map §6 call 12 | The reviewers agree on the problem; the resolver could read af.wiktionary but not AWS 2017 or the WAT entry, so the final spelling is an owner check | owner |
| 2 | Article with professions (A9, B2) | Re-tag [I], accept both forms, delete the English-speaker pitfalls | Remove the claim, state *'n* + job as normal, tag [V-att] from af.wikipedia counts | *'n* taught as default, both forms accepted, pitfalls deleted, tagged [I] pending Donaldson 1993; map §6 call 11 | Both reviewers reject the "no article" rule; B's rough search counts were not repeated by the resolver, so [I] is kept until a reference grammar confirms | owner |
| 3 | Band numbers for vocabulary (A20, B12) | Notes cite frequency/af.md and use its bands | Add a level-to-band table and restate the lessons table against it | Both done: owned-band table in frequency/af.md, lessons table restated, notes use band numbers with [V-doc: frequency/af.md] | Compatible fixes; together they give one band source of record | resolved |
| 4 | Recognition-only concepts (B1) | (not raised) | Mark 12 descriptions "recognition only", or give `vir-before-people` a real productive proof | Marked all 12, including `vir-before-people`, whose note already says recognition only for mastery; FE-21 exemption is map §6 call 15 | Matches the notes and the map's own Kaaps and variety policy; whether these count for level-up is the owner's FE-21 decision | owner |
| 5 | Re-level `associative-plural`, `posture-verbs-en` (B16) | (not raised) | Re-level to A2 as recognition, or pre-teach at A2 | Kept at B1 for production; pre-taught for recognition from A2 (map A2 placement note, notes) | B offered both; the second needs no re-level and keeps production evidence at B1 | resolved |
| 6 | A1 repair phrases (B5) | (not raised) | Extend `greetings-politeness` or add a new A1 concept | Extended `greetings-politeness` description and note | No concept added: the counts and ids stay stable and the existing concept fits the scene-target proof | resolved |
| 7 | Untagged claims and item types (A14, B3) | Tag inline, or add a per-entry rule in the header | Add an existing item type as the counted proof for every tile-based concept | Header rules for both (untagged = [I]; non-existent item types are practice only, counted proof is typed transform or translate), plus inline [I] in entries edited today; tile item types are map §6 call 14 | A header rule covers every entry consistently; the item-type build is an app decision | resolved |
| 8 | Diminutive after stressed *-ng* and the diminutive plural (A7, evidence pass) | Add the *-ng* rule | (not raised) | Notes `diminutives` now state WP's rule as *-tjie* with the examples *ringetjie*, *dingetjie* (written with *-etjie*); "plural of a diminutive is *-s*" downgraded to [I] | The re-read grammar page gives the *-ng* rule and says nothing about the plural of diminutives, so the earlier blanket [V] did not cover that sentence | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 under the evidence brief. Each source was fetched with WebFetch and
read through the tool's summary of the page (the fetch tool answers a prompt against the page; the
Wikipedia pages were read in the first 100,000 characters only). Upgrades are limited to claims a
fetched passage states. Existing `[V, secondary]` tags that cite a fetched page were checked
against it; one sentence did not hold and was downgraded (second table).

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Afrikaans grammar | https://en.wikipedia.org/wiki/Afrikaans_grammar | fetched 2026-12-09 | 40 | 26 | 1 |
| 2 | Wikipedia, Afrikaans phonology | https://en.wikipedia.org/wiki/Afrikaans_phonology | fetched 2026-12-09 | 20 | 0 (inventory, allophone and diphthong tags confirmed as already `[V, secondary]`) | 0 |
| 3 | Taalportaal, Wissing, segment inventory | https://www.taalportaal.org/taalportaal/topic/pid/topic-14610909940908011 | fetched 2026-12-09; only the navigation outline was readable (vowels, diphthongs /əi œy œu/, consonants incl. /x/ and /ʋ/); the article body, author and version were not visible | 3 | 0 | 0 |
| 4 | Wikipedia, Arabic Afrikaans | https://en.wikipedia.org/wiki/Arabic_Afrikaans | fetched 2026-12-09 | 1 | 1 | 0 |
| 5 | Wikipedia, Afrikaanse Woordelys en Spelreëls | https://en.wikipedia.org/wiki/Afrikaanse_Woordelys_en_Spelre%C3%ABls | fetched 2026-12-09 (11th ed. 2017, 457 rules, Academy; Taalkommissie not named for 2017 on this page) | 2 | 0 | 0 |
| 6 | Lexikos 27 (2017) review of the AWS, 11th ed. | https://lexikos.journals.ac.za/pub/article/view/1419/873 | fetched 2026-12-09 (PDF read with pdftotext: Taalkommissie of the Suid-Afrikaanse Akademie vir Wetenskap en Kuns, 2017, Pharos Woordeboeke, 457 rules) | 2 | 0 (existing V re-confirmed) | 0 |
| 7 | af.wiktionary, pers | https://af.wiktionary.org/wiki/pers | fetched 2026-12-09 (one pronunciation /pɛrs/ for the entry; no separate IPA per sense) | 1 | 0 | 0 |
| 8 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 ("MIT License for code", "CC-by-sa-4.0 for content"; 2018 lists from OpenSubtitles2018) | 3 | 0 (existing V re-confirmed; `licence_checked` already 2026-12-09 [V]) | 0 |
| 9 | FrequencyWords LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE | fetched 2026-12-09 (MIT, Copyright 2016 Hermit Dave) | 1 | 0 | 0 |
| 10 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 (no non-commercial term; ShareAlike s.3(b); attribution s.3(a)) | 3 | 0 (existing V re-confirmed) | 0 |
| 11 | UD Afrikaans-AfriBooms | https://universaldependencies.org/treebanks/af_afribooms/index.html | fetched 2026-12-09 (49,258 tokens, 1,934 sentences, CC BY-SA 4.0, public government documents, based on NCHLT) | 5 | 2 | 0 |
| 12 | Wikimedia dumps legal page and afwiki listing | https://dumps.wikimedia.org/legal.html ; https://dumps.wikimedia.org/afwiki/latest/ | fetched 2026-12-09 (GFDL and CC BY-SA 4.0, commercial use allowed; 170,192,813 bytes, 01-Dec-2026) | 3 | 0 (existing V re-confirmed) | 0 |
| 13 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 (no `af`; Apache code, data CC BY-SA 4.0; not updated further) | 3 | 0 (existing V re-confirmed) | 0 |
| 14 | UWC news, Kaaps Dictionary | https://www.uwc.ac.za/news-and-announcements/news/kaaps-dictionary-launch-at-uwc | fetched 2026-12-09 (dated 5 June 2026; leader Prof Quentin Williams; English title only; Heal the Hood not mentioned; launch month not stated) | 2 | 0 | 0 |
| 15 | LitNet press release, Trilingual Dictionary of Kaaps | https://www.litnet.co.za/press-release-the-first-trilingual-dictionary-of-kaaps/ | fetched 2026-12-09 (project launched 26 July 2021; UWC CMDR and Heal the Hood) | 1 | 0 (existing V re-confirmed) | 0 |
| 16 | Cape Argus (IOL) on the Kaaps Woordeboek | https://iol.co.za/capeargus/news/2026-04-24-from-kaalvoet-laaitie-to-codifying-kaaps-williams-journey-meets-woriboek-milestone/ | unreachable: HTTP 403 | 0 | 0 | 0 |
| 17 | WAT home page | https://www.wat.co.za | fetched 2026-12-09 (site exists; says nothing on pronunciation or spelling) | 1 | 0 | 0 |

Counts in the gate block: 16 of the 17 pages above were fetched (rows 3, 7, 14 gave little or no checkable text; row 12 is two pages of one site); 1 was unreachable (row 16, HTTP 403). Not searched in this pass: a JIPA Illustration of Afrikaans (the earlier Crossref search found none); the Taalkommissie and VivA sites were not fetched because the files give no URL for them.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | notes | `diminutives` Form, stressed *-ng* | "*-etjie* (*ringetjie*) [I, verify: WP's rule for stressed *-ng* is summarised differently]" | WP states the rule as *-tjie* after *-ng* with a stressed vowel, with the examples *ringetjie*, *dingetjie*; written *-etjie* forms kept; tagged `[V WP Afrikaans grammar ...]`; map §6 call 17 updated | Wikipedia, Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar |
| 2 | notes | `diminutives` Form (downgrade) | "Plural of a diminutive is *-s*" covered by the blanket `[V, secondary: WP ...]` | `[I: the WP page says nothing about the plural of diminutives]` | Wikipedia, Afrikaans grammar (diminutive section read; no plural rule) |

Open points left as they are: the Kaaps dictionary launch month ("April 2026") could not be checked (the UWC page is dated 5 June 2026 and does not give the month; the IOL article was unreachable); the title "Woordeboek/Wordbook/Dictionary" and the Heal the Hood link to the 2026 dictionary are not on the UWC page (Heal the Hood is on the 2021 LitNet release); the *pers* / *pêrs* spelling stays an owner call (A6, log row 1).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (31 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-af-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 11 | `notes/af.md:69` | [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_gra… | hold | Afrikaans grammar raw: '-ng and a stressed vowel get -tjie, e.g. ringetjie, dingetjie' |
| 14 | `notes/af.md:408` | [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_gra… | hold | raw: *opgestaan*, -ge- between the two parts |
| 22 | `notes/af.md:485` | [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_gra… | hold | raw: dummy pronouns with natural phenomena, *Dit reën* |
| 26 | `notes/af.md:690` | [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_gra… | hold | raw: preposition + wie for a personal antecedent, waar + preposition otherwise; waarmee, waarin |
| 30 | `frequency/af.md:59` | [V UD Afrikaans-AfriBooms, universaldependencies.org/treeban… | hold | UD af_afribooms page: public government documents; Afrikaans section of the NCHLT Annotated Text Corpora |
