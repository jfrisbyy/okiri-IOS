# Hindi (hi): reviews and disagreement log

```gate
language: hi
reviewer_a: workflow reviewA:hi 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:hi 2026-12-09 (pedagogy, completeness, evidence and frequency licence)
independent: yes
findings_a: 16
findings_b: 12
applied: 27
rejected: 0
owner_findings: 1
owner_rows: 13
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 5
evidence_sources_unreachable: 2
evidence_tags_upgraded: 11
evidence_claims_corrected: 0
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/hi.md`
(the map) and the interim `docs/curriculum/notes/hi.md` (teaching notes, completeness table,
pronunciation section and frequency plan), as the author left them: 226 concepts, 226 notes
blocks, `validate.py` OK. The review was run in the interim format
(`docs/curriculum/notes/README.md` §4) and migrated the same day to
`docs/languages/STANDARD.md` §2.6. Where a finding was about a section that has since moved, the
file column names where it lives now: the old notes §3 is `phonology/hi.md`, the old §4 is
`frequency/hi.md`, the old §1 is the map's `## Completeness checklist`.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Hindi that nobody opened at a source are still [I],
and the owner rows below say which ones matter.

**Independence.** Each reviewer was a separate agent run, given only the language's files and the
cited references, never the other's findings. Reviewer A checked linguistic accuracy and opened
no source (reference basis as recalled [I]: McGregor, Ohala 1983, Kachru 2006 and the CHD
conventions); its scan of every run of three or more Devanagari words in both files found only
labels, letter lists, postpositions, citation forms and fixed frames, and no invented sentences.
Reviewer B checked learning design, evidence and the frequency-source licence, and re-checked at
the source [V]: the wordfreq README licence section, its CSV quote and the Hindi row; PyPI
wordfreq 3.1.1 (Apache-2.0); the FrequencyWords README and LICENSE and `hi_full.txt` (21,309
lines, 738,357 tokens); the IndicVoices API licence (cc-by-4.0, gated; README HTTP 401) and split
sizes; the Leipzig API licence (CC BY 4.0, /usage behind an anti-bot check); Aksharantar ("cc").
It reproduced the wordfreq coverage figures and variant ratios exactly [V computed].

**Resolution.** A third pass (resolver) checked each finding on its merits and opened [V, 9 Dec
2026] the Central Hindi Directorate PDF
(https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf,
HTTP 200, 15.2 MB): the title page reads देवनागरी लिपि एवं हिंदी वर्तनी का मानकीकरण, संशोधित संस्करण
2024 (so *evam*, B12); §3.6.2.5 (ख) says that where vowel signs sit above the headline only the
dot is used in place of chandrabindu "to save space", with में as its example (A2); §3.6.2.3 gives
the pair हंस/हँस. It read [V-doc] `curriculum-map.md` §8 and D6, `ConceptTaxonomy.swift` (lines
32–37 and 640: `productive` is set from `recognitionOnlyIds`), `docs/languages/hi.md` §2.1 row 7
and S19 (COMI-LINGUA), and `docs/non-latin-foundation.md` (hi: "9 common matras"); it re-ran
`validate.py` and a notes-against-map check [V computed]. Every linguistic correction except A2
rests on [I], with Reviewer A and the resolver agreeing.

**Interim verdict: PASS.** No finding was a blocker; the eleven majors (A1–A6, B1–B5) were fixed.
After resolution the map had 226 concepts (19 re-descriptions, 7 prerequisite edges added, none
added, re-levelled, renamed or removed) and the notes 226 blocks. Counts in the gate: 28
findings; 27 applied (24 in full; A14's applicable part, B2, B6 and B9 in part, the rest logged),
0 rejected, 1 with outcome `owner` (A14: the placement re-check it asks for needs references
nobody opened). The migration (below) added two concepts, so the map now has 228.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes/hi.md; hi.md | `present-habitual`, `negation-nahin-na-mat`; map grading note 4 | major | The notes contradicted each other: `present-habitual` listed "auxiliary kept in casual negatives" as an error, but keeping है after नहीं is correct standard Hindi. Fix: both forms correct; grading note 4 states the rule once; marking either wrong is a grader error. | applied |
| A2 | hi.md; notes/hi.md; phonology/hi.md (old notes §3) | `script-nasal-marks`; Sound and spelling | major | The anusvara for nasal vowels was presented as print laxness; the standard rule (the dot when the vowel sign rises above the headline: में, हैं, नहीं) was missing. Fix: re-described with CHD §3.6.2.5 (ख) [V]; chandrabindu with an above-headline sign flagged, not failed. | applied |
| A3 | hi.md; notes/hi.md; phonology/hi.md | `script-schwa-deletion`; Sound and spelling | major | Schwa deletion stated as absolute; the vowel is kept after some final clusters (मित्र, वाक्य type) and in monosyllables. Fix: "usually"; exception-class card; five kept-final-a words in mastery; routing to the romanisation exception lexicon. | applied |
| A4 | hi.md; notes/hi.md | `oblique-case`, `family-vocab`, `everyday-vocab` | major | The oblique rule -आ → -ए had no exception class; kinship and Sanskrit-derived -आ nouns (पिता, चाचा, मामा, राजा, नेता) are invariant. Fix: re-described; error *चाचे/*पिते named; oblique-invariant flag on the vocabulary cards. | applied |
| A5 | hi.md; notes/hi.md; phonology/hi.md | `script-varga-grid`, `script-common-conjuncts`, `script-vowel-letters`, `script-matras`; Sound and spelling | major | Letters whose Hindi value differs from the varga grid were not noted (ष, ज्ञ, क्ष, ऋ/ृ, ण, ङ/ञ). Fix: added to the four concepts and as gap 4 of "Sound and spelling". | applied |
| A6 | hi.md; notes/hi.md; phonology/hi.md | `script-common-conjuncts`, `aspiration-and-voicing`, `pronouns-hi`; Inventory | major | Breathy sonorants (म्ह, न्ह, ल्ह) were missing from the inventory and the script track but occur in A1 forms (तुम्हें, उन्हें). Fix: added as single sounds; no new id. | applied |
| A7 | hi.md; notes/hi.md | `future-ga` | minor | The description had no -ओगे, no feminine forms and no irregulars. Fix: all endings, feminine forms and irregulars. | applied |
| A8 | hi.md; notes/hi.md | `copula-hona-present`; map dialect section | minor | "है dropped after नहीं" stated as a general copula rule; the regular drop is of the auxiliary, the copula drops only in fixed chunks (पता नहीं). Fix: re-described; teaching moved to `present-habitual` and `negation-nahin-na-mat`. | applied |
| A9 | notes/hi.md; hi.md | `ergative-ne`, `ergative-edge-cases` | minor | The ने exception lists were muddled ("intransitives never take ने" is wrong for छींकना, खाँसना, थूकना; groups mixed; "eight exceptions" with four named). Fix: three groups; mastery counts the eight named verbs. | applied |
| A10 | hi.md; notes/hi.md | `pronouns-hi` | minor | हम for "I" presented as general spoken Hindi; it is regional or stylistic, with masculine-plural agreement also for women. Fix: re-described as recognised. | applied |
| A11 | phonology/hi.md (old notes §3); notes/hi.md | Inventory; `nasal-vowels` | minor | Long-vowel marks missing (eː ɛː oː ɔː); "every oral vowel has a nasal partner" overstated; मे/में not a real pair. Fix: marks added; "long vowels have contrastive nasal partners; short ones marginal"; pairs है/हैं, सास/साँस, पूछ/पूँछ, हंस/हँस (CHD §3.6.2.3 [V]). | applied |
| A12 | notes/hi.md | `numbers-1-to-100`, `noun-gender-hi` | minor | 89 and 99 break the उन- pattern; "feminine -आ nouns are rare" is wrong (all -ता abstracts, भाषा, कविता). Fix: both corrected. | applied |
| A13 | hi.md; notes/hi.md | `hinglish-everyday-register`, `hindi-urdu-continuum` | minor | The shared Hindi–Urdu spoken base was framed too late (C1–C2). Fix: `hinglish-everyday-register` (A1) says everyday Perso-Arabic words are ordinary Hindi; formal Urdu stays at C2. | applied |
| A14 | hi.md; notes/hi.md | map reference descriptions; `ne-vaala-agent`, `indefinites-koi-kuch` | minor | No learner-curriculum reference grounds the placements; re-check about-to -ने वाला and A1-frequency कुछ/कोई against the Kendriya Hindi Sansthan, Flagship and STARTALK curricula. Applied part: the references named as to-check [I]; A1 chunk note for `indefinites-koi-kuch`, about-to recognised from A2 in `ne-vaala-agent`; no re-level. The re-check itself was not done (log D1, O3). | owner |
| A15 | hi.md; notes/hi.md | `past-intransitive`, `simple-online-posts`, `ergative-ne` | minor | A1 "what I did" needs transitive pasts (ने is A2). Fix: first-person मैंने + five to eight fixed perfectives as an unanalysed A1 chunk with its own mastery; analysed in `ergative-ne` (log D2). | applied |
| A16 | hi.md; notes/hi.md | `festivals-and-religion-vocab`, `script-matras` | minor | गुरुपुरब mixes Hindi and Punjabi spelling; the matra count was 10 against 9 in `non-latin-foundation.md`. Fix: गुरुपर्व (गुरपुरब accepted); nine common matras [V-doc] plus ृ as a tenth recognition sign. | applied |

**Reviewer A overall:** no blockers and no invented sentences; grammar descriptions largely
accurate; the problems were in the reading rules (A2, A3, A5, A6), the over-general oblique rule
(A4) and one block that would have marked correct Hindi wrong (A1), all fixed.

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes/hi.md | all grammar, phrasing and register entries | major | No feed-path proving anywhere (D6, `curriculum-map.md` §8). Fix: the notes Preamble defines the standard feed set and Hindi constraints; a Feed line in all 146 grammar, phrasing and register entries; recognition-only concepts use the recognition route. | applied |
| B2 | notes/hi.md | `discourse-reference-hi`, `hinglish-social-varieties`, `building-consensus`, `managing-online-friction`, `cross-cultural-mediation`, `regional-hindi-recognition`, `hindi-urdu-continuum` and others | major | Mastery criteria vague or not matching the mastery rule. Fix: the rule and defaults in the Preamble; hand-written criteria for 14 entries; a default Mastery evidence line for the 36 other B1–C2 phrasing and register entries. Per-entry refinement is logged (D8, O5). | applied |
| B3 | hi.md; notes/hi.md | `proverbs-and-references`, `rare-and-literary-lexicon`, `loanword-sounds`, `standard-and-regional-sounds` | major | Notes and map disagreed on recognition-only status, which drives `productive`. Fix: three added to the map's list; `proverbs-and-references` stays productive with a stated proof. | applied |
| B4 | hi.md; notes/hi.md | `simple-online-posts` | major | `cando.a1.online` only partly served because transitive pasts need ने. Fix: see A15; the chunk has its own mastery. | applied |
| B5 | hi.md (Completeness checklist, old notes §1); notes/hi.md | `everyday-vocab`, `present-habitual`, `everyday-connectors` | major | The completeness table overclaimed G17 (no A1 और, लेकिन, या) and G16 (no frequency adverbs). Fix: connectors pinned in `everyday-vocab`; frequency words in `present-habitual`; the `everyday-connectors` ← `conjunctive-kar` edge kept with a reason (log D7). | applied |
| B6 | hi.md; notes/hi.md | `directions-vocab`, `likes-and-dislikes`, `numbers-time`, `reported-speech-ki`, `comparison-se-zyada`, `participles-hua-te-hue`, `script-confusable-letters`, `script-nuqta-letters`, `relaying-simple-information` | minor | Prerequisite gaps. Fix: seven edges added; chunk status stated; the कल check moved to `past-intransitive` and `future-ga`; `relaying-simple-information` ← `having-ke-paas` kept with a reason (log D7, O4). | applied |
| B7 | notes/hi.md | `ability-sakna`, `skills-with-aana`, `infinitive-want-chahna`, `having-ke-paas` | minor | A1 load heavy (24 grammar concepts, all fully productive). Fix: chunk-level A1 mastery for the four; no re-level (log D1, O10). | applied |
| B8 | hi.md; notes/hi.md | `relaying-simple-information`, `simple-online-posts` | minor | Two A1 can-do parts cited but not taught (inviting contributions; a simple online form). Fix: invitation frames by label and a form-filling slot, each with a mastery item. | applied |
| B9 | hi.md; notes/hi.md | map Example forms; notes | minor | Some strings went beyond single citation forms (मेरा घर, लड़के को, घर में, मेरा सिर, कमरे में…). Fix: free noun phrases replaced by labels; fixed formulae and compound postpositions kept and declared citation forms (log D3). | applied |
| B10 | notes/hi.md; phonology/hi.md | `phrase-stress-hi` and other pronunciation concepts | minor | Some pronunciation mastery criteria cannot be scored under D8. Fix: listening discrimination plus transcript-identity Say-it only; production quality waits for phoneme scoring. | applied |
| B11 | frequency/hi.md (old notes §4.3, §4.6) | Licence obligations; Sources | minor | §4.6 dropped the medium-confidence caveat on database-style sharing and omitted the unclear OpenSubtitles rights; the no-CSV request's status needed stating. Fix: all three stated. | applied |
| B12 | hi.md; frequency/hi.md; notes/hi.md | map header; Build (COMI-LINGUA); `docs/curriculum/README.md` | minor | The CHD title differed (*tatha* against *evam*); the COMI-LINGUA tagger data was missing; the README index is out of date. Fix: *evam* [V]; COMI-LINGUA named; the index is outside this pass (O12). | applied |

**Reviewer B overall:** structure sound and honest; validator passes; evidence tags honest;
licences correct at the source. The five majors (feed path, vague mastery, recognition-only
mismatch, an underserved A1 can-do, overclaimed G16/G17) were all fixed.

## Disagreement log

Every rejected finding (none), every point where the two reviewers' positions differ or a
finding was applied only in part, and every item that needs the owner. Status is `resolved` or
`owner`; owner items are also in the map's "Judgement calls to verify" (items 11–23).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | A1 load and placement (A14 against B7) | Some items belong earlier: कुछ/कोई are A1-frequency, about-to -ने वाला is first-year | A1 is already too heavy; lighten four concepts | Earlier items get chunk or recognition notes; the four heavy A1 concepts get chunk-level mastery; no re-level | Both concerns met within the existing levels; the reference check is O3 | resolved |
| D2 | The A1 transitive past (A15, B4) | A chunk note | A chunk with its own mastery, or narrowing the can-do | The chunk route with its own mastery | Both found the same gap; no conflict | resolved |
| D3 | Multi-word Hindi strings (B9 against A's scan) | Every run of three or more words is a label, citation form or fixed frame | Noun phrases such as मेरा घर exceed single citation forms | Free noun phrases replaced by labels; fixed formulae and compound postpositions kept and declared citation forms in the map | The stricter reading for free phrases; fixed frames are citation forms (STANDARD ground rules) | resolved |
| D4 | है after नहीं (A1 against the author) | Both forms are correct | (not raised) | Both accepted; one grading rule in the map | The author's block would have failed correct Hindi | resolved |
| D5 | Anusvara for nasal vowels (A2 against the author) | Standard when the vowel sign rises above the headline | (not raised) | Re-described | CHD §3.6.2.5 (ख), read 9 Dec 2026 [V] | resolved |
| D6 | The ने exception groups (A9) | Three groups; बोलना increasingly takes ने in colloquial speech [I] | (not raised) | Three groups; variable verbs accepted either way | The spoken-variation claim is [I]; checking it is O2 | resolved |
| D7 | Prerequisites that could be removed (B5, B6) | (not raised) | Drop or justify `everyday-connectors` ← `conjunctive-kar` and `relaying-simple-information` ← `having-ke-paas` | Both kept, with reasons in the notes | The pass could add but not remove prerequisites; neither edge causes a cycle or level inversion; dropping is O4 | resolved |
| D8 | Mastery wording (B2): bespoke or default | (not raised) | Rewrite each clause in rule terms | Hand-written for 14 entries; the rule plus level defaults for the rest | Every clause is countable; per-entry refinement is authoring work (O5) | resolved |
| D9 | Linguistic fixes resting on [I] (A3–A6, A10–A12) | Proposed them | (not raised) | Applied | Two AI readers agree; no source opened (O1) | resolved |
| O1 | Linguistic fixes resting on [I] | Schwa exceptions, invariant -आ obliques, letter values, breathy sonorants, हम for I, 89/99, feminine -आ class, nasal pairs other than हंस/हँस | (not raised) | Applied as [I]; the inventory tables of `phonology/hi.md` now cite a secondary source read in the migration [V, secondary] | Opening McGregor, Ohala 1983 or Kachru 2006 settles each | owner |
| O2 | Spoken variation of ने with बोलना and भूलना | Variable [I] | (not raised) | Variable verbs accepted either way | A grammar or corpus check | owner |
| O3 | Placements against a learner curriculum (A14) | Re-check `ne-vaala-agent`, `indefinites-koi-kuch` | A1 too heavy | Notes only, no re-level | Kendriya Hindi Sansthan, Flagship and STARTALK curricula unopened | owner |
| O4 | Two prerequisite edges kept (D7) | (not raised) | Drop or justify | Kept with reasons | The owner may drop either | owner |
| O5 | Mastery and feed defaults (D8) | (not raised) | Bespoke criteria | Category and level defaults for 36 Mastery evidence and 146 Feed lines | Content-authoring work | owner |
| O6 | Frequency sources still unread | (not raised) | IndicVoices gate terms (HTTP 401), Leipzig terms page (anti-bot), Aksharantar ("cc" only), COMI-LINGUA terms | wordfreq server-side plus FrequencyWords cross-check is the cleared basis; the lemma yield is still to compute | Needs a logged-in human or written confirmation | owner |
| O7 | Stanza Hindi model boundary | (not raised) | Apache-2.0 model trained on CC BY-NC-SA data | Evaluation only | Owner or counsel to confirm | owner |
| O8 | Learner gender and casual agreement | (not raised) | (not raised; author's open question) | Both forms accepted without a setting; non-agreeing infinitives accepted in casual speech | Product decisions (`present-habitual`, `past-intransitive`, `copula-past-tha`, `infinitive-agreement`) | owner |
| O9 | Pronunciation-card scoring of h-coloured vowels and nukta sounds | (not raised) | (not raised; author's open question) | Accepted either way, feedback only | Product decision under D8 | owner |
| O10 | The A1 chunk route (A15, B4, B7) | Chunk note | Chunk with mastery | Adopted | A *(judgement)* call on course design to confirm | owner |
| O11 | Migration additions not reviewed | (not seen) | (not seen) | Read by a third AI checker (reviewer C, 9 Dec 2026); 12 findings, all applied ("Post-migration check (reviewer C)" below) | The check it asked for is done | resolved |
| O12 | Index drift (B12) | (not raised) | `docs/curriculum/README.md` out of date | Not changed (outside this pass) | Its owner updates hi to 228 (71/48/43/29/21/16) | owner |
| O13 | Editorial check of sensitive glosses | (not raised) | (not raised; author's open question) | Glosses follow the brief §6 policy | Only AI reviewers have read the wording | owner |

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `docs/languages/STANDARD.md`,
which neither reviewer saw (owner row O11):
1. **Two new concepts**, because two universal domains of STANDARD §3.3 had no concept:
   A2 grammar `manner-adverbs-hi` (`g-adverbs`: से and तरह से adverbs, the -ए forms, placement)
   and B1 vocabulary `confusable-verbs-hi` (`v-confusable-verbs`: know, bring and take, leave,
   मिलना). Map 226 → 228 concepts (A2 48, B1 43; 194 for level-up); `validate.py` OK; notes
   entries written; all [I], levels *(judgement)*.
2. **Completeness checklist** written in the map from the old notes §1 and the map: a row for
   every STANDARD §3.3 domain (none `n/a`; `g-determiners-definiteness` is answered by the
   demonstratives, एक and differential को, since Hindi has no articles); no `shared:` rows (all
   103 shared ids are in the map); five `specific` rows (split ergativity beyond the core past,
   लगना experiencer constructions, conjunct verbs, the tag ना, festival and religion vocabulary).
3. **Notes fields renamed** to the standard's five (mapping in the notes header). For the 46
   vocabulary and 34 pronunciation entries the old blocks had no Use or Pitfalls field; these were
   written in the migration [I]. Sources now carry the map row's source with tags; the map's CHD
   rows are tagged [V] only for §3.6.2, which was read, and [I] for the rest of the standard.
4. **Phonology file** built from the old §3 and the pronunciation blocks: the vowel and consonant
   tables now cite Wikipedia's "Hindustani phonology" (citing Ohala 1999 and Masica 1991), read
   9 Dec 2026 [V, secondary]; the Common errors fields were written in the migration [I]; new
   [I] speech-technology risks (Indian-system numbers, abbreviations) and content rules.
5. **Frequency file**: the licence was re-read with curl (wordfreq README "License" and CSV
   sections, `LICENSE.txt`, PyPI 3.1.1, the CC BY-SA 4.0 legal code) [V]; the primary is
   unchanged because CC BY-SA 4.0 is in the allowed set with commercial use. New: proposed band
   edges `[1000, 2000, 3000, 5000, 7500, 10000]` *(judgement)*, the credits wording, and the lemma
   yield listed as still to compute (O6).
6. **Outcome mapping**: the interim "partly" decisions became `applied` with the remainder
   logged (B2, B6, B9), except A14, whose core request (re-check placements against learner
   curricula) is undone and is now `owner` (O3). The interim verdict's open items 1–9 became
   owner rows O1–O13 and map judgement calls 11–23.

## Post-migration check (reviewer C)

**Who and what.** A third, independent AI checker (workflow reviewer C, 9 December 2026; lens:
linguistic accuracy and evidence honesty), given STANDARD.md §2, this file and the five Hindi
files, and asked to read only the material added in the migration (the list above and owner row
O11). AI only, as everything else here; no native speaker checked it.

**Read.** The two new concepts (map rows, implementation lines, coverage rows and notes
entries); the whole coverage block; all 80 Use and Pitfalls fields written in the migration for
the vocabulary and pronunciation entries of `notes/hi.md` (every one read; the 34 pronunciation
ones are also the Common errors fields of `phonology/hi.md`); the phonology inventory tables and
every Minimal pairs field; the frequency gate block, Sources and Licence obligations.

**Re-checked at the source [V, 9 Dec 2026].** Wikipedia "Hindustani phonology" raw text (HTTP
200): the vowel and consonant tables, ऐ as [ɛː] (Ohala) or [æː] (Masica), final close vowels
only long, the breathy sonorants and Ohala's cluster analysis, ɳ and ʂ in Sanskrit loans with n
and ʃ in casual speech, gemination only medial after a short vowel, the loan-sound mergers: the
phonology file states each as the source does. The wordfreq README (HTTP 200, sha256 prefix
0f1db058e1df2e6b, the same file the migration pinned): the License section, the CSV answer and
the Hindi row (Wikipedia, web, Twitter, Reddit; no subtitles); the licence URL
https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (HTTP 200, "Attribution-ShareAlike
4.0 International"). The primary did not change in the migration (git history of
`notes/hi.md` §4.1 [V]); CC BY-SA 4.0 allows commercial use, so `commercial_use: yes` and
`share_alike: yes` are right. Word-form ranks for C10 were computed with wordfreq 3.1.1 [V
computed].

**Found correct.** `manner-adverbs-hi` (A2, after `core-postpositions-hi` and
`adjective-agreement-hi`) and `confusable-verbs-hi` (B1, after `common-verbs`,
`compound-verbs-intro`, `skills-with-aana`): the forms, frames (मिलना with से and with को; लाना
without ने), levels and prerequisites are sound [I]. Every minimal pair is a real pair of real
words or a label: काल/खाल/गाल, दिन/दीन, पता/पत्ता, बचा/बच्चा, है/हैं, सास/साँस, पूछ/पूँछ,
हंस/हँस (CHD [V]) [I]. No invented Hindi sentence was found in the migration text. The other
coverage rows checked (determiners, possession, future, negation, passive, causative, the
`specific` rows) are accurate [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes/hi.md; phonology/hi.md | `script-nasal-marks` | major | Chandrabindu was given for "feminine plurals -याँ, -एँ", but by the CHD rule the entry itself cites (§3.6.2.5 (ख) [V]) -एँ takes the dot because े rises above the headline (the बातें type); a grader following the note would flag the standard spelling. (The line predates the migration; the phonology copy is new.) Fix: -याँ keeps chandrabindu; -एँ takes the dot, with the reason. | applied |
| C2 | notes/hi.md; phonology/hi.md | `script-varga-grid` (Pitfalls, Common errors) | minor | Listed as learner errors "ष as a separate sound" and "ण as a full retroflex n", but ʂ and ɳ are the formal Sanskritised values and casual speech has ʃ and n (Wikipedia, citing Ohala 1999 [V, secondary]). Fix: everyday ष = श, ʂ only in formal speech; ण accepted as ɳ or n. | applied |
| C3 | notes/hi.md; phonology/hi.md | `vowel-length-and-quality` | minor | "es, pt-BR, fr speakers make length only, not quality": none of the three has a length contrast, so the usual error is merging the pairs. Fix: merge, or length without quality once told [I]. | applied |
| C4 | notes/hi.md; phonology/hi.md | `phrase-stress-hi` | minor | "es, fr speakers stress the final syllable by habit": Spanish stress is mostly penultimate; only fr fits. Fix: fr only [I]. | applied |
| C5 | notes/hi.md | `colors-vocab` | minor | "en learners place the colour after the noun": English puts it before; es, fr and pt-BR put it after. Fix: the native languages corrected [I]. | applied |
| C6 | notes/hi.md | `daily-routine-vocab` | minor | नहाना given as a compound or conjunct verb; it is a simple verb. Fix: conjunct examples तैयार होना, नाश्ता करना, with the noun + करना/होना frame [I]. | applied |
| C7 | notes/hi.md | `everyday-vocab` | minor | "a separate word for it/he/she (there is none)" read as if Hindi had no third-person pronoun. Fix: no article; no separate gendered he, she, it (वह/वो serves all three) [I]. | applied |
| C8 | notes/hi.md | `large-numbers-lakh-crore` | minor | "ordinals after चौथा take -वाँ" omits the irregular छठा. Fix: "except छठा" [I]. | applied |
| C9 | notes/hi.md | `food-drink-vocab` | minor | "रोटी, सब्ज़ी and दाल are not the English roti, vegetables and lentil soup in scope" made no checkable claim. Fix: सब्ज़ी is raw vegetables and the cooked dish; दाल the lentil and the dish [I]. | applied |
| C10 | notes/hi.md | `confusable-verbs-hi` (Form) | minor | Evidence: "all in ranks 1–3,000 of the frequency list [I]" claimed a lemma rank nobody computed (the lemma yield is still open, O6). Fix: word-form ranks of the stems from wordfreq 3.1.1 (ले 129, मिल 214, छोड़ 391, पहचान 577, निकल 628) [V computed], with the noun reading of पहचान noted and lemma ranks left to the yield. | applied |
| C11 | frequency/hi.md | Licence obligations (credits entry) | minor | The credits line named OpenSubtitles, Leeds and ParaCrawl as the data behind the list, but the README's Hindi row has no subtitles, and the SUBTLEX permission asks that work derived from wordfreq credit the SUBTLEX authors. Fix: the Hindi sources named from the language table; the README's full credits list, SUBTLEX included, reproduced in Credits [V]. | applied |
| C12 | hi.md | Completeness checklist, `g-object-reference` | minor | "no object agreement except under ने" leaves out the dative-subject obligation frame (and infinitive agreement), where the verb also agrees with an unmarked object. Fix: agreement with an object only when the subject is marked (ने or the dative) and the object has no को [I]. | applied |

**Reviewer C overall:** the migration additions hold up; one major (C1, a spelling rule that
contradicted the cited standard) and eleven minors, all fixed in place. No id renamed or
removed, no concept added, no owner row added; O11 is resolved and map item 21 is updated. The
gate counts above (`findings_a`, `findings_b`, `applied`, `owner_rows`) are kept as they were for
reviewers A and B, since the suite does not count reviewer C; after this pass 12 owner rows
remain open to the owner (O1–O10, O12, O13), and `open` stays 0.

## Evidence pass (sources fetched)

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Hindustani phonology (cites Ohala 1999, Masica 1991) | https://en.wikipedia.org/wiki/Hindustani_phonology | fetched 2026-12-09 (first 100,000 of 109,794 characters read) | 14 | 11 | 0 |
| 2 | wordfreq README (licence, CSV answer, Hindi row, update note) | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | 5 | 0 (already [V]; source name added) | 0 |
| 3 | CC BY-SA 4.0 legal code (2(a)(1), 3(b), 4) | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 3 | 0 (already [V]) | 0 |
| 4 | PyPI wordfreq 3.1.1 | https://pypi.org/project/wordfreq/3.1.1/ | fetched 2026-12-09 | 3 | 0 (already [V]; source name added) | 0 |
| 5 | Ohala, JIPA Hindi illustration (Cambridge Core) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/hindi/ | unreachable: HTTP 404 (guessed landing URL; the files cite Ohala 1999, not a JIPA 1994 illustration) | 0 | 0 | 0 |
| 6 | Central Hindi Directorate standard (PDF) | https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf | unreachable by the fetch tool: 15 MB exceeds its 10 MB limit; the earlier [V] tags from the 9 Dec resolver read stay as they are | 0 | 0 | 0 |

Not cited by any of the five files and therefore not fetched: the Devanagari Unicode chart, the Kendriya Hindi Sansthan level descriptions (the map lists them as unopened [I]), HindEnCorp, IIT Bombay. The licence_checked line of the frequency plan was already `2026-12-09 [V]` and was left unchanged; the wordfreq README, the legal code and the PyPI page were re-read and agree with it (README names v3.0.2 in its citation line; PyPI lists 3.1.1, released 21 Nov 2023, licence Apache-2.0).

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/hi.md | Inventory, consonants bullet (ɖ/ɽ complementary distribution) | [V, secondary] | [I] (downgraded: the fetched page text does not state it) | Wikipedia Hindustani phonology |
| 2 | phonology/hi.md | Inventory, consonants bullet (ɳ ʂ mainly loans; ɲ ŋ before homorganic stops) | [V, secondary] | [I] (downgraded: the page only says the retroflex nasal and sibilant are marginal) | Wikipedia Hindustani phonology |

No claim was contradicted by a fetched source. The two rows above are downgrades, not corrections.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (13 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-hi-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `phonology/hi.md:6` | [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hin… | hold | Hindustani phonology raw cites Ohala 1999 p. 102 and Masica 1991 p. 110 |
| 2 | `phonology/hi.md:27` | [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hin… | hold | raw vowel section |
| 5 | `phonology/hi.md:51` | [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hin… | hold | raw consonant table citing Ohala 1999 / Masica 1991 |
| 8 | `phonology/hi.md:78` | [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hin… | hold | raw: geminate consonants medial after short vowels |
| 9 | `phonology/hi.md:81` | [V Wikipedia Hindustani phonology, en.wikipedia.org/wiki/Hin… | hold | raw: stress placement predicted by syllable weight |
