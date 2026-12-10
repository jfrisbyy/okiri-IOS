# German (de): reviews and disagreement log

```gate
language: de
reviewer_a: reviewA:de workflow agent 2026-12-09
reviewer_b: reviewB:de workflow agent 2026-12-09
independent: yes
findings_a: 22
findings_b: 22
applied: 44
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 18
evidence_sources_unreachable: 1
evidence_tags_upgraded: 20
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

**What this is.** The two independent AI reviews of the German files (STANDARD §2.6) and their
resolution, 9 December 2026. Reviewer A (linguistic accuracy) and reviewer B (pedagogy and
completeness) worked in separate runs over the map (`docs/curriculum/de.md`), the notes
(`notes/de.md`), the phonology file (`phonology/de.md`) and the frequency plan
(`frequency/de.md`). A resolver agent judged every finding, applied the accepted ones in the same
change, and logged the points where the reviewers differed or an owner decision is needed. No
native speaker was involved (AI only).

**What the resolver checked itself today (2026-12-09).**
- Goethe word lists, read at https://www.goethe.de/pro/relaunch/prf/de/A1_SD1_Wortliste_02.pdf
  ("circa 650 Wörter/Einträge") and
  https://www.goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf ("circa 2400
  lexikalische Einheiten"; three standard varieties, A and CH variants as cross-referenced
  entries; developed by the Goethe-Institut, the Universität Freiburg/Schweiz and the ÖSD) [V].
- https://www.rechtschreibrat.com/regeln-und-woerterverzeichnis/: the Amtliches Regelwerk 2024 is
  binding since 1 July 2024, and extended zu-infinitive groups are always set off by a comma [V].
- https://huggingface.co/spacy/de_core_news_sm/raw/main/README.md: licence MIT, version 3.7.0,
  sources TIGER, Tiger2Dep and WikiNER, `svp` in the parser labels [V].
- Ranks in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/de/de_50k.txt:
  töten 389, Polizei 406, Waffe 610, Mörder 874, Mord 909, Leiche 966, Brötchen 8,261, Fahrkarte
  10,762, Bäckerei 11,355, Kartoffel 14,091 [V computed].
- Wikipedia "Standard German phonology" (wikitext copy fetched by reviewer A today; the live API
  was rate-limited for the resolver): "Western varieties" for the [ʃ]/[ɕ] realisation of /ç/;
  the fricative -ig prescribed by Siebs, [ɪɡ̊] in Austro-Bavarian and Alemannic standard, and the
  fricative for other final g called sub-standard [V, secondary].

**Result.** All 44 findings were accepted and applied; none was rejected. One concept was added
(`aspirated-fortis-plosives`, A2 pronunciation; map 245 to 246 concepts, notes gate 246,
phonology gate 23). `validate.py` passes, and acceptance C1–C6 pass. Two points need the owner
(log rows 2 and 5); they are in the map's §6 items 11 and 12.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | §5 es and fr (`konjunktiv-ii-present`, `konjunktiv-i-reported-speech`); coverage `g-mood-intro` | major | "No subjunctive after dass" and "no subjunctive triggered by conjunctions" contradict the map's own Konjunktiv I after verbs of saying and `als-ob-clauses` | applied: both §5 lines rewritten (no subjunctive triggered by emotion, wish or doubt; Konjunktiv I after dass in reported speech, Konjunktiv II after als ob); `g-mood-intro` row rewritten and `als-ob-clauses` added; matching sentence fixed in notes `konjunktiv-ii-present` |
| A2 | map | seven recognition-only concepts | major | Descriptions lack the "recognition only" suffix (STANDARD §2.1), so counted totals overstate what a learner can prove | applied: suffix added to all seven, in the level tables and concepts blocks; §1 lists them and states the counted totals without FE-21 (A2 41, B1 48, C1 27, 219); counting decision to the owner (log 2) |
| A3 | notes | `question-intonation` Pitfalls | major | "en speakers rise on all W-questions" is wrong and contradicts phonology | applied: en W-questions fall as in German (positive); risk is uptalk and over-rising in some varieties [I] |
| A4 | notes | `relative-clauses` vs map `advanced-relative-clauses` | major | B1 note teaches B2 content (prepositional relatives, was, wo, dessen/deren) | applied: Form cut to nominative, accusative and dative relatives; the rest pointed to B2; `possessive-and-demonstrative-pronouns` made demonstrative-only for dessen/deren (log 3) |
| A5 | map | `word-stress-first-syllable` | minor | -ieren is stressed on -ier-, not the final syllable | applied: "on the loan suffixes themselves (-ion, -ei, -tät, and -ier- in -ieren verbs)" in table and concepts block |
| A6 | notes | `ja-nein-doch` Pitfalls (zh-Hans) | minor | The agreement-logic error is ja to confirm a negative, not nein | applied: pitfall rewritten for zh-Hans and hi (log 4) |
| A7 | notes | `greetings-politeness` Pitfalls | minor | en "good night" is never a greeting; the transfer is from es and pt-BR | applied: en dropped; es buenas noches and pt-BR boa noite named; tagged [I] |
| A8 | notes | `konjunktiv-ii-present` Pitfalls | minor | fr imperfect indicative and es/pt-BR imperfect subjunctive merged | applied: split into the fr and the es/pt-BR errors |
| A9 | notes | `numbers-time` Form | minor | achte missing from the ordinal exceptions | applied: erste, dritte, siebte (siebente), achte |
| A10 | notes | `modal-verb-final-infinitive` Form | minor | möchte has no vowel change | applied: können, müssen, wollen change the vowel; möchte keeps it; no ending in ich and er/sie/es |
| A11 | notes, phonology | `uvular-and-vocalised-r` (pt-BR) | minor | pt-BR grouped with trilling; Brazilian strong r is [x]~[h] | applied in notes and phonology: tap between vowels, [x]/[h] for strong r, coda r pronounced rather than vocalised [I] |
| A12 | map | `uvular-and-vocalised-r`; §4 r | minor | Map limits vocalisation to after long vowels, unlike phonology | applied: "after vowels in the syllable coda (obligatory after long vowels, usual after short ones) and in -er" in both rows; §4 aligned |
| A13 | map | coverage `g-necessity-obligation` | minor | haben ... zu is not a passive alternative | applied: sein ... zu (`passive-alternatives`) and haben ... zu (`advanced-infinitive-clauses`), concept added to the row |
| A14 | map | §3 official lists, §1 table, header GI, §7 Goethe | minor | Goethe sizes and D-A-CH variants tagged too weakly | applied: both sizes [V] with the PDF URLs and 2026-12-09 (re-read by the resolver); D-A-CH statement verified; Universität Freiburg/Schweiz named |
| A15 | map | §6 item 8; §7 RdR | minor | Spelling council position and Regelwerk version still marked unverified | applied: §7 Regelwerk 2024 binding since 1 July 2024 [V, URL, 2026-12-09]; §6 item 8 narrowed to institutional and Länder use; `gender-inclusive-forms` and `comma-rules` sources updated |
| A16 | phonology | Varieties; `regional-accents` | minor | WP attributes the [ʃ]/[ɕ] for /ç/ to western, not northern, varieties | applied: "western (Rhineland, west-central)" in both places |
| A17 | phonology | Sound and spelling, vowel length | minor | Buch and hoch are not "two different consonants" cases | applied: dropped from the list; separate line on length before ch and sch [I] |
| A18 | map | §5 pt-BR `du-vs-sie` | minor | você takes third-person singular verbs | applied: "third-person (singular) verbs, as Sie takes third-person (plural) ones" |
| A19 | notes | `false-friends` (pt-BR Pasta) | minor | Pasta/paste pair weak and partly wrong | applied: reworded (Pasta = dish, Zahnpasta = toothpaste, pt pasta also folder: Ordner, Mappe) [I] |
| A20 | notes | `possessive-determiners-by-case` Pitfalls | minor | euere and unsre are accepted variants | applied: eure usual (euere accepted), unsere standard (unsre accepted), accept in grading |
| A21 | frequency | Licence obligations; Build step 9 | minor | svp can be [V]; TIGER's research licence deserves a lawyer question | applied: svp tagged [V] with the model card URL; TIGER line and lawyer question added; owner item (log 5) |
| A22 | map, notes, phonology | `ich-and-ach-sounds`; §4 | minor | Only the suffix -ig takes [ç]; other final g fricative is substandard | applied in all three files [V, secondary: WP] |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | seven A1/A2 pronunciation notes (Teach and prove) | major | Scored Say-it promised where phonology says transcript matching cannot see the error | applied: mastery is a scored listening-discrimination item, Say-it feedback only, scored Say-it only where another word results in isolation (vowel-length, umlauts, ich-and-ach, final-devoicing, word-stress, glottal-stop, affricates; also uvular r); header "Pronunciation proof" paragraph |
| B2 | map | §4 "What can be scored automatically" | major | "Reliably" list overstates what can be proved today | applied: reliable only once phoneme scoring (D8) exists; today only where a different word results; phonology Scoring fields named as the authority |
| B3 | map | four recognition-only concepts | major | No "recognition only" suffix; mastery rule undefined | applied with A2 (all seven marked); notes use the same wording; FE-21 and the strong-language-awareness alternative to the owner (log 1, log 2) |
| B4 | notes | `relative-clauses` vs `advanced-relative-clauses` | major | B1 note pre-teaches B2 content | applied with A4 (log 3) |
| B5 | frequency | Lessons and feed, A1 general concepts | major | Subtitle top 1,000 is crime-skewed; A1 "by rank" would teach it | applied: A1–A2 general draw restricted to lemmas in Goethe Start Deutsch 1 or A2, ordered by rank inside that set; genre stop list below B1; Goethe overlap made a build gate; ranks re-computed by the resolver [V computed]; stop list added to map §6 item 13 |
| B6 | notes | `ja-nein-doch` | major | zh-Hans pitfall inverted; no proof for nein confirming a negative | applied with A6, plus a second proof item (log 4) |
| B7 | map | completeness: initial fortis/lenis aspiration | major | No concept for a standard DaF difficulty | applied: new A2 pronunciation concept `aspirated-fortis-plosives` (prerequisite `final-devoicing`) with map rows, coverage row, notes and phonology entries; counts updated (counted totals unchanged) |
| B8 | map, notes | `perfekt-participle-types`; `perfekt-haben-sein` | major | No concept owns strong participles; aufstehen in A1 sein list | applied: description and notes extended to strong participles as principal parts in frequency order; aufstehen replaced by fliegen in the A1 note |
| B9 | frequency | Lessons and feed, lexical grammar lists | minor | Strong verbs, dative verbs, prepositional verbs, n-nouns etc. have no frequency source | applied: three rows added (strong and mixed verbs; dative, prepositional-object, n-declension and separable lists; Funktionsverbgefüge) |
| B10 | frequency, notes | band ranges per level | minor | Draw ranges overlap later bands and disagree with the notes | applied: each row gives a primary range (own band) and an overflow capped at 20% of a lesson's new words *(judgement)*; B2 and C1 notes Band lines quote the same numbers |
| B11 | notes | A1–B1 vocabulary Form (band) | minor | No band stated | applied: a "Band:" clause added to all 30 A1–B1 vocabulary entries, copied from the frequency plan |
| B12 | notes | Teach and prove item types | minor | Item names not in the app's kinds | applied: notes header lists the app's item kinds (`FSRS.swift`, `LessonQuestion.swift`) and maps every descriptive name onto them; entries keep their descriptive names |
| B13 | notes | `dialect-awareness` | minor | Dangling "return note" reference | applied: removed; recognition only, retelling is mediation practice |
| B14 | notes, map | `du-vs-sie` (es) | minor | es usted → Sie + 3rd singular missing | applied in notes and as a new map §5 Spanish line [I] |
| B15 | notes | `greetings-politeness`; `numbers-time` | minor | Wie geht es Ihnen/dir? chunk with mir missing; am dritten ending | applied: chunk with mir and dir as frozen forms; ordinal -en after am/im as a chunk and pitfall |
| B16 | notes | `informal-messages` | minor | Subject and auxiliary drop in chats not mentioned before C1 | applied: recognise, do not produce in formal texts, pointer to `topic-drop-and-ellipsis` |
| B17 | map, notes | `adjectives-as-adverbs` vs `comparative-superlative` | minor | Both own gern, lieber, am liebsten | applied: removed from `adjectives-as-adverbs` (map and notes); kept in `comparative-superlative`, which also serves `likes-and-dislikes` |
| B18 | map, notes | `g-conditional-hypothesis` | minor | falls, sofern, es sei denn absent | applied: falls in `causal-concessive-subordinators` (B1) with a wenn/falls/ob pitfall; sofern and es sei denn in `verb-first-conditionals` (B2); coverage row updated |
| B19 | map | AT/CH audio vs A1/A2 recognition concepts | minor | No AT/CH audio before B1, synthetic voices German-German | applied: A2 placement note says A1/A2 recognition is text-based and synthetic audio is never used for AT/CH forms; notes for `greetings-politeness` and `dach-variety-recognition` aligned |
| B20 | map | §3 frequency resources; §6 items 8 and 10 | minor | Stale "verify" licences and RdR status | applied: §3 table replaced by a pointer to `frequency/de.md` with primary and rejections; §6 item 10 resolved; item 8 narrowed; "(verify current guidance)" removed |
| B21 | map | coverage `g-future-near` | minor | Row note and concept list disagree | applied: `present-regular-verbs` added and named as the normal A1 future |
| B22 | notes | untagged cultural and pragmatic claims | minor | Claims in Use and Pitfalls covered only by a grammar source | applied: inline [I] tags on the named claims (cash, du/Sie switch, greetings formality, Gute Nacht, strong language use) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Scope of the "recognition only" suffix | Seven concepts, including the three pronunciation ones (`connected-speech-reductions`, `standard-variety-pronunciation`, `regional-accents`) | Four concepts (`dach-variety-recognition`, `austrian-swiss-standard-features`, `strong-language-awareness`, `connected-speech-reductions`) | All seven marked | Notes and phonology already treat all seven as recognition only; marking the pronunciation ones changes no count (excluded by D8) | resolved |
| 2 | Level-up counting of the four recognition-only register concepts; proof for `strong-language-awareness` | Adjust the counts if the convention requires it | Note FE-21 in the header; or, if the owner wants it counted, give `strong-language-awareness` a productive proof (register-choice item) | Counts kept as defined (STANDARD §2.1: they count only after FE-21); §1 states the totals without FE-21 (219); map §6 item 11 asks the owner | Counting and the alternative proof are owner policy (FE-21), not a fact the resolver can settle | owner |
| 3 | How to fix `relative-clauses` (B1) | Cut the Form to B1 content, or re-level in the map | Cut the Form; remove or narrow the dessen/deren cross-reference | Form cut; map levels unchanged; dessen/deren in `possessive-and-demonstrative-pronouns` demonstrative-only | Keeps the map's B2 sequencing argument (coverage `g-relative-extended`); no re-level needed | resolved |
| 4 | `ja-nein-doch` fix | Rewrite the zh-Hans (and hi) pitfall | Same rewrite, plus a proof item for nein confirming a negative | Both applied | The second proof item is where the transfer error shows; the two findings are compatible | resolved |
| 5 | TIGER corpus licence behind the spaCy model | Add a lawyer question on commercial use of a model trained on research-licensed TIGER | No finding | Question added to `frequency/de.md` Licence obligations and map §6 item 12 | Legal interpretation is for the owner and the lawyer; the model is used as a tool only | owner |
| 6 | Southern `-ig` as [ɪk] (phonology, notes; the map's "k" prose) | A22 applied the Siebs fricative and WP's [ɪɡ̊] for Austro-Bavarian and Alemannic in one place | No finding | [ɪk] replaced by [ɪɡ̊] everywhere in phonology and notes; map prose now "voiceless [ɡ̊] (k-like)"; acceptance policy unchanged (both accepted) | WP "Standard German phonology" gives [ɪɡ̊], never [ɪk], for these regions; the leftover [ɪk] contradicted A22's own applied text | resolved |
| 7 | simplemma's Kaikki data licence tagged [V] as CC BY-SA (frequency, Licence obligations) | A21 and the resolver accepted the README as the source | No finding | Tag downgraded: the README names Kaikki but states no licence for it; "CC BY-SA" is [I] (Wiktionary text is CC BY-SA per its page footer) | The README section "Credits and licenses" was re-read 2026-12-09 and has no such statement | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (STANDARD ground rules; brief `evidence-brief.md`). Sources were read
with WebFetch; where WebFetch could not read a page (HTTP 403, a PDF with no text layer) the file
was fetched with curl and read locally (`pdftotext`, or page images for the scanned Kohler PDF).
No tag was upgraded without the passage being read.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Kohler 1990, "German", JIPA 20(1):48–50 (the JIPA Illustration) | https://doi.org/10.1017/S0025100300004084 (Cambridge Core PDF, scanned) | fetched 2026-12-09; read as page images (consonant and vowel tables, conventions, recorded passage); the 1999 Handbook version not read | inventory source; r, ç/x/χ, aspiration, glottal stop, -er [ɐ], -ig in the passage | 12 (phonology) + 2 (map §4) | 0 |
| 2 | Wikipedia, Standard German phonology | https://en.wikipedia.org/wiki/Standard_German_phonology | fetched 2026-12-09 (first 100,000 of 179,119 characters, plus the -ig passage at offset 100,000) | consonant count 22–26, vowel table, r, ç/x, -chen, aspiration, devoicing regions, glottal stop, ɐ/Oper-Opa, ɛː, ŋ, l, j, diphthongs, stress affixes, Hanover, Austrian [ɑ], voiceless lenes, -ig | 1 (-ig [ɪɡ̊], notes) | 1 (-ig) |
| 3 | Wikipedia, Swiss Standard German | https://en.wikipedia.org/wiki/Swiss_Standard_German | fetched 2026-12-09 | ss for ß | 0 (existing [V, secondary] confirmed) | 0 |
| 4 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 (WebFetch and curl) | MIT code, CC-by-sa-4.0 content, OPUS 2016 and 2018 | 0 (existing [V] confirmed) | 0 |
| 5 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | "produce, reproduce, and Share Adapted Material"; no NC or ND term | 0 (existing [V] confirmed; `licence_checked` unchanged) | 0 |
| 6 | Goethe Start Deutsch 1 Wortliste | https://www.goethe.de/pro/relaunch/prf/de/A1_SD1_Wortliste_02.pdf | fetched 2026-12-09 (PDF read with pdftotext) | "circa 650 Wörter/Einträge", about half active; no © line found | 0 | 0 |
| 7 | Goethe-Zertifikat B1 Wortliste | https://www.goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf | fetched 2026-12-09 (pdftotext) | "circa 2400 lexikalische Einheiten"; D, A, CH variants; developers; "© 2016 Goethe-Institut und ÖSD" | 2 (frequency © cell; notes Goethe B1 size) | 0 |
| 8 | Rechtschreibrat, Regeln und Wörterverzeichnis | https://www.rechtschreibrat.com/regeln-und-woerterverzeichnis/ | fetched 2026-12-09 | binding since 1 July 2024; Infinitivgruppen comma | 0 (existing [V] confirmed) | 0 |
| 9 | Rechtschreibrat press release 3 July 2024 | https://www.rechtschreibrat.com/DOX/RfdR_PM_2024-07-03_Aktualisierung_Regelwerk.pdf | fetched 2026-12-09 (pdftotext) | binding since 01.07.2024; comma rule; timen, mailen, liken, faken/gefakt/gefaked; Kernbestand quote | 2 (map `gender-inclusive-forms` row, §7) | 0 |
| 10 | Rechtschreibrat press release 15 Dec 2023 | https://www.rechtschreibrat.com/DOX/rfdr_PM_2023-12-15_Geschlechtergerechte_Schreibung.pdf | fetched 2026-12-09 (pdftotext) | 14.07.2023 decision not to recommend word-internal signs | (with row 9) | 0 |
| 11 | DeReWo terms | https://www.ids-mannheim.de/digspra/kl/projekte/methoden/derewo/ (redirects to …/pb-s1/…) | fetched 2026-12-09: WebFetch got HTTP 403; curl followed the redirect and read it | no commercial use; no passing on without documentation; list sizes | 1 (list sizes) | 0 |
| 12 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | Apache code, CC BY-SA 4.0 data, Google Books Ngrams, "unlikely to be updated again", German row, no CSV | 0 (confirmed) | 0 |
| 13 | spaCy de_core_news_sm model card | https://huggingface.co/spacy/de_core_news_sm/raw/main/README.md | fetched 2026-12-09 | MIT, 3.7.0, TIGER, Tiger2Dep, WikiNER, `svp` | 0 (confirmed) | 0 |
| 14 | simplemma README | https://raw.githubusercontent.com/adbar/simplemma/main/README.md | fetched 2026-12-09 | MIT code; Měchura lists "Open Database License"; Kaikki named without a licence | 0 | 2 (downgrades) |
| 15 | FrequencyWords `de_50k.txt` | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/de/de_50k.txt | fetched 2026-12-09 (curl, 50,000 lines) | ranks of töten 389, polizei 406, waffe 610, mörder 874, mord 909, leiche 966, brötchen 8,261, fahrkarte 10,762, bäckerei 11,355, kartoffel 14,091 | 0 (all match the resolver's figures) | 0 |
| 16 | Wiktionary Frequency lists/German | https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/German | fetched 2026-12-09 | Leipzig "(CC BY-4.0)", FrequencyWords "(CC BY-SA-4.0)", 2009 subtitle list, Tschirner/Möhring 2020 | 0 (confirmed) | 0 |
| 17 | Stanza LICENSE | https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE | fetched 2026-12-09 (curl) | Apache License 2.0 | 0 (confirmed) | 0 |
| 18 | UD German GSD LICENSE | https://raw.githubusercontent.com/UniversalDependencies/UD_German-GSD/master/LICENSE.txt | fetched 2026-12-09 (curl) | CC BY-SA 4.0 | 0 (confirmed) | 0 |
| 19 | Leipzig Corpora Collection | https://wortschatz-leipzig.de/en/download | unreachable: Anubis proof-of-work page, not bypassed | licence at source | 0 | 0 |

Not fetched (no URL in the files, or no obvious URL): Profile deutsch (Langenscheidt 2002, print),
Hentschel & Weydt, Duden grammar, Variantenwörterbuch, the pronunciation dictionaries
(Krech et al. 2009; Duden 6), SUBTLEX-DE (the Ghent pages were 404 in the earlier pass). Their
`[I]` tags stay.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology, notes, map | `ich-and-ach-sounds`; Varieties; map header and §4, notes `ich-and-ach-sounds`, `dach-variety-recognition` | southern final -ig as [ɪk] or "k" (in phonology line 330 even tagged [V, secondary: WP]) | [ɪɡ̊], a voiceless lenis, with Siebs' fricative for the north; map and notes prose "voiceless [ɡ̊] (k-like)"; acceptance policy unchanged | WP Standard German phonology (-ig passage: "in these regions -ig is pronounced [ɪɡ̊]") |
| 2 | frequency | Licence obligations, simplemma | Kaikki Wiktionary data "(CC BY-SA) [V: README]" | named without licence in the README; "CC BY-SA" now [I] (downgrade) | simplemma README, "Credits and licenses" |
| 3 | frequency | gate `lemmatiser` | "ODbL-1.0" [V] | "Open Database License", version not stated in the README (downgrade) | simplemma README |

Existing tags that cite a source fetched today and were left unchanged because the source
supports them: Goethe A1 and B1 sizes, Regelwerk 2024 status and comma rule, CC BY-SA grant,
FrequencyWords licence, DeReWo prohibition, wordfreq status and licence, spaCy MIT/3.7.0/TIGER/`svp`,
the ten FrequencyWords ranks, and the WP-based phonology facts listed in row 2 above.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (24 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-de-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `de.md:615` | [V Kohler 1990, doi.org/10.1017/S0025100300004084, read 2026… | hold | Kohler 1990 PDF: /p t k/ aspirated when not preceded by a fricative within the same word |
| 3 | `de.md:867` | [V, https://www.rechtschreibrat.com/DOX/rfdr_PM_2023-12-15_G… | hold | rechtschreibrat.com PDFs of 15 Dec 2023 (Sonderzeichen) and 3 Jul 2024 (Regelwerk binding from 1 Jul 2024) |
| 7 | `phonology/de.md:22` | [V, secondary: WP]… | hold | meta-claim: KOH page numbers come from WP; consistent with the file |
| 16 | `phonology/de.md:384` | [V Kohler 1990 JIPA 20(1):48–50, doi.org/10.1017/S0025100300… | hold | Kohler 1990 is JIPA 20(1) 48-50, 3 pages |
| 20 | `frequency/de.md:46` | [V DeReWo page, ids-mannheim.de/digspra/pb-s1/projekte/metho… | hold | DeReWo page: Grundformliste 30.000 to 326.946; Wortformliste 100.000; kommerzielle Nutzung nicht erlaubt |
