# Hindi (`hi`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/hi.md` (201 concepts, A1–C2, passes `validate.py`),
including the Pre-A1/A1 script track.

**Owner decision, 8 December 2026:** Hindi launches at **full launch level**, with no beta label
and content as immersive as French or Spanish; it is in the second non-Latin group, with Greek,
and the owner's default is "Hindi, with Hinglish recognised" (`redesign-pass3-notes.md`,
"Non-Latin languages added"). This brief takes that as given. Shared non-Latin mechanics (script
cards, fading reading aids, segmentation plug-ins, tile and romanised answer formats, per-script
grading) follow `docs/non-latin-foundation.md` where that parallel document specifies them.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Hindi has vendors, data and huge content. The work is in Devanagari reading (matras, conjuncts,
schwa deletion), Hinglish in every layer, and keeping generated Hindi natural rather than
textbook-formal.**

**Demand.** Hindi is Duolingo's fifth-largest course from English (13.4M learners) and tenth
across all source languages [V-doc: `language-opportunity-research.md` S1]. US home speakers:
0.88M [V-doc: same]. Hindi is also one of Okiri's six native (interface) languages.

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Hindi (`hin`) in its "High
  Accuracy" bucket (>5% to ≤10% WER) [V S1]; Deepgram Nova-3 `hi` [V S3].
- **Live ASR:** Okiri's config already routes **`hi: "liveTagged"`** [V S7]: Deepgram Nova-3
  `multi` lists Hindi in its code-switching set [V S3], which is what Hinglish needs.
- **TTS:** ElevenLabs v4 family, v3 and Multilingual v2 list Hindi [V S2]; dozens of native
  library voices labelled `hi-standard`, several described as Hinglish [V S8]; Azure `hi-IN`
  standard and HD voices [V S4].
- **Pronunciation assessment:** Azure lists `hi-IN` [V S4] (benchmark only; MMS-based scoring
  is the owner's choice).
- **Open ASR:** Omnilingual `hin_Deva`: 236.7 training hours, CER 3.6 [V S5]; MMS covers `hin`
  for ASR, TTS and language ID [V S6].
- **Agents:** `hi` is **not** in `agentLanguages` [V S7]; not tested.

**The real work:**
1. **The script track:** Devanagari with matras, conjuncts and schwa deletion, finger tracing with
   **Okiri-authored stroke data** (no open, commercially licensed Devanagari stroke-order data was
   found; §E).
2. **Hinglish everywhere:** captions, tap-to-learn, the frequency list, grading and Kiri must
   handle English spans, and chat-style tasks must accept romanised Hindi (map, header).
3. **Natural register:** LLMs tend to write formal, Sanskrit-heavy Hindi that nobody says [I];
   generation needs register rules and a check.
4. **Sensitive topics:** religion, caste, Kashmir and politics go on the never-auto list.

**What full launch still needs, in order** (§8): native review; the analyser, span tagger and
spoken frequency list; script cards and the Devanagari tracing data; an Agents test and a
bake-off confirming `liveTagged`; allowlists; few-shots with register rules; the pronunciation
card.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Hindi as spoken in Delhi and the north Indian cities, the speech of
  national TV, film dialogue and most creators, with the spoken forms natives use (ये/वो, -के for
  -कर, पर for लेकिन) (map, header) [I].
- **Vocabulary:** everyday words from every layer (inherited, Sanskrit-derived, Persian and
  Arabic-derived, English) are taught as normal Hindi; formal Sanskrit-derived equivalents are a
  register choice from B1 (`register-doublets`).
- **Hinglish** is taught as a real register (map, header, five rules), modelled on Taglish in
  `tl.md`.
- **Orthography:** Devanagari in the Central Hindi Directorate standard (revised 2024; PDF on
  chd.education.gov.in [V, secondary S20]; the site answered HTTP 200 [V S17]). Anusvara for nasal clusters, chandrabindu where
  required; nuqta written where careful speakers use it but never required in answers, except
  ड़ ढ़.
- **Accepted:** half-letter nasal spellings, anusvara for chandrabindu, standard spelling variants,
  romanised Hindi in chat-style tasks. **Recognition only:** regional Hindi, Urdu (spoken, not the
  Urdu script), the poetic Urdu register of songs, literary and older Hindi.
- **Name in the app:** "Hindi" / हिंदी.

---

## 2. Frequency list plan

**Principle: real speech first.** The list is server-side, ranks **lemmas** (inflected nouns,
adjectives and verbs reduced to their base; noun + करना verbs as units), and tags English spans,
which are not counted.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **IndicVoices** (AI4Bharat) | Real **extempore (74%) and conversational (17%)** speech with transcripts, across 22 languages and many districts | 7,348 h at publication, 23.7K h on the current card (all languages; Hindi share not read) | **CC BY 4.0**, gated access [V S12; S18 secondary] | **First spoken seed**: the best real-speech source of any language in this round |
| 2 | **Okiri pool captions** (manual Hindi captions, then YouTube automatic captions through Supadata) | What learners hear: vlogs, comedy, news, film clips | Target ≥ 3M words [I] | Counting only [I] | Primary ranking source once large |
| 3 | **Shrutilipi** (AI4Bharat) | All India Radio news with transcripts | Large [I] | CC BY 4.0 [V S12] | Broadcast register profile; news-level bands |
| 4 | **Kathbath** (AI4Bharat) | Read speech | Medium [I] | CC BY 4.0 [V S12] | ASR test material |
| 5 | **Lahaja** (AI4Bharat) | Hindi in many accents | Small [I] | MIT [V S12] | Accent test set for the bake-off |
| 6 | **Sangraha** (AI4Bharat) | Cleaned web text | Very large [I] | CC BY 4.0 [V S12] | Reading-difficulty profile; never the ranking source |
| 7 | **COMI-LINGUA** | Hindi-English code-mixed text in both scripts, expert-annotated | ~376K instances (paper) | CC BY 4.0 per its paper [V, secondary S19] | Training and testing the English-span tagger |
| 8 | **FLEURS `hi_in`** | Read speech | Small | CC BY 4.0 [V S12] | ASR test material |
| 9 | **Common Voice `hi`** | Read speech | 16 validated h, 491 speakers [V S11] | CC0 | Small test sets |
| 10 | **OpenSubtitles `hi`** (OPUS) | Film dialogue | Medium [I] | Subtitle rights unclear | Down-weighted volume source |

### 2.2 What to build first

1. **Analyser** (§E): Indic NLP Library normalisation and tokenisation; a lemmatiser (rule-based
   suffix stripping plus a lexicon, Stanza as a cross-check); fused pronoun forms (मुझे, उसको)
   mapped to their pronoun; conjunct verbs (noun + करना/होना) detected as units. **Effort:** 5–6
   days [I].
2. **English-span tagger** for Devanagari captions (English words written in Devanagari, such as
   स्टेशन, are Hindi loans; English words in Latin letters are spans) and for romanised Hindi
   text (needs word-level language ID; trained or checked on COMI-LINGUA). **Effort:** 3–4 days.
3. **First list** from IndicVoices transcripts plus pool captions, checked against Shrutilipi for
   the news register. **Effort:** 2–3 days.
4. **Hand lists pinned:** numbers 1–100 (each irregular) with their English equivalents,
   pronouns, postpositions, kinship terms (both sides of the family), greetings by community,
   respect words.

---

## E. Engine requirements (non-Latin script)

Hindi uses the shared non-Latin components (as Russian in `docs/languages/ru.md` §E): an
abugida written left to right with spaces, so tokenising is easy and lemmatising, schwa deletion,
conjunct rendering and Hinglish spans are the work. Its tracing data has to be authored.

### E.1 Tokeniser, segmenter and lemmatiser

Server-side; segments are cached per clip and article version.

- **Indic NLP Library** (`indic-nlp-library` 0.92, MIT [V S9]): Unicode normalisation (nukta,
  ZWJ/ZWNJ, visarga and danda variants), tokenisation, script conversion between Indic scripts.
- **Lemmatiser:** Hindi is written with spaces and postpositions are separate words, so
  tokenisation is easy; lemmatisation is the work. A rule-based suffix stripper with a Hindi
  lexicon, cross-checked by **Stanza** (`stanza` 1.15.1, Apache-2.0 code [V S9]; its Hindi model is
  trained on the Hindi UD treebank, whose data licence must be checked before commercial use [I]).
- **What a tap returns:** the word, its lemma (गया → जाना), gender for nouns, the gloss, the
  register layer (everyday, formal Sanskrit-derived, Perso-Arabic, English), and the romanisation.

### E.2 Reading aids: romanisation and transliteration

- **Learner romanisation** (Hinglish-style, long vowels doubled, schwa deletion applied) built
  in-house; **ISO 15919 / IAST** through `indic-transliteration` 2.3.113 (MIT [V S9]) as the
  scholarly option. Schwa deletion needs rules plus a lexicon of exceptions (Ohala's rules [I]).
- **Romanised input → Devanagari:** AI4Bharat **IndicXlit** (`ai4bharat-transliteration` 1.1.3,
  MIT [V S9]), trained on Aksharantar (licence tag "cc" on Hugging Face [V S12]; check the exact
  terms). **Aksharamukha** is AGPL-3.0 [V S9] and is not used.
- **Fade rules:** map, § Reading aids.

### E.3 Normalisation for grading

- **Unicode NFC**, with ZWJ and ZWNJ removed for comparison.
- **Nuqta-insensitive** comparison for क़ ख़ ग़ ज़ फ़ (flag, don't fail); ड़ ढ़ are distinct.
- **Chandrabindu = anusvara** for comparison (हाँ = हां); half-nasal spelling = anusvara (हिन्दी =
  हिंदी).
- **Standard variant spellings** treated as equal (गए/गये, लिए/लिये, नई/नयी).
- **Devanagari and international digits** equal.
- **Romanised answers** (chat tasks): converted with IndicXlit, compared in Devanagari, with
  several candidate conversions allowed.
- **Gender and ने agreement** compared at the morpheme level so the feedback names the noun the
  verb agrees with.

### E.4 Input and answer formats

- **Tiles** at A1–A2 for postpositions, agreement endings and word order.
- **Typed answers** through the iOS Hindi keyboards: Devanagari and the Hindi transliteration
  keyboard that turns Latin typing into Devanagari [I]; romanised input accepted in chat tasks at
  every level and during the script track.
- **Speaking** through the speech stack; **tracing** for the script track.

### E.5 Layout, direction and fonts

**RTL:** none (Devanagari is left to right). **Layout:** matras above and below the line need extra
line height; caption and card styles must be tested at large Dynamic Type sizes
(`native-language-plan.md` already lists Hindi in its device checks [V-doc]).

**Fonts:** Kohinoor Devanagari and Devanagari Sangam MN on iOS [I]; **Noto Sans Devanagari** (SIL
OFL 1.1) [I], **Mukta** and **Tiro Devanagari Hindi** (OFL) [I] for marketing and the web site.
Conjunct coverage must be checked for the chosen font (full conjuncts, not virama fallbacks) [I].

### E.6 Finger-tracing data

- **No open Devanagari stroke-order dataset with a commercial licence was found** [V S10]. The HP
  Labs India online handwritten Devanagari set (UNIPEN pen trajectories, 111 classes) is
  **research-only, no commercial use** [V S10].
- **Plan: author Okiri's own medians** in the Hanzi Writer data format (MIT engine [V S10],
  shared with Korean): 10 vowel letters, the 9 common matras, 33 consonants, ड़ ढ़, and the 20 most
  frequent conjuncts and half forms, drawn over Noto Sans Devanagari (OFL) outlines, with stroke
  order and direction from Indian school primers and the Central Hindi Directorate letter charts
  as references [I]. The headline is the last stroke of each letter. About 5–7 days plus review.
- Tracing accepts reasonable stroke-order variation (several orders are taught in different
  schools [I]); direction and headline-last are checked, exact order only for the matras.

### E.7 Feed cards

**Feed cards that apply:** the standard set plus script cards (letter, matra builder, schwa
reveal, conjunct builder, confusable pairs, tracing), a register card ("everyday, formal and
Hinglish ways to say it") and a romanised-chat card (read a real-style message).

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; rounded.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Level | Notes |
|---|---|---|---|---|
| Learner | Learn Hindi with HindiPod101 (`@hindipod101`), Watch and Learn Hindi (`@WatchAndLearnHindi`), Your Hindi Coach (`@yourhindicoach`) | 415K, 119K, 79.3K | A1–B1 | English-medium; clip the Hindi parts |
| Children | Infobells - Hindi (`@infobellshindirhymes`), PunToon Kids - Hindi (`@PunToonKids-Hindi-r9j`), Fulki Tv - Hindi Stories (`@fulki-tv`) | 72.9M, 3.95M, 757K | A1–A2 | Rhymes and stories; very clear speech |
| News | Aaj Tak (`@aajtak`), ABP NEWS (`@ABPNews`), NDTV India (`@ndtvindia`), BBC News Hindi (`@BBCHindi`), DD News (`@DDnews`) | 75.7M, 51.5M, 27.5M, 22.1M, 8.16M | B1–C1 | BBC Hindi and DD News are the calmest; TV debates are loud and partisan (tag, filter) |
| Radio | NEWS ON AIR OFFICIAL (`@NEWSONAIROFFICIAL`), Akashvani AIR (`@akashvaniair`), Aaj Tak Radio (`@AajTakRadio`) | 806K, 205K, 658K | B1–C1 | Careful broadcast Hindi |
| Broadcast | Doordarshan National (`@DoordarshanNational`) | 6.16M | A2–C1 | Public TV, classic serials |
| Cooking | NishaMadhulika (`@nishamadhulika`), Kabita's Kitchen (`@KabitasKitchen`) | 15.2M, 14.6M | A2–B1 | Slow, clear, visual; ideal early feed |
| Comedy | BB Ki Vines (`@BBKiVines`), ashish chanchlani vines (`@ashishchanchlanivines`) | 26.5M, 32.8M | B2–C1 | Heavy Hinglish and slang; content filter (§6) |
| Explainers | Dhruv Rathee (`@dhruvrathee`) | 33.4M | B1–B2 | Clear Hindi explainers, often political; never auto-published on politics |
| Podcasts | Ranveer Allahbadia (`@ranveerallahbadia`), TRS Clips (`@Theranveershowclips1`) | 11.3M, 2.28M | B2–C1 | Hinglish conversation; topics vary widely, review |

### 3.2 Radio and TV

- **Prasar Bharati** (https://prasarbharati.gov.in, HTTP 200 [V S17]): Doordarshan and All India
  Radio (Akashvani); **News on AIR** https://newsonair.gov.in (200) for bulletins.
- **Radio Mirchi** (https://www.radiomirchi.com, 200): commercial FM, Hinglish talk [I].
- Film and series clips only from official channels (studios, music labels, broadcasters) [I].

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP 200 today [V S17]: **BBC News Hindi** https://www.bbc.com/hindi, **DW Hindi**
https://www.dw.com/hi/, **DD News** https://ddnews.gov.in/hi/, **Aaj Tak** https://www.aajtak.in,
**Dainik Bhaskar** https://www.bhaskar.com, **Dainik Jagran** https://www.jagran.com, **Amar
Ujala** https://www.amarujala.com, **Live Hindustan** https://www.livehindustan.com, **Navbharat
Times** https://navbharattimes.indiatimes.com, **India TV** https://www.indiatv.in, **Prabhat
Khabar** https://www.prabhatkhabar.com, **The Lallantop** https://www.thelallantop.com.
NDTV (https://ndtv.in) and News18 Hindi refused the script (403) [V S17]. Indian TV news is highly
partisan across outlets [I]: first choice BBC Hindi, DW Hindi and DD News for neutral rewrites;
balance on political stories. **Easy news:** none found [I]; Okiri's graded rewrites fill A2–B1.

### 3.4 Music scene and artists

Film music dominates [I]. Labels found today [V S16]: T-Series (`@tseries`, 317M), Zee Music
Company (`@zeemusiccompany`, 123M), Sony Music India (`@SonyMusicIndia`, 74M). Independent pop and
Hindi rap (B2–C1, slang) are growing [I]. Film lyrics lean on poetic Urdu vocabulary
(`urdu-poetic-register`, C1 recognition). Official uploads only; two-line lyric limit.

### 3.5 Podcasts

Hinglish interview podcasts (above) and BBC Hindi audio [I]; political podcasts never
auto-published.

### 3.6 Marketing fit

- **Audiences** [I]: heritage learners (the largest group: diaspora children and grandchildren);
  partners in mixed families; Bollywood and music fans; professionals working with Indian teams;
  travellers; learners of Urdu who want the shared spoken base.
- **Competition:** Duolingo and others teach Hindi [I]; Okiri's edge is real clips, Hinglish
  taught honestly, and live talk.
- `social-viral` hooks: what natives really say (Hinglish against textbook Hindi), जी and आप,
  why "mujhe" for "I like", film dialogue explained. Affectionate, never mocking accents.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic. 2. **ElevenLabs Scribe v3** (Hindi "High Accuracy"). 3. **Deepgram Nova-3** `hi` (or `multi` for Hinglish). 4. **Azure** `hi-IN`. 5. **Own:** Omnilingual `hin_Deva`, or an IndicVoices fine-tune | [V S1], [V S3], [V S4], [V S5], [V S12] |
| **Romanised Hindi output** | Deepgram lists `hi-Latn` on older models (Nova, base) [V S3]; not used for captions (Okiri shows Devanagari) but a candidate for transcribing learner Hinglish if romanised display is wanted | [V S3] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `hin_Deva` (236.7 h, CER 3.6, Apache-2.0); **MMS** `hin` (CC BY-NC, benchmark) | [V S5], [V S6] |
| **Live / learner ASR** | **Already `liveTagged`** in `speak.routing.recognisers` [V S7]: Deepgram Nova-3 `multi`, whose code-switching set includes Hindi [V S3]. Confirm in the bake-off that English words inside Hindi come back tagged per word and in which script | [V S3], [V S7] |
| **ElevenLabs Agents** | Not in `agentLanguages` [V S7]; test by creating a test agent; chunked journal path until then | [V S7] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo or Flash for live). Library voices found today: Viraj (narrator, several profiles), Monika Sogam (Hindi modulated), Riya K. Rao (conversational), Anjali (soothing), Niraj (narrator), Kanika, Tarini (expressive narrator), Suraj (unscripted storyteller); for Hinglish scenes Bunty (friendly Hinglish) and Raunak M (Hinglish reels) [V S8, read-only, no credits]. Many top voices are tuned for customer care; prefer narration and conversational ones. 2. **Azure** Swara, Madhur, Aarti, Arjun, Kavya, Kunal, Rehaan, Ananya, Aarav, and MAI-Voice-2 HD voices (Arjun, Dhruv, Kavya, Priya). 3. **MMS-TTS** `hin` (CC BY-NC; benchmark only) | [V S2], [V S8], [V S4], [V S6] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision), Omnilingual as the commercial replacement. Scored: aspiration and voicing (word level), dental against retroflex, vowel length, nasal vowels in frequent words, schwa deletion in read-aloud items. Feedback only: loan sounds ज़/फ़ (variants accepted), prosody. Azure `hi-IN` assessment as a benchmark | Owner decision [V-doc]; [V S4]; approach [I] |
| **Translation** | LLM first; Google Translate, Microsoft and IndicTrans2 (AI4Bharat, open) as cross-checks [I] | [I] |

**Bake-off before launch:** 40 real clips (news, a Hinglish vlog, comedy, a film scene, a regional
accent from Lahaja), 40 FLEURS `hi_in` sentences, 50 learner lines with English words; systems: YT
captions, Scribe v3, Deepgram Nova-3 (`hi` and `multi`), Azure, Omnilingual. Score WER and CER,
English-span tagging, and nuqta and chandrabindu handling separately (normalised before scoring).

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", with no label** (`launch-languages.md` §2.4). Hindi's
2023 LLM/MT ratio was 0.82 [V-doc: `language-expansion.md`, row 16], below the tier-1 rule.

**Known failure modes** [I], checked by automated audits:
- **over-formal, Sanskrit-heavy Hindi** in casual dialogue (निर्णय where people say फ़ैसला or
  decide करना): a register rule per level and a check that flags formal-layer words in casual
  scenes;
- **no English at all** in urban scenes where natives would mix, or **too much** in formal ones:
  the Hinglish rules (map, header);
- **gender and ने agreement errors**, especially with English loans (gender of स्टेशन, बस);
- **address-level drift** (तुम and आप mixed for one person);
- **Urdu-script leakage** or romanised output when Devanagari was asked for;
- **communal or caste stereotypes** in characters and scenarios.

**Kiri's Hindi persona** *(judgement)*: आप with the learner; mixes English only as a native urban
speaker would and less at A1–A2; uses जी naturally; avoids religious formulas unless the learner
uses them; explains register when it switches.

**Translation:** Google Translate, Microsoft Translator and IndicTrans2 support Hindi [I];
cross-checks only.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Religion and communal relations** (Hindu–Muslim relations, temple and mosque disputes, riots):
  never auto-published; no religious jokes; festivals of every community shown (Diwali, Holi, Eid,
  Christmas, Gurpurab, Durga Puja).
- **Caste:** never as a joke or a character trait; caste stories never auto-published.
- **Politics:** elections, parties, Kashmir, India–Pakistan and India–China relations: never
  auto-published; balanced outlets.
- **Language politics:** Hindi is one of India's official languages; India has many languages and
  opposition to Hindi imposition is real in several states [I]. Okiri never calls Hindi "India's
  national language" and never ranks it above other Indian languages.
- **Hindi and Urdu:** one spoken base, two standards; neither is framed as purer or foreign.
- **Food:** vegetarian defaults in scenes unless the learner sets otherwise; beef and pork
  references avoided *(judgement)*.
- **Accents and regional Hindi:** affectionate, never mocked (Bihari, Haryanvi, South Indian
  Hindi).
- **Gender and safety topics:** careful framing; no "eve-teasing" style humour.
- **Bollywood:** respectful of artists; no gossip.

**Community partners:** Hindi teachers at university programmes and Hindi institutes as potential
paid reviewers [I]; the Central Hindi Directorate as the spelling reference (a source, not an
endorser); AI4Bharat (IIT Madras; https://ai4bharat.iitm.ac.in, HTTP 200 [V S17]) as the natural
data partner for speech and transliteration resources.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Textbook-formal generated Hindi** | Content that sounds unlike real Hindi | Register rules, formal-layer check, native few-shots |
| **Hinglish breaks captions, taps and counts** | Wrong taps, polluted list | Span tagger; bake-off scores tagging |
| **No open Devanagari stroke data** | Tracing needs own authoring | 5–7 days authoring plus review |
| **Schwa deletion and conjuncts** slow reading | Learners stall in the script track | Sound-first teaching, romanisation fade per akshara, longer script track |
| **Communal, caste and political sensitivity** | Trust and legal risk | Never-auto list, balanced outlets, sample review |
| **Treebank and transliteration data licences** | Legal exposure for shipped models | Use CC BY and MIT resources; check Stanza model and Aksharantar terms |
| **Agents untested** | Calls may not run on Agents | Test now; chunked path fallback |
| **Example forms unverified** | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native review; analyser, span tagger and spoken
frequency list; script cards, Devanagari tracing data and the gate; Agents test and bake-off; the
allowlists and never-auto rules; few-shots with register rules; the pronunciation card; content
for 201 concepts; store listing and the Hindi social accounts.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Native review** of the map (owner decision: paid reviewer or automated checks plus learner reports) | 3–5 days reviewer time | — |
| 2 | **Add `hi` as a target** in the language config (device `TargetLanguageConfig`, server `CONFIG.languages`); Hindi already exists as a native language, so fonts and layout are partly done | 1 day | — |
| 3 | **Analyser and normaliser** (Indic NLP, lemmatiser, conjunct verbs, fused pronouns) | 5–6 days | 2 |
| 4 | **English-span tagger** (Devanagari and romanised text) | 3–4 days | 3 |
| 5 | **Script track:** cards, matra and conjunct builders, schwa reveal, gate, per-akshara fade, learner romanisation | 6–8 days (shared non-Latin layer reused) | 2 |
| 6 | **Devanagari tracing data** (own medians) and review | 5–7 days | 5 |
| 7 | **Agents test** for `hi` | 0.5 day | 2 |
| 8 | **Allowlists** from §3, reviewed; register and Hinglish tags | 2 days | 1 |
| 9 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction, span tagging | 1–2 days | 3, 4 |
| 10 | **Frequency list** (IndicVoices, pool, Shrutilipi profile) | 4–5 days | 3, 4, 9 |
| 11 | **Bake-off**; confirm `hi: "liveTagged"` or change it | 2–3 days | 9 |
| 12 | **LLM setup:** few-shots per level and register, Hinglish rules, agreement and register audits | 3–4 days | 1, 10 |
| 13 | **Grader rules:** nuqta, chandrabindu, variants, romanised answers, agreement feedback, address level | 3–4 days | 3 |
| 14 | **Concept bundle and content:** load 201 rows; author A1–B1 first (137 concepts), then B2–C2 | 17–24 days authoring plus review | 1, 12, 13 |
| 15 | **Kiri and Agents:** persona, voices, scenarios | 2 days | 7, 11, 12 |
| 16 | **Pronunciation card:** MMS or Omnilingual scoring, reference audio | 4–6 days | 10 |
| 17 | **Marketing:** Hindi accounts, first items through `social-checks` with the never-auto rules, store listing | 3–5 days | 8, 15 |
| 18 | **Launch audit:** native sample review | 2 days | all |

**Rough total:** about 70–95 working days across parallel tracks [I]. The span tagger and
Hinglish grading reuse the Taglish pattern from `tl` (and its shared English-span tagger in
`docs/languages/README.md`); the tracing engine is shared with Korean and the other non-Latin
languages.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text accuracy buckets (Hindi `hin` in "High Accuracy (>5% to ≤10% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Hindi `hi` in the Eleven v4 family list, the Eleven v3 list and Multilingual v2's 29 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 multilingual includes `hi`; Nova-3 monolingual `hi`; `hi-Latn` on Nova and base): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support: `hi-IN` STT; TTS Aarav, Ananya, Aarti, Arjun, Kavya, Kunal, Rehaan, Swara, Madhur and MAI-Voice-2 HD voices; `hi-IN` among 33 pronunciation-assessment locales: https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Omnilingual ASR per-language results (`hin_Deva` 236.7 h, CER 3.6): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S6 | MMS coverage table (`hin`: ASR, TTS, LID): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S7 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `hi: "liveTagged"` in `recognisers`; `hi` not in `agentLanguages` |
| S8 | ElevenLabs voice library through the ElevenLabs connector (language `hi`, professional voices, sorted by use; read-only, no credits): 40 voices on the first page, more available |
| S9 | PyPI metadata: `indic-nlp-library` 0.92 (MIT), `indic-transliteration` 2.3.113 (MIT), `ai4bharat-transliteration` 1.1.3 (MIT), `aksharamukha` 2.3 (AGPL-3.0), `stanza` 1.15.1 (Apache-2.0): https://pypi.org/pypi/<name>/json |
| S10 | Stroke data search: GitHub repository search for Devanagari and Hindi stroke order (no usable dataset): https://api.github.com/search/repositories ; LipiTk dataset licence (HP Labs India datasets research-only, no commercial use): https://lipitk.sourceforge.net/datasetlicense.htm and dataset page https://lipitk.sourceforge.net/datasets/dvngchardata.htm (via search) ; `hanzi-writer` 3.7.3 (MIT): https://registry.npmjs.org/hanzi-writer |
| S11 | Common Voice language stats (`hi`: 16 validated hours, 491 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S12 | Hugging Face dataset API licence tags: `ai4bharat/IndicVoices` (cc-by-4.0, gated), `ai4bharat/Kathbath` (cc-by-4.0), `ai4bharat/Shrutilipi` (cc-by-4.0), `ai4bharat/Lahaja` (mit), `ai4bharat/sangraha` (cc-by-4.0), `ai4bharat/Aksharantar` ("cc"), `google/fleurs` (cc-by-4.0, `data/hi_in` present): https://huggingface.co/api/datasets/<name> |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | Sites fetched by script for HTTP status: bbc.com/hindi, dw.com/hi, ddnews.gov.in/hi, aajtak.in, bhaskar.com, jagran.com, amarujala.com, livehindustan.com, navbharattimes.indiatimes.com, indiatv.in, prabhatkhabar.com, thelallantop.com, newsonair.gov.in, prasarbharati.gov.in, radiomirchi.com, chd.education.gov.in, ai4bharat.iitm.ac.in (all 200); ndtv.in and hindi.news18.com (403) |
| S18 | IndicVoices paper (7,348 h; read 9%, extempore 74%, conversational 17%; 16,237 speakers; 22 languages): https://arxiv.org/abs/2403.01926 ; current card figure (23.7K h): https://huggingface.co/datasets/ai4bharat/IndicVoices (via search) |
| S19 | COMI-LINGUA (Hindi-English code-mixed, both scripts, CC BY 4.0 per the paper): https://arxiv.org/abs/2503.21670 (via search) |
| S20 | Central Hindi Directorate spelling standard, revised 2024: https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf (via search) |
| — | Repository: `docs/language-opportunity-research.md`, `docs/language-expansion.md` (row 16), `docs/launch-languages.md` §2, `docs/native-language-plan.md`, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/hi.md`, `docs/curriculum/tl.md` and `docs/languages/tl.md` (Taglish model), `docs/languages/ms.md` (format) |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/hi.md`.
