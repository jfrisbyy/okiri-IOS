# Dutch (`nl`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/nl.md`, `notes/nl.md`, `phonology/nl.md`, `frequency/nl.md` and `reviews/nl.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/nl.md` (216 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Dutch launches at **full launch level**, with no beta label
and content as immersive as French or Spanish (mapping round 3). This brief takes that as given
and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V, secondary]** checked only through a search result or secondary source.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Dutch is the best-served language in round 3 for speech and text, and it is already wired
into Okiri's speaking engine. The work is curation, the Netherlands–Flanders balance, and the
licences of the best Dutch corpora.**

**Speech vendors:**
- **Captions:** ElevenLabs Scribe lists Dutch (`nld`) in its **"Excellent" bucket (≤ 5% WER)**
  [V S1]; Deepgram Nova-3 has Dutch `nl` and Flemish `nl-BE` as separate monolingual codes [V S3];
  Azure has `nl-NL` and `nl-BE` speech-to-text [V S5]; YouTube makes automatic captions for Dutch
  [V-doc S20].
- **Live ASR:** `nl` is already `liveTagged` in `config.ts` [V S8]: Deepgram Nova-3 `multi`
  includes Dutch in the 10-language code-switching set (en, es, fr, de, hi, ru, pt, ja, it, nl)
  [V S3], which suits Dutch speech, where English is mixed in constantly [I].
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Dutch [V S2].
  The voice library returned 100 professional Dutch voices on its first page, with more pages; 54
  are labelled `nl-standard` and 15 are labelled Flemish [V S9]. Azure has three `nl-NL` voices
  (Colette, Fenna, Maarten) and two `nl-BE` voices (Arnaud, Dena) [V S5].
- **Agents:** `nl` is in `agentLanguages` [V S8].
- **Pronunciation assessment:** Azure lists `nl-NL` but **not `nl-BE`** [V S5]: a benchmark for
  Okiri's own scorer for the Netherlands standard only.
- **Open ASR:** Omnilingual `nld_Latn`: 2,163.6 training hours, CER 1.8 in Meta's 7B LLM-ASR
  results table [V S6]; MMS adapter `nld` and an `mms-tts-nld` model [V S7]; Common Voice `nl`
  126 validated hours from 1,909 speakers [V S11]; FLEURS `nl_nl` [V S12]; the Corpus Gesproken
  Nederlands (900 hours of Netherlands and Flemish speech, free with a signed licence,
  commercial licence separate) [V S10].

**The real work:**
1. **Two standard varieties.** Netherlands Dutch is taught; Belgian Dutch is a standard variety
   that is recognised and accepted everywhere (map header). The feed, grader, voices and Kiri
   must respect both without mixing them inside one text.
2. **Corpus licences.** The best spoken frequency source (CGN) and the best written corpus
   (SoNaR) are research-licensed; commercial terms must be confirmed before their counts drive a
   shipped list (§2).
3. **Spoken forms.** Reduced pronouns and possessives are taught; stigmatised spoken forms are
   recognised with a note, never modelled (map, policies 1–3).
4. **Editorial care** around colonial history, Zwarte Piet, Belgian language politics and
   polarised migration debates (§6).

**What full launch still needs, in order** (§8):
1. Native reviewers: Netherlands, Flemish, and one Surinamese Dutch adviser.
2. A spoken frequency list (CGN spontaneous components if licensed, pool captions), with
   SUBTLEX-NL and NT2Lex as checks.
3. A real-clip bake-off confirming `liveTagged` for Belgian speakers too.
4. Channel and news allowlists (§3), tagged by country, and the never-auto rules.
5. A *de*/*het* check and a Netherlands/Belgian consistency check on generated text.
6. The pronunciation card on Omnilingual, benchmarked against Azure `nl-NL`.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Dutch of the Netherlands, in educated Randstad-area pronunciation
  as heard on NOS and NPO [I], with the spoken patterns natives use (map, header).
- **Recognised and accepted:** Belgian Dutch (Flemish standard) in listening from A2 and in all
  grading: lexis, soft *g*, voiced *v* and *z*, kept final *-n*, wider *u*, masculine and feminine
  pronoun reference. Surinamese Dutch features accepted in speech [I]. **Recognition only:**
  Flemish *tussentaal* (B2), dialects and *straattaal* (C1).
- **Orthography:** the Nederlandse Taalunie's official spelling, as in the online *Woordenlijst
  Nederlandse Taal* (woordenlijst.org) [V site S16]. The word selection was renewed in 2015 and the
  last print edition is announced for 2026 [V, secondary S16]; the 2026 policy plan of the
  Instituut voor de Nederlandse Taal mentions compiling a new edition [V, secondary S16].
- **Typed answers** *(judgement)*: Unicode NFC; *één*/*een* and *vóór*/*voor* accepted either way
  unless the item tests stress; *y* typed for *ij* and a missing diaeresis accepted with a note in
  informal tasks; *IJ* capitalised as one letter at the start of a word (*IJsselmeer*); Belgian
  spellings and words accepted.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks lemmas, with compounds split, separable verbs rejoined and
diminutives counted with their base (map §3).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Dutch captions first, then automatic, corrected), tagged NL or BE | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **Corpus Gesproken Nederlands (CGN) 2.0.3** (Taalunie, distributed by the Instituut voor de Nederlandse Taal) | Spontaneous and prepared speech from the Netherlands and Flanders, with orthographic and phonetic transcripts, POS tags, lexica and frequency lists | 900 hours, nearly 9M words [V S10] | Free with a signed licence; a separate commercial product page exists [V S10]; terms to read | Spontaneous components for the first ranking **if the commercial licence allows derived counts**; ASR tests and fine-tuning under the same check |
| 3 | **SUBTLEX-NL** (Keuleers, Brysbaert & New 2010) | Word frequencies from film and TV subtitles | ~44M words [I] | Free for research [V, secondary S13]; commercial terms unclear [I] | Check on the ranking only |
| 4 | **NT2Lex** (Tack et al. 2018) | Frequencies graded A1–C1 from Dutch-as-a-foreign-language textbooks and readers | 15,227 entries; 17,743 sense-linked [V, secondary S14] | Licence not visible today [V, secondary S14] | Level placement check, not ranking |
| 5 | **SoNaR** (via OpenSoNaR) | Written Dutch from many domains, tokenised, tagged and lemmatised | > 500M words [V S15] | Available to researchers [V S15]; commercial terms to check | Difficulty profile only |
| 6 | **OpenSubtitles `nl`** (OPUS) | Film and TV dialogue | Large [V-doc S20] | Subtitle rights unclear | Volume source, down-weighted [I] |
| 7 | **Leipzig Corpora Collection**, Dutch news and web | Written register, NL and BE subcorpora | Not checked (bot check today [V S19]) | Largely CC BY [I] (verify) | Difficulty profile only |
| 8 | **Common Voice `nl`**, **FLEURS `nl_nl`** | Read speech | 126 validated h, 1,909 speakers [V S11]; FLEURS present [V S12] | CC0; CC BY 4.0 [V-doc] | ASR tests, not ranking |

### 2.2 What to build first

1. **Lemmatiser and tagger:** Stanza's Dutch models (Apache-2.0 code [V-doc: `languages/af.md`
   S17]; trained on UD Dutch treebanks, whose licences are share-alike [I]) or spaCy's Dutch
   pipeline (licence of the trained models to check [I]); Frog (GPL [I]) server-side only if
   chosen. Plus a compound splitter, separable-verb rejoining (particle at the end of the clause,
   or split by *te* and *ge-*) and a diminutive rule. **Effort:** 3–4 days, reusing the German
   compound and separable-verb work [I].
2. **First list** from pool captions plus CGN spontaneous speech (if licensed), re-ranked as the
   pool grows; SUBTLEX-NL and NT2Lex as checks. **Effort:** 2–3 days [I].
3. **Variety tagger:** each lemma tagged NL, BE or shared, from Van Dale or Woordenlijst labels
   where licensed, otherwise from the NL/BE caption split. **Effort:** 2 days [I].
4. **English-span tagger** for mixed speech (shared infrastructure). **Effort:** 1 day [I].
5. **Hand lists pinned:** numbers, reduced pronouns and possessives, *er*, the modal particles
   (*toch*, *wel*, *nou*, *hoor*, *even*, *maar*, *eens*, *gewoon*), greetings.

### 2.3 Engine notes (Latin script; no script track)

Dutch uses the Latin alphabet, so it needs **no script track, no reading aids and no finger
tracing** *(judgement)*.
- **Tokeniser:** apostrophe forms (*'s ochtends*, *'t*, *'n*, *m'n*, *z'n*, *d'r*, *'k*); plurals
  and genitives with an apostrophe (*auto's*, *Anna's*); hyphenated compounds; the diaeresis
  (*België*, *ruïne*); accents for stress (*één*, *vóór*); curly and straight apostrophes
  normalised.
- **IJ:** *ij* treated as one letter for capitalisation (*IJ*), sorting and letter tiles; the
  ligature characters U+0132 and U+0133 normalised to two letters [I].
- **Normalisation for grading:** NFC; tolerances as §1; *de*/*het* errors count as real errors;
  NL and BE variant words both accepted; spoken reduced forms accepted wherever the full form is.
- **Input:** a small key row for *ë ï é è ó* in answer fields; word tiles at A1 for V2, verb-final
  clauses and separable verbs.
- **Fonts:** system fonts cover all characters [I].
- **Feed cards that apply:** the standard Latin set; a *de*/*het* colour cue on tapped nouns is
  proposed *(judgement)*.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S18]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer and
tagged NL or BE.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S18] | Level | Notes |
|---|---|---|---|---|
| Learner | Learn Dutch with Bart de Pau (`@LearndutchOrg`) | 274K | A1–B1 | Explanations partly in English |
| Learner | Learn Dutch with DutchPod101 (`@DutchPod101`), Dutchies to be – Learn Dutch with Kim (`@learndutchwithkim`) | 199K, 185K | A1–A2 | |
| Learner | juf m NT2 (`@jufmnt2`), @LearnDutch! #NT2 met Frederika (`@LearndutchwithFrederika`), Start to Dutch NT2 (`@starttodutch5795`) | 172K, 111K, 36.9K | A1–B1 | NT2 teachers, much in Dutch |
| Learner | Easy Dutch (`@EasyDutch`), Easy Dutch Conversations (`@Easy.Dutch.Conversations`), Dutch Dialogues (`@DutchDialogues`) | 101K, 14.9K, 13.7K | A2–B1 | Street interviews and dialogues with Dutch subtitles |
| Learner | Learn Dutch with Niels (`@LearnDutchwithNiels`), Learn Dutch with Alain (`@LearnDutchwithAlain`), Clear Dutch Grammar (`@cleardutchgrammar`) | 49.8K, 28.8K, 7.64K | A2–B1 | Check activity |
| Easy news | NOS Journaal in Makkelijke Taal (`@NOSJournaalinMakkelijkeTaal`) | 74.8K | A2–B1 | Public broadcaster's easy-language news; the best A2–B1 news source found |
| Children's news | NOS Jeugdjournaal (`@jeugdjournaal`), Karrewiet van Ketnet (`@KarrewietvanKetnet`, BE) | 980K, 82.1K | A2–B1 | |
| Easy news, BE | Wablieft (`@Wablieft-duidelijke-taal`) | 1.42K | A2–B1 | Belgian easy-language weekly; site reachable [V S19] |
| Children | Het Klokhuis (`@hetklokhuis`), NPO Zapp (`@npozapp`), NPO Zappelin (`@NPOZappelin`), KETNET (`@ketnet`, BE), KETNET JUNIOR (`@ketnetjunior`, BE), Studio100 KIDS (`@Studio100KIDS`, BE), Kinderen voor Kinderen (`@kinderenvoorkinderen.`) | 304K, 465K, 933K, 384K, 217K, 468K, 790K | A1–B1 | Klokhuis explainers suit A2–B1 |
| News | NOS (`@NOS`), NOS Stories (`@NOSStories`), NOS+ (`@nosplus`), Nieuwsuur (`@nieuwsuur`), RTL Nieuws (`@rtlnieuws`), EenVandaag (`@EenVandaag`) | 335K, 274K, 610K, 358K, 191K, 45.3K | B1–C1 | NOS Stories for younger audiences |
| News, BE | VRT NWS (`@vrtnws`), VTM NIEUWS (`@vtmnieuws`) | 119K, 14.1K | B1–C1 | |
| Sport | NOS Sport (`@nossport`) | 255K | B1–B2 | |
| Documentary, explainers | VPRO (`@VPRO`), VPRO Tegenlicht (`@tegenlicht`), vpro documentary (`@vprodocumentary`), VRT MAX (`@vrt_max`, BE), NPO Start (`@NPO_Start`) | 175K, 119K, 373K, 117K, 166K | B2–C1 | vpro documentary is largely English-language [I]; check per video |
| Satire, comedy | De Avondshow met Arjen Lubach (`@deavondshowmetArjenLubach`), LUBACH (`@Lubach_official`), De Ideale Wereld (`@deidealewereld_vrt`, BE) | 824K, 352K, 143K | C1 | Political satire: never-auto (§6) |
| Creators | StukTV (`@StukTV`), Enzo Knol (`@EnzoKnol`), Dylan Haegens (`@Dylanhaegens`), Kalvijn (`@kalvijn`), Bankzitters (`@Bankzitters`) | 2.67M, 3.03M, 2.08M, 1.37M, 1.35M | B2–C1 | Fast youth speech with English; strong engagement |
| Radio | NPO Radio 1 (`@nporadio1`), NPO Radio 2 (`@Radio2nl`), Qmusic – Nederland (`@QmusicNL`), Qmusic – België (`@qmusic`), Studio Brussel (`@StuBru`, BE) | 78.4K, 42.6K, 141K, 138K, 244K | B1–C1 | |

**Gaps:** VRT's main children's and drama archives were not checked one by one; ask the Flemish
reviewer for creators. Surinamese Dutch creators were not searched today; add them with the
Surinamese adviser.

### 3.2 Radio and TV

- **Netherlands:** NPO (https://www.npo.nl, reachable [V S19]), NPO Radio 1 (news and talk,
  https://www.nporadio1.nl, reachable [V S19]), NPO Radio 2; commercial RTL [I].
- **Flanders:** VRT (VRT MAX https://www.vrt.be/vrtmax/ and VRT NWS, reachable [V S19]), Radio 1,
  Studio Brussel, MNM [I]; commercial VTM [I].
- **Suriname and the Caribbean:** Dutch-language public broadcasters exist [I] (verify names and
  sites with the adviser).
- Series and films learners seek out [I]: Flemish and Dutch drama series on VRT MAX and NPO Start;
  official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

- **NOS** https://nos.nl (reachable [V S19]); **NOS Jeugdjournaal** https://jeugdjournaal.nl
  (reachable [V S19]); **VRT NWS** (reachable [V S19]); **NRC** https://www.nrc.nl (reachable,
  paywalled [I]).
- Returned 403 to the script (bot protection): nu.nl, Volkskrant, RTL Nieuws, De Standaard, HLN
  [V S19]; all are major outlets [I].
- **Easy news:** NOS Journaal in Makkelijke Taal (YouTube) and Wablieft (BE) [V S18, S19]; Okiri's
  own graded rewrites fill the rest of A2–B1.
- Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
  this list is the outlet allowlist and trust ranking, balanced between NL and BE, not a
  hand-built catalogue.

### 3.4 Music scene and artists

Channels found today [V S18]: Joost Klein (796K), Kinderen voor Kinderen (790K), Suzan & Freek
(169K), Goldband (28.3K), Froukje (27.5K), Snollebollekes (25.1K), Bart Peeters (19.8K, BE),
Clouseau (17.1K, BE), Bankzitters (also music). Davina Michelle (1.65M) sings largely in English
[I]; check song language per pick. Others [I]: Doe Maar, André Hazes, Marco Borsato (past
controversy; reviewer decision), Stromae (sings in French; not a Dutch source), Typhoon, S10,
Roxy Dekker, Kris Kross Amsterdam, Metejoor, Flemish K3 for children. Dutch hip hop often has
explicit lyrics: the music card picks songs, not catalogues, and a reviewer checks each pick.
Two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Learner: The Dutch Podcast (`@TheDutchPodcast`, 14.6K), Een Beetje Nederlands
  (`@EenBeetjeNederlands`, 1.93K) [V S18].
- General: Maarten van Rossem – De Podcast (`@maartenpodcast`, 121K) [V S18]; NOS and VRT
  podcasts [I]; Flemish podcasts to add with the reviewer.

### 3.6 Marketing fit

- **Demand:** Duolingo's Dutch course had 2.7M learners in the figures `launch-languages.md` used
  [V-doc S20]; Tier 1 score 97 [V-doc S20].
- **Audiences** [I]: internationals and their partners in the Netherlands and Belgium (Amsterdam,
  Eindhoven, Rotterdam, The Hague, Brussels, Antwerp, Ghent); civic-integration and Staatsexamen
  candidates; students; Afrikaans speakers; heritage learners in Dutch-Indonesian, Surinamese and
  Antillean families; people who love Dutch football, cycling or Flemish series.
- **Hooks:** the *g*, *gezellig*, *lekker*, *hè* and *toch*, diminutives everywhere, *de* or *het*,
  and Netherlands vs Belgian words for the same thing. Warm, never mocking either country (§6).
- `social-understand` and `social-viral`: Easy Dutch street interviews and NOS Makkelijke Taal
  clips suit A2–B1 posts; creator clips (StukTV, Enzo Knol) for B2 hooks.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `nl` (or `nl-BE` for clips tagged Belgian). 4. **Azure** `nl-NL` / `nl-BE`. 5. **Own:** Omnilingual CTC 1B. LLM correction pass and English-span tagging on every caption | [V-doc S20], [V S1], [V S3], [V S5], [V S6] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `omniASR_CTC_1B_v2` (Apache-2.0, the speech base model, `omnilingual-vs-mms.md`); `nld_Latn` has 2,163.6 training hours and CER 1.8 in Meta's 7B LLM-ASR table (the CTC 1B number is not in that table). **MMS-1b-all** adapter `nld` (CC BY-NC, pre-commercial only) | [V S6], [V-doc `omnilingual-vs-mms.md`], [V S7] |
| **Live / learner ASR with code-switching** | **Already `liveTagged`** in `speak.routing.recognisers` [V S8]: Deepgram Nova-3 `multi` with per-word language tags; Dutch is in the 10-language set [V S3]. Bridges are fastest when the learner's language is also `liveTagged` (en, es, fr, hi, pt in the served set; zh-Hans is not) [V S8]. Test whether Flemish speakers do as well under `multi` as under monolingual `nl-BE`; if not, route learners who pick a Belgian setting to `nl-BE` (`liveTarget`). LLM span detection after every session as everywhere | [V S3], [V S8]; Flemish test [I] |
| **ElevenLabs Agents** | **`nl` is in `agentLanguages`** [V S8]. Use for calls and scenarios; check that a Flemish voice works in an agent | [V S8] |
| **TTS** (ElevenLabs list) | 1. **ElevenLabs v4** (v4 Turbo for live; v3, Multilingual v2 and Flash v2.5 also list Dutch). Library: 100+ professional Dutch voices, 54 of the first 100 labelled `nl-standard` (for example Roos, Ruth, Arjen, Ido, Hanneke) and 15 labelled Flemish (for example Hans Claesen, Laura Peeters, Jeroen, Gunther). Pick one Netherlands and one Flemish voice per gender after native rating. 2. **Azure** Colette, Fenna, Maarten (`nl-NL`); Arnaud, Dena (`nl-BE`). 3. `mms-tts-nld` pre-commercial only | [V S2], [V S9: read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | Okiri's own GOP-style scorer on **Omnilingual** CTC posteriors (owner's decision for every language), at the Practice level outside level-up. **Azure pronunciation assessment `nl-NL`** as the benchmark [V S5]; none for `nl-BE`, so add a native-rated set of 100 Flemish attempts to check the scorer does not penalise Belgian pronunciation. Scored: *g* fricative, *ui*/*ou*/*au*, *eu*/*oe*, vowel length, *w*, word stress. Feedback only: *r*, *v*/*z* voicing, final *-n*, intonation | Owner decision [V-doc `omnilingual-vs-mms.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks (both support Dutch [I]) | [I] |

**Bake-off (LX-2), before launch:** 40 real clips (20 NL: NOS, Klokhuis, Easy Dutch, a creator
vlog; 15 BE: VRT NWS, Karrewiet, a *tussentaal* series clip; 5 Surinamese Dutch), 40 FLEURS
`nl_nl` sentences, 40 CGN test utterances if the licence allows, and 50 learner lines; systems:
YT captions, Scribe, Deepgram Nova-3 (`nl`, `nl-BE`, `multi`), Azure, Omnilingual. Score WER and
CER per variety and English-span tagging separately. Dutch is expected to pass easily [I]; the
point is to confirm the Belgian and Surinamese numbers.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4 lists `nl` in tier 1
[V-doc S20]).

**Known failure modes** [I], checked by the automated audits:
- **Wrong *de*/*het*** and the knock-on errors in adjectives, demonstratives and relatives: a
  lexicon check against the Woordenlijst or an open word list (OpenTaal, licence to check [I]);
- **Netherlands and Belgian words mixed in one text**: a variety-consistency check using the
  variety tags (§2.2);
- **Germanisms and English calques** in idioms and word order;
- **Over-formal *u*** in Kiri's casual lines in a Netherlands setting, or over-casual *jij* in a
  Belgian official scenario;
- **stigmatised spoken forms** (*hun* as subject, *als* after a comparative) in generated text,
  which must never be Okiri's model.

**Kiri's Dutch persona** *(judgement)*: *jij* by default in Netherlands settings, *u* for older or
official characters and more often in Belgian settings; warm, direct, light humour; reduced spoken
forms in speech, full forms in writing; never imitates *tussentaal*, dialects or *straattaal*. A
learner can pick a Belgian setting, which changes scenario places, words and the TTS voice, not
the taught grammar.

**Translation:** cross-check only (Google Translate, DeepL) [I].

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes:**
- **A pluricentric language.** Dutch is the language of the Netherlands, of Flanders and Brussels
  in Belgium, and of Suriname, and an official language of Aruba, Curaçao and Sint Maarten [I].
  Belgian Dutch and Surinamese Dutch are standard and regional varieties in their own right, never
  "accents of the real Dutch". Content shows speakers from all of them.
- **Other languages of the area.** Frisian is a separate language, official in Fryslân [I], and
  Limburgish has its own recognition [I]; neither is presented as a Dutch dialect. Papiamento,
  Sranan Tongo and English are the everyday languages of many Caribbean and Surinamese speakers
  [I].
- **Colonial history.** The Dutch slave trade and slavery, colonial rule in Indonesia (including
  the 1945–1949 war), Suriname and the Caribbean [I]. The Dutch government apologised for slavery in
  December 2022 and the King in July 2023 [I] (verify dates). Present history plainly, centre the
  voices of the communities affected, never romanticise the "Golden Age".
- **Never auto-published, native review required** [I]: Zwarte Piet; Belgian community politics
  (Flemish nationalism, Brussels, language-border municipalities); migration and Islam debates;
  the farmers' protests and nitrogen policy; the royal families; Belgian–Dutch rivalry jokes;
  satire clips (Lubach, De Ideale Wereld).
- **Directness:** explain Dutch directness as a norm, not as rudeness, and Belgian indirectness
  without caricature; no "rude Dutch" or "stupid Belgian" jokes.
- **Strong language:** the disease-based curses of the Netherlands are very offensive; recognition
  only at C1 with context, never in exercises, never said by Kiri (map, `strong-language-awareness`).
- ***Straattaal*:** urban youth speech with roots in Sranan, Papiamento, Moroccan Arabic, Berber,
  Turkish and English [I]; treated as a real variety at C1, never as comedy, reviewed by people who
  use it.
- **Everyday life** (cycling, birthdays in a circle, *borrel*, King's Day, carnival in the south,
  *frietkot* in Flanders) is good material; keep it warm and inclusive.

**Community partners:** the Nederlandse Taalunie (Woordenlijst, Taaladvies, CNaVT) and the
Instituut voor de Nederlandse Taal (CGN, SoNaR, e-ANS) as references and data holders (sources, not
endorsers); NT2 teachers in both countries as reviewers; the CENTAL team (UCLouvain) for NT2Lex
terms; a Surinamese Dutch adviser [I].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Belgian Dutch treated as second-class** | Offence and churn among Flemish learners and teachers | Acceptance policy in the grader; BE tags in the feed; Flemish voices; Flemish reviewer |
| **CGN and SoNaR licences do not allow commercial derived counts** | Frequency list leans on subtitles and pool captions | Ask the INT early; pool captions as the main source; SUBTLEX-NL only as a check |
| **Mixed NL/BE lexis or wrong *de*/*het* in generated text** [I] | Errors natives notice at once | Variety-consistency and *de*/*het* checks; native few-shots |
| **No Azure benchmark for `nl-BE`** [V S5] | Scorer may penalise Belgian pronunciation unnoticed | 100 native-rated Flemish attempts; accepted-variant sets per word |
| **`multi` weaker on Flemish speech** [I] | Worse live transcripts for Belgian learners and clips | Bake-off per variety; `nl-BE` `liveTarget` fallback |
| **Political and historical sensitivity** | Trust risk in both countries and in Suriname | Never-auto list; reviewers from more than one community |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native reviewers (NL, BE, Surinamese adviser); the
spoken frequency list and corpus licence answers; the variety tagger and checks; bake-off results
per variety; allowlists with NL/BE tags and the never-auto rules; few-shots; the pronunciation
card with the Flemish test set; authored content for 216 concepts; store listing, marketing copy
and the Dutch social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (Netherlands; Flanders; one NT2 teacher; a Surinamese Dutch adviser). Verify the map's forms and judgement calls 1–8 | 3–5 days reviewer time | — |
| 2 | **Corpus licence enquiries** (INT for CGN and SoNaR; CENTAL for NT2Lex; SUBTLEX-NL authors) | 0.5 day plus waiting | — |
| 3 | **Language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, key row, typed-answer tolerances, IJ handling, NL/BE setting. `speak.routing` already has `nl` [V S8] | 1 day | — |
| 4 | **Channel and news allowlist** from §3, reviewed; tag level band and NL/BE | 2 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe or Deepgram fallback, LLM correction, English-span tagging | 1 day (shared infrastructure) | 3 |
| 6 | **LX-2 bake-off** per variety → confirm `liveTagged` or add the `nl-BE` fallback | 2 days | 5 |
| 7 | **Lemmatiser and frequency list** (Stanza or spaCy, compound splitter, separable-verb rejoining, pool, CGN if licensed) and the **variety tagger** | 6–8 days | 2, 4, 5 |
| 8 | **LLM setup:** few-shots per variety, register rules, *de*/*het* and NL/BE consistency checks | 2–3 days | 1, 7 |
| 9 | **Grader rules:** reuse the German word-order matchers (V2, verb-final, separable, clusters); *de*/*het* and adjective *-e*; variant acceptance; reduced forms | 3–4 days | 7 |
| 10 | **Concept bundle and content:** load 216 rows; author A1–B1 first (137 concepts), then B2–C2 | 16–24 days authoring plus review | 1, 8, 9 |
| 11 | **Kiri and Agents:** persona, one NL and one Flemish voice per gender after rating, scenarios with a Belgian setting | 2 days | 6, 8 |
| 12 | **Pronunciation card:** Omnilingual scorer with accepted variants; Azure `nl-NL` benchmark; 100 native-rated Flemish attempts | 4–5 days | 7 |
| 13 | **Marketing:** Dutch accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks` with the never-auto rules, store listing | 3–5 days | 4, 11 |
| 14 | **Launch audit:** native review of a sample from every content type, from both countries | 2 days | all |

**Rough total:** about 45–60 working days across parallel tracks [I], lower than most round-2
languages because routing, Agents and every vendor are already in place, and the word-order grader
and compound splitter come from the German work.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Dutch `nld` in "Excellent (≤ 5% WER)"; the page attributes the table to Scribe v2 and also describes Scribe v3): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Dutch `nl` in the v4, v4 Turbo, v3 and v3 Conversational lists and in Multilingual v2; Flash v2.5 covers all v2 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `nl` and Flemish `nl-BE`; both in the Nova-3 multilingual list; the 10-language multilingual set en, es, fr, de, hi, ru, pt, ja, it, nl): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (`nl-NL` and `nl-BE` STT; TTS `nl-NL-ColetteNeural`, `nl-NL-FennaNeural`, `nl-NL-MaartenNeural`, `nl-BE-ArnaudNeural`, `nl-BE-DenaNeural`; `nl-NL` in the pronunciation-assessment tab, `nl-BE` absent; parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`nld_Latn` 2,163.6 h, CER 1.8; `fry_Latn` 6.2 h, CER 4.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S7 | MMS-1b-all model files (adapter `nld`): https://huggingface.co/api/models/facebook/mms-1b-all ; `facebook/mms-tts-nld` model API returned 200: https://huggingface.co/api/models/facebook/mms-tts-nld |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `nl` in `agentLanguages` and `nl: "liveTagged"` in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `nl`, professional voices, sorted by use; read-only, no credits): first page of 100 with more pages; accent labels 54 `nl-standard`, 13 `nl-flemish` plus 2 other Flemish labels, 31 other or none |
| S10 | Corpus Gesproken Nederlands, INT Taalmaterialen (900 hours, nearly 9 million words, Netherlands and Flanders; free with a signed licence; commercial product page referenced; version 2.0.3, 2014; owner Taalunie): https://taalmaterialen.ivdnt.org/download/tstc-corpus-gesproken-nederlands/ |
| S11 | Common Voice language stats (`nl`: 126 validated hours, 1,909 speakers; `fy-NL`: 67 validated hours): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S12 | FLEURS data folder `nl_nl` present: https://huggingface.co/datasets/google/fleurs/tree/main/data/nl_nl |
| S13 | SUBTLEX-NL (secondary, via search): Keuleers, Brysbaert & New (2010), *Behavior Research Methods* 42(3) 643–650, https://link.springer.com/content/pdf/10.3758/BRM.42.3.643.pdf ; OSF files with POS and Zipf values https://osf.io/3d8cx/wiki ; the original crr.ugent.be page returned 404 today |
| S14 | NT2Lex (secondary, via search): https://aclanthology.org/W18-0514/ ; https://cental.uclouvain.be/cefrlex/nt2lex/download (connection reset to the script today); https://www.github.com/anaistack/NT2Lex |
| S15 | OpenSoNaR (SoNaR > 500 million words, available to researchers; CGN also searchable): https://opensonar.ivdnt.org/ |
| S16 | Woordenlijst Nederlandse Taal (site reachable): https://woordenlijst.org/ ; last print edition 2026 (secondary): https://nieuws.nl/algemeen/in-2026-verschijnt-laatste-druk-van-het-groene-boekje , https://www.brusselstimes.com/2096513/end-of-the-line-for-the-hard-copy-edition-of-official-dutch-lexicon ; INT policy plan 2026 (secondary): https://ivdnt.org/wp-content/uploads/2026/03/Beleidsplan2026-INT-def.pdf ; 2015 renewal (secondary): https://onzetaal.nl/schatkamer/lezen/taal-en-maatschappij/spelling-geschiedenis/2015-het-vierde-groene-boekje |
| S17 | Staatsexamen Nt2 (Programma I = B1, Programma II = B2): https://www.staatsexamensnt2.nl |
| S18 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S19 | Sites fetched by script for HTTP status: nos.nl, jeugdjournaal.nl, vrt.be/vrtnws, vrt.be/vrtmax, npo.nl, nporadio1.nl, nrc.nl, wablieft.be, taalunie.org, woordenlijst.org, e-ans.ivdnt.org, taaladvies.net, onzetaal.nl, staatsexamensnt2.nl (200); nu.nl, volkskrant.nl, rtlnieuws.nl, standaard.be, hln.be, vandale.nl (403); wortschatz.uni-leipzig.de (bot check) |
| S20 | Okiri `docs/launch-languages.md` §1.1 (Duolingo 2.7M, Tier 1 score 97, Scribe "Excellent", YouTube auto-captions), §1.3, §2.2 (Dutch row), §2.4 (tier 1), §3.4 (Dutch first-differing concepts) |
| — | Repository: `docs/omnilingual-vs-mms.md`, `docs/vocabulary-frequency-plan.md`, `docs/language-opportunity-research.md`, `docs/lingala-frequency.md`, `docs/curriculum/nl.md`, `docs/curriculum/de.md`, `docs/languages/af.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Leipzig, OPUS and the NT2Lex download page could not be read today. Nothing in the repository
changed except this file and `docs/curriculum/nl.md`.
