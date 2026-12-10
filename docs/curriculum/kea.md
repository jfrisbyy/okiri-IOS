# Cape Verdean Creole (kea, Kabuverdianu, Kriolu): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do
ids of its §1. It implements the owner's decision of 8 December 2026 that **Cape Verdean
Creole launches at full launch level**: no beta label, and content as immersive as French or
Spanish. Where live speaking or pronunciation feedback has to be routed differently or is
less exact, that is accepted (`docs/languages/kea.md` §4). It supersedes "Cape Verdean
Creole joins later" in `language-opportunity-research.md` §5.

**Revision (9 Dec 2026, session 8).** Completeness check against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); teaching notes for
every concept are in `docs/curriculum/notes/kea.md`. **Added (11):** A1 `yes-no-answers-and-tags-kea`
(G10), `typing-alupec-accents` (S2); A2 `future-time-reference-kea` (G7), `hortative-nu-kea` (G11),
`superlative-and-equality-kea` (G13), `duration-and-ago-kea` (G16); B1
`necessity-and-possibility-kea` (G12), `causatives-and-labile-verbs-kea` (G22),
`festivals-and-religion-vocab-kea` (V4); B2 `reference-and-ellipsis-kea` (G28); C2
`literary-and-older-grammar-kea` (G30, recognition only). **Re-levelled:** none. No id renamed or
removed. Every form in the new rows is [I] and marked "to verify": no Kriolu-speaking reviewer was
available, and the APiCS examples were not re-read in this session. Totals: 179 → 190.

**Revision (9 Dec 2026, session 8, migration to `docs/languages/STANDARD.md`).** Added the
`## Completeness checklist` (coverage block, STANDARD §3.4) built from the interim completeness
table of `notes/kea.md` §1; no domain lacked a concept, so no concept was added. Judgement calls
14–22 added (the review's open items, now owner rows). The frequency plan moved to
`docs/curriculum/frequency/kea.md` and its primary source changed from FineWeb-2 (ODC-By 1.0, not
in the STANDARD's allowed licences) to the FLORES/FLEURS text (CC BY-SA 4.0); the pronunciation
notes moved to `docs/curriculum/phonology/kea.md`. No id added, renamed, removed or re-levelled;
totals stay 190.

**Revision (9 Dec 2026, session 8 resolver).** After two independent AI reviews
(`docs/curriculum/reviews/kea.md`; no native speaker checked this work). Re-described, using the
APiCS CLDF feature values and examples re-read today: `questions-kea` (adds *kusê* 'what' [V AP30
ex 30-29], *mó(di)* [V AP30 F19], *kal* [I]); `object-clitics-kea` (no clitic for polite *nhu/nha*
or *nhos*: tonic *-nho, -nha, -nhos*; no clitic after *-ba, -du, -da* [V AP30 F17, F59]);
`possessive-adjectives-kea` and `polite-address-nhu-nha` (polite 'your' is *di nho / di nha* after
the noun [V AP30 F37]; plural-possessum *nhas* [V AP30 ex 30-213]); `plural-marking-kea` (the one
marker goes on the first word that can take it [V AP30 F22]); `vowels-kea` and `stress-kea` (closed
*a* against open *á* separates words, *sabe/sábi* [V AP30 F110]; stress default [I]);
`tam-combinations-kea`, `modal-al`, `future-time-reference-kea` (marker order *ál* + *sa* + *ta*
[V AP30 F43]; conjectural *ál* [I]); `negation-ka` (implementation description reduced to frame
labels); `complement-ma` (adds *kumâ* [V AP30 F95]); `argument-connectors` (*através* removed: it is
a preposition); `false-friends` (taboo look-alikes). **Prerequisites added:** `introducing-yourself`
(+ `copula-sta`, `prepositions-kea`), `everyday-transactions` (+ `greetings-politeness`,
`polite-address-nhu-nha`), `duration-and-ago-kea` (+ `ten-have-and-there-is`),
`invitations-and-arrangements` (+ `future-time-reference-kea`, `hortative-nu-kea`),
`group-task-language` (+ `hortative-nu-kea`), `checking-understanding` (+
`yes-no-answers-and-tags-kea`), `hopes-plans-ambitions` (+ `future-time-reference-kea`),
`hedging-and-nuance` (+ `necessity-and-possibility-kea`, `complement-ma`), `written-cohesion` (+
`reference-and-ellipsis-kea`). No id added, renamed, removed or re-levelled; totals stay 190.

It is drafted by Claude from reference descriptions, two small corpora counted today and
general knowledge. **It has not been reviewed by a Cape Verdean speaker or linguist**, and I
do not speak Kriolu. Every Kriolu-specific claim is tied to a source in its row or marked
*(judgement)*; every example form is tagged [V] (checked today against a cited source),
[M] (counted today in a cited corpus) or [I] (needs native verification).

**What this map is not.**
- **Not a translation of the Portuguese, Haitian or Naija maps.** It was worked backwards from
  the can-dos to what Kriolu needs. Shared communicative ids from `can-do.md` §2 are reused;
  every grammar and pronunciation id is Kriolu's own (suffix `-kea` where a name could
  collide).
- **Not "broken Portuguese".** Kriolu is taught as a language with its own grammar (APiCS
  documents more than 130 features for Santiago alone) and its own literature and music. Okiri
  never presents it as a dialect, slang or a failed attempt at Portuguese
  (`docs/languages/kea.md` §6).
- **No example sentences in Kriolu written by me.** Following `can-do.md` §3, rows use
  morphemes and single words as labels. Where a full example helps, the row quotes an APiCS
  example by number (*ex 30-115*): those are the contributors' naturalistic or elicited data,
  most of them from Lang's dictionary and grammar and from published folk tales, in the
  contributor's spelling. They are not invented sentences. **Policy (9 Dec 2026):** quoted APiCS
  examples appear only in the Forms column of the level tables, always with their example number;
  the implementation list, whose descriptions ship in the app, carries morphemes and frame labels
  only (`ka + verb`), never a clause. The teaching notes cite examples by number only.

## Decisions stated up front

**1. Variety taught: Santiago (Badiu), with São Vicente recognised.** About half of all Cape
Verdeans speak the Santiago variety: some 250,000 on the island and about 250,000 emigrants,
mainly around Boston and Lisbon [V AP30 language description]. It is the variety of the
capital, Praia, of most of the diaspora, of funaná and batuku, and of the FLEURS recordings
[V FLEURS transcripts read today]. Okiri teaches the variety APiCS describes as "equally well
accepted in the capital and in the rural regions of the interior" [V AP30] *(judgement)*.
- **São Vicente** (Mindelo) is the second variety, the base of much northern literature and
  morna, and widespread in the diaspora [V W; V AP32]. It is taught for **recognition** from
  B1 (`sao-vicente-variety`, `sao-vicente-sounds`) and **accepted in production at every
  level**: its present *ta*, past *tá*/*táva*, progressive *ti ta*, *bosê*, *bzot* and *uk*
  [V AP32] are never marked wrong. A learner who chooses São Vicente can switch the display
  variety later (judgement call 2).
- **Other islands** (Fogo, Brava, Maio; Santo Antão, São Nicolau, Sal, Boa Vista) are
  recognised at C2 (`regional-accents`) and accepted wherever a native would use them.
- **Words for the varieties.** *Badiu* (Santiago) and *Sampadjudu* (the other islands) are the
  speakers' own words and carry a history of rivalry; Okiri uses them neutrally and never
  ranks one variety over another (`docs/languages/kea.md` §6).

**2. Spelling: ALUPEC shown, Portuguese-style spelling recognised, both accepted.**
- **Display default: ALUPEC** (*Alfabeto Unificado para a Escrita da Língua Cabo-verdiana*),
  approved for experimental use by Decree-Law 67/98 and institutionalised by Decree-Law
  8/2009, though not mandatory, and other systematic spellings are allowed [V W, secondary].
  It writes one letter per sound: *k*, *s*, *z*, *x*, *j*, *tx*, *dj*, *nh*, *lh*, no *h*,
  *ç* or *qu*. FLEURS, APiCS (Lang) and the Kriolu columns of Santiago Magazine and A Nação use
  it or close variants [V today]. Okiri writes the **stress accents** where Lang's dictionary
  and FLEURS write them (*ténpu*, *kása*) only on the pronunciation card, and the plain form
  elsewhere (judgement call 3).
- **Recognised:** the Portuguese-style and chat spellings common in lyrics and social media.
  In FineWeb-2's Kriolu text *de* sits beside *di*, *um* beside *un*, *tem* beside *ten*, *que*
  and *ke* beside *ki* [M FW2]; Wikipedia's own article on the language uses an etymological
  system (*tch* for ALUPEC *tx*) [V W]. Taught as `portuguese-style-spelling`, recognition
  only.
- **Grader:** accepts ALUPEC with or without accents, every common variant and the
  Portuguese-style spelling of the same word, through one normalisation table. The table
  defines equivalence, not a norm.
- **ASR output** uses ALUPEC with accents (the MMS `kea` vocabulary has *é, á, í, ô, ó, ê, ú*
  [V MMS vocab]), so captions are normalised to the display spelling.

**3. Portuguese is part of real usage, and so are English and French in the diaspora.**
Kriolu speakers move along a continuum towards Portuguese: APiCS records an acrolectal lect of
Santiago with Portuguese-style gender agreement [V AP30 lect 1301], and FLEURS' read sentences
are full of *foi*, *tinha*, *pode* and *ser* [M FL]. Okiri teaches this as
`kriolu-and-portuguese` (A1), `portuguese-continuum` (B1), `register-switching` and
`diglossia-in-practice-kea` (C1). Diaspora speech brings English (United States) and French
(France, Luxembourg) insertions (`diaspora-code-switching`, B1). The grader accepts
Portuguese-leaning forms everywhere and marks a gap only where the Kriolu form is a taught,
frequent one the learner avoids (conjugating verbs, Portuguese articles) *(judgement)*.

**4. Frequency first, from real usage.** No transcribed spontaneous Kriolu corpus is openly
available that I found. Two first counts were made today (`docs/languages/kea.md` §2):
- **FLEURS `kea_cv`** (read, translated Wikipedia sentences): 1,931 sentences, 41,970 words;
  head *di, ta, na, y, pa, un, ki, é, ku, es, más, ka, el, ô, ma, ten, bu, pode* [M FL]. Top 100
  forms cover 49.4%, top 1,000 cover 73.4% [M FL]: a flat curve, typical of translated text.
- **FineWeb-2 `kea_Latn`** with jw.org, PDF dumps and Portuguese-majority documents removed:
  1,853 documents, 802,740 words; head *di, ta, na, ki, pa, e, de, ku, un, ka, é, i, bu, ma, y,
  es, n, nu, sta, si, nha* [M FW2]. Top 100 cover 43.1%, top 1,000 cover 65.6%, depressed by
  spelling variation [M FW2].
Both heads are exactly the A1 grammar concepts (*ta, ka, ki, ma, bu, nu, sta, ten, kel*). The
clip pool's corrected captions become the primary ranking source once they exist.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. **Portuguese natives are
central**, as French natives are for Haitian Creole: Kriolu's vocabulary is overwhelmingly
Portuguese in origin, but its grammar is not (no conjugation, no articles in the Portuguese
sense, preverbal *ta* and *sa ta*, the suffix *-ba*, possessor after the thing). **Cape
Verdean heritage learners** are the other core audience: English-dominant in New England
(27,450 US home speakers [V-doc `language-opportunity-research.md` §4]), Portuguese-dominant
in Portugal, French- and Dutch-dominant in France, Luxembourg and the Netherlands [I]. They
often understand a great deal and speak some, with gaps in *-ba*, *sa ta*, the polite
pronouns and spelling; they place in through a level check, not A1 (judgement call 9).

**Reference descriptions used** (full entries in Sources):
- **AP30**: Lang, *Cape Verdean Creole of Santiago structure dataset*, APiCS Online language 30
  (2013), read today through the CLDF export: feature values and its examples (182 of them tagged naturalistic
  spoken) [V]. The strongest source here. Spelling: Lang's ALUPEC-based system
  with stress accents.
- **AP32**: Swolkien, *Cape Verdean Creole of São Vicente structure dataset*, APiCS language 32
  (2013), read today the same way [V].
- **AP31**: Baptista, *Cape Verdean Creole of Brava structure dataset*, APiCS language 31 [V
  exists; not read in detail].
- **L02**: Lang (dir.), *Dicionário do crioulo da ilha de Santiago* (Narr, 2002); **L12**: Lang
  et al., *Gramática abrangente do crioulo da ilha de Santiago* (Erlangen OPUS, 2012). Both are
  AP30's main sources [V bibliographic entries in the APiCS CLDF]; neither was read here [I].
- **B02**: Baptista, *The Syntax of Cape Verdean Creole: The Sotavento Varieties* (Benjamins,
  2002) [V bibliographic entry; content I]. **V82**: Veiga, *Diskrison strutural di lingua
  kabuverdianu* (1982) [V entry; content I].
- **FL**: FLEURS `kea_cv` transcripts, counted today [M]. **FW2**: FineWeb-2 `kea_Latn`,
  counted today [M].
- **W**: Wikipedia, "Cape Verdean Creole", read today [V, secondary]: 871,000 native speakers
  (2017), ALUPEC decrees, varieties, writers, Bible translation, no standard yet.
- **CEFR**: a communicative target from `can-do.md` §2.

**No CEFR reference description for Kriolu exists** that I found, and I know of no levelled
syllabus. Placement rests on the can-do scales, the APiCS feature set, the two frequency
counts and judgement, cross-checked against the general CEFR grammar progression and the
Portuguese-as-a-foreign-language inventories (QuaREPE, Camões) [I] *(judgement)*.

**Evidence tags.** [V] checked today (source named; "secondary" means a secondary summary);
[M] measured today by me; [V-doc] verified in an earlier Okiri study; [I] my knowledge, not
checked; (verify) a content claim to check before content is written on it; *(judgement)* a
placement or design decision of mine.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets (politely to elders), introduces self, buys at the market and takes an aluguer with help; reads ALUPEC captions | Talks about the past, habits and plans with *-ba*, *ta ...ba*, *dja*; handles routine exchanges | Independent on familiar topics; follows comedy sketches, interviews and radio talk; recognises São Vicente and Portuguese-leaning speech | Follows fast talk and most lyrics; argues, wishes and imagines with *ál* and counterfactuals | Practical fluency: proverbs, folk tales, batuku and finason, register switching | Understands every island and the diaspora; mediates between the islands, emigrants and outsiders |
| **Concepts** | 51 | 37 | 37 | 27 | 22 | 16 |
| Grammar | 19 | 19 | 13 | 7 | 2 | 2 |
| Vocabulary | 15 | 8 | 7 | 6 | 4 | 2 |
| Pronunciation | 9 | 2 | 2 | 1 | 1 | 2 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 |
| Register | 3 | 3 | 4 | 3 | 6 | 3 |
| **Counted for level-up** (pronunciation excluded, D8) | 42 | 35 | 35 | 26 | 21 | 14 |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~4,500 | ~6,500+ | ~9,000+ |
| **Feed media** | Learner channels, kids' songs, music videos with captions, slow vlogs | Family and diaspora vlogs, simple interviews, comedy with captions | Comedy sketches, radio talk, interviews, podcasts | Funaná and kizomba lyrics, debates, news talk | Morna lyrics, batuku and finason, stand-up, satire | Anything: rural Santiago and other islands, dense lyrics, overlapping argument |

**Total:** 190 concepts (179 before the 9 December revision). Morphology is light, so grammar shrinks fast above B1 and phrasing and
register carry the upper levels, as in the Haitian Creole, Lingala, Patwa and Naija maps
*(judgement)*.

**Shared ids.** All of `can-do.md` §2's shared ids are used at their default levels.
`question-intonation` is kept because intonation alone marks yes/no questions [V AP30 F103].
`alphabet-and-spelling-aloud` is kept for names and addresses, spelled with ALUPEC digraphs.

**Lower upper targets.** As for Haitian Creole and Naija, receptive targets above B1 are
planning numbers: written Kriolu borrows Portuguese vocabulary on demand above everyday topics
*(judgement)*. They will be replaced by rank bands from the clip-pool list.

**Recognition-only concepts.** `portuguese-style-spelling`, `sao-vicente-sounds`,
`sao-vicente-variety`, `song-lyric-lexicon`, `batuku-and-finason-register` and (added 9 December)
`literary-and-older-grammar-kea`, the map's only recognition-only grammar concept, which needs the
FE-21 exemption that `ln.md` asks for. Following the
Lingala, Swahili, Patwa and Naija convention, each ends its description with "Recognition only."
so the mastery rule and the proving-card planner can read the flag (`ln.md` §12). They are
heard, explained and quizzed, never required in production.

---

## Level by level

### A1: Breakthrough

Can-do statements: `can-do.md` §1, A1 (`cando.a1.*`). **Setting adaptation:** a market stall
in Praia, a shop, an *aluguer* or *hiace* minibus between towns, the family yard, church, a
video call between Santiago and Boston or Lisbon; prices in escudos [I for transport words and
settings].

- Grammar (19): `no-inflection-kea`, `pronouns-kea`, `object-clitics-kea`, `bare-verb-reading-kea`, `imperfective-ta`, `progressive-sa-ta`, `copula-e`, `copula-sta`, `negation-ka`, `ten-have-and-there-is`, `questions-kea`, `yes-no-answers-and-tags-kea`, `no-definite-article`, `plural-marking-kea`, `possessive-adjectives-kea`, `possessor-di`, `prepositions-kea`, `imperative-and-prohibitive`, `modals-kre-pode-sabe`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `vowels-kea`, `nasal-vowels-kea`, `tx-dj-x-j-sounds`, `syllabic-n-and-prenasals`, `alupec-spelling`, `portuguese-style-spelling`, `alphabet-and-spelling-aloud`, `question-intonation`, `typing-alupec-accents`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `kriolu-and-portuguese`, `polite-address-nhu-nha`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `no-inflection-kea` | grammar | Verbs take no person endings and nouns no case; time and aspect are mostly separate words before the verb, and plural and feminine endings are optional | — | — | AP30 F22, F40, F43 [V] |
| `pronouns-kea` | grammar | Short subject forms before the verb (N, bu, e or el, nu, nhos, es) and stressed forms used alone or for contrast (mi, bo, el, nos, nhos, es), often with a- to mark the topic (ami, abo); no gender in the third person | *N, bu, e(l), nu, nhos, es* ; *(a)mi, (a)bo, (a)el, (a)nos, (a)nhos, (a)es* [V AP30 ex 30-35, 30-37] | — | AP30 F13, F16, F17 [V] |
| `object-clitics-kea` | grammar | Object forms attached to the verb: -m (me), -bu or -u (you), -l (him, her, it), -nu (us), -s (them); they also serve as indirect objects. Polite you and you-plural have no clitic: the tonic -nho, -nha, -nhos follow the verb. After a verb ending in -ba, -du or -da no clitic is used: the tonic pronoun follows instead | *-m, -(b)u, -l, -nu, -s* ; *kunpanha-m, kunpanha-l* [V AP30 ex 30-38, 30-36]; *-nho, -nha, -nhos* [V AP30 F17, F59] | `pronouns-kea` | AP30 F17, F59 [V] |
| `bare-verb-reading-kea` | grammar | With no marker an action verb reads as completed past and a state verb (know, want, have, like) as present; time words settle the rest | *Bu ben* 'you came' [V AP30 ex 30-121]; *ten* present [V AP30 ex 30-112] | `no-inflection-kea` | AP30 F51 [V]; São Vicente reads some state verbs as past (AP32 F51) [V] |
| `imperfective-ta` | grammar | ta before the verb for what usually happens and for what will happen; the most frequent grammar word in text | *ta* [V AP30 ex 30-103, 30-104, 30-105; M FL rank 2, 1,317 tokens] | `bare-verb-reading-kea` | AP30 F48 [V] |
| `progressive-sa-ta` | grammar | sa ta before the verb for what is happening now; sa is always followed by ta; São Vicente says ti ta | *sa ta txobe* [V AP30 ex 30-136]; SV *ti ta* [V AP32 ex 32-66] | `imperfective-ta` | AP30 F46, F47 [V]; AP32 F47 [V] |
| `copula-e` | grammar | ê links a subject to a noun or a classifying adjective; its negative is ê ka, the one place where ka follows | *Maria ê kantadera* [V AP30 ex 30-158]; *ê ka* [V AP30 ex 30-211] | `pronouns-kea` | AP30 F73, F74, F101 [V] |
| `copula-sta` | grammar | sta for location and for temporary states and feelings, as Portuguese estar against ser | *sta na mésa; bu sta tristi* [V AP30 ex 30-162, 30-161] | `copula-e` | AP30 F75, F76 [V] |
| `negation-ka` | grammar | ka before the verb and before every marker (ka + verb, ka + ta, ka + sa ta), except after ê (ê ka) | *ka* [V AP30 ex 30-42, 30-108, 30-121; M FL 279] | `pronouns-kea` | AP30 F100, F101 [V] |
| `ten-have-and-there-is` | grammar | ten for lasting possession and, with no subject, for what exists; tene for having something with you right now | *ten, tene* [V AP30 ex 30-167, 30-168]; *Li ka ten lumi* [V AP30 ex 30-170] | `pronouns-kea`, `negation-ka` | AP30 F77, F78 [V] |
| `questions-kea` | grammar | Yes/no questions by intonation alone; question words come first, often followed by ki: kusê (what), kal (which), kenha or ken (who), undi (where), modi or mó (how), ki ténpu or ki óra (when), pamodi (why), kantu (how much) | *kenha, undi, modi, ki ténpu, pamodi* [V AP30 ex 30-41, 30-43, 30-44, 30-42, 30-161]; *kusê* 'what' [V AP30 ex 30-29]; *mó(di)* [V AP30 F19]; *kantu, kal* [I; verify] | `no-inflection-kea` | AP30 F12, F19, F103 [V] |
| `yes-no-answers-and-tags-kea` | grammar | Answering yes and no, short answers that repeat the verb or marker, and confirmation tags at the end of a statement (added 9 Dec 2026) | *sin, nau* [I; verify] | `questions-kea`, `negation-ka` | [I] (verify with L12 and reviewers) |
| `no-definite-article` | grammar | There is no true definite article: a bare noun can be definite or generic; kel (plural kes) before the noun gives 'that, the'; un (plural uns) is 'a, one' | *kel, kes, un* [V AP30 ex 30-11, 30-19, 30-20] | `no-inflection-kea` | AP30 F9, F28, F29 [V] |
| `plural-marking-kea` | grammar | -s after a vowel and -is after a consonant, used only when plurality is not clear from context, and normally once per phrase, on the first word that can take it (kes, a plural possessive such as nhas, or an adjective before the noun) | *amigus* [V AP30 ex 30-49]; *nhas* + noun [V AP30 ex 30-213] | `no-definite-article` | AP30 F22, F23 [V] |
| `possessive-adjectives-kea` | grammar | Possessives before the noun: nha (my), bu (your), si (his, her), nos (our), nhos (your, plural), ses (their); bu is also the 'you' subject form. With several things owned the possessive carries the plural (nhas). Polite 'your' has no possessive before the noun: di nho or di nha follows the noun | *nha, bu, si, nos, nhos, ses*; *di nho, di nha* [V AP30 F37 comment]; *nhas* [V AP30 ex 30-213]; *bus, sis* [I; verify] | `pronouns-kea` | AP30 F37 [V] |
| `possessor-di` | grammar | The thing owned comes first: thing di owner, thing-l owner, or the two side by side; São Vicente always needs d' | *kása di Pedru; kása-l Pedru; kása Pedru* [V AP30 ex 30-2, 30-3, 30-4] | `possessive-adjectives-kea` | AP30 F2, F38 [V]; AP32 F38 [V] |
| `prepositions-kea` | grammar | na (in, at, on), pa (to, for), di (of, from), ku (with, and between nouns), riba (on top of), dentu (inside); going to a named place often needs none | *na, pa, di, ku* [M FL 1,271; 1,058; 3,978; 425]; *riba, dentu* [V AP30 ex 30-10, 30-135] | `no-inflection-kea` | AP30 F69, F79 [V] |
| `imperative-and-prohibitive` | grammar | The bare verb as a command; ka plus the subject pronoun plus the verb for don't; nhu or nha in polite commands; used to follow and pass on simple instructions | *Ben! / Ka bu ben!* [V AP30 ex 30-123, 30-122] | `negation-ka`, `pronouns-kea` | AP30 F56 [V] |
| `modals-kre-pode-sabe` | grammar | kre (want), pode (can, may), sabe (know how to) and ten ki (have to), each followed by the bare verb | *kre, pode, sabe, ten ki* [V AP30 ex 30-205, 30-118, 30-117, 30-33] | `no-inflection-kea` | AP30 F55, F97 [V] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life; most are Portuguese in origin but differ in form and often in meaning, with a smaller layer of West African origin | *txeu, sábi, mininu* [V AP30 F110; M FL txeu 175] | — | CEFR; frequency list (to build) |
| `numbers-time` | vocabulary | Numbers, prices in escudos, clock times and dates; ordinals only up to about five, then the cardinal number | *priméru* [M FL 61]; *kel di séti* [V AP30 F35 comment] | — | CEFR; AP30 F35 [V]; currency use [I] |
| `family-vocab` | vocabulary | Family and extended kin, and kin words used as respectful address | *fidju, mai, pai* [V AP30 ex 30-20, 30-218; *mai* V-att APiCS AP30 ex 30-16, 30-190, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09] | — | CEFR; [I] |
| `food-drink-vocab` | vocabulary | Everyday Cape Verdean food and drink: katxupa, beans, maize, cassava, fish, grogu | *kóngu, mandióka, kárni* [V AP30 ex 30-142]; *katxupa, grogu* [I] | — | CEFR; [I] |
| `home-vocab` | vocabulary | The house, the yard and everyday objects | *kása* [V AP30 ex 30-2] | — | CEFR |
| `colors-vocab` | vocabulary | The basic colour terms; green and blue are distinct words | *berdi, azul* [V AP30 F116]; *burmedju* [V AP30 ex 30-160] | — | CEFR; AP30 F116 [V] |
| `body-vocab` | vocabulary | Body parts and saying where it hurts; hand and arm are different words, one word covers finger and toe | *mo, brásu, dédu* [V AP30 F112, F113] | — | CEFR; AP30 F112, F113 [V] |
| `clothing-vocab` | vocabulary | Clothes, shoes and the panu cloth of tradition | *kamisa, ropa* [V AP30 ex 30-122]; *panu* [I] | — | CEFR; [I] |
| `weather-vocab` | vocabulary | Sun, wind, heat and rain; rain is a verb (it rains) and the rains are awaited and celebrated | *sa ta txobe* [V AP30 ex 30-136]; *txuba* [V AP30 ex 30-107] | `days-months-seasons` | CEFR; AP30 F65 [V] |
| `places-town-vocab` | vocabulary | Town and country: market, square, church, school, health centre, port, airport | *sidádi* [V AP30 ex 30-205]; *lugar* [M FL 83] | — | CEFR; [I] |
| `directions-vocab` | vocabulary | Asking and giving simple directions: here, there, up, down, near and far | *li, la, riba, baxu* [V AP30 F33; M FL baxu 36] | `prepositions-kea` | CEFR |
| `jobs-vocab` | vocabulary | Naming common jobs with ê, including agent nouns in -dor and -dera | *kantadera* [V AP30 ex 30-158] | `copula-e` | CEFR; AP30 ex 30-158 [V] |
| `days-months-seasons` | vocabulary | Days, months, dates, and the dry season and the rainy season in place of four seasons | — | `numbers-time` | CEFR; [I] |
| `common-adjectives` | vocabulary | The most frequent describing words, mostly after the noun; small is pikinóti or pikininu in everyday speech | *grándi, pikinóti, sábi* [V AP30 F109, F110] | `copula-e` | CEFR; AP30 F109 [V] |
| `common-verbs` | vocabulary | The most frequent verbs, each with one form: go, come, say, see, do, eat, hear, call, stay, want, know | *bai, ben, fla, odja, faze, kume, obi, txoma, fika* [M FL fla 87, faze 87, fika 62; V AP30 F115] | `no-inflection-kea` | CEFR; frequency list (to build) |
| `vowels-kea` | pronunciation | Seven oral vowels with open and closed e and o, and open against closed a, which separates words (sabe against sábi); four vowel heights; the accent glyph does not always show vowel quality, so the card takes quality from the word list | *sabe / sábi* [V AP30 F110 comment]; closed *ó* of the vocative [V AP30 F107] | — | AP30 F107, F110, F121, F123 [V] |
| `nasal-vowels-kea` | pronunciation | Nasal vowels are prominent and written vowel plus n in ALUPEC (ténpu, nunka) | *ténpu* [V FL; V AP30 ex 30-42] | `vowels-kea` | AP30 F122 [V] |
| `tx-dj-x-j-sounds` | pronunciation | The ALUPEC letters for the sounds of church (tx), judge (dj), shoe (x), measure (j), the palatal nasal (nh) and palatal l (lh) | *txeu, djánta, xinti, jobe, nha* [V AP30 ex 30-225, 30-162, 30-40, 30-186] | `vowels-kea` | AP30 F125, F128 [V]; letter values [V W, secondary] |
| `syllabic-n-and-prenasals` | pronunciation | N (I) is a syllable of its own before the verb, and Santiago has prenasalised onsets (ng, nd, mb) that São Vicente lacks | *N ta bai* [V AP30 ex 30-36]; *nguli* [V AP30 ex 30-208] | `vowels-kea` | AP30 F129 [V]; AP32 F129 [V] |
| `alupec-spelling` | pronunciation | The official alphabet: one letter per sound, k for the k sound, s and z, x and j, tx and dj, nh and lh, no h, no c, ç or qu; stress accents where the dictionary marks them; Okiri's display spelling | *kása, ténpu, djogu* [V FL; V AP30] | `vowels-kea`, `nasal-vowels-kea`, `tx-dj-x-j-sounds` | ALUPEC (Decree-Law 8/2009) [V W, secondary]; rules [I] |
| `portuguese-style-spelling` | pronunciation | Reading the Portuguese-style and chat spellings common in lyrics, social media and older texts (que, tem, um, tch, ch); accepted in answers, never required. Recognition only. | *que, tem, um* beside *ki, ten, un* [M FW2] | `alupec-spelling` | FW2 [M]; W [V, secondary] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names and the ALUPEC digraphs needed to spell a name, a street or a number aloud | — | `alupec-spelling` | CEFR; [I] |
| `question-intonation` | pronunciation | The final rise that alone turns a statement into a yes/no question | — | `questions-kea` | AP30 F103 [V] |
| `typing-alupec-accents` | pronunciation | Typing Kriolu on a phone or keyboard: the accented vowels by long-press or a Portuguese layout, hyphenated clitics, and the grader's acceptance of unaccented and Portuguese-style input (added 9 Dec 2026) | *é, ê, ó, ô, á, í, ú* [V-doc decision 2 above] | `alupec-spelling` | *(judgement)* |
| `introducing-yourself` | phrasing | Name, age, island and town of origin, where you live, what you do and which languages you speak | — | `copula-e`, `pronouns-kea`, `greetings-politeness`, `copula-sta`, `prepositions-kea` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like or dislike with gosta di, and what is nice (sábi) | *gosta di* [V AP30 ex 30-142] | `negation-ka`, `prepositions-kea` | CEFR; AP30 F67 [V] |
| `everyday-transactions` | phrasing | Buying at a market or shop, asking a price and taking a minibus (aluguer or hiace) or a taxi | — | `numbers-time`, `questions-kea`, `modals-kre-pode-sabe`, `greetings-politeness`, `polite-address-nhu-nha` | CEFR; transport terms [I] |
| `simple-online-posts` | phrasing | A short post, greeting or reaction in a group chat; forms are usually in Portuguese | — | `introducing-yourself`, `likes-and-dislikes` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place from a sign (often in Portuguese) or another person, in Kriolu | — | `numbers-time`, `imperative-and-prohibitive` | CEFR (as French D9) |
| `greetings-politeness` | register | Greetings by time of day, asking after health and family, thanks, leave-taking, the vocative ó, and greeting elders first | *ó* [V AP30 F107, ex 30-223]; greeting formulas [I] | — | AP30 F107 [V]; norms [I] (verify with reviewers) |
| `kriolu-and-portuguese` | register | Kriolu is the everyday first language of virtually all Cape Verdeans; Portuguese is the only official language and the language of school, forms and most writing; making Kriolu official is debated | — | — | AP30, AP32 language descriptions [V]; Afrobarometer 2025 [V] |
| `polite-address-nhu-nha` | register | Polite singular you that marks the addressee's sex: nhu (tonic nho) to a man, nha to a woman; bu among peers and to children; nhos for any group; São Vicente uses bosê. As object the tonic -nho, -nha, -nhos follow the verb, and polite 'your' is di nho or di nha after the noun | *nhu, nha, nho* [V AP30 ex 30-32, 30-39]; *-nho, -nha, -nhos* [V AP30 F17, F59]; *di nho, di nha* [V AP30 F37]; *bosê* [V AP32 ex 32-24] | `pronouns-kea` | AP30 F18, F37, F59 [V]; AP32 F13 [V] |

**Placement.** *(judgement)* Kriolu's core grammar is front-loaded because every first exchange
needs it and because both corpora say so: *ta, na, pa, ki, ku, ka, ma, bu, nu, sta, ten, kel* are
all in the top 30 forms of the filtered FineWeb-2 text [M]. `imperfective-ta` is A1 because *ta* is the
second most frequent word in both FLEURS and FineWeb-2 [M], and `object-clitics-kea` is A1 because the clitics are
written on the verb and learners must parse them in the first captions. Two copulas (*ê* and
*sta*) are taught together, as for Spanish *ser* and *estar*. `polite-address-nhu-nha` is A1
register: addressing an older stranger with *bu* is a first-day mistake [I; verify with
reviewers]. Because polite *nhu/nha* and plural *nhos* have no object clitic and no possessive
before the noun (tonic *-nho, -nha, -nhos*; *di nho, di nha* after the noun [V AP30 F17, F37,
F59]), these forms are taught with `object-clitics-kea` and `possessive-adjectives-kea`, not
left to A2. Pronunciation is 9 of 51 and stays outside level-up (D8). `yes-no-answers-and-tags-kea`
and `typing-alupec-accents` were added on 9 December 2026: answering a yes/no question and typing
the accented vowels are first-day needs.

### A2: Waystage

Can-do statements: `can-do.md` §1, A2 (`cando.a2.*`).

- Grammar (19): `anterior-ba`, `tam-combinations-kea`, `completive-dja`, `past-copula-forms`, `negative-concord-kea`, `double-object-verbs`, `adjective-position-kea`, `comparatives-kea`, `demonstratives-es-kel`, `independent-possessives`, `motion-to-and-from`, `time-clauses-kea`, `quantifiers-kea`, `y-versus-ku`, `reflexive-kabesa`, `future-time-reference-kea`, `hortative-nu-kea`, `superlative-and-equality-kea`, `duration-and-ago-kea`.
- Vocabulary (8): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`.
- Pronunciation (2): `stress-kea`, `connected-speech-kea`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (3): `polite-requests`, `informal-messages`, `titles-and-kin-address`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `anterior-ba` | grammar | -ba attached to the verb for the past of states (had, wanted, knew) and for a past before another past with actions | *tenba, kreba, flába* [V AP30 ex 30-20, 30-49, 30-97] | `bare-verb-reading-kea` | AP30 F43, F45 [V] |
| `tam-combinations-kea` | grammar | ta with -ba for past habits and would, sa ta with -ba for an action in progress in the past; markers stack in the fixed order ál, sa, ta before the verb, with -ba on the verb | *ta faseba* [V AP30 ex 30-106]; *sa ta kumeba* [V AP30 ex 30-107]; order *ál sa ta* [V AP30 F43, ex 30-100] | `anterior-ba`, `progressive-sa-ta` | AP30 F43, F49 [V] |
| `completive-dja` | grammar | dja before the verb or phrase for something already done or a state now reached | *dja sta na mésa* [V AP30 ex 30-162; M FL 83] | `bare-verb-reading-kea` | AP30 ex 30-162 [V]; full range of uses (verify) |
| `past-copula-forms` | grammar | The past of ê is éra; sta and ten take -ba; after a marker or a preposition ê becomes ser | *éra, stába, tenba, ta ser* [V AP30 ex 30-115, 30-166, 30-20, 30-105] | `copula-e`, `copula-sta`, `anterior-ba` | AP30 F54 [V] |
| `negative-concord-kea` | grammar | Negative words keep ka: nothing, nobody, never and not even all go with ka before the verb | *Náda ka ta leba-m* [V AP30 ex 30-213]; *ningen, nunka* [M FW2] | `negation-ka` | AP30 F102 [V] |
| `double-object-verbs` | grammar | The recipient comes straight after the verb and before the thing, with no preposition | *Mudjer da mininu kumida* [V AP30 ex 30-130] | `object-clitics-kea` | AP30 F60, F61 [V] |
| `adjective-position-kea` | grammar | Most adjectives follow the noun, a few frequent ones can precede it with a change of nuance; the feminine -a for a woman is optional and Portuguese-leaning | *minina bunitu / bunita* [V AP30 language description] | `common-adjectives` | AP30 F3, F40 [V] |
| `comparatives-kea` | grammar | más before the adjective or adverb and ki or di ki for than; mutu (very) before, dimás (too, extremely) after | *más txeu ki* [V AP30 ex 30-225]; *mutu, dimás* [V AP30 F8 comment] | `common-adjectives` | AP30 F8, F41, F42 [V] |
| `demonstratives-es-kel` | grammar | es (this, near me) and kel or kes (this, that), sharpened by li (here) or la (there) after the noun; the same forms stand alone as pronouns | *kel kása li; kel kása la; es kása li* [V AP30 ex 30-11] | `no-definite-article` | AP30 F32, F33 [V] |
| `independent-possessives` | grammar | di followed by a pronoun form for mine, yours and the rest: di meu, di bo, di nho, di nha, di sel, di nos, di nhos, di ses | *ê di nha* [V AP30 ex 30-81; paradigm F39 comment] | `possessive-adjectives-kea`, `possessor-di` | AP30 F39 [V] |
| `motion-to-and-from` | grammar | Go (bá, bai) often takes no preposition before a place; come and return always take di before the place of origin | *Papá bá ... Purtugal* [V AP30 ex 30-175]; *volta di Práia* [V AP30 ex 30-177] | `prepositions-kea` | AP30 F79, F80, F81 [V] |
| `time-clauses-kea` | grammar | kántu and óra ki (when), inkuántu (while), antis di (before), dipôs di (after) | *kántu, inkuántu* [V AP30 ex 30-101, 30-107]; *dipôs, antis* [M FL 109, 49] | `anterior-ba` | AP30 examples [V]; *óra ki* [V-att APiCS AP30 ex 30-200, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv] |
| `quantifiers-kea` | grammar | txeu (much, many; after the noun or the verb), tudu (all), algun (some), kada (each), poku (little) | *txeu, tudu, kada, poku* [M FL 175, 141, 27, 37; V AP30 ex 30-48, 30-106] | `everyday-vocab` | FL [M]; AP30 [V] |
| `y-versus-ku` | grammar | y joins clauses while ku (with) joins nouns and pronouns | *mi ku Djonsinhu* [V AP30 ex 30-45]; *y* [V AP30 ex 30-156] | `prepositions-kea` | AP30 F71, F72 [V] |
| `reflexive-kabesa` | grammar | Reflexive with a possessive plus kabésa (head), and reciprocal with kunpanheru (companion) | *si kabésa, bu kabésa* [V AP30 ex 30-187, 30-186] | `possessive-adjectives-kea` | AP30 F87, F89 [V] |
| `future-time-reference-kea` | grammar | Talking about the future: ta with a time word, sa ta for something already arranged, and kre or bai with a verb for intention; ál for a conjectural 'surely will' (added 9 Dec 2026) | *ta, sa ta* [V-doc rows above]; *bai* + verb reading, future *ál* [I; verify] | `imperfective-ta`, `progressive-sa-ta`, `days-months-seasons` | AP30 F48 [V-doc]; other readings [I] |
| `hortative-nu-kea` | grammar | Let's: nu (we) with the bare verb for suggestions, and polite suggestions with pode (added 9 Dec 2026) | *nu* + verb [I; verify, judgement call 6] | `imperative-and-prohibitive`, `modals-kre-pode-sabe` | [I] |
| `superlative-and-equality-kea` | grammar | The most (kel más, más ... di tudu) and as ... as or like (sima, tantu ... sima) (added 9 Dec 2026) | *sima* [V-doc map vocabulary notes]; superlative frame [I; verify] | `comparatives-kea` | [I] (verify with L12) |
| `duration-and-ago-kea` | grammar | How long and how long ago: desdi (since), dja with ten for duration so far, and the ago construction (added 9 Dec 2026) | *desdi* [I; verify]; *dja* [V-doc row above] | `numbers-time`, `completive-dja`, `ten-have-and-there-is` | [I] (verify with L12) |
| `shopping-money-vocab` | vocabulary | Shops, markets, prices, escudos and euros, and sending and receiving money | *karu* [M FL 46] | `numbers-time` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Boats and planes between islands, minibuses, and travel to Lisbon, Boston and Paris | *bárku, avion* [V AP30 ex 30-118] | `directions-vocab` | CEFR; AP30 [V] |
| `health-vocab` | vocabulary | Illness, pain, the health centre and medicine | *dór di kabésa, fébri, duénsa, ramédi* [V AP30 ex 30-138, 30-96, 30-120] | `body-vocab` | CEFR; AP30 [V] |
| `daily-routine-vocab` | vocabulary | Waking, work, meals, fetching water, school and evenings | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football, music, dance, the beach and festivals | *bádju* [V AP30 ex 30-40] | `likes-and-dislikes` | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character | *laskádu, spértu* [V AP30 ex 30-30, F8 comment] | `common-adjectives` | CEFR; AP30 [V] |
| `feelings-vocab` | vocabulary | Feelings and moods, including the longing of sodadi | *tristi, kontenti* [V AP30 ex 30-161, 30-5]; *sodadi* [I] | `copula-sta` | CEFR; [I] |
| `nature-and-animals-vocab` | vocabulary | Islands, sea, mountains, drought and farm animals | *katxor, kábra, buru, kabálu* [V AP30 ex 30-1, 30-143, 30-103, 30-19] | — | CEFR; AP30 [V] |
| `stress-kea` | pronunciation | Where stress falls (by default the next-to-last syllable in words ending in a vowel, the last in words ending in a consonant or nasal vowel; exceptions carry an accent in careful ALUPEC) and how the accented letters mark it; open and closed vowels can separate words | *sábi vs sabe* [V AP30 F110 comment] | `vowels-kea` | AP30 [V]; stress rule [I] (verify with L12) |
| `connected-speech-kea` | pronunciation | Contractions heard everywhere: ki el becomes k'el, pa el becomes p'el, ka ál becomes k'ál, and clitics attach to verbs | *k'el, p'el, k'ál* [V AP30 ex 30-113, 30-192, 30-109] | `stress-kea` | AP30 [V] |
| `everyday-connectors` | phrasing | And, but, so, because and then | *más, pamodi, nton* [M FL; V AP30 ex 30-31] | `y-versus-ku` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, refusing and arranging when and where to meet | — | `imperfective-ta`, `polite-requests`, `future-time-reference-kea`, `hortative-nu-kea` | CEFR |
| `online-transactions` | phrasing | Simple online purchases, top-ups and bookings, usually in Portuguese with Kriolu chat around them | — | `everyday-transactions` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short message, notice or announcement | — | `relaying-simple-information` | CEFR |
| `group-task-language` | phrasing | Asking what others think and making suggestions in a simple shared task | — | `modals-kre-pode-sabe`, `hortative-nu-kea` | CEFR |
| `polite-requests` | register | Asking politely with nhu or nha and please, and softening with pode | — | `polite-address-nhu-nha`, `modals-kre-pode-sabe` | [I] (verify formulas) |
| `informal-messages` | register | Chat style: dropped vowels, k for ki, n for N, numbers for words and mixed spellings, read and written | *pam, k, n* [M FW2 chat samples] | `simple-online-posts` | FW2 [M]; [I] |
| `titles-and-kin-address` | register | nhu and nha as titles before names and roles, tia and tiu for elders, and the older nhára heard in the interior | *nhu pádri, Nhu Lobu* [V AP30 ex 30-46, 30-143]; *nhára* [V AP30 language description] | `polite-address-nhu-nha`, `family-vocab` | AP30 [V] |

**Placement.** *(judgement)* `anterior-ba` waits for A2, as the French *passé composé* does,
because the bare verb already gives the past of actions; *-ba* is needed for "had", "wanted",
"was" and for past habits (`tam-combinations-kea`). `past-copula-forms` joins them because
*éra* and *stába* are frequent [M FW2 unfiltered: *éra* 1,139, *staba* 1,460]. `reflexive-kabesa` is A2 because
the construction is short and frequent in advice and complaints [V AP30 ex 30-186]. The four grammar concepts added on
9 December 2026 (future, let's, superlative and equality, duration) close checklist items G7, G11,
G13 and G16; their forms are [I] until checked against L12. *(judgement, 9 Dec 2026 review)*
*ma* and *ki* are top-15 forms, so A2 meets them as **recognition chunks** before their B1
concepts: the opinion frame "opinion verb + *ma*" inside `group-task-language` and
`invitations-and-arrangements`, and subject relatives with *ki* in A2 reading items. Their
productive teaching stays at B1 (`complement-ma`, `relative-clauses-ki`). In the same way *nton*
and vocative *ó* are taught as chunks from A1 (`greetings-politeness`) and B1 (`spoken-fillers`);
`discourse-particles-kea` at C1 covers the full particle system.

### B1: Threshold

Can-do statements: `can-do.md` §1, B1 (`cando.b1.*`).

- Grammar (13): `relative-clauses-ki`, `complement-ma`, `purpose-clauses-pa`, `si-clauses-kea`, `passive-du`, `focus-cleft-kea`, `reported-speech-kea`, `verb-chains-kea`, `indefinites-kea`, `experiencer-expressions`, `frequency-and-adverbs`, `necessity-and-possibility-kea`, `causatives-and-labile-verbs-kea`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `diaspora-and-emigration-vocab`, `festivals-and-religion-vocab-kea`.
- Pronunciation (2): `final-vowels-and-rhythm`, `sao-vicente-sounds`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (4): `formal-register`, `sao-vicente-variety`, `portuguese-continuum`, `diaspora-code-switching`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-ki` | grammar | ki after the noun, with a gap for subjects and usually for objects; a pronoun can repeat the noun inside the clause | *Iáni ki ka kudi* [V AP30 ex 30-13] | `no-definite-article` | AP30 F92, F93 [V] |
| `complement-ma` | grammar | ma (also kuma, kumâ) after verbs of saying, thinking, knowing and perception; ki in other clauses | *Djon sabe ma Maria sta duenti* [V AP30 ex 30-203]; *kuma, kumâ* [V AP30 F95] | `questions-kea` | AP30 F95, F96 [V] |
| `purpose-clauses-pa` | grammar | pa before a verb for purpose, and pa with a new subject after want and similar verbs | *N ka kre pa bu toka* [V AP30 ex 30-209] | `modals-kre-pode-sabe` | AP30 F97, F98 [V] |
| `si-clauses-kea` | grammar | si with ta for real conditions, and si with éra or -ba for unreal ones (developed at B2) | *Si ê pa kume, bu ta ben* [V AP30 ex 30-116] | `anterior-ba` | AP30 ex 30-116 [V] |
| `passive-du` | grammar | -du on the verb makes a passive, often with no agent; -da is the past passive | *ta kontádu, dádu, djuntádu* [V AP30 ex 30-191, 30-192] | `anterior-ba` | AP30 F90 [V] |
| `focus-cleft-kea` | grammar | ê plus the focused phrase plus ki; ê is often dropped, and question words take ki the same way | *Ê nha pai ki fase-l / Nha pai ki fase-l* [V AP30 ex 30-218, 30-250] | `copula-e`, `relative-clauses-ki` | AP30 F104 [V] |
| `reported-speech-kea` | grammar | fla ma, purgunta si and pronoun shifts when retelling | *fla ma; purgunta si* [V AP30 ex 30-201, 30-46] | `complement-ma` | AP30 [V] |
| `verb-chains-kea` | grammar | Verbs in a row for one event: go out selling, go and sell, take and put; aspect can change inside the chain | *N sai ta bende* [V AP30 ex 30-114]; *pega lenha e po* [V AP30 ex 30-183] | `imperfective-ta` | AP30 F53, F85 [V] |
| `indefinites-kea` | grammar | algen (someone, a person, one), algun kusa (something), tudu algen (everyone), ningen and nada with ka | *algen, algun kusa, tudu algen* [V AP30 ex 30-46, 30-47, 30-201] | `quantifiers-kea` | AP30 F21 [V] |
| `experiencer-expressions` | grammar | Having fear (ten médu, sta ku médu), a headache (ten dór di kabésa) and liking (gosta di); the body part can be the subject | *ten médu; sta ku médu* [V AP30 ex 30-143]; *dór di kabésa* [V AP30 ex 30-138] | `ten-have-and-there-is` | AP30 F66, F67, F68 [V] |
| `frequency-and-adverbs` | grammar | txeu bes (often), sénpri (always), inda (still, yet) and their positions at the start, end or around the verb | *txeu bes, sénpri* [V AP30 F11 comment, ex 30-5]; *inda* [M FL 39] | `quantifiers-kea` | AP30 F11 [V] |
| `necessity-and-possibility-kea` | grammar | Need, must, should and maybe: meste (need), ten ki (have to), debe (should, Portuguese-leaning) and talvês (maybe), each with the bare verb (added 9 Dec 2026) | *debe* [V-att APiCS AP30 ex 30-163, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09, glossed 'must be']; *meste, talvês* [I; verify]; *ten ki* [V-doc A1 row] | `modals-kre-pode-sabe` | [I] |
| `causatives-and-labile-verbs-kea` | grammar | Making and letting someone do something with faze and dexa plus a verb, and verbs used both with and without an object where English changes the form (added 9 Dec 2026) | *faze* [I; verify]; *dexa* + verb [V-att APiCS AP30 ex 30-40, 30-48, https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv, read 2026-12-09] | `verb-chains-kea`, `double-object-verbs` | [I] (verify with L12, AP30 valency features) |
| `work-and-study-vocab` | vocabulary | Jobs, school, university, exams and working abroad | *trabádju* [V AP30 ex 30-101] | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, apps, posts and calls abroad; mostly Portuguese and English loans | — | — | CEFR; [I] |
| `housing-vocab` | vocabulary | Renting, building a house over years with money from abroad, and rooms | — | `home-vocab` | CEFR; [I] |
| `everyday-admin-vocab` | vocabulary | Documents, offices, appointments and forms, which are in Portuguese | — | — | CEFR |
| `false-friends` | vocabulary | Words that look Portuguese, French or English but mean something else (kása is also 'marry'), keyed to the learner's native language, including words harmless in Portuguese, Spanish or French but rude in Kriolu and the reverse (recognition) | *bu kása* 'your house' or 'you married' [V AP30 F37 comment]; taboo look-alikes [I; verify from written sources] | `everyday-vocab` | AP30 [V]; others [I] |
| `diaspora-and-emigration-vocab` | vocabulary | Emigration, return, remittances, packages from abroad and the places of the diaspora (Merka for the United States, Lisbon, Rotterdam, Paris) | *Mérka* [M FW2 forcv.com sample] | `travel-transport-vocab` | FW2 [M]; [I] |
| `festivals-and-religion-vocab-kea` | vocabulary | Religion and festivals: Catholic practice, saints' days and the June festivals, tabanka, baptism, weddings, wakes and mourning customs (added 9 Dec 2026) | *tabanka* [V-doc B2 row]; *nojo* [I; verify] | `days-months-seasons` | [I] |
| `final-vowels-and-rhythm` | pronunciation | Santiago speech keeps unstressed final vowels and has its own rhythm, against the vowel-dropping northern varieties | — | `stress-kea` | AP30, AP32 [V]; rhythm [I] |
| `sao-vicente-sounds` | pronunciation | Unstressed vowels dropped, complex final consonant clusters and no prenasalised onsets in São Vicente speech. Recognition only. | *Kond es tá ta txgá* [V AP32 ex 32-65] | `final-vowels-and-rhythm` | AP32 F119, F129 [V] |
| `spoken-fillers` | phrasing | Fillers, hesitation words and back-channel responses | *bon, nton* [V AP30 ex 30-114, 30-31] | — | CEFR |
| `idioms` | phrasing | Frequent fixed expressions, many built on body parts (water of the eye for tears) | *águ di odju* [V AP30 F111] | — | CEFR; AP30 F111 [V] |
| `sequencing-a-story` | phrasing | Narrating with time words, -ba for background and the bare verb for events, as in the folk tales | — | `anterior-ba`, `time-clauses-kea` | CEFR; AP30 examples from da Silva 1987 [V] |
| `expressing-opinion` | phrasing | Giving and asking for opinions with simple reasons | *N átxa ma* [V AP30 ex 30-40] | `complement-ma` | CEFR |
| `cause-and-consequence` | phrasing | Because, since, so and that is why | *pamodi, pamô* [V AP30 ex 30-48, 30-206] | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and asking for it to be fixed | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Wishes, plans, going abroad, coming back and what you would like to do | — | `imperfective-ta`, `purpose-clauses-pa`, `future-time-reference-kea` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and videos and replying, and asking for clarification online | — | `expressing-opinion` | CEFR |
| `summarising-a-short-text` | phrasing | Summarising a short article or message in Kriolu, including one read in Portuguese or English | — | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking for confirmation and checking a detail | — | `questions-kea`, `yes-no-answers-and-tags-kea` | CEFR |
| `informal-go-between` | phrasing | Relaying between two people, such as a grandmother on Santiago and a grandchild raised in Boston or Lisbon | — | `reported-speech-kea` | CEFR |
| `formal-register` | register | The careful, Portuguese-leaning Kriolu of meetings, radio, church and speeches, against everyday speech; recognising both and using the first politely | — | `titles-and-kin-address` | [I] |
| `sao-vicente-variety` | register | Recognising the northern variety of Mindelo and much of the diaspora: ta for present, tá and táva for past, ti ta for progressive, bosê, bzot, uk for what. Recognition only. | *ti ta, tá, táva, bosê, bzot, uk* [V AP32 ex 32-66, 32-63, 32-64, 32-24, 32-21, 32-12] | `bare-verb-reading-kea`, `progressive-sa-ta` | AP32 [V] |
| `portuguese-continuum` | register | Recognising the Portuguese-influenced end of the continuum heard in town, media and writing (foi, tinha, pode, ser, feminine agreement), accepted in answers | *foi, tinha, ser* [M FL 166, 76, 192]; acrolect [V AP30 lect 1301] | `kriolu-and-portuguese` | AP30 [V]; FL [M] |
| `diaspora-code-switching` | register | English insertions in American diaspora speech and French ones in France and Luxembourg, as natural usage | — | `kriolu-and-portuguese` | [I] (sample in the clip pool) |

**Placement.** *(judgement)* B1 is where Kriolu learners meet real clips without help, so it
holds the variety concepts: São Vicente recognition, the Portuguese continuum and diaspora
code-switching. `complement-ma` is B1 because *ma* is very frequent (rank 14 in FineWeb-2 [M])
and differs from Portuguese *que*. `passive-du` is B1 for reading (news, notices), with
productive use expected from B2.

### B2: Vantage

Can-do statements: `can-do.md` §1, B2 (`cando.b2.*`).

- Grammar (7): `modal-al`, `counterfactual-kea`, `topic-marking-a`, `concessive-clauses-kea`, `advanced-relatives-kea`, `ser-and-serba`, `reference-and-ellipsis-kea`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (1): `focus-and-emphasis-prosody`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `alupec-careful-writing`, `media-kriolu-register`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `modal-al` | grammar | ál before the verb for wishes and blessings and for strong inference (must have, surely), also with ka for shouldn't; it comes first when markers stack (ál sa ta); a conjectural 'surely will' future reading is to verify | *Dios ál dá-u sórti!* [V AP30 ex 30-98]; *k'ál* [V AP30 ex 30-109]; *ál sa ta* [V AP30 ex 30-100] | `imperfective-ta` | AP30 F43 comment [V]; future reading [I] (verify) |
| `counterfactual-kea` | grammar | Unreal conditions with éra and -ba in both clauses | *Si éra pa kume bu ta benba fereré* [V AP30 ex 30-116] | `si-clauses-kea`, `tam-combinations-kea` | AP30 ex 30-116 [V] |
| `topic-marking-a` | grammar | Stressed pronouns with a- placed first as the topic, with the short form repeated (Ami, N ...), and nouns moved to the front or end | *Ami, N ka ta kredita* [V AP30 ex 30-104]; *Lobu, ael ê laskádu* [V AP30 ex 30-30] | `pronouns-kea`, `focus-cleft-kea` | AP30 F16 comment [V] |
| `concessive-clauses-kea` | grammar | Even if, although and despite in speech and writing | — | `si-clauses-kea` | [I] (verify forms with L12) |
| `advanced-relatives-kea` | grammar | Relatives on indirect objects and instruments, which keep a pronoun inside the clause because prepositions cannot be stranded | *Kárta ki N skrebe-l el* [V AP30 F93 comment] | `relative-clauses-ki` | AP30 F93, F94 [V] |
| `ser-and-serba` | grammar | The forms of ê after markers, verbs and prepositions (ser) and their past (sérba) | *Ta ser si ábitu. Ta sérba si ábitu.* [V AP30 ex 30-115] | `past-copula-forms` | AP30 F54 [V] |
| `reference-and-ellipsis-kea` | grammar | Keeping track of people and things across sentences: short pronouns and clitics, kel for what was just mentioned, dropped objects in short answers, and repeated pronouns (added 9 Dec 2026) | *kel* [V-doc A1 row]; object dropping [I; verify] | `advanced-relatives-kea`, `topic-marking-a` | [I] |
| `news-and-media-vocab` | vocabulary | Radio, television and online news vocabulary, much of it shared with Portuguese | — | — | CEFR |
| `society-politics-vocab` | vocabulary | Government, elections, migration, independence history and the language question | — | — | CEFR; [I] |
| `business-and-economy-vocab` | vocabulary | Tourism, trade, remittances, prices and small business | — | — | CEFR; [I] |
| `science-environment-vocab` | vocabulary | Drought, desertification, the sea, volcanoes (Fogo) and climate | — | — | CEFR; [I] |
| `arts-culture-vocab` | vocabulary | Music genres (morna, koladera, funaná, batuku, tabanka), dance, literature and festivals | — | — | CEFR; [I] |
| `word-building` | vocabulary | Diminutive -inhu, agent -dor and -dera, participles in -du, and compounds | *katxorinhu* [V AP30 ex 30-6]; *kantadera* [V AP30 ex 30-158] | `everyday-vocab` | AP30 F109 comment [V] |
| `focus-and-emphasis-prosody` | pronunciation | Pitch and stress on focused words, alongside clefts and topic pronouns | — | `stress-kea` | [I] |
| `argument-connectors` | phrasing | Moreover, however, therefore and on the other hand | *entantu* [M FL 36]; others [I; verify] | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and opposing it | — | `concessive-clauses-kea` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, giving the floor and developing others' ideas | — | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims and marking uncertainty | — | `modal-al`, `necessity-and-possibility-kea`, `complement-ma` | CEFR |
| `online-collaboration` | phrasing | Linking to others' contributions and handling misunderstandings in group chats | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without giving offence, especially with elders | — | `expressing-opinion` | CEFR; [I] |
| `reformulating` | phrasing | Saying it another way and clarifying | — | — | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed arguments from texts in Kriolu, Portuguese or English | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb plus noun combinations, many with faze, da, toma and ten | — | `common-verbs` | CEFR; [I] |
| `professional-writing-register` | register | Letters, reports and emails in Kriolu, and knowing when the reader expects Portuguese | — | `formal-register` | [I] |
| `alupec-careful-writing` | register | Word division, hyphenated clitics (kunpanha-m), accents and consistent spelling in careful writing, and the main alternative spellings readers will meet | *kunpanha-m, faze-m* [V AP30 ex 30-36, 30-80] | `alupec-spelling` | ALUPEC [V W, secondary]; conventions [I] |
| `media-kriolu-register` | register | The Kriolu of radio talk, interviews and Kriolu-language columns, with Portuguese terms and calques | — | `portuguese-continuum` | [I] |

**Placement.** *(judgement)* `modal-al` and `counterfactual-kea` are B2 because they are rarer
and their readings need native checking [V forms AP30; readings verify]. `alupec-careful-writing`
is B2 because the learner now writes longer texts that readers expect to be consistent.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-do statements: `can-do.md` §1, C1 (`cando.c1.*`).

- Grammar (2): `discourse-particles-kea`, `reduplication-kea`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `song-lyric-lexicon`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `batuku-and-finason-register`, `diglossia-in-practice-kea`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `discourse-particles-kea` | grammar | Particles for insistence, softening, surprise and shared knowledge, and the vocative ó | *nton, ó* [V AP30 ex 30-31, 30-223]; others [I] | `spoken-fillers` | AP30 F107 [V]; [I] |
| `reduplication-kea` | grammar | Doubled words for intensity, repetition and sound pictures | *bránku álbu*; *tuntunhi, tuntunhi* [V AP30 F52 comment, ex 30-221] | `common-adjectives` | AP30 F26 [V] |
| `academic-lexicon` | vocabulary | Academic and technical terms in Kriolu, a register still being built | — | `word-building` | [I] |
| `proverbs-and-references` | vocabulary | Proverbs and the folk-tale world of Nhu Lobu and Xibinhu, Cabral, the famines, emigration and the songs everyone knows | *Nhu Lobu* [V AP30 ex 30-143]; proverbs [M FW2 kauverdianu.blogspot.com] | `idioms` | AP30 [V]; FW2 [M]; [I] |
| `synonym-precision` | vocabulary | Choosing between near synonyms, Portuguese-like and older Kriolu words | *pikénu vs pikinóti* [V AP30 F109 comment] | — | AP30 [V] |
| `song-lyric-lexicon` | vocabulary | The vocabulary of morna, koladera, funaná and batuku lyrics: longing, the sea, departure, love and the land, including older and island-specific words. Recognition only. | *sodadi* [I] | `arts-culture-vocab` | [I] |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise and emotion | — | `focus-and-emphasis-prosody` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and rebutting in an extended debate | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Cape Verdean references and proverbs to outsiders, and outside references to Cape Verdeans | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idioms and colloquial language naturally | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement | — | — | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing views | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story well, in the style of the stória told at night | *Na bóka noti* (da Silva 1987) [V AP30 source] | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining sources, often in Portuguese and English, into a Kriolu text | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, teasing and the humour of comedy sketches | — | — | CEFR |
| `written-cohesion` | phrasing | Cohesion across paragraphs in long written Kriolu | — | `argument-connectors`, `reference-and-ellipsis-kea` | CEFR |
| `register-switching` | register | Moving between everyday, formal and Portuguese-leaning Kriolu as the situation demands | — | `formal-register` | [I] |
| `online-tone-and-register` | register | Adapting tone and register in online exchanges | — | `informal-messages` | CEFR |
| `strong-language-awareness` | register | Recognising insults, swearing and their force, without having to use them | — | — | CEFR |
| `literary-and-journalistic-register` | register | The style of Kriolu poetry, prose, columns and opinion pieces | — | `media-kriolu-register` | [I] |
| `batuku-and-finason-register` | register | The sung and improvised speech of batuku and finason, with its proverbs, commentary and call and response. Recognition only. | — | `song-lyric-lexicon` | [I] |
| `diglossia-in-practice-kea` | register | When Kriolu, Portuguese or English is expected or marked, and what a switch signals about distance, status and belonging | — | `portuguese-continuum`, `register-switching` | Afrobarometer 2025 [V]; [I] |

**Placement.** *(judgement)* Kriolu's cultural core sits here: proverbs, the *stória* tradition
(Nhu Lobu and Xibinhu), song lyrics and batuku. Song lyrics are fed from A1 for listening, but
their vocabulary is only a named concept at C1 because lyrics use older and island-specific
words.

### C2: Mastery

Can-do statements: `can-do.md` §1, C2 (`cando.c2.*`).

- Grammar (2): `stylistic-syntax-kea`, `literary-and-older-grammar-kea`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `stylistic-syntax-kea` | grammar | Fronting, clefts and topic pronouns used for rhetorical effect in speeches, sermons and literature | — | `topic-marking-a`, `focus-cleft-kea` | [I] |
| `literary-and-older-grammar-kea` | grammar | Grammar of older and literary Kriolu: forms in classic mornas, poetry and early prose, Brava and Fogo forms, and Portuguese-leaning literary syntax. Recognition only. (added 9 Dec 2026) | — | `stylistic-syntax-kea`, `sao-vicente-variety` | AP31 exists [V-doc]; [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near synonyms, and of Portuguese-like against older words | — | `synonym-precision` | [I] |
| `rare-and-literary-lexicon` | vocabulary | Literary vocabulary of writers such as Eugénio Tavares, Sérgio Frusoni and Kaká Barboza, and rural and archaic words | — | `academic-lexicon` | W [V, secondary] for writers; [I] |
| `prosody-for-precision` | pronunciation | Full prosodic control for fine shades of meaning | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Understanding Fogo, Brava, Maio, Santo Antão, São Nicolau, Boa Vista and Sal speech, rural Santiago, and diaspora accents at speed | — | `sao-vicente-sounds` | W [V, secondary]; AP31 exists [V] |
| `allusion-and-wordplay` | phrasing | Allusion and wordplay in literature, songs and political satire | — | `wordplay-and-humour` | CEFR |
| `building-consensus` | phrasing | Guiding a discussion towards agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining slant, register, irony and understatement in a text | — | `literary-and-journalistic-register` | CEFR |
| `fine-modification` | phrasing | Precise modification of claims | — | `hedging-and-nuance` | CEFR |
| `genre-conventions` | phrasing | Conventions of Kriolu genres: speeches, sermons, reviews, morna lyrics | — | `written-cohesion` | CEFR |
| `managing-online-friction` | phrasing | Handling heated online exchanges with tact, including island and language arguments | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring smoothly around a difficulty | — | — | CEFR |
| `social-meaning-of-variation` | register | What island accents, Portuguese-leaning forms and diaspora English signal socially, and the Badiu and Sampadjudu identities | — | `diglossia-in-practice-kea`, `sao-vicente-variety` | [I] |
| `institutional-and-diplomatic-register` | register | Institutional and diplomatic language in Kriolu, a register still being built | — | `professional-writing-register` | [I] |
| `cross-cultural-mediation` | register | Mediating between Cape Verdeans on the islands, the diaspora and outsiders | — | `explaining-cultural-references` | CEFR |

**Placement.** *(judgement)* C2 adds the other islands and the social meaning of variation,
including the Badiu and Sampadjudu identities, which are sensitive and need native framing.

---

## Vocabulary targets per level

**Two measured coverage curves exist, both from writing or reading, not conversation** [M]:

| Corpus | Words | Top 100 | Top 500 | Top 1,000 | Top 2,000 |
|---|---|---|---|---|---|
| FLEURS `kea_cv` (read translations) | 41,970 | 49.4% | 65.3% | 73.4% | 82.0% |
| FineWeb-2 `kea_Latn`, filtered | 802,740 | 43.1% | 58.6% | 65.6% | 72.6% |

Both are far flatter than Lingala's WAXAL curve (66.4% at 100) or Naija's UD curve (66.8%)
(`lingala-frequency.md`, `docs/curriculum/pcm.md`), because translated and web text use more
varied vocabulary than speech, and because FineWeb-2 spells the same word several ways. Treat
them as lower bounds; the per-level targets above are planning numbers *(judgement)*.

- **Word forms are almost lemmas.** No conjugation; the folds needed are spelling variants
  (ALUPEC with and without accents, Portuguese-style, chat), the clitic forms (*faze-m*,
  *kunpanha-l*), the suffixes *-ba*, *-du*, *-da* and plural *-s*, and the São Vicente
  short forms.
- **The Portuguese-cognate effect.** For Portuguese, Spanish and French natives most receptive
  vocabulary is recognisable. Recognition will inflate level estimates, so receptive and
  productive mastery are tracked separately *(judgement)*, and `false-friends` is the
  counterweight.
- **What Kriolu adds that Portuguese does not have** is small in count and high in frequency:
  the function words (*ta, sa, -ba, ka, ki, ma, kel, nha, bu, nu, nhos, es, txeu, dja, sima,
  pamodi*) and a few hundred everyday words (*mininu, pikinóti, sábi, txeu, katxor, fidju,
  mudjer, djánta, odja, obi, txoma*). They are front-loaded at A1–A2 even where a Portuguese
  cognate exists.
- **Corpora** (`docs/languages/kea.md` §2 has URLs and licences): the clip pool's corrected
  captions first once built; FineWeb-2 (filtered); FLEURS transcripts; APiCS examples; radio
  transcripts with permission; lyrics (count only). The Bible and jw.org text are excluded from
  ranking.

---

## Pronunciation inventory notes (for the pronunciation card)

Summary; the full notes, IPA tables and one entry per pronunciation concept are in
`docs/curriculum/phonology/kea.md`.

- **Vowels** (`vowels-kea`, `nasal-vowels-kea`): four vowel heights [V AP30 F121]; nasal vowels
  "present in a prominent way" [V AP30 F122]; a mid central vowel exists as a major allophone,
  "rather resembl[ing] a closed a" [V AP30 F123]; closed *a* and open *á* separate words (*sabe*
  against *sábi* [V AP30 F110]). São Vicente drops many unstressed vowels
  (`sao-vicente-sounds`), giving complex codas that Santiago lacks [V AP32 F119 against AP30
  F119].
- **Consonants:** both [ʃ] and [ʒ] major in Santiago, limited in São Vicente [V AP30, AP32 F125];
  [ɲ] major [V F128]; **prenasalised segments in Santiago only** [V AP30 F129, AP32 F129]; **no
  [h]** [V F130]; no interdental fricatives [V F127]; codas limited to l, r, s in Santiago
  [V AP30 F119].
- **No tone** [V AP30 F120, AP32 F120]. Stress is lexical and is marked in careful writing
  (`stress-kea`); open against closed vowels separate some words (*sabe* against *sábi*
  [V AP30 F110 comment]).
- **What can be scored.** From a transcript alone: nothing phonetic. With forced alignment
  (Omnilingual or MMS `kea`, `docs/languages/kea.md` §4): vowel identity including open and
  closed *e* and *o*, nasal vowels, *tx*/*dj* against *x*/*j*, the syllabic *N*, and stress
  placement. São Vicente vowel deletion and Portuguese-like realisations are **shown, never
  scored as errors**. Because Kriolu has no tone, feedback can be closer to the French card
  than Naija's or Twi's can *(judgement)*. Pronunciation concepts stay outside level-up (D8).

---

## Contrast notes per native language

Notes on concepts, not new concepts; keyed to ids.

### en (English), including heritage learners

- `no-inflection-kea`, `bare-verb-reading-kea`: an unmarked action verb is past (*bu ben*, you
  came); English speakers read it as present.
- `imperfective-ta`: *ta* covers both "I usually go" and "I will go"; English needs two forms.
- `copula-e`, `copula-sta`: two verbs for "be", as in Spanish; *ka* goes after *ê* but before
  everything else.
- `possessor-di`: the thing comes first (*kása di Pedru*), unlike English *Peter's house*.
- `polite-address-nhu-nha`: English has no polite "you" and no gendered "you".
- **Heritage learners (New England):** strong listening and greetings; gaps in *-ba*, *sa ta*,
  polite address and ALUPEC. Many carry "we don't speak it properly" shame [I]. Place by level
  check; Kiri's corrections favour "this is how your grandmother would say it" over "wrong"
  *(judgement)*.

### es (Spanish)

- `copula-e`, `copula-sta`: positive transfer from *ser*/*estar*.
- `everyday-vocab`, `false-friends`: much vocabulary is recognisable through Portuguese–Spanish
  cognates, with shifted forms.
- `no-definite-article`, `possessor-di`: no articles before every noun, and the possessor after.
- `tx-dj-x-j-sounds`: the *x* and *j* sounds (as in English *shoe*, *measure*) are new.

### zh-Hans (Mandarin)

- `no-inflection-kea`, `imperfective-ta`, `progressive-sa-ta`: separate aspect words transfer
  well (*sa ta* is close to 在).
- `plural-marking-kea`: plural only when needed, as in Mandarin.
- `copula-e`, `copula-sta`: Mandarin has no ser/estar split; the distinction must be taught.
- `vowels-kea`, `nasal-vowels-kea`: open against closed *e* and *o*, and nasal vowels, are new.

### hi (Hindi)

- Word order: Kriolu is SVO with prepositions [V AP30 F1, F4]; Hindi is SOV with postpositions.
- `polite-address-nhu-nha`: Hindi's *tu/tum/aap* make a polite "you" familiar; Kriolu's also marks
  the addressee's sex.
- `nasal-vowels-kea`: Hindi nasal vowels transfer well.
- `no-definite-article`: no articles in Hindi; *un* and *kel* are new but light.

### pt-BR (Brazilian Portuguese) — central

- `no-inflection-kea`, `bare-verb-reading-kea`, `imperfective-ta`: the biggest shift. No
  conjugation: *N ta bai* is "I go" and "I will go"; *ta* is not Portuguese *está*.
- `anterior-ba`, `past-copula-forms`: the past is mostly unmarked or marked with *-ba*, not by
  Portuguese past endings; *éra* is the past of *ê*.
- `no-definite-article`: no *o/a*; *kel* is closer to *aquele*.
- `possessor-di`, `possessive-adjectives-kea`: *nha kása* (my house) and *kása di Pedru* look
  familiar, but *si* means "his, her", and *bu* is also the subject "you".
- `negation-ka`: *ka*, not *não*.
- `complement-ma`: *ma* for "that" after say/think, where Portuguese uses *que*.
- `false-friends`: many shifted meanings (*kása* also "marry", *sábi* "nice"), and European
  Portuguese loans unfamiliar to Brazilians.
- `kriolu-and-portuguese`, `portuguese-continuum`, `diglossia-in-practice-kea`: a Portuguese speaker
  who answers in Portuguese can sound distant or superior; one who mixes Portuguese grammar into
  Kriolu sounds like an outsider. Content says this plainly and respectfully *(judgement, verify
  with reviewers)*.

### fr (French)

- `no-inflection-kea`: the same shift as French → Haitian Creole; learners who know Kreyòl
  find preverbal markers familiar (`ht.md`), with different words.
- `copula-e`, `copula-sta`: French has one "be"; the split must be taught.
- `diaspora-code-switching`: French insertions in the speech of the French and Luxembourg
  diaspora are natural.
- `everyday-vocab`: Romance cognates help.

---

## Judgement calls to verify

1. **Variety choice.** Santiago as the taught variety, São Vicente recognised and accepted
   *(judgement)*. Check with Cape Verdean reviewers from both Santiago and São Vicente, and with
   diaspora users, whether a São Vicente display mode is needed at launch.
2. **A São Vicente track.** Whether to offer São Vicente as a second display variety (the
   markers *ta/tá/táva/ti ta*, *bosê*, *bzot* swap in), as the Swahili and Kirundi plans do.
3. **Stress accents in display.** Showing plain ALUPEC with accents only on the pronunciation
   card; check what readers expect (FLEURS and Lang write accents, most columns do not [V]).
   Unaccented display hides the closed *a* against open *á* contrast (*sabe/sábi* [V AP30
   F110]); the glyph is not a safe guide to quality either (the vocative *ó* is closed [V AP30
   F107]), so the pronunciation card reads vowel quality from the lemma table.
4. **`imperfective-ta` and `object-clitics-kea` at A1**: justified by frequency [M]; check that
   learners absorb them that early.
5. **`completive-dja`, `modal-al`, `counterfactual-kea`:** the full range of readings [I];
   verify with L12 and native speakers.
6. **`imperative-and-prohibitive`:** the everyday "let's" forms were not found in APiCS today;
   verify before writing content.
7. **`polite-address-nhu-nha` and `titles-and-kin-address`:** current use of *nhu/nha* against
   *bu* with older strangers, in town and in the diaspora (verify).
8. **Grader leniency on Portuguese-leaning forms** (decision 3): needs a native-rated test set.
9. **Heritage path.** Whether heritage learners need a separate entry path (level check,
   spelling track) rather than the A1 sequence.
10. **Recognition-only set.** Whether `song-lyric-lexicon` and `batuku-and-finason-register`
    should become productive for learners who want to sing or perform.
11. **`concessive-clauses-kea`**: forms are [I]; verify with L12.
12. **Vocabulary targets above B2**: lower than French by design; revisit once the clip-pool list
    exists.
13. **Settings and words** (`everyday-transactions`, `food-drink-vocab`, `travel-transport-vocab`):
    *aluguer*, *hiace*, *katxupa*, *grogu*, escudos are [I]; check current usage.

Added 9 December 2026 at the migration to `docs/languages/STANDARD.md`: every item the review left
open is now an owner row in `docs/curriculum/reviews/kea.md` (row ids in brackets); call 3 above
is row O3.

14. **Vowel and stress claims** (O2): whether closed *a* / open *á* contrasts in stressed
    syllables in general (AP30 F110 gives one pair, no stress position), and the two-way stress
    default of `stress-kea` [I]; check against L12 and L02 before minimal-pair items are built.
15. **Row order** (O4, low): reviewer B's optional reordering of rows so prerequisites come first
    (A1 `weather-vocab` after `days-months-seasons`; `introducing-yourself`, `greetings-politeness`;
    A2 `invitations-and-arrangements`, `polite-requests`); needed only if row order is ever used
    for display. The engine walks the prerequisite graph.
16. **Legal** (O6): the FLEURS card (CC BY 4.0) vs FLORES (CC BY-SA 4.0) for the same sentences;
    Common Crawl's advice to take counsel before commercial use; whether a FineWeb-2 rank table is
    a Derivative Database under ODC-By. Goes on the lawyer list of
    `vocabulary-frequency-plan.md` §1.5.
17. **Verification of blocked [I] forms** (O1, content-blocking): `yes-no-answers-and-tags-kea`,
    `greetings-politeness`, *kantu/kal* in `questions-kea`, *bus/sis* in
    `possessive-adjectives-kea`, `future-time-reference-kea` and the future *ál*,
    `hortative-nu-kea`, `superlative-and-equality-kea`, `duration-and-ago-kea`, `polite-requests`,
    `necessity-and-possibility-kea`, `causatives-and-labile-verbs-kea`,
    `festivals-and-religion-vocab-kea`, `concessive-clauses-kea`: an AI reviewer pass against L12,
    AP30 examples or the Peace Corps Kriolu course before content is authored. Until then these
    concepts drop out of level certification (`certifiedLevel` counts authored concepts only),
    leaving `cando.a1.interaction` and parts of A2–B2 thin.
18. **Spelling-folding table** (O7): reviewed by AI only; the biggest risk to the frequency list.
19. **No Kriolu speaker** (O8) for the "verify with reviewers" items (greetings, *nhu/nha* in town
    and diaspora, politeness to elders, force of strong language, Badiu/Sampadjudu framing);
    AI reviewers can only check written sources, and none is promised.
20. **`docs/curriculum/README.md` hand-off** (O10): kea row to 51/37/37/27/22/16 = 190; the six
    recognition-only concepts in place of "kea: none"; the FE-21 exemption for
    `literary-and-older-grammar-kea`.
21. **FineWeb-2 test split** (O11): to be included in the build script's cross-check counts.
22. **Frequency primary switched** (O9): ODC-By 1.0 is not in STANDARD §2.4's allowed licences, so
    the primary became the FLORES/FLEURS text under CC BY-SA 4.0 (bundled table share-alike) and
    FineWeb-2 an internal cross-check (`docs/curriculum/frequency/kea.md`). The owner may restore
    FineWeb-2 as primary by adding ODC-By 1.0 to the allowed set.
23. **No true *a/á* minimal pair** (reviewer C, post-migration check, row C2 of
    `docs/curriculum/reviews/kea.md`): *sabe* / *sábi* (AP30 F110) also differ in the final vowel,
    so the "closed *a* vs open *á* separates words" claim rests on a near pair. Find a true minimal
    pair in L02 or L12 (or drop the claim to "can help separate words") before `vowels-kea`
    minimal-pair items are built; goes with call 14.

---

## Sources

- Lang, Jürgen. 2013. "Cape Verdean Creole of Santiago structure dataset." In Michaelis, Maurer,
  Haspelmath and Huber (eds.), *Atlas of Pidgin and Creole Language Structures Online*, language
  30. https://apics-online.info/contributions/30 ; CLDF export
  https://github.com/cldf-datasets/apics (CC BY 4.0) [V: language description, feature values and
  examples read today]
- Swolkien, Dominika. 2013. "Cape Verdean Creole of São Vicente structure dataset." APiCS language
  32. https://apics-online.info/contributions/32 [V: read today via the same export]
- APiCS CLDF examples (attestations of *óra ki*, *debe*, *dexa*, *mai*): https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv [V, read 2026-12-09]
- Baptista, Marlyse. 2013. "Cape Verdean Creole of Brava structure dataset." APiCS language 31
  [V exists; not read in detail]
- Brüser, Martina, André dos Reis Santos et al. *Dicionário do crioulo da ilha de Santiago (Cabo
  Verde)*, sob a direcção de Jürgen Lang. Tübingen: Narr, 2002. [V entry in the APiCS
  bibliography; not read]
- Lang, Jürgen (with Liliana Inverno, André dos Reis Santos and Andreas Blum). *Gramática
  abrangente do crioulo da ilha de Santiago (Cabo Verde).* Universität Erlangen-Nürnberg: OPUS,
  2012. [V entry; not read]
- Baptista, Marlyse. *The Syntax of Cape Verdean Creole: The Sotavento Varieties.* Amsterdam:
  John Benjamins, 2002. [V entry; not read]
- Swolkien de Sousa, Dominika. *The Cape Verdean Creole of São Vicente: Its Genesis and
  Structure.* PhD thesis, University of Coimbra, 2012. [V entry; not read]
- Veiga, Manuel. *Diskrison strutural di lingua kabuverdianu.* Praia: Institutu Kabuverdianu di
  Livru, 1982. [V entry; not read]
- da Silva, Tomé Varela. *Na bóka noti.* Instituto Caboverdiano do Livro, 1987 (folk tales; source
  of many AP30 examples). [V entry]
- FLEURS, `google/fleurs`, `data/kea_cv` train/dev/test transcripts:
  https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv (CC BY 4.0 [V-doc
  `lingala-frequency.md` §1.1]; its Kriolu text is FLORES, CC BY-SA 4.0 upstream [V 9 Dec 2026,
  https://raw.githubusercontent.com/facebookresearch/flores/main/README.md]). Since the 9 December
  2026 migration it is the **primary** frequency source, under CC BY-SA 4.0
  (`docs/curriculum/frequency/kea.md`, judgement call 22) [M counted today]
- FineWeb-2 `kea_Latn`: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn
  (ODC-By 1.0; since the migration an internal, server-side cross-check) [M counted today]
- Wikipedia, "Cape Verdean Creole": https://en.wikipedia.org/wiki/Cape_Verdean_Creole [V,
  secondary, read today]
- Afrobarometer, "A oficialização do crioulo continua a não ser um tema consensual entre os
  cabo-verdianos" (26 February 2025):
  https://www.afrobarometer.org/articles/a-oficializacao-do-crioulo-continua-a-nao-ser-um-tema-consensual-entre-os-cabo-verdianos/
  [V read today]
- MMS-1b-all `kea` vocabulary: https://huggingface.co/facebook/mms-1b-all/resolve/main/vocabs/kea.txt
  [V read today]
- Council of Europe. *Common European Framework of Reference for Languages: Companion Volume.*
  Strasbourg, 2020 (via `can-do.md`).

---

## Completeness checklist

Added 9 December 2026 at the migration to `docs/languages/STANDARD.md` (§3.4). It replaces the
interim completeness table that was §1 of `docs/curriculum/notes/kea.md` (G1–G30, P1–P6, V1–V4,
R1–R4, S1–S3); every concept named there is carried into a row below. Every universal domain of
STANDARD §3.3 has a row. All 103 shared ids of `can-do.md` §2 are in the map, so there are no
`shared:` rows. `late:` marks the two domains whose first concept sits above the domain's latest
level. The domain assignments are the migration's own *(judgement)*; the reviewers saw the interim
table, not this block (`reviews/kea.md`, post-review changes).

```coverage
# key | concept ids | note
g-nominal-classification | no-inflection-kea, adjective-position-kea | No grammatical gender, noun class or classifiers [V-doc AP30 F40 in the map row]; the absence is taught in no-inflection-kea, the optional Portuguese-leaning feminine -a in adjective-position-kea
g-determiners-definiteness | no-definite-article, demonstratives-es-kel | No true definite article: bare nouns, kel/kes and un/uns [V AP30 F9, F28, F29 via the map]
g-number | plural-marking-kea | One optional plural marker per phrase, on the first word that can take it [V AP30 F22]
g-personal-reference | pronouns-kea, polite-address-nhu-nha | Short and stressed pronoun sets, topic a- forms; gendered polite nhu/nha
g-present-nonpast | bare-verb-reading-kea, imperfective-ta, progressive-sa-ta | No conjugation: bare state verbs are present, ta and sa ta mark actions
g-core-irregular-verbs | copula-e, ten-have-and-there-is, past-copula-forms, ser-and-serba | No conjugation classes; the only suppletion is in the copula (ê, éra, ser, sérba) [V AP30 F54]; ten/tene split permanent and momentary possession, not tense [V AP30 F77]
g-copula-existential | copula-e, copula-sta, ten-have-and-there-is | Two copulas plus subjectless ten for existence
g-possession | possessive-adjectives-kea, possessor-di, independent-possessives, ten-have-and-there-is | Possessed before possessor (thing di owner); ten for have
g-negation-basic | negation-ka, yes-no-answers-and-tags-kea | ka before the verb and markers, after ê
g-questions-basic | questions-kea, yes-no-answers-and-tags-kea, question-intonation | Yes/no by intonation alone; question words first
g-modification-basic | common-adjectives, adjective-position-kea | Adjectives mostly after the noun; agreement optional
g-space-basic | prepositions-kea, motion-to-and-from, directions-vocab | na, pa, di, ku; no preposition after go
g-modality-basic | modals-kre-pode-sabe | kre, pode, sabe, ten ki + bare verb
g-future-near | imperfective-ta, future-time-reference-kea | ta is non-past and covers plans at A1; future-time-reference-kea (A2) separates future readings
g-past-core | bare-verb-reading-kea, anterior-ba | Bare action verb = completed past; -ba for states and past-before-past
g-past-aspect | tam-combinations-kea, anterior-ba | ta + verb + -ba (habitual past), sa ta + verb + -ba (past progressive)
g-future-simple | future-time-reference-kea, modal-al | No separate future tense: ta with time words, sa ta for arrangements; conjectural ál [I]
g-object-reference | object-clitics-kea, double-object-verbs | Verb clitics -m, -(b)u, -l, -nu, -s; tonic forms for polite address and after -ba/-du/-da [V AP30 F17]
g-reflexive-middle | reflexive-kabesa | Possessive + kabésa; reciprocal with kunpanheru
g-imperative | imperative-and-prohibitive, hortative-nu-kea | Bare verb; ka + pronoun + verb for don't; nu + verb for let's [I]
g-comparison | comparatives-kea, superlative-and-equality-kea | más ... ki / di ki; superlative and equality frames [I]
g-adverbs | directions-vocab, comparatives-kea, frequency-and-adverbs | No adverb-forming suffix is described in the sources read [I]; place adverbs li/la at A1, degree mutu/dimás at A2, frequency adverbs and their positions at B1
g-time-relations | duration-and-ago-kea, completive-dja, progressive-sa-ta, time-clauses-kea | Since, ago, already, in progress
g-deixis | demonstratives-es-kel | es/kel/kes + noun + li/la
g-quantity | quantifiers-kea, numbers-time | No measure words or classifiers
g-relative-basic | relative-clauses-ki | late: relative-clauses-ki is B1; A2 meets subject relatives with ki as recognition chunks in reading items (map A2 placement note; review A9 kept the ids and levels)
g-necessity-obligation | modals-kre-pode-sabe, necessity-and-possibility-kea | ten ki at A1; meste, debe, talvês at B1 [I]
g-word-order-clauses | pronouns-kea, double-object-verbs, relative-clauses-ki, complement-ma, topic-marking-a | SVO with prepositions in main and subordinate clauses alike [V-doc map contrast notes, AP30 F1, F4]; markers and ka sit before the verb; fronting and topic pronouns in topic-marking-a. No separate word-order concept: the order is taught inside these
g-case-system | n/a | No case morphology on nouns [V-doc map row no-inflection-kea, AP30]; pronoun forms (short, stressed, clitic, tonic) are in g-personal-reference and g-object-reference
g-conditional-hypothesis | si-clauses-kea, counterfactual-kea | si with ta for real, éra or -ba for unreal conditions
g-mood-intro | purpose-clauses-pa, si-clauses-kea | No subjunctive mood [I; notes G23]: the first subjunctive-type triggers (want that, so that) take pa + new subject + bare verb; irrealis is carried by éra and -ba in conditions
g-mood-full | modal-al, counterfactual-kea, purpose-clauses-pa | No mood category [I]; optative and inferential ál, éra/-ba irrealis and pa clauses cover what a mood system does
g-anteriority-past | anterior-ba, tam-combinations-kea | -ba on action verbs = past before past
g-pronoun-system-extended | independent-possessives, demonstratives-es-kel, questions-kea | di + pronoun for mine and yours; demonstratives as pronouns; question words
g-relative-extended | relative-clauses-ki, advanced-relatives-kea | Resumptive pronouns in instrument relatives because prepositions cannot be stranded [V AP30 F94]; optional resumption in object relatives [V AP30 F93]
g-nonfinite-basic | modals-kre-pode-sabe, purpose-clauses-pa, verb-chains-kea | No infinitive morphology: bare verb after modals, pa + verb, verb chains
g-reported-speech-basic | reported-speech-kea, complement-ma | fla ma, purgunta si
g-negation-extended | negative-concord-kea | Negative words keep ka
g-passive | passive-du | -du passive, -da past passive
g-counterfactual-past | counterfactual-kea | éra and -ba in both clauses
g-reported-speech-full | reported-speech-kea, relaying-detailed-arguments | Reported questions with si and question words; tense-shift rules are not described in the sources read [I]
g-future-anteriority | time-clauses-kea, completive-dja | No future-perfect form is described in the sources read [I; verify with L12]; anteriority in the future is told with dja and time clauses
g-causative | causatives-and-labile-verbs-kea | faze and dexa + verb [I]
g-information-structure | focus-cleft-kea, topic-marking-a | ê + focus + ki; a- topic pronouns
g-nonfinite-advanced | passive-du, verb-chains-kea | The -du participle and verb chains are the only non-finite forms [I]
g-indefinites | indefinites-kea | algen, algun kusa, ningen + ka
g-literary-forms | literary-and-older-grammar-kea, stylistic-syntax-kea | late: no separate literary tenses are described for Kriolu [I]; older and literary forms (classic mornas, early prose, Brava and Fogo forms) are a C2 recognition-only concept because the texts that use them are C2 reading
g-sequence-of-tenses | tam-combinations-kea, reported-speech-kea, counterfactual-kea | No tense or mood agreement morphology [I]; relative anteriority with -ba across clauses
g-formal-syntax | formal-register, professional-writing-register, stylistic-syntax-kea | Formal Kriolu leans towards Portuguese syntax; rhetorical fronting at C2
g-aspectual-periphrases | progressive-sa-ta, completive-dja, tam-combinations-kea, verb-chains-kea | Aspect is carried by preverbal markers and verb chains
g-nominal-style | word-building, academic-lexicon, media-kriolu-register | Nominal style follows Portuguese in formal writing and media [I]
p-segmental-inventory | vowels-kea, nasal-vowels-kea, tx-dj-x-j-sounds, syllabic-n-and-prenasals | Full notes in phonology/kea.md
p-sound-spelling | alupec-spelling, portuguese-style-spelling, typing-alupec-accents, alupec-careful-writing | ALUPEC display; Portuguese-style spelling recognised
p-alphabet-script | alphabet-and-spelling-aloud, alupec-spelling | Latin script; ALUPEC digraphs tx, dj, nh, lh
p-prosody-word | stress-kea | No tone [V AP30 F120]; lexical stress
p-intonation | question-intonation, focus-and-emphasis-prosody, expressive-intonation, prosody-for-precision | Final rise for yes/no questions [V AP30 F103]
p-connected-speech | connected-speech-kea, final-vowels-and-rhythm | k'el, p'el, k'ál; clitics fuse
p-varieties | sao-vicente-sounds, regional-accents | São Vicente from B1, the other islands at C2
r-address-system | polite-address-nhu-nha, titles-and-kin-address, greetings-politeness | Gendered polite nhu/nha, bu among peers
r-spoken-vs-written | kriolu-and-portuguese, informal-messages, formal-register | Portuguese is the written default; chat spelling
r-register-levels | formal-register, portuguese-continuum, register-switching | Everyday, formal and Portuguese-leaning Kriolu
r-informal-and-youth | informal-messages, diaspora-code-switching, strong-language-awareness | Chat style, diaspora insertions, strong language
v-variety-and-borrowing | portuguese-continuum, diaspora-code-switching, sao-vicente-variety, technology-internet-vocab | Portuguese, English and French loans; island vocabulary
v-confusable-verbs | copula-sta, ten-have-and-there-is, modals-kre-pode-sabe, false-friends | The pairs the sources describe are ê vs sta, ten vs tene and sabe (know how); a know/know-a-person pair is not described in the sources read [I]
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, institutional-and-diplomatic-register | Forms and offices are in Portuguese; institutional Kriolu is a register still being built
specific | y-versus-ku, concessive-clauses-kea, reference-and-ellipsis-kea, experiencer-expressions | Kriolu grammar with no universal domain: clause vs noun 'and', concessive connectors [I], reference tracking, experiencer frames with ten and sta ku
specific | discourse-particles-kea, reduplication-kea | Particles (nton, vocative ó) and doubled words for intensity
specific | diaspora-and-emigration-vocab, festivals-and-religion-vocab-kea, song-lyric-lexicon | Culture-bound vocabulary: emigration, festivals and religion, lyric lexicon (recognition only)
specific | batuku-and-finason-register, diglossia-in-practice-kea | Sung and improvised batuku and finason speech (recognition only); Kriolu-Portuguese-English diglossia
```

---

## Implementation list

One ```concepts block per level, in the seven-field format of `can-do.md` §4. Ids are permanent
once content uses them. Shared communicative ids follow `can-do.md` §2; all grammar and
pronunciation ids are Kriolu-specific. This map is a per-language bundle loaded by language code
`kea`, not part of the French `ConceptTaxonomy.swift`. Recognition-only concepts end their
description with "Recognition only."

### A1 (51 concepts)

```concepts
no-inflection-kea | Words that do not change form | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Verbs take no person endings and nouns no case; time and aspect are mostly separate words before the verb, and plural and feminine endings are optional
pronouns-kea | Subject pronouns, short and stressed | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | Short subject forms before the verb (N, bu, e or el, nu, nhos, es) and stressed forms used alone or for contrast (mi, bo, el, nos, nhos, es), often with a- to mark the topic (ami, abo); no gender in the third person
object-clitics-kea | Object pronouns attached to the verb | grammar | A1 | pronouns-kea | cando.a1.grammar, cando.a1.listening | Object forms attached to the verb: -m (me), -bu or -u (you), -l (him, her, it), -nu (us), -s (them); they also serve as indirect objects. Polite you and you-plural have no clitic: the tonic -nho, -nha, -nhos follow the verb. After a verb ending in -ba, -du or -da no clitic is used: the tonic pronoun follows instead
bare-verb-reading-kea | The bare verb: past for actions, present for states | grammar | A1 | no-inflection-kea | cando.a1.grammar, cando.a1.listening | With no marker an action verb reads as completed past and a state verb (know, want, have, like) as present; time words settle the rest
imperfective-ta | ta for habits and the future | grammar | A1 | bare-verb-reading-kea | cando.a1.grammar, cando.a1.speaking | ta before the verb for what usually happens and for what will happen; the most frequent grammar word in text
progressive-sa-ta | sa ta for actions in progress | grammar | A1 | imperfective-ta | cando.a1.grammar, cando.a1.speaking | sa ta before the verb for what is happening now; sa is always followed by ta; São Vicente says ti ta
copula-e | ê: what or who something is | grammar | A1 | pronouns-kea | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | ê links a subject to a noun or a classifying adjective; its negative is ê ka, the one place where ka follows
copula-sta | sta: where something is and how it is now | grammar | A1 | copula-e | cando.a1.grammar, cando.a1.speaking | sta for location and for temporary states and feelings, as Portuguese estar against ser
negation-ka | Negation with ka | grammar | A1 | pronouns-kea | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | ka before the verb (ka + verb) and before every marker (ka + ta, ka + sa ta), except after ê (ê ka)
ten-have-and-there-is | ten: have, and there is | grammar | A1 | pronouns-kea, negation-ka | cando.a1.grammar, cando.a1.speaking | ten for lasting possession and, with no subject, for what exists; tene for having something with you right now
questions-kea | Questions and question words | grammar | A1 | no-inflection-kea | cando.a1.grammar, cando.a1.interaction | Yes/no questions by intonation alone; question words come first, often followed by ki: kusê (what), kal (which), kenha or ken (who), undi (where), modi or mó (how), ki ténpu or ki óra (when), pamodi (why), kantu (how much)
yes-no-answers-and-tags-kea | Yes, no and tags | grammar | A1 | questions-kea, negation-ka | cando.a1.interaction, cando.a1.grammar | Answering yes and no, short answers that repeat the verb or marker, and confirmation tags at the end of a statement; forms to verify
no-definite-article | Bare nouns, kel and un | grammar | A1 | no-inflection-kea | cando.a1.grammar, cando.a1.reading | There is no true definite article: a bare noun can be definite or generic; kel (plural kes) before the noun gives 'that, the'; un (plural uns) is 'a, one'
plural-marking-kea | Plural -s, only when needed | grammar | A1 | no-definite-article | cando.a1.grammar, cando.a1.reading | -s after a vowel and -is after a consonant, used only when plurality is not clear from context, and normally once per phrase, on the first word that can take it (kes, a plural possessive such as nhas, or an adjective before the noun)
possessive-adjectives-kea | My, your, his: nha, bu, si | grammar | A1 | pronouns-kea | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | Possessives before the noun: nha (my), bu (your), si (his, her), nos (our), nhos (your, plural), ses (their); bu is also the 'you' subject form. With several things owned the possessive carries the plural (nhas). Polite 'your' has no possessive before the noun: di nho or di nha follows the noun
possessor-di | Peter's house: di, -l or nothing | grammar | A1 | possessive-adjectives-kea | cando.a1.grammar, cando.a1.reading | The thing owned comes first: thing di owner, thing-l owner, or the two side by side; São Vicente always needs d'
prepositions-kea | Basic prepositions | grammar | A1 | no-inflection-kea | cando.a1.grammar, cando.a1.speaking | na (in, at, on), pa (to, for), di (of, from), ku (with, and between nouns), riba (on top of), dentu (inside); going to a named place often needs none
imperative-and-prohibitive | Commands and don't | grammar | A1 | negation-ka, pronouns-kea | cando.a1.grammar, cando.a1.listening, cando.a1.mediation | The bare verb as a command; ka plus the subject pronoun plus the verb for don't; nhu or nha in polite commands; used to follow and pass on simple instructions
modals-kre-pode-sabe | Want, can, know how, have to | grammar | A1 | no-inflection-kea | cando.a1.grammar, cando.a1.interaction | kre (want), pode (can, may), sabe (know how to) and ten ki (have to), each followed by the bare verb
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Core words for people, things and daily life; most are Portuguese in origin but differ in form and often in meaning, with a smaller layer of West African origin
numbers-time | Numbers, prices and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Numbers, prices in escudos, clock times and dates; ordinals only up to about five, then the cardinal number
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Family and extended kin, and kin words used as respectful address
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Everyday Cape Verdean food and drink: katxupa, beans, maize, cassava, fish, grogu
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | The house, the yard and everyday objects
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colour terms; green and blue are distinct words
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and saying where it hurts; hand and arm are different words, one word covers finger and toe
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Clothes, shoes and the panu cloth of tradition
weather-vocab | Weather | vocabulary | A1 | days-months-seasons | cando.a1.vocabulary, cando.a1.listening | Sun, wind, heat and rain; rain is a verb (it rains) and the rains are awaited and celebrated
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Town and country: market, square, church, school, health centre, port, airport
directions-vocab | Directions | vocabulary | A1 | prepositions-kea | cando.a1.vocabulary, cando.a1.listening | Asking and giving simple directions: here, there, up, down, near and far
jobs-vocab | Jobs | vocabulary | A1 | copula-e | cando.a1.vocabulary, cando.a1.speaking | Naming common jobs with ê, including agent nouns in -dor and -dera
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.writing | Days, months, dates, and the dry season and the rainy season in place of four seasons
common-adjectives | Common adjectives | vocabulary | A1 | copula-e | cando.a1.vocabulary, cando.a1.speaking | The most frequent describing words, mostly after the noun; small is pikinóti or pikininu in everyday speech
common-verbs | Common verbs | vocabulary | A1 | no-inflection-kea | cando.a1.vocabulary, cando.a1.speaking | The most frequent verbs, each with one form: go, come, say, see, do, eat, hear, call, stay, want, know
vowels-kea | The oral vowels | pronunciation | A1 | - | cando.a1.phonology | Seven oral vowels with open and closed e and o, and open against closed a, which separates words (sabe against sábi); four vowel heights; the accent glyph does not always show vowel quality
nasal-vowels-kea | Nasal vowels | pronunciation | A1 | vowels-kea | cando.a1.phonology, cando.a1.reading | Nasal vowels are prominent and written vowel plus n in ALUPEC (ténpu, nunka)
tx-dj-x-j-sounds | tx, dj, x, j, nh and lh | pronunciation | A1 | vowels-kea | cando.a1.phonology, cando.a1.reading | The ALUPEC letters for the sounds of church (tx), judge (dj), shoe (x), measure (j), the palatal nasal (nh) and palatal l (lh)
syllabic-n-and-prenasals | Syllabic N and prenasal sounds | pronunciation | A1 | vowels-kea | cando.a1.phonology | N (I) is a syllable of its own before the verb, and Santiago has prenasalised onsets (ng, nd, mb) that São Vicente lacks
alupec-spelling | ALUPEC spelling | pronunciation | A1 | vowels-kea, nasal-vowels-kea, tx-dj-x-j-sounds | cando.a1.phonology, cando.a1.writing, cando.a1.reading | The official alphabet: one letter per sound, k for the k sound, s and z, x and j, tx and dj, nh and lh, no h, no c, ç or qu; stress accents where the dictionary marks them; Okiri's display spelling
portuguese-style-spelling | Portuguese-style spellings | pronunciation | A1 | alupec-spelling | cando.a1.reading | Reading the Portuguese-style and chat spellings common in lyrics, social media and older texts (que, tem, um, tch, ch); accepted in answers, never required. Recognition only.
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | alupec-spelling | cando.a1.phonology, cando.a1.writing | Letter names and the ALUPEC digraphs needed to spell a name, a street or a number aloud
question-intonation | Question intonation | pronunciation | A1 | questions-kea | cando.a1.phonology, cando.a1.interaction | The final rise that alone turns a statement into a yes/no question
typing-alupec-accents | Typing Kriolu | pronunciation | A1 | alupec-spelling | cando.a1.writing, cando.a1.online | Typing the accented vowels by long-press or a Portuguese layout and hyphenated clitics; the grader accepts unaccented and Portuguese-style input
introducing-yourself | Introducing yourself | phrasing | A1 | copula-e, pronouns-kea, greetings-politeness, copula-sta, prepositions-kea | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, age, island and town of origin, where you live, what you do and which languages you speak
likes-and-dislikes | Likes and dislikes | phrasing | A1 | negation-ka, prepositions-kea | cando.a1.speaking, cando.a1.online | Saying what you like or dislike with gosta di, and what is nice (sábi)
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, questions-kea, modals-kre-pode-sabe, greetings-politeness, polite-address-nhu-nha | cando.a1.interaction, cando.a1.listening | Buying at a market or shop, asking a price and taking a minibus (aluguer or hiace) or a taxi
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post, greeting or reaction in a group chat; forms are usually in Portuguese
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, imperative-and-prohibitive | cando.a1.mediation, cando.a1.listening | Passing on a name, time, price or place from a sign (often in Portuguese) or another person, in Kriolu
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening, cando.a1.speaking | Greetings by time of day, asking after health and family, thanks, leave-taking, the vocative ó, and greeting elders first
kriolu-and-portuguese | Kriolu, Portuguese and who uses which | register | A1 | - | cando.a1.mediation, cando.a1.reading | Kriolu is the everyday first language of virtually all Cape Verdeans; Portuguese is the only official language and the language of school, forms and most writing; making Kriolu official is debated
polite-address-nhu-nha | Polite you: nhu and nha | register | A1 | pronouns-kea | cando.a1.interaction, cando.a1.speaking | Polite singular you that marks the addressee's sex: nhu (tonic nho) to a man, nha to a woman; bu among peers and to children; nhos for any group; São Vicente uses bosê. As object the tonic -nho, -nha, -nhos follow the verb, and polite 'your' is di nho or di nha after the noun
```

### A2 (37 concepts)

```concepts
anterior-ba | -ba: the earlier past | grammar | A2 | bare-verb-reading-kea | cando.a2.grammar, cando.a2.speaking | -ba attached to the verb for the past of states (had, wanted, knew) and for a past before another past with actions
tam-combinations-kea | Used to and was doing: ta ...ba, sa ta ...ba | grammar | A2 | anterior-ba, progressive-sa-ta | cando.a2.grammar, cando.a2.speaking | ta with -ba for past habits and would, sa ta with -ba for an action in progress in the past; markers stack in the fixed order ál, sa, ta before the verb, with -ba on the verb
completive-dja | dja: already | grammar | A2 | bare-verb-reading-kea | cando.a2.grammar, cando.a2.listening | dja before the verb or phrase for something already done or a state now reached
past-copula-forms | Was and had: éra, stába, tenba | grammar | A2 | copula-e, copula-sta, anterior-ba | cando.a2.grammar, cando.a2.speaking | The past of ê is éra; sta and ten take -ba; after a marker or a preposition ê becomes ser
negative-concord-kea | Nothing, nobody, never | grammar | A2 | negation-ka | cando.a2.grammar, cando.a2.speaking | Negative words keep ka: nothing, nobody, never and not even all go with ka before the verb
double-object-verbs | Giving someone something | grammar | A2 | object-clitics-kea | cando.a2.grammar, cando.a2.speaking | The recipient comes straight after the verb and before the thing, with no preposition
adjective-position-kea | Where adjectives go | grammar | A2 | common-adjectives | cando.a2.grammar, cando.a2.writing | Most adjectives follow the noun, a few frequent ones can precede it with a change of nuance; the feminine -a for a woman is optional and Portuguese-leaning
comparatives-kea | More than: más and ki | grammar | A2 | common-adjectives | cando.a2.grammar, cando.a2.speaking | más before the adjective or adverb and ki or di ki for than; mutu (very) before, dimás (too, extremely) after
demonstratives-es-kel | This and that: es, kel, li, la | grammar | A2 | no-definite-article | cando.a2.grammar, cando.a2.speaking | es (this, near me) and kel or kes (this, that), sharpened by li (here) or la (there) after the noun; the same forms stand alone as pronouns
independent-possessives | Mine and yours: di meu, di bo | grammar | A2 | possessive-adjectives-kea, possessor-di | cando.a2.grammar, cando.a2.speaking | di followed by a pronoun form for mine, yours and the rest: di meu, di bo, di nho, di nha, di sel, di nos, di nhos, di ses
motion-to-and-from | Going to, coming from | grammar | A2 | prepositions-kea | cando.a2.grammar, cando.a2.listening | Go (bá, bai) often takes no preposition before a place; come and return always take di before the place of origin
time-clauses-kea | When, while, after | grammar | A2 | anterior-ba | cando.a2.grammar, cando.a2.speaking | kántu and óra ki (when), inkuántu (while), antis di (before), dipôs di (after)
quantifiers-kea | Much, all, some, each | grammar | A2 | everyday-vocab | cando.a2.grammar, cando.a2.vocabulary | txeu (much, many; after the noun or the verb), tudu (all), algun (some), kada (each), poku (little)
y-versus-ku | And: y for clauses, ku for nouns | grammar | A2 | prepositions-kea | cando.a2.grammar, cando.a2.writing | y joins clauses while ku (with) joins nouns and pronouns
reflexive-kabesa | Myself, each other | grammar | A2 | possessive-adjectives-kea | cando.a2.grammar, cando.a2.speaking | Reflexive with a possessive plus kabésa (head), and reciprocal with kunpanheru (companion)
future-time-reference-kea | Talking about the future | grammar | A2 | imperfective-ta, progressive-sa-ta, days-months-seasons | cando.a2.grammar, cando.a2.speaking | ta with a time word for the future, sa ta for something already arranged, kre or bai with a verb for intention, and ál for a conjectural 'surely will'; readings to verify
hortative-nu-kea | Let's | grammar | A2 | imperative-and-prohibitive, modals-kre-pode-sabe | cando.a2.interaction, cando.a2.grammar | nu (we) with the bare verb for suggestions, and polite suggestions with pode; form to verify
superlative-and-equality-kea | The most, as ... as | grammar | A2 | comparatives-kea | cando.a2.grammar, cando.a2.speaking | The most with kel más or más ... di tudu, and as ... as or like with sima and tantu ... sima; forms to verify
duration-and-ago-kea | How long and how long ago | grammar | A2 | numbers-time, completive-dja, ten-have-and-there-is | cando.a2.grammar, cando.a2.speaking | desdi (since), dja with ten for duration so far, and the ago construction; forms to verify
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary, cando.a2.interaction | Shops, markets, prices, escudos and euros, and sending and receiving money
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary, cando.a2.listening | Boats and planes between islands, minibuses, and travel to Lisbon, Boston and Paris
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary, cando.a2.interaction | Illness, pain, the health centre and medicine
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary, cando.a2.speaking | Waking, work, meals, fetching water, school and evenings
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary, cando.a2.speaking | Football, music, dance, the beach and festivals
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary, cando.a2.speaking, cando.a2.writing | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | copula-sta | cando.a2.vocabulary, cando.a2.speaking | Feelings and moods, including the longing of sodadi
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary, cando.a2.reading | Islands, sea, mountains, drought and farm animals
stress-kea | Word stress | pronunciation | A2 | vowels-kea | cando.a2.phonology | Where stress falls (by default next-to-last for vowel-final words, last for consonant- or nasal-final words) and how the accented letters of careful ALUPEC writing mark it; open and closed vowels can separate words
connected-speech-kea | Short forms in fast speech | pronunciation | A2 | stress-kea | cando.a2.phonology, cando.a2.listening | Contractions heard everywhere: ki el becomes k'el, pa el becomes p'el, ka ál becomes k'ál, and clitics attach to verbs
everyday-connectors | Everyday connectors | phrasing | A2 | y-versus-ku | cando.a2.writing, cando.a2.speaking | And, but, so, because and then
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | imperfective-ta, polite-requests, future-time-reference-kea, hortative-nu-kea | cando.a2.interaction, cando.a2.online | Inviting, accepting, refusing and arranging when and where to meet
online-transactions | Online transactions | phrasing | A2 | everyday-transactions | cando.a2.online | Simple online purchases, top-ups and bookings, usually in Portuguese with Kriolu chat around them
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short message, notice or announcement
group-task-language | Group task language | phrasing | A2 | modals-kre-pode-sabe, hortative-nu-kea | cando.a2.mediation, cando.a2.interaction | Asking what others think and making suggestions in a simple shared task
polite-requests | Polite requests | register | A2 | polite-address-nhu-nha, modals-kre-pode-sabe | cando.a2.interaction, cando.a2.writing | Asking politely with nhu or nha and please, and softening with pode
informal-messages | Informal messages | register | A2 | simple-online-posts | cando.a2.writing, cando.a2.online | Chat style: dropped vowels, k for ki, n for N, numbers for words and mixed spellings, read and written
titles-and-kin-address | Titles and kin terms in address | register | A2 | polite-address-nhu-nha, family-vocab | cando.a2.interaction, cando.a2.listening | nhu and nha as titles before names and roles, tia and tiu for elders, and the older nhára heard in the interior
```

### B1 (37 concepts)

```concepts
relative-clauses-ki | Relative clauses with ki | grammar | B1 | no-definite-article | cando.b1.grammar, cando.b1.writing | ki after the noun, with a gap for subjects and usually for objects; a pronoun can repeat the noun inside the clause
complement-ma | That after say, think, know: ma | grammar | B1 | questions-kea | cando.b1.grammar, cando.b1.speaking | ma (also kuma, kumâ) after verbs of saying, thinking, knowing and perception; ki in other clauses
purpose-clauses-pa | pa: so that, in order to | grammar | B1 | modals-kre-pode-sabe | cando.b1.grammar, cando.b1.speaking | pa before a verb for purpose, and pa with a new subject after want and similar verbs
si-clauses-kea | If-clauses | grammar | B1 | anterior-ba | cando.b1.grammar, cando.b1.speaking | si with ta for real conditions, and si with éra or -ba for unreal ones (developed at B2)
passive-du | Passive with -du | grammar | B1 | anterior-ba | cando.b1.grammar, cando.b1.reading | -du on the verb makes a passive, often with no agent; -da is the past passive
focus-cleft-kea | It was X who: ê ... ki | grammar | B1 | copula-e, relative-clauses-ki | cando.b1.grammar, cando.b1.speaking | ê plus the focused phrase plus ki; ê is often dropped, and question words take ki the same way
reported-speech-kea | Reporting what people said | grammar | B1 | complement-ma | cando.b1.grammar, cando.b1.mediation | fla ma, purgunta si and pronoun shifts when retelling
verb-chains-kea | Verb sequences | grammar | B1 | imperfective-ta | cando.b1.grammar, cando.b1.speaking | Verbs in a row for one event: go out selling, go and sell, take and put; aspect can change inside the chain
indefinites-kea | Someone, something, everyone | grammar | B1 | quantifiers-kea | cando.b1.grammar, cando.b1.speaking | algen (someone, a person, one), algun kusa (something), tudu algen (everyone), ningen and nada with ka
experiencer-expressions | Fear, pain and liking | grammar | B1 | ten-have-and-there-is | cando.b1.grammar, cando.b1.speaking | Having fear (ten médu, sta ku médu), a headache (ten dór di kabésa) and liking (gosta di); the body part can be the subject
frequency-and-adverbs | Often, always, still | grammar | B1 | quantifiers-kea | cando.b1.grammar, cando.b1.writing | txeu bes (often), sénpri (always), inda (still, yet) and their positions at the start, end or around the verb
necessity-and-possibility-kea | Need, must, should, maybe | grammar | B1 | modals-kre-pode-sabe | cando.b1.grammar, cando.b1.speaking | meste (need), ten ki (have to), debe (should, Portuguese-leaning) and talvês (maybe), each with the bare verb; forms to verify
causatives-and-labile-verbs-kea | Make, let, and verbs with or without an object | grammar | B1 | verb-chains-kea, double-object-verbs | cando.b1.grammar, cando.b1.speaking | Making and letting someone do something with faze and dexa plus a verb, and verbs used both with and without an object where English changes the form; forms to verify
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary, cando.b1.speaking | Jobs, school, university, exams and working abroad
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.online | Phones, apps, posts and calls abroad; mostly Portuguese and English loans
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary, cando.b1.reading | Renting, building a house over years with money from abroad, and rooms
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.reading | Documents, offices, appointments and forms, which are in Portuguese
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | Words that look Portuguese, French or English but mean something else (kása is also 'marry'), keyed to the learner's native language, including words harmless in Portuguese, Spanish or French but rude in Kriolu and the reverse (recognition)
diaspora-and-emigration-vocab | Emigration and the diaspora | vocabulary | B1 | travel-transport-vocab | cando.b1.vocabulary, cando.b1.listening | Emigration, return, remittances, packages from abroad and the places of the diaspora (Merka for the United States, Lisbon, Rotterdam, Paris)
festivals-and-religion-vocab-kea | Religion and festivals | vocabulary | B1 | days-months-seasons | cando.b1.vocabulary, cando.b1.listening | Catholic practice, saints' days and the June festivals, tabanka, baptism, weddings, wakes and mourning customs
final-vowels-and-rhythm | Santiago rhythm and final vowels | pronunciation | B1 | stress-kea | cando.b1.phonology, cando.b1.listening | Santiago speech keeps unstressed final vowels and has its own rhythm, against the vowel-dropping northern varieties
sao-vicente-sounds | How São Vicente sounds | pronunciation | B1 | final-vowels-and-rhythm | cando.b1.listening, cando.b1.phonology | Unstressed vowels dropped, complex final consonant clusters and no prenasalised onsets in São Vicente speech. Recognition only.
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction, cando.b1.listening | Fillers, hesitation words and back-channel responses
idioms | Common idioms | phrasing | B1 | - | cando.b1.vocabulary, cando.b1.listening | Frequent fixed expressions, many built on body parts (water of the eye for tears)
sequencing-a-story | Telling a story in order | phrasing | B1 | anterior-ba, time-clauses-kea | cando.b1.speaking, cando.b1.writing | Narrating with time words, -ba for background and the bare verb for events, as in the folk tales
expressing-opinion | Expressing an opinion | phrasing | B1 | complement-ma | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with simple reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | Because, since, so and that is why
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and asking for it to be fixed
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | imperfective-ta, purpose-clauses-pa, future-time-reference-kea | cando.b1.speaking | Wishes, plans, going abroad, coming back and what you would like to do
online-comments-and-replies | Online comments and replies | phrasing | B1 | expressing-opinion | cando.b1.online | Commenting on posts and videos and replying, and asking for clarification online
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Summarising a short article or message in Kriolu, including one read in Portuguese or English
checking-understanding | Checking understanding | phrasing | B1 | questions-kea, yes-no-answers-and-tags-kea | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for confirmation and checking a detail
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-kea | cando.b1.mediation | Relaying between two people, such as a grandmother on Santiago and a grandchild raised in Boston or Lisbon
formal-register | Formal Kriolu | register | B1 | titles-and-kin-address | cando.b1.interaction, cando.b1.writing | The careful, Portuguese-leaning Kriolu of meetings, radio, church and speeches, against everyday speech; recognising both and using the first politely
sao-vicente-variety | São Vicente Kriolu | register | B1 | bare-verb-reading-kea, progressive-sa-ta | cando.b1.listening | Recognising the northern variety of Mindelo and much of the diaspora: ta for present, tá and táva for past, ti ta for progressive, bosê, bzot, uk for what. Recognition only.
portuguese-continuum | Portuguese-leaning Kriolu | register | B1 | kriolu-and-portuguese | cando.b1.listening, cando.b1.reading | Recognising the Portuguese-influenced end of the continuum heard in town, media and writing (foi, tinha, pode, ser, feminine agreement), accepted in answers
diaspora-code-switching | English and French inside Kriolu | register | B1 | kriolu-and-portuguese | cando.b1.listening, cando.b1.reading | English insertions in American diaspora speech and French ones in France and Luxembourg, as natural usage
```

### B2 (27 concepts)

```concepts
modal-al | ál: wishes and strong guesses | grammar | B2 | imperfective-ta | cando.b2.grammar, cando.b2.reading | ál before the verb for wishes and blessings and for strong inference (must have, surely), also with ka for shouldn't; it comes first when markers stack (ál sa ta); a conjectural future reading is to verify
counterfactual-kea | Would have, if it had been | grammar | B2 | si-clauses-kea, tam-combinations-kea | cando.b2.grammar, cando.b2.writing | Unreal conditions with éra and -ba in both clauses
topic-marking-a | Topic pronouns and dislocation | grammar | B2 | pronouns-kea, focus-cleft-kea | cando.b2.grammar, cando.b2.speaking | Stressed pronouns with a- placed first as the topic, with the short form repeated (Ami, N ...), and nouns moved to the front or end
concessive-clauses-kea | Even if, although | grammar | B2 | si-clauses-kea | cando.b2.grammar, cando.b2.writing | Even if, although and despite in speech and writing
advanced-relatives-kea | Relatives with repeated pronouns | grammar | B2 | relative-clauses-ki | cando.b2.grammar, cando.b2.reading | Relatives on indirect objects and instruments, which keep a pronoun inside the clause because prepositions cannot be stranded
ser-and-serba | ser and sérba | grammar | B2 | past-copula-forms | cando.b2.grammar, cando.b2.speaking | The forms of ê after markers, verbs and prepositions (ser) and their past (sérba)
reference-and-ellipsis-kea | Reference and ellipsis across sentences | grammar | B2 | advanced-relatives-kea, topic-marking-a | cando.b2.grammar, cando.b2.writing | Keeping track of people and things across sentences: short pronouns and clitics, kel for what was just mentioned, dropped objects in short answers, and repeated pronouns
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.listening | Radio, television and online news vocabulary, much of it shared with Portuguese
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Government, elections, migration, independence history and the language question
business-and-economy-vocab | Business and economy | vocabulary | B2 | - | cando.b2.vocabulary | Tourism, trade, remittances, prices and small business
science-environment-vocab | Science and the environment | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Drought, desertification, the sea, volcanoes (Fogo) and climate
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.listening | Music genres (morna, koladera, funaná, batuku, tabanka), dance, literature and festivals
word-building | Word building | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary, cando.b2.writing | Diminutive -inhu, agent -dor and -dera, participles in -du, and compounds
focus-and-emphasis-prosody | Prosody for focus and emphasis | pronunciation | B2 | stress-kea | cando.b2.phonology | Pitch and stress on focused words, alongside clefts and topic pronouns
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Moreover, however, therefore and on the other hand
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-clauses-kea | cando.b2.speaking, cando.b2.writing | Conceding a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, giving the floor and developing others' ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | modal-al, necessity-and-possibility-kea, complement-ma | cando.b2.speaking, cando.b2.interaction | Softening claims and marking uncertainty
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking to others' contributions and handling misunderstandings in group chats
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction, cando.b2.online | Disagreeing without giving offence, especially with elders
reformulating | Reformulating | phrasing | B2 | - | cando.b2.speaking, cando.b2.mediation | Saying it another way and clarifying
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on detailed arguments from texts in Kriolu, Portuguese or English
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding an argument
verb-noun-collocations | Collocations | phrasing | B2 | common-verbs | cando.b2.vocabulary, cando.b2.writing | Fixed verb plus noun combinations, many with faze, da, toma and ten
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Letters, reports and emails in Kriolu, and knowing when the reader expects Portuguese
alupec-careful-writing | Writing ALUPEC carefully | register | B2 | alupec-spelling | cando.b2.writing, cando.b2.reading | Word division, hyphenated clitics (kunpanha-m), accents and consistent spelling in careful writing, and the main alternative spellings readers will meet
media-kriolu-register | Media Kriolu | register | B2 | portuguese-continuum | cando.b2.listening, cando.b2.reading | The Kriolu of radio talk, interviews and Kriolu-language columns, with Portuguese terms and calques
```

### C1 (22 concepts)

```concepts
discourse-particles-kea | Discourse particles | grammar | C1 | spoken-fillers | cando.c1.grammar, cando.c1.interaction | Particles for insistence, softening, surprise and shared knowledge, and the vocative ó
reduplication-kea | Reduplication | grammar | C1 | common-adjectives | cando.c1.grammar, cando.c1.listening | Doubled words for intensity, repetition and sound pictures
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic and technical terms in Kriolu, a register still being built
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening, cando.c1.mediation | Proverbs and the folk-tale world of Nhu Lobu and Xibinhu, Cabral, the famines, emigration and the songs everyone knows
synonym-precision | Synonym precision | vocabulary | C1 | - | cando.c1.vocabulary, cando.c1.writing | Choosing between near synonyms, Portuguese-like and older Kriolu words
song-lyric-lexicon | Song lyric vocabulary | vocabulary | C1 | arts-culture-vocab | cando.c1.listening, cando.c1.vocabulary | The vocabulary of morna, koladera, funaná and batuku lyrics: longing, the sea, departure, love and the land, including older and island-specific words. Recognition only.
expressive-intonation | Expressive intonation | pronunciation | C1 | focus-and-emphasis-prosody | cando.c1.phonology | Intonation for irony, surprise and emotion
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and rebutting in an extended debate
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining Cape Verdean references and proverbs to outsiders, and outside references to Cape Verdeans
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Using idioms and colloquial language naturally
irony-and-understatement | Irony and understatement | phrasing | C1 | - | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions, summarising and weighing views
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story well, in the style of the stória told at night
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining sources, often in Portuguese and English, into a Kriolu text
wordplay-and-humour | Wordplay and humour | phrasing | C1 | - | cando.c1.listening, cando.c1.interaction | Puns, teasing and the humour of comedy sketches
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, reference-and-ellipsis-kea | cando.c1.writing | Cohesion across paragraphs in long written Kriolu
register-switching | Register switching | register | C1 | formal-register | cando.c1.speaking, cando.c1.interaction | Moving between everyday, formal and Portuguese-leaning Kriolu as the situation demands
online-tone-and-register | Online tone and register | register | C1 | informal-messages | cando.c1.online | Adapting tone and register in online exchanges
strong-language-awareness | Strong language | register | C1 | - | cando.c1.listening | Recognising insults, swearing and their force, without having to use them
literary-and-journalistic-register | Literary and journalistic register | register | C1 | media-kriolu-register | cando.c1.reading | The style of Kriolu poetry, prose, columns and opinion pieces
batuku-and-finason-register | Batuku and finason | register | C1 | song-lyric-lexicon | cando.c1.listening, cando.c1.mediation | The sung and improvised speech of batuku and finason, with its proverbs, commentary and call and response. Recognition only.
diglossia-in-practice-kea | Kriolu and Portuguese in practice | register | C1 | portuguese-continuum, register-switching | cando.c1.mediation, cando.c1.interaction | When Kriolu, Portuguese or English is expected or marked, and what a switch signals about distance, status and belonging
```

### C2 (16 concepts)

```concepts
stylistic-syntax-kea | Stylistic syntax | grammar | C2 | topic-marking-a, focus-cleft-kea | cando.c2.grammar, cando.c2.writing | Fronting, clefts and topic pronouns used for rhetorical effect in speeches, sermons and literature
literary-and-older-grammar-kea | Older and literary grammar | grammar | C2 | stylistic-syntax-kea, sao-vicente-variety | cando.c2.reading, cando.c2.grammar | Grammar of older and literary Kriolu: forms in classic mornas, poetry and early prose, Brava and Fogo forms, and Portuguese-leaning literary syntax. Recognition only.
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near synonyms, and of Portuguese-like against older words
rare-and-literary-lexicon | Rare and literary vocabulary | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Literary vocabulary of writers such as Eugénio Tavares, Sérgio Frusoni and Kaká Barboza, and rural and archaic words
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Full prosodic control for fine shades of meaning
regional-accents | Regional accents | pronunciation | C2 | sao-vicente-sounds | cando.c2.phonology, cando.c2.listening | Understanding Fogo, Brava, Maio, Santo Antão, São Nicolau, Boa Vista and Sal speech, rural Santiago, and diaspora accents at speed
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.reading, cando.c2.listening | Allusion and wordplay in literature, songs and political satire
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding a discussion towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | literary-and-journalistic-register | cando.c2.mediation, cando.c2.reading | Explaining slant, register, irony and understatement in a text
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.interaction | Precise modification of claims
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of Kriolu genres: speeches, sermons, reviews, morna lyrics
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Handling heated online exchanges with tact, including island and language arguments
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | - | cando.c2.interaction, cando.c2.speaking | Restructuring smoothly around a difficulty
social-meaning-of-variation | Social meaning of variation | register | C2 | diglossia-in-practice-kea, sao-vicente-variety | cando.c2.mediation, cando.c2.phonology | What island accents, Portuguese-leaning forms and diaspora English signal socially, and the Badiu and Sampadjudu identities
institutional-and-diplomatic-register | Institutional register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Institutional and diplomatic language in Kriolu, a register still being built
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation | Mediating between Cape Verdeans on the islands, the diaspora and outsiders
```
