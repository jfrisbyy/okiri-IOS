# Hindi (hi): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/hi.md` (the map) and `docs/curriculum/notes/hi.md` (the teaching notes), as the
author left them: 226 concepts, 226 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4 (the interim standard; migration to
`docs/languages/STANDARD.md` is pending, notes §5 item 5).

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Hindi that nobody opened at a source today are still
[I], and the open items below say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits. What the resolver opened or computed today:
- the Central Hindi Directorate PDF,
  https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf
  (HTTP 200, 15.2 MB) [V]: the title page reads देवनागरी लिपि एवं हिंदी वर्तनी का मानकीकरण,
  संशोधित संस्करण 2024, so the title is *evam* and the map's *tatha* was wrong (B12). §3.6.2.5 (ख)
  says that where vowel signs sit above the headline, only the dot is used in place of
  chandrabindu "to save space" (स्थानलाघव के लिए), with में as its example (A2). §3.6.2.3 gives the
  pair हंस/हँस;
- `docs/curriculum-map.md` §8 (the feed-path checklist and the mastery rule) and D6 [V-doc];
- `ios/Okiri/Models/ConceptTaxonomy.swift` lines 32–37 and 640: `productive` is set from
  `recognitionOnlyIds`, so a concept missing from the recognition-only list is treated as
  productive, as Reviewer B said [V-doc];
- `docs/languages/hi.md` §2.1 row 7 and S19 (COMI-LINGUA, CC BY 4.0 per its paper) and
  `docs/non-latin-foundation.md` (hi row: "9 common matras") [V-doc];
- `validate.py` after every map edit, and a script that checks the notes against the map: 226
  blocks, one per id, with no duplicates, in map order, and level and category matching
  [V computed].

The resolver did not open McGregor, Ohala, Kachru or any learner curriculum today. Every
linguistic correction below except A2 rests on [I], with Reviewer A and the resolver agreeing.

**Result after resolution:** the map still has **226 concepts** (A1 71, A2 47, B1 42, B2 29, C1
21, C2 16; 192 counted for level-up). None was added, re-levelled, renamed or removed. There
are 20 re-descriptions and 7 prerequisite edges added. The notes have 226 blocks.
`python3 docs/curriculum/validate.py docs/curriculum/hi.md` reports OK.

---

## 1. Reviewer A: linguistic accuracy

Reference basis as the reviewer recalled it [I]: McGregor, Ohala 1983, Kachru 2006 and the CHD
conventions. The reviewer opened no source. A scan of every run of three or more Devanagari
words in both files found only labels, letter lists, postpositions, citation forms and fixed
frames, and no invented sentences.

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The notes contradict each other. `present-habitual` lists "auxiliary kept in casual negatives" as an error, but keeping है after नहीं is correct standard Hindi, and `negation-nahin-na-mat` says so. A grader built from the first would mark correct answers wrong. | `present-habitual`, `negation-nahin-na-mat` |
| A2 | major | The anusvara is presented as print laxness for nasal vowels. The standard rule (the dot when the vowel sign rises above the headline: में, हैं, नहीं) is missing, so learners may "correct" standard spellings. | `script-nasal-marks`, notes §3 |
| A3 | major | Schwa deletion is stated as absolute ("word-final always"). The vowel is kept after some final clusters (मित्र, वाक्य type) and in monosyllables. | `script-schwa-deletion`, notes §3 |
| A4 | major | The oblique rule -आ → -ए has no exception class. Kinship and Sanskrit-derived -आ nouns (पिता, चाचा, मामा, राजा, नेता) are invariant, so the rule would produce *चाचे. | `oblique-case`, `family-vocab` |
| A5 | major | Letters whose Hindi value differs from the varga grid are not noted (ष, ज्ञ, क्ष, ऋ/ृ, ण, ङ/ञ). | `script-varga-grid`, `script-common-conjuncts`, `script-vowel-letters`, notes §3 |
| A6 | major | Breathy sonorants (म्ह, न्ह, ल्ह) are missing from the inventory and the script track, but they occur in A1 forms (तुम्हें, उन्हें). | `script-common-conjuncts`, `aspiration-and-voicing`, notes §3 |
| A7 | minor | The `future-ga` map description has no -ओगे, no feminine forms and no irregulars. | `future-ga` |
| A8 | minor | "है dropped after नहीं" is stated as a general copula rule. The regular drop is of the auxiliary; the main copula drops only in fixed chunks. | `copula-hona-present`, map dialect section |
| A9 | minor | The ने exception lists are muddled: "intransitives never take ने" is wrong for छींकना, खाँसना and थूकना; never, optional and variable verbs are mixed; and "eight exceptions" is cited but only four are named. | `ergative-ne`, `ergative-edge-cases` |
| A10 | minor | हम for "I" is presented as general spoken Hindi. It is regional or stylistic, and the masculine-plural agreement (also for women) is not mentioned. | `pronouns-hi` |
| A11 | minor | Vowel length marks are missing (eː ɛː oː ɔː); "every oral vowel has a nasal partner" overstates the contrast; मे/में is not a real pair. | notes §3, `nasal-vowels` |
| A12 | minor | 89 and 99 break the उन- pattern; "feminine -आ nouns are rare" is wrong (all -ता abstracts, भाषा, कविता). | `numbers-1-to-100`, `noun-gender-hi` |
| A13 | minor | The shared Hindi–Urdu spoken base is first framed at C2 (or C1), too late; everyday Perso-Arabic words risk being seen as foreign. | `hinglish-everyday-register`, `hindi-urdu-continuum` |
| A14 | minor | No learner-curriculum reference grounds the placements. It suggests the Kendriya Hindi Sansthan, Flagship and STARTALK, and re-checking `ne-vaala-agent` (about-to) and `indefinites-koi-kuch` (A1-frequency). | map reference descriptions |
| A15 | minor | A1 "what I did" needs transitive pasts (with ने, at A2), so `simple-online-posts` is underserved. It suggests मैंने chunks at A1. | `past-intransitive`, `simple-online-posts` |
| A16 | minor | गुरुपुरब mixes Hindi and Punjabi spelling (use गुरुपर्व, accept गुरपुरब). The matra count is 10 in the notes against 9 in `non-latin-foundation.md`. | `festivals-and-religion-vocab`, `script-matras` |

**Reviewer A overall:** no blockers and no invented sentences. The grammar descriptions are
largely accurate. The main problems are in the reading rules (A2, A3, A5, A6), the over-general
oblique rule (A4) and one block that would mark correct Hindi wrong (A1). Verdict
recommendation: PASS WITH OPEN ITEMS once the six majors are resolved.

## 2. Reviewer B: learning design and evidence

Reviewer B re-checked these at the source today:
- the wordfreq README licence section and its CSV quote, and the Hindi row;
- PyPI wordfreq 3.1.1 (Apache-2.0);
- the FrequencyWords README and LICENSE, and `hi_full.txt` (21,309 lines, 738,357 tokens);
- the IndicVoices API licence (cc-by-4.0, gated; the README returned HTTP 401) and its split
  sizes;
- the Leipzig API licence (CC BY 4.0, with the /usage page behind an anti-bot check);
- Aksharantar ("cc").

Reviewer B also reproduced the wordfreq coverage figures and variant ratios exactly [V,
V computed].

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | No feed-path proving anywhere: no micro lesson, recall checks, Say-it lines or scene targets (D6, `curriculum-map.md` §8). | all grammar, phrasing, register |
| B2 | major | Many mastery criteria are vague or do not match the mastery rule ("consensus reached", "de-escalation", "understanding", "8/10" with no day split). | `discourse-reference-hi`, `hinglish-social-varieties`, `building-consensus`, `managing-online-friction`, `cross-cultural-mediation`, `regional-hindi-recognition`, `hindi-urdu-continuum` and others |
| B3 | major | The notes and the map disagree on recognition-only status. `proverbs-and-references`, `rare-and-literary-lexicon`, `loanword-sounds` and `standard-and-regional-sounds` have recognition mastery but are not on the map's list, which drives `productive`. | those four |
| B4 | major | `cando.a1.online` is only partly served, because transitive pasts need ने (A2). It suggests मैंने chunks or a stated narrowing. | `simple-online-posts` |
| B5 | major | The completeness table overclaims G17 (no A1 और, लेकिन, या) and G16 (no frequency adverbs). | notes §1, `everyday-connectors` |
| B6 | minor | Prerequisite gaps: `directions-vocab` (imperatives, compound postpositions), `likes-and-dislikes` (अच्छा लगना), `numbers-time` (कल needs tense), `reported-speech-ki` (ने), `comparison-se-zyada` (से), `participles-hua-te-hue` (past), the script confusables and nuqta (varga grid), and `relaying-simple-information` ← `having-ke-paas` (no reason given). | those ids |
| B7 | minor | The A1 load is heavy: 24 grammar concepts, all with full productive mastery. It suggests chunk-level A1 mastery for four of them. | `ability-sakna`, `skills-with-aana`, `infinitive-want-chahna`, `having-ke-paas` |
| B8 | minor | Parts of two A1 can-dos are cited but not taught: inviting contributions (mediation) and a simple online form. | `relaying-simple-information`, `simple-online-posts` |
| B9 | minor | Some strings go beyond single citation forms: noun phrases in Example forms (मेरा घर, लड़के को, घर में…) and in the notes (मेरा सिर, कमरे में, थोड़ा कम, मेरे लिए…). | map Example forms, notes |
| B10 | minor | Some pronunciation mastery criteria cannot be scored under D8 (e.g. "no tone-like pitch on every syllable"). | `phrase-stress-hi` and others |
| B11 | minor | Licence claims are correct, but §4.6 drops the plan's medium-confidence caveat on database-style sharing and omits the unclear OpenSubtitles rights. The status of the no-CSV request needs stating. | notes §4.3, §4.6 |
| B12 | minor | The CHD title differs between map (*tatha*) and notes (*evam*). The COMI-LINGUA tagger data is missing from §4. The `docs/curriculum/README.md` index is out of date. | map header, notes §4.2, §6 |

**Reviewer B overall:** the structure is sound and honest. The validator passes, there are 226
of 226 blocks, the evidence tags are honest, and the licences are correct at the source. The
learning design falls short in five areas: no feed path (B1), vague mastery (B2), disagreeing
recognition-only status (B3), an underserved A1 can-do (B4), and overclaimed G16/G17 (B5).
Verdict recommendation: PASS WITH OPEN ITEMS once B1–B5 are resolved or logged.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `present-habitual` Form: नहीं + participle with or without the auxiliary, both correct. The error line now says marking either wrong is a grader error. New map grading note 4 (negated present tenses) states the rule once. The map dialect bullet was rewritten. | Correct [I]; the old line would have failed correct standard Hindi. |
| A2 | accepted | `script-nasal-marks` re-described (map row and implementation line) with the above-headline rule, and its notes block rewritten with the CHD citation. Map orthography section and grading note 6: chandrabindu with an above-headline sign is flagged but not failed. Notes §3 gap (2) rewritten. | **Verified at the source today:** CHD §3.6.2.5 (ख) [V]. |
| A3 | accepted | `script-schwa-deletion` re-described: the final a is "usually" not said and is kept after some final clusters (-त्र, -क्य) and in monosyllables. The notes add an exception-class reveal card, five kept-final-a words in mastery, and routing to the romanisation exception lexicon. §3 gap (1) rewritten. | Correct [I; Ohala 1983 as recalled]; the A1 reading gate depends on it. |
| A4 | accepted | `oblique-case` re-described with the invariant -आ kin and Sanskrit-derived class. The notes give the list and the error *चाचे/*पिते. `family-vocab` (map and notes) and `everyday-vocab` carry an oblique-invariant flag. | A1 family vocabulary is mostly these nouns. |
| A5 | accepted | `script-varga-grid`, `script-common-conjuncts` and `script-matras` re-described (map and notes): ष = श, ण ≈ n, ङ/ञ only before a stop of their row, क्ष = kʃ, ज्ञ = gy, ृ = ri. `script-vowel-letters` notes: ऋ said ri. Notes §3 adds gap (4) "letters whose Hindi value differs from the grid". The map's pronunciation inventory notes add the same list. | Correct [I]; learners and TTS checks need it. |
| A6 | accepted | Breathy sonorants added to notes §3 and the map's inventory notes. म्ह, न्ह, ल्ह added to `script-common-conjuncts` (map and notes) as single sounds. Sentences added to `aspiration-and-voicing` and `pronouns-hi`. No new id. | A1 pronoun forms contain them. |
| A7 | accepted | `future-ga` re-described with all endings, the feminine forms and the irregulars. Example forms updated, and the notes Form line aligned. | As proposed. |
| A8 | accepted | `copula-hona-present` re-described: the auxiliary is dropped in negated present tenses, and the copula only in fixed chunks (पता नहीं). The notes were aligned, and the teaching moved to `present-habitual` and `negation-nahin-na-mat`. | Prevents over-dropping. |
| A9 | accepted | `ergative-ne` notes: "do not take ने (a few bodily-action verbs are exceptions, B1)". `ergative-edge-cases` re-described (map and notes) in three groups. Mastery now counts the eight named verbs: लाना, समझना, बोलना, भूलना, छींकना, खाँसना, थूकना, नहाना. | As proposed; the count now matches the list. |
| A10 | accepted | `pronouns-hi` re-described: हम = we, and I in some regions and styles (recognised). The notes add masculine-plural agreement with हम = I, also for women. | Matches the map's own dialect section. |
| A11 | accepted | §3: eː ɛː oː ɔː; "the long vowels have contrastive nasal partners; nasal short vowels are marginal". `nasal-vowels` pairs: है/हैं, सास/साँस, पूछ/पूँछ, हंस/हँस. | हंस/हँस is the pair CHD §3.6.2.3 itself gives [V]; the others [I]. |
| A12 | accepted | `numbers-1-to-100`: उन- for 19–79, with 89 नवासी and 99 निन्यानवे irregular. `noun-gender-hi`: feminine -आ is a sizeable class, including all -ता abstracts. | Correct [I]. |
| A13 | accepted | `hinglish-everyday-register` (A1) re-described (map and notes): Hindi and Urdu share one spoken base, so everyday Perso-Arabic words are ordinary Hindi. `hindi-urdu-continuum` stays at C2 for formal Urdu. | A re-description only, as proposed. |
| A14 | partly | The map's reference descriptions name the Kendriya Hindi Sansthan levels and the Flagship and STARTALK curricula as references to check, tagged [I] and unopened. `indefinites-koi-kuch` gets an A1 chunk note and `ne-vaala-agent` an "about-to recognised from A2" note (map and notes). No re-level. | Neither the reviewer nor the resolver opened these references, so the re-check the finding asks for has not been done (open item 2; log D1). |
| A15 | accepted | Together with B4: `past-intransitive` and `simple-online-posts` re-described (map and notes). First-person मैंने + five to eight fixed perfectives is an unanalysed A1 chunk, with its own mastery in the two-slot post. The map's A1 placement note was extended, and `ergative-ne` notes say the chunks are analysed there. | Keeps ने at A2 and serves the can-do (log D2). |
| A16 | accepted | गुरुपर्व, with गुरपुरब accepted. `script-matras`: nine common matras (matching `non-latin-foundation.md` [V-doc]) plus ृ as a tenth recognition sign read [rɪ]. | As proposed. |
| B1 | accepted | A §2 preamble defines the standard feed set (micro lesson ≥ 3 items, ≥ 2 later-day recall checks, ≥ 3 Say-it lines, 1 scene with a correct-use check). It also sets the Hindi constraints: both learner genders, Hinglish and pure Hindi accepted, romanised input only in chat scenes, both negated-present forms accepted. A **Feed** line was added to all 146 grammar, phrasing and register blocks; the recognition-only ones use the recognition route. | D6 and `curriculum-map.md` §8 [V-doc]. |
| B2 | partly | The preamble spells out the rule (two days, recognition + recall, one productive use for grammar) and the default for a clause without a number. Hand-written criteria for the 7 named blocks, plus `urdu-poetic-register`, `literary-hindi-recognition`, `regional-accents`, `loanword-sounds`, `standard-and-regional-sounds`, `rare-and-literary-lexicon` and `proverbs-and-references`. A default **Mastery evidence** line (judge check against "Frame by label" and the register boundary, rubric ≥ 3 of 4, two days) was added to the 36 other B1–C2 phrasing and register blocks that had no threshold. | Every clause is now countable. The defaults are not bespoke per block (log D8, open item 6). |
| B3 | accepted | The map's recognition-only list (§ Proving content 1) adds `standard-and-regional-sounds`, `loanword-sounds` and `rare-and-literary-lexicon`. `proverbs-and-references` stays productive: recognition, recall (choose the proverb for a situation) and one attested proverb used in a scene. | `productive` comes from `recognitionOnlyIds` [V-doc], so the two files must agree. |
| B4 | accepted | See A15. In addition, the A1 chunk has its own mastery and needs no analysis of ने. | The can-do is now served at A1. |
| B5 | accepted | G17: और, लेकिन, या pinned as A1 function words in `everyday-vocab` (map description and notes). G16: frequency words हमेशा, अक्सर, कभी-कभी, रोज़ added to `present-habitual` (map and notes). §1 rows updated. The `everyday-connectors` prerequisite `conjunctive-kar` is kept, with the reason stated (-के/-कर is the commonest spoken "and then" link). | Verified: neither area was taught before. The prerequisite was kept rather than removed (log D7). |
| B6 | partly | Added: `directions-vocab` ← `imperatives-three-levels`, `possessive-ka-ke-ki`; `reported-speech-ki` ← `ergative-ne`; `comparison-se-zyada` ← `core-postpositions-hi`; `participles-hua-te-hue` ← `past-intransitive`; `script-confusable-letters` and `script-nuqta-letters` ← `script-varga-grid`. "Chunk" is now stated in `likes-and-dislikes` (अच्छा लगना) and `directions-vocab` (compound postpositions). The कल check moved from `numbers-time` to `past-intransitive` and `future-ga`. `relaying-simple-information` ← `having-ke-paas` is kept with a stated reason (के पास for who has the ticket). | validate.py OK, no cycle. The one edge was not removed, because this pass may only add prerequisites (log D7). |
| B7 | accepted | A1 mastery is set to chunk level (recognition plus formulaic first-person production) for `ability-sakna`, `skills-with-aana`, `infinitive-want-chahna` and `having-ke-paas`, with full paradigms from A2 items. No re-level. | Applies the map's judgement call 2 without moving ids (log D1). |
| B8 | accepted | `relaying-simple-information` (map and notes): invitation frames by label (आप + -इए, क्या + question) with a mastery item. `simple-online-posts`: a form-filling slot (field labels नाम, शहर, पता, फ़ोन नंबर) with a 4/4 mastery item. | Both can-do parts are now taught. |
| B9 | partly | In the map's Example forms, मेरा घर / मेरी किताब, लड़के को / घरों में, साढ़े तीन बजे and घर में were replaced by labels and endings. In the notes, मेरा सिर and कमरे में were replaced by labels. The map's evidence-tags paragraph now says that fixed formulae and compound postpositions count as citation forms. थोड़ा कम, बहुत अच्छा, मेरे लिए and आपके साथ are kept as fixed formulae or compound postpositions. | Free noun phrases go. Fixed frames stay, which agrees with Reviewer A's scan (log D3). |
| B10 | accepted | The §2 preamble sets pronunciation mastery as listening discrimination plus a transcript-identity Say-it only where the error changes the word. Production-quality criteria wait for phoneme scoring. `phrase-stress-hi` was rewritten accordingly. | D8; matches notes §3. |
| B11 | accepted | §4.6: high confidence for copyright and medium for database-style sharing; payloads carry per-clip bands and "next words" only. The server table is stated to be internal, licence-compliant use, and the no-CSV request is a request (not a licence term), honoured by never exporting. §4.3: OpenSubtitles' unclear rights, so FrequencyWords stays a cross-check. | As proposed; the plan's caveat is now carried. |
| B12 | accepted | The title is corrected to *evam* in the map header, and the map sources record the re-opening, both [V] today. Notes §6 records the reading. §4.2 names the COMI-LINGUA tagger data (CC BY 4.0 per its paper; terms not opened). `docs/curriculum/README.md` line 72 is outside this pass and is logged (open item 8). | Verified at the source. |

**Counts:** 28 findings (A 16, B 12): **24 accepted, 4 partly (A14, B2, B6, B9), 0 rejected.**

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | A1 load and placement (A14 against B7) | **A14:** some items belong earlier: कुछ/कोई are A1-frequency, and about-to -ने वाला is first-year. **B7:** A1 is already too heavy (24 grammar concepts with full productive mastery); lighten four concepts. | **Resolved without re-levelling:** earlier items get chunk or recognition notes, and the four heavy A1 concepts get chunk-level mastery. Both reviewers' concerns are met within the existing levels. **Open:** opening a learner curriculum (Kendriya Hindi Sansthan, Flagship, STARTALK) would settle the placements. |
| D2 | The A1 transitive past (A15, B4) | Both reviewers found the same gap. A proposed a chunk note; B proposed a chunk with its own mastery, or narrowing the can-do in the judgement calls. | **No conflict:** the chunk route with its own mastery was adopted. The narrowing alternative was not needed. |
| D3 | Multi-word Hindi strings (B9 against A's scan) | **A:** every run of three or more Devanagari words is a label, citation form or fixed frame, so the strings are acceptable. **B:** noun phrases such as मेरा घर and मेरा सिर exceed "single citation forms". | **Partly for B:** free noun phrases were replaced by labels. Fixed formulae and compound postpositions are kept, and the map now states that they count as citation forms. |
| D4 | है after नहीं (A1 against the author) | **Author:** listed it as an error in one block and accepted it in another. **A:** both forms are correct. | **Resolved for A:** both are accepted, and one grading rule is in the map. |
| D5 | Anusvara for nasal vowels (A2 against the author) | **Author:** the dot for nasal vowels is print laxness. **A:** it is standard when the vowel sign rises above the headline [I]. | **Resolved for A, at the source:** CHD §3.6.2.5 (ख), read today [V]. |
| D6 | The ने exception groups (A9) | **Author:** four verbs, "unexpected ने or not". **A:** three groups, with बोलना taking ने increasingly in colloquial speech [I]. | **Resolved for A;** variable verbs are accepted either way. **Open:** the spoken-variation claim for बोलना and भूलना is [I]; a grammar or corpus check would settle it. |
| D7 | Prerequisites that could be removed (B5, B6) | **B:** drop or justify `everyday-connectors` ← `conjunctive-kar` and `relaying-simple-information` ← `having-ke-paas`. **Resolver:** this pass may add prerequisites but not remove them. | **Both kept, with reasons stated in the notes.** **Open:** the owner may drop either edge; neither creates a cycle or a level inversion. |
| D8 | Mastery wording (B2): bespoke or default | **B:** rewrite each clause in rule terms. **Resolver:** hand-written for 14 blocks, and the rule plus level defaults for the rest. | **Partly accepted:** every clause is countable. **Open:** per-block refinement is content-authoring work. |
| D9 | Linguistic fixes resting on [I] (A3–A6, A10–A12) | Reviewer A and the resolver agree; the author did not contest them. | **Applied,** but they rest on two AI readers' knowledge, not on a source opened today (open item 1). |

---

## 5. Verdict

**PASS.** No blocker or major finding is open. The six majors from Reviewer A (A1–A6) and the
five from Reviewer B (B1–B5) are fixed in `docs/curriculum/hi.md` and
`docs/curriculum/notes/hi.md`. B2 is partly accepted, but every mastery clause now maps onto
the mastery rule. The map has 226 concepts and the notes 226 blocks, and `validate.py` reports
OK. **Both reviewers and the resolver were AI, and no native speaker checked this work.** Many
fixes rest on [I] agreed by two AI readers; they are listed below so they are not hidden.

**Open items** (none is a major):
1. **Linguistic fixes resting on [I]:** the schwa exception class (A3); the invariant oblique -आ
   class (A4); the letter values ष, ज्ञ, क्ष, ऋ and ण (A5); breathy sonorants (A6); the ने groups and
   the spoken variation of बोलना (A9, D6); the regional status of हम for I (A10); 89, 99 and the
   feminine -आ class (A12); the nasal pairs other than हंस/हँस (A11). Opening McGregor, Ohala 1983
   or Kachru 2006 would settle each. Only A2 was verified at a source today.
2. **Learner-curriculum references** (A14, D1): the Kendriya Hindi Sansthan, Hindi-Urdu Flagship
   and STARTALK curricula were not opened, so every placement, including the A1 chunk calls and
   `ne-vaala-agent`, is [I] *(judgement)*.
3. **Frequency source:** the IndicVoices gate terms (HTTP 401) and the Leipzig terms page
   (anti-bot) are unread; the Aksharantar licence shows only "cc"; Stanza Hindi is
   evaluation-only (CC BY-NC-SA training data); the COMI-LINGUA dataset terms are unread.
   wordfreq (server-side) plus FrequencyWords (cross-check) is the cleared basis, with the §4.6
   payload caveat.
4. **Owner decisions:** an optional learner-gender setting for agreement; accepting
   non-agreeing infinitives in casual speech; whether the pronunciation card scores
   h-coloured vowels and nukta sounds; the A1 chunk route for मैंने and chunk-level A1 mastery
   (notes §5 items 7–9 and 13).
5. **Prerequisite edges kept with reasons** (D7): `everyday-connectors` ← `conjunctive-kar`
   and `relaying-simple-information` ← `having-ke-paas`; the owner may drop either.
6. **Mastery and feed defaults** (D8): 36 Mastery evidence lines and 146 Feed lines are
   category or level defaults; refining them per block is content-authoring work.
7. **Standard migration:** both files follow the interim format of
   `docs/curriculum/notes/README.md`, which is now superseded by `docs/languages/STANDARD.md`;
   migrating them is pending.
8. **Files out of scope:** `docs/curriculum/README.md` line 72 still lists hi at 201 concepts
   (66/38/33/27/21/16); it should read 226 (71/47/42/29/21/16). Its owner must update it.
9. **Native review:** none exists and none is promised. Every Hindi form in the map and notes
   remains [I] apart from the CHD spellings read today.
