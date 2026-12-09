# Arabic (ar): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/ar.md` (the map) and `docs/curriculum/notes/ar.md` (the
teaching notes), as written by the session 8 author (233 concepts, 22 added, 233 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it, so migrating to STANDARD.md
is an open item.

**Both reviewers were AI.** No native speaker of Arabic (Egyptian or any other variety), no Arabic
linguist and no Arabic teacher checked the author's work, the reviews or the resolution, and none
is promised. Reviewer A (linguistic accuracy) and Reviewer B (learning design and evidence)
worked independently and did not see each other's findings. The resolver checked each finding on
its merits. "Verified" below means checked against the resolver's own knowledge [I], against
Okiri documents and code [V-doc], or computed today from the repository files [V computed].
Reviewer A opened no source; every grammar reference it cites (Ryding 2005, Abdel-Massih et al.,
Woidich 2006, Watson 2002, Hinds & Badawi 1986) is [I], and so are the resolver's checks of its
linguistic claims. Reviewer B re-read the FineWeb-2 card, the ODC-By 1.0 text and the Common Crawl
Terms of Use at the source today [V, per its report]; the resolver did not re-open them. Every
Arabic form in the two files, including the labels the resolver added, is [I].

---

## 1. Reviewer A: linguistic accuracy

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | major | No concept covers hamzat al-wasl (ٱ) or the dagger alif. Learners who pass the reading gate will misread هذا, هذه, ذلك, لكن, الله, هؤلاء (unwritten long aa) and say the article vowel and the i- of ابن, اسم, اثنان, Forms VII–X and imperatives after a preceding word. `script-long-vowels` implies long aa is always written with ا. | map script track; notes |
| A2 | major | Level inversion: `bare-imperfect-uses` is B1, but `wanting-and-can-egy` (A1), `prohibitions-and-lets-egy`, `modals-extended-egy` and `time-clauses-lamma` (A2) grade the bare imperfect; the B1 concept even depends on `modals-extended-egy`. The bi-/bare contrast is A1 core in Cairene grammars. | map B1 row; notes `wanting-and-can-egy` |
| A3 | major | `hypothetical-conditionals-egy` notes list "ha- in the result clause" as an error, but kaan + ha- imperfect is a standard and very frequent Cairene result frame; the grading would mark a correct form wrong. | notes |
| A4 | major | The shipped sun-letter description ("t, d, s, sh, n, r, z and the emphatics") leaves out ث ذ ل and says nothing of Cairene ج (ig-g-) or optional ك ق; the notes block disagrees with the map. | map `sun-and-moon-letters` |
| A5 | major | Example forms that are still full clauses because Egyptian drops subject pronouns: عايز قهوة, مش عارف, ما كتبتش, ما شفتهوش, لن يذهبَ، لم يذهبْ, الراجل اللي شفته, لما وصلت، قبل ما تمشي, and بنت حلوة (also readable as a nominal sentence). Single inflected words (شفته, قولّي) are borderline. | map Example-forms column |
| A6 | minor | Cairene ظ given only as emphatic z; in everyday words it is emphatic d, and ث→s, ذ→z are mainly learned-word values (everyday t, d). | map `qaf-jim-and-interdentals`; notes |
| A7 | minor | Cairene long vowels occur only under stress (they shorten when a suffix moves stress), not just in closed syllables; the `word-stress-egy` example shows the same word twice instead of Cairene madrása vs MSA/Levantine mádrasa. | map `vowel-length`, `word-stress-egy`; notes §3 |
| A8 | minor | `msa-reading-aloud-pausal` (A2) requires q, th, dh, but `msa-standard-sounds` (B1), which teaches them, depends on it. | map |
| A9 | minor | Wrong labels: (a) "shufit vs shaaft" (target is shuft); (b) "ana la2" glossed "me neither" (it is wala ana); (c) map "ba-ma3na aakhar, aqsud" (bi-ma3na aakhar, aqSid); (d) "faga2" (fag2a); (e) clothing gives qamiiS while asking for Egyptian pronunciation (2amiiS). | notes; map `reformulating` |
| A10 | minor | `msa-passive-and-participles` describes the internal passive but its example تمّ is the periphrastic passive; `msa-suffix-pronouns` in the map omits object -nii. | map |
| A11 | minor | §3 es note is muddled (Spanish has no phonemic /z/; Peninsular θ and [ð] help with ث ذ; "z s distinction" misdescribes seseo); the zh-Hans b/p point is not learner-relevant. | notes §3 |
| A12 | minor | No home for suppletive imperatives (ta3aala, haat, khud, kul, iddi), the MSA feminine elative fu3laa, or the diminutive fu3ayyil. | notes `imperative-egy`, `comparatives-and-elatives`, `word-building` |
| A13 | minor | `dual-forms` is A2, but time-unit duals (yomeen, sa3teen) are frequent in A1 speech; `numbers-0-to-100` should explain why "two + noun" is usually a dual. | map A1/A2 |

Reviewer A judged the rest sound: the dual-track design, the Egyptian grammar core, the MSA
recognition-then-production ladder, the placement of case and mood, the pharyngeals, emphatics,
qaf/jim correspondences, the ee/oo vs ay/aw split, the 28 MSA consonants, and "no tone". Its own
verdict: PASS WITH OPEN ITEMS once the five majors are fixed.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | Five A2 MSA reading concepts filed as grammar (`msa-pronouns-demonstratives`, `msa-suffix-pronouns`, `msa-questions-reading`, `msa-tense-markers-reading`, `msa-sentence-types-reading`) count for level-up and are productive by default (`ConceptTaxonomy.swift`: `productive = !recognitionOnlyIds.contains(id)`), but their notes define recognition-only mastery and they are on no recognition-only list. | notes; map; README |
| B2 | major | Mastery evidence ignores the feed path and the two-day rule; 58 blocks give a bare "N of 10" or percentage with no item type; C1–C2 "rubric pass" with no rubric; "audio later" with no interim evidence; `spoken-fillers` "used naturally" with no measure. | notes §2 |
| B3 | major | No answer modality for A1 Egyptian production before the learner can type Arabic (`script-keyboard-input` is late in the script track; Arabizi only for chat tasks and the script track, `non-latin-foundation.md` §6.2). | notes; map |
| B4 | major | `msa-spelling-rules` is pronunciation (uncounted, D8), outside the A1 gate and prerequisite of nothing: a dead-end leaf, so productive MSA spelling is never required on the formal-writing chain. | map |
| B5 | major | The notes make FineWeb-2 written web text primary for both tracks, contradicting the brief's "real speech first" (MASC and pool captions primary for Egyptian); `arz_Arab` is MSA-heavy; no fallback is named (`notes/README.md` §3.5). | notes §4.1 |
| B6 | minor | G28 cites no concept that teaches spoken ellipsis or cross-sentence reference; G3 says pro-drop is taught in `present-tense-egy` and `past-tense-egy`, which do not mention it (`pronouns-egy` does). | notes §1 |
| B7 | minor | Prerequisites gate early chunks: `quantifiers-egy` ← `plurals-sound-and-broken`; `fiih-there-is` ← `negation-mish-ma-sh` (which needs both tenses); `reported-speech-egy` has no verb or suffix concept in its chain. | map |
| B8 | minor | Clauses left in example forms (عايز قهوة; لن يذهبَ، لم يذهبْ; شفته، ما شفتهوش). Same defect as A5. | map |
| B9 | minor | The map still promises native or community review (header line on example forms; judgement calls 8 and 10). README index row for ar is stale (211). | map; README |
| B10 | minor | Implementation list is not prerequisite-safe in seven places, and the 22 added concepts are appended at the end of each level block instead of in teaching position. | map implementation list |

Reviewer B confirmed: `validate.py` OK at 233 concepts; exactly one notes block per id with
matching level and category; V1 set difference is only the three example ids; the track table is
consistent; all can-dos are served. It re-checked the FineWeb-2 licence (`license: odc-by`, ODC-By
1.0 plus Common Crawl ToU), the ODC-By 1.0 text (§4.2, §4.3, no share-alike) and spot-checked the
MASC, CAMeL Tools, calima and SAMA [V] tags as honest; Leipzig's usage page is honestly marked
unread. Its own verdict: PASS WITH OPEN ITEMS if B1–B5 are resolved or logged.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | New A1 concept `script-dagger-alif-and-wasla` (Script, pronunciation; prereqs `script-long-vowels`, `script-hamza-seats`; can-dos `cando.a1.reading`, `cando.a1.phonology`), added to `script-reading-fluency`'s prerequisites and to script-track step 8. `script-long-vowels` now says long aa is usually written with ا and points to the exceptions. Notes block written (dagger-alif words and wasla/qat' by label); `msa-reading-aloud-pausal` and §3 connected speech mention wasla elision; §1 P3, P5, S1 and the Arabic-specific list updated. | Correct [I]: these are among the most frequent print words, and a "decoded" reading of them is wrong. It belongs before the gate. |
| A2 | accepted | `bare-imperfect-uses` re-levelled B1 → A1 with a dated note in the description and the Revision 2 note; prerequisite now `present-tense-egy` (the `modals-extended-egy` prerequisite removed, since an A1 concept cannot depend on an A2 one); can-do `cando.b1.grammar` → `cando.a1.grammar`. Added as a prerequisite of `wanting-and-can-egy`, `modals-extended-egy`, `prohibitions-and-lets-egy` and `time-clauses-lamma`. Row moved to the A1 table; notes block moved and rewritten as a contrast pair with `present-tense-egy`; A1 Placement bullet added. | Verified in the files [V computed]: four earlier concepts graded the form. A offered A1 or A2; A1 is the only level that removes the inversion for `wanting-and-can-egy` (D2). |
| A3 | accepted | Notes: the result clause takes kaan + ha- imperfect (most frequent), kaan + perfect or kaan + bi- imperfect, all accepted; typical errors now "bare ha- without kaan in an unreal result" and "omitting kaan". | Agrees with the resolver's knowledge of Cairene [I]; the old line would have failed correct answers (D15 for the frequency claim). |
| A4 | accepted | Map row and implementation-list description: the 14 sun letters ت ث د ذ ر ز س ش ص ض ط ظ ل ن, plus Cairo assimilation to ج (g) and optional ك ق. Notes block aligned and says the Cairo forms are accepted in Egyptian items. | Correct [I]; the shipped text taught an incomplete set and contradicted the notes. |
| A5 | accepted | Eleven Example-forms cells now hold labels: `adjective-agreement`, `bitaa3-possession`, `demonstratives-egy`, `negation-mish-ma-sh`, `wanting-and-can-egy`, `object-suffixes-egy`, `indirect-object-li`, `relative-illi`, `time-clauses-lamma`, `msa-verb-moods-recognition`, `arabizi-chat` (which held a greeting clause). The header line on example forms now states the allowed label types. Single-word paradigm cells (for example `present-tense-egy`, `past-tense-egy`) and fixed formulas were kept *(judgement, D1)*. | Hard rule (`can-do.md` §3). Checked by listing every Example-forms cell [V computed]. |
| A6 | accepted | Map `qaf-jim-and-interdentals` (row and implementation list), the dual-track header table and notes §3/the block: ث t (everyday) / s (learned), ذ d / z, ظ emphatic d (everyday) / emphatic z (learned), cross-referenced to `learned-words-keep-qaf`. | Correct [I]. |
| A7 | accepted | `vowel-length` (map and notes) and §3: long vowels only under stress, shortening when a suffix moves stress and before two consonants; map pronunciation inventory note updated. `word-stress-egy`: the Cairene weight rule stated, example now "Cairene madrása vs MSA/Levantine mádrasa". | Correct [I]; the old example was the same word twice. |
| A8 | accepted | Option (a): `msa-reading-aloud-pausal` now models MSA q, th, dh and accepts Egyptian values until `msa-standard-sounds` (B1); its mastery is correct pausal endings and wasla elision. | Keeps the B1 concept's prerequisite chain intact and removes the inversion (D3). |
| A9 | accepted | (a) `weak-verbs-egy`: target shuft, error *shaaft; (b) `likes-and-dislikes`: wala ana = me neither, ana la2 = not me; (c) map `reformulating`: bi-ma3na aakhar, aqSid (أقصد); (d) `sequencing-a-story`: fag2a; (e) `clothing-vocab`: 2amiiS with MSA qamiiS on tap. | Correct [I]. |
| A10 | accepted | Map `msa-passive-and-participles` describes both passives (internal kutiba/yuktabu and tamma + verbal noun); example "kutiba / yuktabu (labels); تمّ + masdar". Map `msa-suffix-pronouns` lists object -nii. Notes aligned. | Correct [I]. |
| A11 | accepted | Notes §3 es: no phonemic /z/ (ز devoiced), Peninsular θ and [ð] as stepping stones to ث ذ, r transfers; zh-Hans: voicing contrasts d/t and z/s, ب heard as unaspirated (voiceless) b. | Correct [I]. |
| A12 | accepted | `imperative-egy` (map and notes): irregular imperatives ta3aala, haat, khud, kul, iddi. `comparatives-and-elatives` (map and notes): MSA fu3laa recognised at A2, produced in formal writing at B2. `word-building` notes: diminutive fu3ayyil. | Correct [I]; small additions inside existing concepts. |
| A13 | partly | Not re-levelled. `numbers-0-to-100` (map and notes) and `numbers-time` (notes) now say time-unit duals are met as chunks at A1 and explain "two + noun"; the dual is still taught at A2. | A1 is already 78 concepts (author judgement call 3); the recognition note solves the listening problem without growing A1 (D10). |
| B1 | accepted | Option (a): each of the five concepts now has a productive route at A2 in its notes and map description (typed MSA demonstrative or suffix, tile-built question, chosen tense marker in a frame, verb-first order rebuilt from tiles), with a productive threshold. Map "Proving content" item 9 states they are productive, so no recognition-only exemption is needed. | Checked against `ConceptTaxonomy.swift` l.36 [V-doc]: productive is the default. Option (b) would need edits to `docs/curriculum/README.md`, outside this task (D4). |
| B2 | partly | Notes §2 now opens with a "Mastery profiles" table (G, R, V, S, P, F, O): lesson evidence, feed evidence once feed items carry tags, and the default two-day rule, tied to `curriculum-map.md` §8. Every one of the 234 blocks ends with its profile (G 70, V 45, O 37, F 36, S 20, P 18, R 8). One shared open-task rubric (four criteria, 0–2 each, pass ≥ 6/8 with no zero) defines every "rubric pass". Profile P states the interim evidence wherever a block says "audio later"; `prosody-for-precision` and `spoken-fillers` rewritten with measurable criteria. | The profile route covers all three points B asked for without 234 bespoke lines. **Partly** because the 58 bare "N of 10" thresholds were kept as content thresholds under the profile defaults rather than rewritten one by one (D9). |
| B3 | partly | A1 modality rule in notes §2 preamble and map "Proving content" item 8: before `script-keyboard-input` is proved, A1 productive evidence is Say it (transcript) or joined tiles; typed Arabic only after. `everyday-vocab` and `possessive-suffixes-egy` name the modality. Arabizi scope unchanged. | Follows B's first option. **Partly** because the other A1 mastery lines rely on the rule instead of naming the modality one by one (D8). |
| B4 | accepted | `msa-spelling-rules` re-filed pronunciation → grammar (id and level unchanged; dated note), now a prerequisite of `msa-moods-in-writing` and `professional-writing-register`. Notes block rewritten in grammar format with typed productive items; §1 S1 and §5 item 4 updated. | B recommended grammar; the author had left the category open (§5 item 4). It now counts and gates the writing chain (D5). |
| B5 | accepted | Notes §4.1 now opens with "Which plan governs": Egyptian list = MASC-Egyptian then pool captions (the brief), with dialect-filtered `arz_Arab` as a written supplement only; MSA list = FineWeb-2 `arb_Arab`. Named fallbacks per track: MASC or pool captions alone for Egyptian; the Hindawi PD / CC BY 4.0 corpus [V-doc `content-sources/by-language/asian.md` §5] or Leipzig (once confirmed) for MSA. §4.5 and §4.7 aligned; the departure is logged as owner decision §5 item 10. | Verified against `languages/ar.md` §2 and §2.1 [V-doc]: the brief puts speech first. The licence reasoning for FineWeb-2 is unchanged and was confirmed by B (D6). |
| B6 | accepted | §1 G3 now cites `pronouns-egy` for pro-drop. `topic-comment-and-clefts` (map and notes) now covers spoken ellipsis and cross-sentence reference (bare verb or participle answers, gapping after wi and bass, suffix pick-up), and G28 cites it first. | Verified: `grep -i ellip` found only the §1 row [V computed]. |
| B7 | accepted | `quantifiers-egy` ← `definite-article-il`, `numbers-0-to-100`; `fiih-there-is` ← `nominal-sentences-egy` (mafiish as a chunk, explained later by `negation-mish-ma-sh`, noted in map and notes); `reported-speech-egy` adds `past-tense-egy`, `possessive-suffixes-egy`. | Correct; two prerequisites were removed, which the "add only" wording does not mention (D7). |
| B8 | accepted | As A5. | Same defect (D1). |
| B9 | accepted | Map header line on example forms now says they were checked by two AI reviewers and stay open until attested in a cited source; judgement call 8 (house spelling: owner decision, checked against Lisaan Masry and pool captions, AI review only) and judgement call 10 (AI review only; open until checked against published guidance) no longer promise human reviewers. The stale README row is passed on (open item O1). | Correct; the AI-only rule. `docs/curriculum/README.md` is outside this task's files. |
| B10 | accepted | Implementation list reordered within each level: the 23 added or moved rows placed next to their siblings (for example `nisba-adjectives` after `adjective-agreement`, `bare-imperfect-uses` after `imperative-egy`), then a stable topological pass. Zero same-level rows now precede a prerequisite [V computed]. Ids unchanged. | Correct; the seeder can take list order as display or seed order (D11). |

**Totals:** 23 findings (A 13, B 10). 20 accepted, 3 partly (A13, B2, B3), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/ar.md` reports OK: 234 concepts (A1 78, A2
  51, B1 38, B2 29, C1 22, C2 16), "ids unique, prerequisites resolve, none above its dependent,
  no cycles, can-dos covered, bullets match". 194 count for level-up (40 pronunciation).
- By track: Script 20, Egyptian 83, MSA 40, Both 91. Summary tables, level bullets,
  implementation-list headings, the A1 total paragraph and judgement call 3 agree.
- The notes have 234 `####` blocks, one per map id, none missing or extra, each block's level and
  category matching the implementation list, in the order of the map's level bullets.
- No implementation-list row comes before a same-level prerequisite.
- No id was renamed or deleted. One id added, one re-levelled, one re-filed by category.

---

## 4. Disagreement log

The reviewers did not contradict each other. The entries record where their findings overlap and
every point where the resolver did not take a finding exactly as proposed. Nothing was rejected.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Invented sentences (A5 = B8) | Both: relabel the clause-like cells. A also called single inflected words "borderline: label them or keep them only as paradigm cells". Author: fourteen already relabelled. | All named clauses relabelled (11 cells). Single-word paradigm cells and fixed formulas kept as labels *(judgement)*. **Open (minor):** the owner may want the paradigm cells relabelled too (O9). |
| D2 | Level of `bare-imperfect-uses` (A2) | A: A1, or A2 at the latest. Author (judgement call 3): A1 is already the largest level. Resolver: A1, because `wanting-and-can-egy` (A1) grades it. | **Settled** *(judgement)*. A1 is now 78; the stall plan in judgement call 3 still applies (O7). |
| D3 | A2 pausal reading (A8) | A: lenient criterion, or move the MSA consonants to A2. Resolver: lenient. | **Settled.** Keeps `msa-standard-sounds` at B1. |
| D4 | A2 MSA reading grammar (B1) | B: productive route, or recognition only with an index entry. Author: recognition mastery. Resolver: productive. | **Settled.** Avoids a README change and an FE-21 exemption. |
| D5 | Category of `msa-spelling-rules` (B4) | Author: pronunciation, deliberately outside level-up and the gate (§5 item 4, an owner call). B: grammar or vocabulary, and gate the writing chain. Resolver: grammar. | **Settled** for this pass; the id is not `script-`, so the A1 gate is unaffected. **Open (minor):** the owner may prefer vocabulary (O8). |
| D6 | Frequency primary source (B5) | Author: FineWeb-2 primary for both tracks. B: the brief's speech-first plan for Egyptian, with a named fallback. Resolver: per-track (speech first for Egyptian, FineWeb-2 `arb_Arab` for MSA), fallbacks named. | **Open:** owner confirms the plan (notes §5 item 10); a lawyer confirms Common Crawl ToU and server-side GPL use; a person reads Leipzig's usage page (O3). |
| D7 | Removing prerequisites (A2, B7) | The standard says "add, re-level, re-describe or add prerequisites". A2 and B7 needed three removals. | Removed, as the ko and el resolvers did. **Open:** owner confirms (notes §5 item 11; O4). |
| D8 | A1 modality per block (B3, partly) | B: name the modality in each A1 mastery line, or one rule. Resolver: one rule plus two named blocks. | **Partly settled.** **Open:** per-block wording at authoring time (O5). |
| D9 | Mastery evidence per block (B2, partly) | B: every Teach-and-test line names recognition, recall, lesson and feed productive routes and a threshold. Resolver: seven profiles, a profile on every block, one rubric, interim audio evidence. | **Partly settled.** **Open:** bespoke thresholds beyond the profile defaults (O5). The feed proves no concept today. |
| D10 | Dual at A1 (A13, partly) | A: re-level `dual-forms` to A1, or add a recognition note. Resolver: the note. | **Settled** *(judgement)*; settled differently only by learner data showing A1 listening fails on duals. |
| D11 | Order of rows (B10) | B: topological order in the implementation list. The notes standard orders blocks by the level bullets. | Implementation list reordered; the level bullets and the notes keep the level-table order (new ids inserted beside siblings), so notes order still matches the bullets. **Settled.** |
| D12 | A1 grows (A1, A2 against author judgement call 3) | A's two fixes add a script concept and move a grammar concept into A1. Author worried about A1 size. | Accepted both; A1 78 (20 script). **Open:** watch for stalls; `having-3and-ma3a` and `bitaa3-possession` remain the candidates to move (O7). |
| D13 | Sun letters, map against notes (A4) | The notes had th, dh, l; the map did not. | Both now list the 14 letters plus Cairo ج. **Settled.** |
| D14 | `msa-reading-aloud-pausal` and the new wasla concept (A1, A8) | A asked for a line on wasla in the pausal concept. | Added; no new prerequisite needed, since `script-reading-fluency` now requires the wasla concept. **Settled.** |
| D15 | Frequency claims in A3 and placements generally | A's "kaan + ha- is the most frequent result frame" and all level placements (Al-Kitaab, ACTFL) are [I] for the author, both reviewers and the resolver. | **Open:** settled by opening Woidich 2006 or Abdel-Massih et al. on conditionals and a published Arabic sequence, or by counts on the pool captions (O6). |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker was raised. Of the ten majors, eight are fixed in full in the two ar files (A1–A5, B1,
B4, B5's content). Two are only partly fixed (B2 mastery evidence, B3 A1 modality), and B5's plan
needs owner and legal confirmation. Those residues and the items outside this session's files
keep the verdict from a plain PASS.

**Open items:**
1. **O1.** `docs/curriculum/README.md` index row for ar is stale (211; 73/39/33/28/22/16). The map now has 234 concepts (A1 78, A2 51, B1 38, B2 29, C1 22, C2 16; 20 in the script track; 194 counted). That file's owner updates it. The recognition-only list there (three ar grammar ids) is still correct.
2. **O2.** Migrate the three ar files to `docs/languages/STANDARD.md` (session 7).
3. **O3 (B5, D6).** Owner confirms the per-track frequency plan; a lawyer confirms derived counts from Common Crawl text under ODC-By plus the Common Crawl ToU and server-side-only use of the GPL-2.0 calima databases; a person reads `wortschatz-leipzig.de/usage`; the dialect-ID threshold for `arz_Arab` is set from a hand-checked sample.
4. **O4 (D7).** Owner confirms removing three unworkable prerequisites (`bare-imperfect-uses`, `quantifiers-egy`, `fiih-there-is`).
5. **O5 (B2, B3 residue; D8, D9).** Bespoke per-concept thresholds and per-block A1 modality wording beyond the profile defaults; the feed proves no concept until feed items carry concept tags.
6. **O6 (D15).** Every Arabic form and every level placement is [I]: check against Woidich, Abdel-Massih et al., Ryding and a published sequence (Al-Kitaab, ACTFL), including A's frequency claim for kaan + ha-.
7. **O7 (D2, D12, author §5 item 3).** A1 is 78 and A2 51: watch for stalls; move candidates are named in map judgement call 3 and notes §5 item 3.
8. **O8 (D5).** Owner may prefer vocabulary over grammar for `msa-spelling-rules`.
9. **O9 (D1).** Single-word paradigm cells and fixed formulas in the Example-forms column were kept as labels; owner may want them relabelled.
10. **O10.** Egyptian house spelling for Okiri text (ده/دا, إيه/ايه, هـ/ح) is undecided (map judgement call 8).
11. **O11.** Faith, occasion and taboo concepts (`everyday-faith-formulas`, `occasion-formulas-egy`, `religious-occasions-register`, `quranic-echoes-recognition`, `taboo-and-sensitive-topics`) had AI-only review; check against published guidance before shipping.
12. **O12.** There is no native review, and none is promised. Both reviewers and the resolver were AI.
