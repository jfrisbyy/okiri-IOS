# Portuguese (Brazil) (pt-BR): reviews and disagreement log

```gate
language: pt-BR
reviewer_a: reviewA:pt-BR workflow agent 2026-12-09
reviewer_b: reviewB:pt-BR workflow agent 2026-12-09
independent: yes
findings_a: 22
findings_b: 20
applied: 40
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 14
evidence_sources_unreachable: 2
evidence_tags_upgraded: 11
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviewer passes (STANDARD.md §2.6) over the four pt-BR files: the map
`docs/curriculum/pt-BR.md`, the notes `docs/curriculum/notes/pt-BR.md`, the phonology notes
`docs/curriculum/phonology/pt-BR.md` and the frequency plan `docs/curriculum/frequency/pt-BR.md`.
Reviewer A read for linguistic accuracy, reviewer B for pedagogy and completeness; neither saw
the other's findings. A resolver agent (2026-12-09) judged every finding on its merits and
applied the ones accepted in the same change. Counts: 42 findings, 40 applied, 2 with outcome
`owner` (an interim fix applied, the final decision listed in the map's §6 "Judgement calls to
verify"), 0 rejected. Where a finding was applied only in part, or where the two reviewers
differed, the disagreement log says why. AI only: no native speaker has checked any of this.

Evidence used by the resolver: the FrequencyWords README at the pinned commit was re-read on
2026-12-09 at
https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md
("MIT License for code. CC-by-sa-4.0 for content.") [V]. Every other resolution rests on the
reviewers' reasoning, the STANDARD rules and the resolver's knowledge [I], as tagged in the files.

Map changes made by this resolution (validate.py passes, 234 concepts, no id renamed, removed or
added): `spoken-reductions-br` re-levelled B2 to A2 (A2 now 49 concepts, B2 39); twelve
descriptions end "Recognition only."; six prerequisite sets extended; five descriptions corrected
and two extended; the counted-for-level-up row recomputed (203 until FE-21, 212 with it); four
judgement calls added (§6, items 11–14).

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | phonology, map | `oral-diphthongs-pt` (Target; map row) | major | Both said the open diphthongs are marked with the acute; since AO90 the acute stays only in final stressed syllables and monosyllables (papéis, céu, herói), not in ideia, heroico; the note had the right rule but the map and phonology were not fixed (STANDARD §2.2) | applied: map row and concepts line, phonology Target and map §4 now state the AO90 rule; the note's Sources records the fix |
| A2 | notes, map | `irregular-past-participles` vs `double-participles` | major | The B1 note gave pagado, ganhado, gastado as the standard after ter; the B2 note called them old or wrong; current Brazilian usage has tenho pago, ganho, gasto | applied: B1 note now gives the short forms as normal after ter, the long ones as traditional and rare [I, check Bagno 2011], both accepted; B2 note calls the ter rule the traditional norm; map row adds the current usage |
| A3 | notes | `questions-pt`, `ter-existential`, `negation-nao`, `object-pronouns-spoken-br`, `double-negation`, `haver-existential-written`, `crase-written-a`, `subjunctive-wishes-and-emotion`, `jobs-vocab`, `estar-com-expressions` | major | About ten invented, untagged multi-word Portuguese clauses, against the no-invented-sentences rule | applied: each replaced by a label or single forms (post-verbal question word; qual before é; invariable tem before a plural noun; ter + number + anos; querer + object + infinitive calque; à before a feminine destination noun; a before article-less Portugal, à before França; ser + bare profession noun), together with B9's list (see log 3) |
| A4 | frequency | Gate lemmatiser; Licence obligations (simplemma) | major | simplemma's data include ODbL lists; ODbL is share-alike for databases and differs from CC BY-SA 4.0; the licence analysis did not cover it | owner: interim fix applied (fallback restricted to simplemma's non-ODbL sources; ODbL-derived lemmas kept out of shipped file B or assigned by hand; compatibility tagged [I]); decision in map judgement call 12 (log 2) |
| A5 | map | Reference descriptions and §7 Sources (Celpe-Bras, Portaria 914/2009) | minor | [V] tags resting on search summaries with no URL, dated 7 December | applied: downgraded to [I] ("from search summaries, not read at source"), with B16's Davies & Preto-Bay tags (log 4) |
| A6 | map | `noun-gender-pt`, `preterite-regular`, `present-stem-changing-verbs` | minor | Three notes narrow or correct the map, but the map rows were unchanged | applied: map rows and concepts lines corrected (learned -ema/-ama nouns; nós identity in all three conjugations; the -ear verbs and the small -iar group); notes' Sources record the fix |
| A7 | notes | `noun-plurals-regular` (Form) | minor | "stressed -r, -z or -s" is wrong: stress matters only for -s (açúcar, açúcares) | applied: Form now reads -r or -z stressed or not, and stressed -s, add -es |
| A8 | notes | `indefinites-todo-tudo` (Form) | minor | Form said outro never takes um; Pitfalls said um outro is possible | applied: Form now says usually without um, um outro exists but is less frequent [I] |
| A9 | notes | `ser-vs-estar` (Use) | minor | estar chato glossed as "bored"; it means annoying or grumpy right now; bored is entediado, upset chateado | applied |
| A10 | notes | `present-stem-changing-verbs` (Form) | minor | subir listed with first-person stem changes; its eu form subo is regular, the change is u to o in the third persons | applied: separate clause for subir (sobe, sobem), fugir (foge), sacudir [I] |
| A11 | notes | `possessives-and-dele` (Pitfalls, fr) | minor | French possessives agree with the possessed noun like Portuguese ones: positive transfer listed as an error | applied: agreement marked as positive transfer; the error is son/sa mapped onto seu/sua for his/her (same fix as B10) |
| A12 | notes | `subject-pronouns-br` (Pitfalls) | minor | English has no second-person -s ending to transfer | applied: the -s error limited to fr and es; en given its own pitfall (vocês with the -m ending) |
| A13 | phonology | `alphabet-and-spelling-aloud` (Common errors es, fr) | minor | jota is shared with Spanish; French g [ʒe] matches gê, only French j differs; contradicts the notes | applied: es list now g, h, x, y, w with jota shared; fr now j against jota, g matches gê [I] |
| A14 | phonology | `sound-spelling-patterns-pt` (Minimal pairs) | minor | saca/zaca tagged [V]; zaca is not an ordinary word | applied: removed from the teaching pairs, kept as a labelled JIPA list item for illustration only; doce/doze added [I] |
| A15 | phonology | Sound and spelling: h | minor | "exists only in the digraphs" contradicts word-initial h and h after a hyphen | applied |
| A16 | map, phonology | §5 Spanish contrast; `coda-s-variation`, `sound-spelling-patterns-pt` es errors | minor | Spanish has [z] as an allophone before voiced consonants; the difficulty is phonemic /z/ | applied in map §5 and both phonology entries [I] |
| A17 | map | §4 Epenthesis bullet | minor | Stale pointer to `connected-speech-pt`; `epenthetic-vowel-br` exists | applied (with B15) |
| A18 | notes | `noun-plurals-regular` (Pitfalls es) | minor | The es pitfall (-nes for -m nouns; -es after vowels) is implausible | applied in part (see log 1): "-es after vowels" dropped; -nes kept only for -em nouns with Spanish -en cognates (imagem, origem) [I] |
| A19 | notes | `clothing-vocab`, `news-and-media-vocab`, `business-and-economy-vocab` | minor | Three garbled pitfalls (camiseta, jornal as daily wage, "actual" with taxa) | applied: camiseta marked as shared; jornal clause and "actual" clause dropped |
| A20 | frequency | §Build and §Checks rank numbers | minor | Quoted ranks are 0-based line offsets while the bands use 1-based ranks; figures otherwise reproduce | applied: one line under Evidence tags states the 0-based convention |
| A21 | frequency | Gate licence_url | minor | licence_url pointed at master while the data are pinned to commit 525f9b56 | applied: pinned README URL; the resolver re-read it on 2026-12-09 [V] |
| A22 | map | §5 French contrast, `proclitic-pronoun-placement` | minor | French object pronouns precede the finite verb but are not sentence-initial; the contrast was misdescribed | applied: positive transfer stated; the written norm's ban and enclisis are what is new [I] |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | `g-conditional-hypothesis`; `hypothetical-if-clauses`, `imperfect-subjunctive` (B2) | major | The domain ends at B1 but the unreal present condition is B2; the real condition (`future-subjunctive-quando-se`) was missing from the row | owner: option (b) applied (ids kept at B2; coverage row now lists `future-subjunctive-quando-se` and explains the B2 placement and how B1 handles hypotheses; the conditional note says the if-clause is recognised at B1); re-levelling to B1 is map judgement call 11 (log 5) |
| B2 | map | Recognition-only concepts (11 listed) | major | Notes say recognition only, but no map description ended "recognition only" (STANDARD §2.1); level-up counts wrong | applied: twelve descriptions (the eleven plus `strong-language-awareness`, see B3) end "Recognition only."; counted row recomputed (A2 41, B1 42, B2 36, C1 27, C2 14; 203), with the 212 figure under FE-21 stated (judgement call 14, log 7) |
| B3 | notes | "Mostly recognition" entries (10 listed, plus `bureaucratic-and-legal-portuguese`) | major | Teach and prove neither named a productive use nor said "recognition only" | applied: `strong-language-awareness` made recognition only (map marked); the others now name one productive use judged in the learner's own words (haver de transform, proverb used in context, plain-language rewrite, explaining a double meaning, rewriting a headline, gíria in an informal scene, explaining an allusion, analysing a variable feature, mediating a cited text) (log 6) |
| B4 | map | `spoken-reductions-br` (B2) | major | tá, tô, pra, né are in A1 input and very high-frequency, but their concept was B2 | applied: re-levelled to A2 (id unchanged), prerequisites now `unstressed-vowel-reduction`, `present-irregular-core`, can-dos A2; bullets, counts, summary, §4, A2 placement note, coverage row, notes order and phonology entry updated |
| B5 | map, notes | `numbers-time` (ordinals) | major | No concept taught ordinals, though dates, floors and the frequency pins need them | applied: ordinals first to tenth with agreement, 1º/1ª and primeiro for the first of the month added to the map description and the note's Form, Use and Teach and prove |
| B6 | map | Prerequisites of `possessives-and-dele`, `personal-infinitive-intro`, `conditional-and-spoken-substitutes`, `subjunctive-in-relative-clauses`, `introducing-yourself` | major | Missing prerequisite edges let the engine schedule a concept before forms it uses | applied: all five sets of edges added as suggested; validate.py passes (no level inversion, no cycle) |
| B7 | notes, map | `noun-gender-pt`, `preterite-regular`, `present-stem-changing-verbs`, `oral-diphthongs-pt` | major | Four note corrections not applied to the map | applied (same edits as A1 and A6) |
| B8 | map, notes | §5 French contrast and `noun-gender-pt` fr pitfall | major | milk, nose and colour have the same gender in French and Portuguese | applied: map §5 now lists sea, tooth, tree, bridge and -agem/-age [I, dictionary genders to verify], and says milk, nose and colour match; note's fr pitfall limited to sea and -agem |
| B9 | notes | Invented strings in 11 entries | major | Multi-word Portuguese clauses with no source | applied with A3 (union of both lists, log 3): also `reflexive-verbs-pt`, `proclitic-pronoun-placement`, `tu-regional-variety`, `a-gente-for-nos`; the resolver also fixed the same pattern in `articles-definite-indefinite` |
| B10 | notes | `present-regular-ar-er-ir` and `possessives-and-dele` pitfalls | minor | Garbled pitfalls describing non-errors | applied: es tú endings with você, and the -emos/-imos nós confusion [I]; fr possessive fixed as in A11 |
| B11 | notes | `everyday-transactions`, `polite-requests`, `basic-prepositions-pt`, `directions-vocab` | minor | Forms of later concepts used with no chunk rule | applied: each Teach and prove names the forms taught as fixed chunks and the later concept that teaches the paradigm |
| B12 | notes | Pronunciation Teach and prove (all pronunciation entries) | minor | "One productive use = transcript match" contradicts the phonology file's Scoring (not scorable) | applied to every pronunciation entry: "Display-only (D8): no productive-use criterion until phoneme scoring is calibrated", with the practice items named |
| B13 | map, notes | `g-pronoun-system-extended` / `possessives-and-dele` | minor | Possessive pronouns (o meu standing alone) were in no note | applied: map description and note Form, Use, Teach and prove now cover the pronominal use (é meu against é o meu) [I] |
| B14 | map | Coverage rows `g-possession`, `g-future-anteriority` | minor | ter-existential does not realise possession; future-subjunctive-quando-se has no anteriority | applied: g-possession now lists `present-irregular-core`; g-future-anteriority keeps only `compound-future-subjunctive` (both removed ids remain accounted for in other rows) |
| B15 | map | §4 Epenthesis bullet | minor | Stale; `epenthetic-vowel-br` and `oral-diphthongs-pt` not mentioned | applied: pointer fixed, oral-diphthongs bullet (with the ou to o, ei to e reductions) and a spoken-reductions bullet added |
| B16 | map | Header and §7 Sources (Celpe-Bras, Portaria, Davies & Preto-Bay) | minor | [V] tags from search results without URLs | applied with A5 (log 4) |
| B17 | notes | `idioms`, `proverbs-and-references` sources | minor | No named source or procedure, so items would have to be invented | applied: procedure named (mined from Okiri clip transcripts, at least 3 distinct clips, two-reviewer check, quoted [V-att]; Wiktionary as meaning cross-check only); threshold is judgement call 13 (log 8) |
| B18 | map, notes | `imperative-spoken-and-standard` vs `present-subjunctive-forms` | minor | The A2 imperative uses subjunctive-based forms taught only at B1, with no link | applied: `imperative-spoken-and-standard` is now a prerequisite of `present-subjunctive-forms`; the imperative note limits A2 production to the spoken form and gives the vowel swap as a reading aid |
| B19 | frequency | Build step 7 and Lessons table (kkk, rs) | minor | Chat tokens routed to the C1 slang concept, though `informal-messages` teaches them at A2 | applied: chat-token list attached to `informal-messages` (A2) in step 7 and the Lessons table; slang proper stays with `giria-and-youth-language` |
| B20 | notes | Written homophones (mas/mais, há/a) | minor | No concept or note covers mas/mais and há/a | applied without a new concept: mas/mais added to `oral-diphthongs-pt` Pitfalls and Teach and prove (dictation), há/a to `time-expressions-faz-ha-desde` Pitfalls [I] |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Spanish plural pitfall in `noun-plurals-regular` (A18) | Implausible; replace (e.g. homem to homenes) or drop | Not raised | Applied in part: dropped "-es after vowels"; kept -nes only for -em nouns whose Spanish cognates end in -en (imagem, origem) | Spanish -en nouns pluralise in -enes, so -nes is a plausible transfer for -em/-en cognates [I]; homem has no -en cognate (hombre), so the reviewer's example was not used | resolved |
| 2 | simplemma ODbL data in the rank file (A4) | Licence gap; restrict to non-ODbL sources or keep ODbL-derived lemmas out of shipped file B; owner decision | Not raised | Interim: fallback restricted to non-ODbL sources; ODbL-derived lemmas server-side only or hand-assigned; added as map judgement call 12 | ODbL/CC BY-SA compatibility is a licence judgement the owner makes [I] | owner |
| 3 | Invented strings (A3, B9) | Ten entries listed | Eleven entries listed, partly different | Union of both lists fixed (14 entries), plus `articles-definite-indefinite`, found by the resolver | Both apply the same ground rule; the lists only differ in coverage | resolved |
| 4 | Search-based [V] tags (A5, B16) | Celpe-Bras and Portaria 914/2009 | Same, plus Davies & Preto-Bay | All three downgraded to [I] (also the Davies row in map §3) | No URL that was actually read is recorded for any of them | resolved |
| 5 | Unreal present conditions (B1) | Not raised; judged the levels largely right | Major: either re-level `imperfect-subjunctive` and `hypothetical-if-clauses` to B1 or justify B2 | Option (b): kept at B2 with the coverage row explained and real conditions (`future-subjunctive-quando-se`) added; map judgement call 11 | B1 already carries the present and future subjunctive and the personal infinitive; Brazilian speech covers unreal hypotheses with the conditional or the imperfect; but the French reference puts si-clauses-imperfect at B1, so the owner decides | owner |
| 6 | "Mostly recognition" entries (B3) | Not raised | Name a productive use or say recognition only | Productive uses named for ten entries; `strong-language-awareness` made recognition only | Strong forms must not be prompted for production; the others have a judgeable output in the learner's own words | resolved |
| 7 | Level-up counts with recognition-only concepts (B2) | Not raised | Recount, or note the FE-21 dependency | Counted row now excludes nine recognition-only concepts (203); the 212 figure with FE-21 is stated; map judgement call 14 | STANDARD §2.1: recognition-only concepts count only after the owner's FE-21 exemption | owner |
| 8 | Idiom selection threshold (B17) | Not raised | Name a source or procedure with a threshold | Clip-transcript mining with a provisional threshold of 3 distinct clips and a two-reviewer check; map judgement call 13 | The threshold is a content-policy number the owner should confirm | owner |
| 9 | Re-level of `spoken-reductions-br` (B4) | Not raised; A's frequency check confirmed the high ranks of pra, tá, né | B2 to A2 | Re-levelled to A2, id unchanged | High frequency and A1 input; the concept is pronunciation (outside level-up), so counts for level-up do not change | resolved |
| 10 | Licence statements for simplemma's non-ODbL data and for SUBTLEX-PT-BR (evidence pass) | Row 2 restricted the fallback to "non-ODbL sources (CC BY 4.0 Wikinflection/UniMorph)" | Not raised | The restriction stays; the parenthesis is corrected: the simplemma README gives CC BY 4.0 only for Wikinflection and no licence for UniMorph, Kaikki, FreeLing or spaCy lookups. The map's "SUBTLEX-PT-BR licence unclear" is corrected to CC BY-NC-ND 4.0 | Both facts were read at the sources on 2026-12-09 (github.com/adbar/simplemma; kevintang.org/code/); the owner decision on ODbL (map judgement call 12) is unchanged and the licences folder of simplemma is still unread | resolved |

## Evidence pass (sources fetched)

Date 2026-12-09. Fetched with WebFetch; the JIPA PDF was fetched from Cambridge Core and its text
extracted locally and read in full. Reading is by a summarising fetch tool except for the JIPA
PDF and `pt_br_full.txt`, which were read or computed from the files.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Barbosa & Albano 2004, JIPA (page and PDF) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/brazilian-portuguese/8EE69D52AE2D06C1EDA2841EA2E14FEC | fetched 2026-12-09 (page: abstract only; PDF text read in full) | about 40 existing [V] claims in the phonology file (inventory, vowels, diphthongs, coda archiphonemes, epenthesis, speaker) | 0 (every claim it covers was already [V]; none contradicted) | 0 |
| 2 | FrequencyWords README at pinned commit | https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md | fetched 2026-12-09 | licence (MIT code, CC-by-sa-4.0 content), format, no pt_br mention | 1 (map candidate row) | 0 |
| 3 | FrequencyWords `pt_br_full.txt` at pinned commit | https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/pt_br/pt_br_full.txt | downloaded 2026-12-09, data only | size, lines, sha256, token sum, ranks of lo/la/los/las, no hyphens in top 20,000 | 0 (already [V]/[V computed]; all match) | 0 |
| 4 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt | fetched 2026-12-09 | clauses 1(a), 1(k), 3(b), 4 | 0 (already [V]) | 0 |
| 5 | simplemma README | https://github.com/adbar/simplemma | fetched 2026-12-09 | MIT code, data sources and licences, `pt` supported | 1 | 1 |
| 6 | MorphoBr README | https://github.com/LR-POR/MorphoBr | fetched 2026-12-09 | Apache-2.0, lemma counts, 10,885,906 pairs | 0 (already [V]; match) | 0 |
| 7 | OPUS OpenSubtitles2018 page | https://opus.nlpl.eu/legacy/OpenSubtitles2018.php | fetched 2026-12-09 (first 100,000 of 761,059 characters) | link request, Lison & Tiedemann citation, no licence stated | 0 (already [V]) | 0 |
| 8 | spaCy `pt_core_news_sm` model card | https://huggingface.co/spacy/pt_core_news_sm | fetched 2026-12-09 | CC BY-SA 4.0, 3.7.0, Bosque v2.8 and WikiNER | 0 (already [V]) | 0 |
| 9 | UD Portuguese Bosque | https://github.com/UniversalDependencies/UD_Portuguese-Bosque | fetched 2026-12-09 | licence CC BY-SA 4.0; texts CETEMPúblico and CETENFolha, news | 1 | 0 |
| 10 | SUBTLEX-PT-BR (Tang) | https://www.kevintang.org/code/ | fetched 2026-12-09 | licence CC BY-NC-ND 4.0; 61-million-word corpus; no type count | 2 (frequency file size; map size) | 1 (map licence) |
| 11 | wordfreq README | https://github.com/rspeer/wordfreq | fetched 2026-12-09 | single `pt` row, Apache code, CC BY-SA 4.0 data, no update, no CSV | 0 (already [V]) | 0 |
| 12 | Celpe-Bras exam page | https://www.gov.br/inep/pt-br/areas-de-atuacao/avaliacao-e-exames-educacionais/celpe-bras | fetched 2026-12-09 (first 100,000 of 104,903 characters) | single exam, written and oral parts, integrated assessment | 1 (map header) | 0 |
| 13 | Celpe-Bras FAQ | https://www.gov.br/inep/pt-br/areas-de-atuacao/avaliacao-e-exames-educacionais/celpe-bras/perguntas-frequentes | fetched 2026-12-09 | four levels, score bands, certification from 2.00; no CEFR mention | 1 (map §7) | 0 |
| 14 | Wikipedia, Portuguese phonology | https://en.wikipedia.org/wiki/Portuguese_phonology | fetched 2026-12-09 (first 100,000 of 149,687 characters) | caipira coda r, postalveolar coda s in Rio, velarised l in the extreme south | 4 | 1 |
| 15 | Linguateca AC/DC and token lists | https://www.linguateca.pt/ACDC/ ; https://www.linguateca.pt/acesso/tokens/ | unreachable: HTTP 503 | none | 0 | 0 |
| 16 | QuaREPE page at the DGE | https://www.dge.mec.pt/quarepe | unreachable: HTTP 404 (the guessed URL; the real location was not found) | none | 0 | 0 |

Not attempted: Leipzig Corpora, Corpus do Português, the Routledge frequency dictionary page,
UD PetroGold, and the grammars (Perini, Bagno, Castilho, Azevedo), which are books with no
open text. Their tags are unchanged. The notes file cites only books and the map, so none of
its [I] tags could be upgraded from a fetched source. The simplemma `licenses` folder was
listed (7 files) but not read.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `pt-BR.md` | §3 candidate resources, SUBTLEX-PT-BR | "tens of millions of words [I]"; "Licence unclear [I]" | 61 million words; licence CC BY-NC-ND 4.0 [V] | https://www.kevintang.org/code/ |
| 2 | `frequency/pt-BR.md` | gate `lemmatiser`, §Sources simplemma row | non-ODbL sources "(CC BY 4.0 Wikinflection/UniMorph)" | README states CC BY 4.0 for Wikinflection only; no licence stated for UniMorph, Kaikki, FreeLing, spaCy lookups | https://github.com/adbar/simplemma |
| 3 | `phonology/pt-BR.md` | Varieties table, velarised coda l | "parts of the South [I]" | the extreme South, mainly along the border dialects | https://en.wikipedia.org/wiki/Portuguese_phonology |

No existing [V] tag was downgraded: every [V] claim checked against a fetched source held.
Eleven tags were upgraded (map 4, frequency 3, phonology 4); the two regional rows of the
phonology table were upgraded only for the part the source states.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (17 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-pt-BR-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `pt-BR.md:530` | [V Tang SUBTLEX-PT-BR page, kevintang.org/code/, read 2026-1… | hold | kevintang.org/code: 61-million-word corpus of conversational Brazilian film subtitles |
| 1 | `pt-BR.md:530` | [V, same page; corrected from "unclear" in the 2026-12-09 ev… | hold | same page: License CC BY-NC-ND 4.0 |
| 4 | `pt-BR.md:532` | [V computed: lines are `form count`]… | hold | pt_br_full.txt re-downloaded: `form count` lines, 848,043 lines |
| 8 | `phonology/pt-BR.md:272` | [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Por… | hold | Portuguese phonology raw: [ɹ ~ ɻ] in São Paulo, Mato Grosso do Sul, southern Goiás, bordering Minas Gerais |
| 11 | `frequency/pt-BR.md:40` | [V simplemma README, github.com/adbar/simplemma, read 2026-1… | hold | simplemma README: Měchura ODbL, Wikinflection CC BY 4.0, UD CC BY/BY-SA, grc/la CC BY-NC-SA; no licence for Kaikki, FreeLing, spaCy, UniMorph |
