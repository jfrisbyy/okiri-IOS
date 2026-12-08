# Launch readiness briefs, one per language

**Status:** proposal for owner review, 8 December 2026. It covers eight round-1 briefs,
nineteen second-round briefs and five round-3 briefs (below). Documents only; no config or code was changed. Each brief pairs with the concept map of the same code in `../curriculum/` (index:
`../curriculum/README.md`).

**Owner decision behind the eight new briefs (8 December 2026).** Tagalog, Jamaican Patwa,
Somali, Twi, Nigerian Pidgin, Catalan, Cape Verdean Creole and Cebuano are all in the launch at
**full launch level, with no beta label**. They get the same feed, content volume and immersion
as the other launch languages. Where the speech stack has to be piped differently (live speaking
in chunks, less exact pronunciation feedback), that is accepted, but it is not labelled.

Every brief has the same ten sections:
0. Summary
1. Dialect and orthography
2. Frequency list plan
3. Content sources for the feed and marketing
4. Speech routing
5. LLM quality tier and translation
6. Cultural sensitivity and community partners
7. Risks, and what full launch needs that does not exist yet
8. Build checklist, with effort
9. Sources

Tags as in every Okiri research doc: [V] verified today, [V-doc] taken from another Okiri doc,
[M] measured here, [I] inferred or unverified.

## The eight new launch languages

| Code | Language | Brief | Concept map | Concepts |
|---|---|---|---|---|
| `tl` | Tagalog (Filipino) | [`tl.md`](tl.md) | [`../curriculum/tl.md`](../curriculum/tl.md) | 202 |
| `jam` | Jamaican Patwa (Patois) | [`jam.md`](jam.md) | [`../curriculum/jam.md`](../curriculum/jam.md) | 182 |
| `so` | Somali | [`so.md`](so.md) | [`../curriculum/so.md`](../curriculum/so.md) | 206 |
| `tw` | Twi (Asante Twi, Akan) | [`tw.md`](tw.md) | [`../curriculum/tw.md`](../curriculum/tw.md) | 195 |
| `pcm` | Nigerian Pidgin (Naija) | [`pcm.md`](pcm.md) | [`../curriculum/pcm.md`](../curriculum/pcm.md) | 182 |
| `ca` | Catalan (Valencian as a variety) | [`ca.md`](ca.md) | [`../curriculum/ca.md`](../curriculum/ca.md) | 216 |
| `kea` | Cape Verdean Creole (Kriolu) | [`kea.md`](kea.md) | [`../curriculum/kea.md`](../curriculum/kea.md) | 179 |
| `ceb` | Cebuano (Bisaya) | [`ceb.md`](ceb.md) | [`../curriculum/ceb.md`](../curriculum/ceb.md) | 200 |

All eight maps pass `docs/curriculum/validate.py`.

### Combined view

Short forms: **YT** YouTube captions through Supadata; **Scribe** ElevenLabs Scribe v3;
**Omni** Meta's Omnilingual ASR (Apache-2.0, so commercially usable) on Okiri's speech worker;
**chunked** Okiri's speech worker, chunk by chunk (as `ln` and `ht` run today). Routes are
proposals; `config.ts` has no recogniser entry for any of the eight yet.

| Code | Dialect taught | Orthography | Caption ASR | Live / learner ASR | TTS | LLM tier | Content richness | Biggest risk |
|---|---|---|---|---|---|---|---|---|
| `tl` | Manila Tagalog-based Filipino; Taglish taught as a register | KWF 2013/2014, no accent marks; English words keep English spelling | YT (manual, then automatic) → Scribe ("High") → Chirp 2/3 → Azure; LLM pass for Taglish | Deepgram Nova-3 (`liveTagged` if per-word), Scribe Live or Azure `fil-PH`; bake-off. Agents accept `tl` | ElevenLabs v4/v3, 30+ native Filipino voices; Azure (2) | 2 | **Large:** auto-captioned YouTube, Tagalog news and radio | Taglish breaks captions, tap-to-learn, grading and vocabulary counts unless English spans are tagged |
| `jam` | Everyday urban middle range of Patwa; deep and English-like forms accepted | Everyday spelling shown; JLU spelling as the sound layer, both graded | Creator captions → Omni `jam_Latn` + English recogniser on the same audio → JLU-to-everyday converter → LLM | `chunked` (Omni + English in parallel). Agents reject `jam` | ElevenLabs Jamaican-accent English voices + pronunciation dictionary; own voice as fallback | 2 + caricature filter | **Medium:** comedy and music strong; news thin (outlets write Jamaican English) | No real-speech ASR accuracy for any system; spelling table does not exist yet |
| `so` | Standard (Northern-based) Somali; Benaadir and dh/r accepted | Official 1972 Latin alphabet; grader tolerant of single vowels, missing apostrophe | **No YT auto-captions.** Bake-off winner of Scribe ("Moderate"), Chirp 2, Azure, AWS, Omni → LLM → human review for marketing | `chunked`; `liveTarget` if Azure or AWS streaming wins. No Deepgram. Agents accept `so` (unmeasured) | ElevenLabs v4/v3 (one native voice); Azure Ubax and Muuse | 2 + review queue | **Medium:** about 45 channels, BBC/VOA Somali, but every uncaptioned clip needs Okiri's transcript | Own transcription for every uncaptioned clip, on weak ASR (Omni CER 6.1) |
| `tw` | Asante Twi; Akuapem spellings accepted; Fante and Bono recognition only | 1978 Unified Akan, Asante forms (deɛ, berɛ); no tone marks; look-alike ɛ/ɔ normalised | **No vendor.** Own model: Omni `aka_Latn` fine-tuned on WAXAL and UGSpeechData (Fante filtered) | Deepgram Nova-3 `ak` as `liveTarget` if it passes; else `chunked`. No Agents | Gemini 3.8 Flash TTS (Akan) to test; own voice on WAXAL `twi_tts` | Tier-3 process (review queue), no label | **Medium-large on culture** (Kumawood, highlife, gospel, drill); vlogs and podcasts thin | No vendor for captions, voice or Agents; everything in the speech loop is built in-house |
| `pcm` | Everyday urban Naija (BBC Pidgin, Wazobia FM register) | BBC News Pidgin spelling shown; Standard Naijá Orthography as the sound layer, both graded | Creator captions → Omni `pcm_Latn` + English recogniser → BBC-spelling normaliser → LLM; own fine-tune on Common Voice + CC BY data later | `chunked` (Omni + English; Azure `en-NG` to test). Agents reject `pcm` | ElevenLabs Nigerian-accent English voices (Eze, Rotimi Awaye first) + dictionary; Azure `en-NG` | 2 + grammar-presence check | **Large** for comedy (channels up to 9.6M subscribers) and BBC Pidgin news; kids and learner content thin | ASR on real Naija unmeasured; LLM writes English with Naija words swapped in |
| `ca` | Central Catalan; Valencian accepted and taught for recognition from A2 | IEC 2016; older accents and AVL spellings accepted | YT manual → Scribe ("Excellent") → Chirp 2/3 → Azure → AINA open models | Deepgram Nova-3 `multi` (`liveTagged`) for Central; monolingual `ca` (`liveTarget`) for Valencian. Agents accept `ca` | ElevenLabs v4/v3, 20 Central voices, **no Valencian voice**; Azure (3) | 1 + Spanish-interference audit | **Medium:** public broadcasters, radio, music, kids rich; creator scene thin | Spanish interference in generated Catalan; no Valencian voice |
| `kea` | Santiago (Badiu) Kriolu; São Vicente accepted, recognised from B1 | ALUPEC; Portuguese-style and chat spellings accepted through one table | Creator captions → Omni `kea_Latn` → BuzzASR Whisper / Scribe `kea` cross-checks → ALUPEC normaliser → LLM | `chunked` (Omni + Portuguese and English recognisers). Agents reject `kea` | **No vendor voice anywhere.** Own voice from paid, consenting Santiago actors (critical path) | 2 + tier-3 review, no label | **Small-medium:** music very strong (funaná median 1.63M views); news, kids and vlogs thin | No Kriolu voice exists; the own voice takes about 4 weeks |
| `ceb` | Metro Cebu (Cebu City) Cebuano; Bislish as a register; Davao and others recognition only | KWF 2022 Cebuano guide, no accent marks in writing | Manual → Chirp 2 `ceb-PH` → Scribe `ceb` → Omni `ceb_Latn` → LLM for English and Tagalog spans | `chunked`; Scribe Live or Chirp 2 streaming if a bake-off passes. No Deepgram or Azure real-time. Agents untested | ElevenLabs v4/v3 with native Cebuano voices; no Azure | 2 + Tagalog-leak check | **Medium:** about 35 channels; comedy and music near 1M views, learner demand modest | No live ASR with known accuracy; Tagalog leaking into generated Cebuano |

**Pronunciation feedback.** Only Catalan has a vendor scorer (Azure pronunciation assessment
`ca-ES`, to be tested on Valencian and Balearic speakers first). The other seven need Okiri's own
forced-alignment scorer on Omnilingual, with a set of accepted pronunciations per word. The
owner has accepted less exact feedback there.

**Effort, as the briefs estimate it** [I]:
- tl: 55–90 working days; ceb: 50–80 if built after tl (it reuses the affix analyser, span
  tagger and scorer).
- ca: 50–80; so: 70–110; tw: 90–135.
- jam and pcm: a shared critical path of about 3 weeks (test set, bake-off, speech worker).
- kea: the voice is the critical path, about 4 weeks.

### Shared work: build once, use in several languages

| Shared piece | Used by |
|---|---|
| Okiri's own turn-based call loop (chunked recogniser → LLM → TTS) for languages ElevenLabs Agents reject | jam, pcm, kea, tw (ceb if Agents reject it), plus ht and ln |
| Own forced-alignment pronunciation scorer on Omnilingual, scored against a set of accepted pronunciations | tl, ceb, so, tw, jam, pcm, kea (and ca for Valencian if Azure penalises it) |
| Real-clip ASR test harness (40–60 clips, raw and spelling-normalised WER, span accuracy) | all eight |
| Spelling normaliser and grader tolerance table | jam (everyday ↔ JLU), pcm (BBC ↔ SNO), kea (ALUPEC ↔ Portuguese-style), so (vowel length, dh/r), tw (look-alike ɛ/ɔ, "3"), ca (pre-2016 accents) |
| English-span (or Spanish/Portuguese/Tagalog-span) tagger in captions, tap-to-learn, grading and vocabulary counts | tl, ceb, jam, pcm, kea, so, ca, tw |
| Philippine affix analyser | tl, ceb |
| Bible and bot filter for web text before frequency counting | jam (39% Bible), tw (82% Bible and Jehovah's Witness pages), kea (jw.org), ceb (bot-made Wikipedia) |

## Cross-language owner decisions

These recur across the eight briefs. The per-language decisions stay in each brief's §0 and
the reports.

1. **No beta label, with a review queue where needed.** so, tw and kea run the tier-3 review
   queue (every shared item reviewed by a native speaker through the launch window) without the
   "beta language" label that `launch-languages.md` §2.4 attaches to tier 3. Approve this
   split: the review queue as a quality step, never as a label.
2. **Native reviewer budget and recruitment.** All eight need at least two native reviewers
   before content is written. No example form has been checked by a native speaker. Special
   cases:
   - so: a Northern and a Southern reviewer;
   - ca: a Valencian reviewer;
   - ceb: a Mindanao reviewer;
   - kea: a São Vicente reviewer;
   - tl, so, tw, jam: one reviewer experienced with heritage learners.
3. **The recognition-only exemption** from the "one productive use" mastery rule for grammar
   concepts. It is the same request as `ln.md` §12 and is listed per map in
   `../curriculum/README.md`. This is the FE-21 owner's decision.
4. **Recogniser entries in `config.ts`** (`speak.routing.recognisers`), each set from a bake-off.
   - Proposed launch defaults: `chunked` for jam, pcm, kea, so, ceb and tw (tw moves to
     `liveTarget` if Deepgram `ak` passes).
   - tl and ca are measured first: Deepgram `multi` (`liveTagged`) or `liveTarget`.
   - The `config.ts` comment still calls Deepgram `multi` a 10-language set. Deepgram now lists
     `ca` and `tl` in it, so test whether those two get per-word tags.
5. **Build the shared call loop once** for the five languages ElevenLabs Agents does not take.
   Approve an ElevenLabs test agent for `ceb`; it was not created here, to avoid changing the
   account.
6. **Approve building Okiri's own pronunciation scorer on Omnilingual (Apache-2.0)** for seven
   of the eight, and turning on Azure pronunciation assessment for `ca` after a Valencian test.
   The Omnilingual bake-off against the current speech stack, already requested, gives the first
   numbers.
7. **Voices.** These are paid, consented recordings, and each needs budget approval:
   - kea: two Santiago voice actors (critical path);
   - tw: Gemini Akan if raters and terms pass, otherwise an own voice on WAXAL; decide on
     BibleTTS (share-alike);
   - so: 3–4 designed or cloned native voices;
   - ca: a Valencian voice;
   - jam and pcm: an own-voice fallback if the native-rated accent voices fail.
8. **Spelling and variety policies**, one per language:
   - jam: everyday spelling over JLU;
   - pcm: BBC spelling over SNO;
   - kea: plain ALUPEC;
   - tw: Asante -ɛ forms;
   - so: dh, with r accepted;
   - ca: the Spanish-contact policy, and Valencian as a learner-selectable variety;
   - tl and ceb: the Taglish and Bislish policy.
9. **Naming in the picker and the store.** The briefs propose:
   - "Tagalog (Filipino)";
   - "Jamaican Patwa (Patois)";
   - "Twi", "Twi (Akan)" or "Asante Twi" (to choose);
   - "Cebuano (Bisaya)";
   - "Catalan", with Valencian as a named variety.
   Confirm each with community partners.
10. **Heritage learners.** For jam, tl, so, tw and kea, decide whether to offer a level check or
    a separate entry path rather than starting at A1. Receptive level may run two bands above
    productive level.
11. **Politics and content rules.** Approve never-auto-publish rules in `social-checks` for:
    - Philippine politics (tl, ceb);
    - Somaliland and clan (so);
    - NPP/NDC (tw);
    - Catalan independence and the Valencian naming dispute (ca).

    Also approve dancehall, drill and skit content filters (jam, tw, pcm) and a "no music" feed
    option for Somali.
12. **Partner outreach and data permissions.** Each brief lists partners. The decisions that
    recur:
    - asking radio stations for transcript-only use (jam, ceb);
    - sponsoring Common Voice drives (tl, so, tw);
    - approaching the language bodies: JLU at UWI Mona, Naijá Langwej Akedemi, KWF and UP
      Diliman, Uni-CV, IEC, AVL, Institut Ramon Llull and Projecte AINA, University of Ghana and
      GhanaNLP.
13. **Build order.** Build tl before ceb (it saves 10–15 days), and build jam with pcm (one
    harness, one normaliser pattern, one call loop).

### Documents outside this folder that now disagree

These were not edited here; they need the owner's go-ahead or the doc owner's update:
- **`docs/launch-languages.md` §0 and §1.2** still list Tagalog as "deferred", and §1 does not
  include the eight new languages.
- **`docs/launch-languages.md` §2.4** ties tier 3 to a "beta language" label, which the owner
  has now ruled out. It lists only "sw (and tl later)" for tier 2.
- **`docs/launch-languages.md` §2.2** routing table has no rows for the eight.
- **`config.ts`** (`speak.routing`) has no recogniser entry for any of the eight. Its
  `agentLanguages` list includes `tl`, `ca` and `so` and none of the other five, which matches
  every brief.

## Second mapping round: nineteen more launch languages

**Owner decisions behind these briefs** (8 December 2026; `docs/redesign-pass3-notes.md`):
- nine European and other Latin-script languages at full launch level: Danish, Finnish,
  Romanian, Hungarian, Malay, Croatian, Slovak, Afrikaans and Galician;
- Czech, Swedish and Norwegian, already on the launch list, mapped in the same round;
- the seven non-Latin languages: Japanese, Korean, Chinese, Hindi, Russian, Arabic and Greek.

All nineteen have the same no-beta-label rule as the eight above. The seven non-Latin briefs
add a section **E. Engine requirements**, placed after §2. It covers the tokeniser and
lemmatiser, reading aids, grading normalisation, input formats, layout and fonts, tracing data,
and feed cards. The shared design built from those seven sections is
[`../non-latin-foundation.md`](../non-latin-foundation.md), the spec for engine wave 6.

| Code | Language | Brief | Concept map | Concepts |
|---|---|---|---|---|
| `da` | Danish | [`da.md`](da.md) | [`../curriculum/da.md`](../curriculum/da.md) | 208 |
| `nb` | Norwegian Bokmål | [`nb.md`](nb.md) | [`../curriculum/nb.md`](../curriculum/nb.md) | 211 |
| `sv` | Swedish | [`sv.md`](sv.md) | [`../curriculum/sv.md`](../curriculum/sv.md) | 219 |
| `fi` | Finnish | [`fi.md`](fi.md) | [`../curriculum/fi.md`](../curriculum/fi.md) | 220 |
| `ro` | Romanian | [`ro.md`](ro.md) | [`../curriculum/ro.md`](../curriculum/ro.md) | 201 |
| `gl` | Galician | [`gl.md`](gl.md) | [`../curriculum/gl.md`](../curriculum/gl.md) | 191 |
| `hu` | Hungarian | [`hu.md`](hu.md) | [`../curriculum/hu.md`](../curriculum/hu.md) | 217 |
| `cs` | Czech | [`cs.md`](cs.md) | [`../curriculum/cs.md`](../curriculum/cs.md) | 214 |
| `hr` | Croatian | [`hr.md`](hr.md) | [`../curriculum/hr.md`](../curriculum/hr.md) | 211 |
| `sk` | Slovak | [`sk.md`](sk.md) | [`../curriculum/sk.md`](../curriculum/sk.md) | 204 |
| `ms` | Malay (Malaysian) | [`ms.md`](ms.md) | [`../curriculum/ms.md`](../curriculum/ms.md) | 199 |
| `af` | Afrikaans | [`af.md`](af.md) | [`../curriculum/af.md`](../curriculum/af.md) | 193 |
| `ru` | Russian | [`ru.md`](ru.md) | [`../curriculum/ru.md`](../curriculum/ru.md) | 228 |
| `el` | Greek | [`el.md`](el.md) | [`../curriculum/el.md`](../curriculum/el.md) | 220 |
| `ko` | Korean | [`ko.md`](ko.md) | [`../curriculum/ko.md`](../curriculum/ko.md) | 219 |
| `hi` | Hindi | [`hi.md`](hi.md) | [`../curriculum/hi.md`](../curriculum/hi.md) | 201 |
| `ja` | Japanese | [`ja.md`](ja.md) | [`../curriculum/ja.md`](../curriculum/ja.md) | 239 |
| `zh` | Chinese (Mandarin) | [`zh.md`](zh.md) | [`../curriculum/zh.md`](../curriculum/zh.md) | 232 |
| `ar` | Arabic (Egyptian + MSA) | [`ar.md`](ar.md) | [`../curriculum/ar.md`](../curriculum/ar.md) | 211 |

All nineteen maps pass `docs/curriculum/validate.py` (re-run 8 December 2026). Every brief has
§0–§9, and the seven non-Latin briefs also have §E.

### Combined view (second round)

**How to read it.** The short forms are as above; **N3** is Deepgram Nova-3. "Config today" is
what `config.ts` holds now: `ru`, `hi` and `ja` are the only round-2 languages with a recogniser
entry, all three `liveTagged`. Every other route is a proposal, to be set from a bake-off.
"Agents" means whether the code is in `agentLanguages`. In the feed-supply column, "large"
and "medium" are summary judgements [I]. Each brief's §3 lists the channels it checked.

| Code | Dialect taught | Orthography | Caption ASR | Live / learner ASR | TTS | LLM tier | Feed supply note | Biggest risk |
|---|---|---|---|---|---|---|---|---|
| `da` | Standard Danish (rigsdansk); regional speech and weak stød accepted | Retskrivningsordbogen 2024; both comma styles | Scribe ("Excellent") | N3 `da` (`liveTarget`; `liveTagged` if `multi` tags it). Agents: yes | ElevenLabs v4 regional voices; Azure (2) | 1 + Norwegian-leak check | DR and creator channels; no official DR or TV 2 news channel found | Listening drop-off at A1–A2 from heavy reduction |
| `nb` | Bokmål; Eastern Norwegian speech reference; every dialect accepted | Bokmål, every official optional form graded (Norsk Ordbank) | Scribe ("Excellent"); NB-Whisper | N3 `no` (needs the **`no` → `nb` alias**). Agents: yes, as `no` | ElevenLabs v4 regional voices; Azure (3) | 1 | NRK, Klar Tale, NRK Ny i Norge | The code mismatch silently drops a capability |
| `sv` | Central Standard Swedish; Finland Swedish and regional standards accepted | SAOL 14; spoken forms (dom, mej) taught for speech | Scribe ("Excellent") | N3 `sv` (`liveTarget`). Agents: yes | ElevenLabs (all models); Azure (3) | 1 | SVT, UR, Klartext, 8 Sidor | Subtitles and ASR normalise spoken forms to written ones |
| `fi` | Written and spoken Finnish side by side from A1 | Standard (kirjakieli) + spoken forms (puhekieli) | Scribe ("Excellent") | N3 `fi` (`liveTarget`). Agents: yes | ElevenLabs; Azure (3) | 1 + register audit | Yle, easy-Finnish news; podcasts unchecked | Colloquial-to-standard normaliser is on the critical path |
| `ro` | Standard Romanian; Moldovan forms accepted, taught from B1 | DOOM3 (â, sunt, comma-below ș ț) | Scribe ("Excellent") | N3 `ro`. Agents: yes | ElevenLabs (all models), no Moldovan voice; Azure (2) | 1 | Large, from Romania and Moldova | Diacritic loss; Moldovan under-representation |
| `gl` | Standard Galician; seseo and gheada accepted | RAG/ILG (2003); reintegrationist recognised at C1 | Scribe ("Excellent") | N3 `gl`. **Agents: no** | ElevenLabs v4/v3 only, **no Galician library voice**; Azure (2) | **2** | **Thin**: TVG/Radio Galega, podcasts, music | Spanish leaking into captions, generated text and grading |
| `hu` | Standard Hungarian; spoken forms (eszek, -ba) accepted in informal answers | AkH 12 (2015) | Scribe ("Excellent") | N3 `hu`. Agents: yes | ElevenLabs v4/v3/Flash (**not Multilingual v2**) | **2** (ratio 0.94) | Broadcasters' handles unresolved; polarised news needs a balance review | No commercially clean lemmatiser |
| `cs` | Written standard + Common Czech (recognised A1, endings produced A2) | Standard Czech | Scribe ("Excellent") | N3 `cs`. Agents: yes | ElevenLabs (all models, including Multilingual v2) | 1 + register and Slovak-leak audits | Broadcasters' handles unresolved | NC licences on MorphoDiTa and the main treebanks |
| `hr` | Standard Croatian (Štokavian, ijekavian) | IHJJ Hrvatski pravopis 2013; reference-work variants accepted | Scribe ("Excellent") | N3 `hr` (not Nova-2). **Agents: no** | ElevenLabs (all models; check voices labelled `hr` that are Serbian); Azure (2) | 1 + Serbian/Bosnian-form check | Several news sites behind bot checks | Drift into neighbour standards |
| `sk` | Standard Slovak; l for ľ and e for ä accepted in speech | JÚĽŠ SAV norm | Scribe ("Excellent") | N3 `sk`. **Agents: no** | ElevenLabs (all models); Azure (2) | 1 + Czech-leak check | Markíza, JOJ; STVR's YouTube not found | Czech leaking into generated text and the feed |
| `ms` | Standard Malaysian Malay; Johor-Riau pronunciation; Singapore baku accepted | 1972 spelling (DBP); spoken forms (tak, nak) taught for speech | Scribe ("Excellent") | N3 `ms` (`multi` preferred if per-word tags work). **Agents: no** | ElevenLabs (all models, 40+ voices); Azure (2) | 1 + Indonesian-word check | Medium-large; no learner channel found | Indonesian leakage; race, religion and royalty |
| `af` | Standard Afrikaans; Kaaps accepted in speech from B1 | AWS 11 (2017) | Scribe (**"Good" only**); NCHLT fine-tune budgeted | N3 `af`. **Agents: no** | ElevenLabs v4/v3 only, 6 voices; Azure (2) | 1 + Dutch-word check | No large vlogger or explainer channel found | Weaker real-speech ASR; few voices |
| `ru` | Standard Russian | Cyrillic; ё and stress marks in learner text | Scribe ("Excellent") | **Config today: `liveTagged`.** **Agents: no** | ElevenLabs; Azure | 1 | Large; editorial policy needed (state media, "foreign agent" outlets) | Editorial and political exposure; wrong stress marks |
| `el` | Standard Modern Greek | Monotonic; polytonic recognised at C2 | Scribe ("Excellent") | N3 `el` (`liveTarget`; not in `multi`). **Agents: no** | ElevenLabs; Azure (Athina, Nestoras) | 1 | Medium; Common Voice only 21 h | No commercial lemmatiser (own one is on the critical path) |
| `ko` | Standard Seoul Korean; speech levels taught explicitly | Hangul, 1988 orthography (NIKL) | Scribe ("Good") | N3 `ko` (in `multi`). **Agents: no** | ElevenLabs v4/v3/Multilingual v2; Azure (with pronunciation assessment) | **2** (ratio 0.90) | Large | Speech-level drift in generated text; Hangul Writer is new |
| `hi` | Standard Hindi; Hinglish as a register | Devanagari, Central Hindi Directorate 2024 | Scribe ("High Accuracy") | **Config today: `liveTagged`.** **Agents: no** | ElevenLabs Hindi and Hinglish voices; Azure (with pronunciation assessment) | **2** (ratio 0.82) | Very large | Over-formal generated Hindi; no stroke data |
| `ja` | Tokyo standard; politeness taught explicitly | Jōyō 2010; modern kana usage | Scribe ("Excellent") | **Config today: `liveTagged`.** **Agents: no** | ElevenLabs; Azure. Azure pronunciation assessment is the launch scorer (Omnilingual CER 19.2) | **2** (ratio 0.91) | Large; strict rights (official uploads only) | Wrong kanji readings in furigana, TTS and grading |
| `zh` | Putonghua (mainland) | Simplified, traditional accepted; pinyin with tone marks | YT → OCR of burned-in subtitles → Scribe ("High Accuracy") | N3 `multi` (`liveTagged` candidate). **Agents: no** | ElevenLabs v4/v3 (filter out Taiwan-accent voices); Azure (51 zh-CN) | **2** (ratio 0.84) + mainland-vocabulary lock | Mainland creators mostly off YouTube; state media dominant | Political sensitivity; unvalidated tone scorer; Arphic licence |
| `ar` | Egyptian (Cairo) for speaking, MSA for reading | Arabic script; harakat fade; Arabizi accepted in chat | Scribe ("Good") | N3 `multi` (`liveTagged`) or N3 `ar-EG` (`liveTarget`). **Agents: no** | ElevenLabs (40+ Egyptian voices); Azure `ar-EG` (with pronunciation assessment) | **2** | Large; every clip tagged Egyptian, MSA or other dialect | Egyptian ASR unmeasured (may come back as MSA); right-to-left layout |

**Pronunciation feedback.** Azure pronunciation assessment covers these languages, but at launch
it is used only as a **benchmark** for Okiri's own MMS/Omnilingual scorer (the owner's MMS-only
decision): `da`, `nb`, `sv`, `fi`, `ms`, `ru`, `ko`, `hi`, `zh` and `ar` (`ar-EG`). The one
exception proposed is `ja`, where Omnilingual is too weak (CER 19.2) and the brief proposes
Azure as the launch scorer (an owner decision). Azure does not cover `ro`, `hu`, `cs`, `hr`,
`sk`, `af` or `el`. Each of these briefs plans a native-rated test set of 200 learner attempts
instead.

**Effort, as the briefs estimate it** [I], in working days:

| Group | Languages and estimates |
|---|---|
| Latin script | da 45–65; nb 50–70; sv 45–65; fi 60–85; ro 47–66; gl 50–70; hu 60–85; cs 60–85; hr 46–65; sk 46–65; ms 50–70; af 50–75 |
| Non-Latin | ru 60–85; el 60–90; ko 60–85; hi 70–95; ja 75–100; zh 85–120; ar 95–130 (87–118 if no Egyptian ASR fine-tune) |

The shared non-Latin engine (`../non-latin-foundation.md` §11) is built once, so part of each
non-Latin estimate is shared.

### Shared work in the second round

| Shared piece | Used by |
|---|---|
| The non-Latin foundation (script track, tracing, fading aids, segmenter service, tiles, per-script grading, RTL) | ru, el, ko, hi, ja, zh, ar |
| Neighbour-language leak checks on generated text, captions and grading | da↔nb, cs↔sk, hr (sr, bs), ms (id), af (nl), gl (es, pt), ca (es, from round 1) |
| A colloquial-to-standard normaliser for lemmas, taps and grading | fi (critical), cs (Common Czech), sv, da, hu, ru |
| A lemmatiser where the best tools are non-commercial: own or fallback stacks | hu, cs, el, sk (corpus), ms (MALINDO) |
| A diacritic-tolerant typed-answer rule (accepted with a note in informal tasks only) | da/nb (ae, oe, aa), ro, cs, hu, sk, hr, af, el (chat) |
| A spoken-form error-rate measure added to the ASR bake-off | sv, fi, cs, da, ar (Egyptian kept as Egyptian) |
| A 200-attempt native-rated pronunciation test set where Azure has no benchmark | ro, hu, cs, hr, sk, af, el |

### Cross-language owner decisions (second round)

These are the decisions that recur. The per-language ones are in each brief's §0 and in the
reports.

1. **Recogniser entries in `config.ts`.** Sixteen of the nineteen have no `speak.routing.recognisers`
   entry, so the journal and Say it have no route for them. The exceptions are `ru`, `hi` and
   `ja`, which are already `liveTagged`.
   - Proposed after a bake-off: `liveTarget` on N3 monolingual for da, nb, sv, fi, ro, gl, hu,
     cs, hr, sk and el.
   - `liveTagged` candidates for ms, af, ko, zh and ar, if N3 `multi` returns per-word tags.
   - The `config.ts` comment still calls `multi` a 10-language set. Deepgram now lists 50+
     codes in it.
2. **The `no` → `nb` alias.** Vendors and `agentLanguages` say `no` while Okiri's files say `nb`.
   One alias table is needed so Norwegian does not drop out of a capability.
3. **ElevenLabs Agents tests** for the twelve codes not in `agentLanguages`: gl, hr, sk, ms, af,
   ru, el, ko, hi, ja, zh and ar. None was created in this round, to avoid changing the account.
   Kiri's own turn-based loop is the fallback.
4. **LLM tiers:**
   - tier 2 (frontier writer, no label) for gl, hu, ko, hi, ja, zh and ar;
   - tier 1 with a language-specific check for the other twelve;
   - hr, sk and af move to tier 2 if the launch audit finds leakage above the threshold their
     brief names.
5. **Native review.** Every example form in all nineteen maps is [I]. As in round 1, this
   conflicts with the earlier "no native or volunteer reviewers" decision. The non-Latin aid
   accuracy gates cannot be signed without a reviewer: stress marks, furigana, polyphones,
   harakat, schwa deletion and stroke-order audits.
6. **Licence enquiries and legal opinions:**
   - commercial terms from ÚFAL (MorphoDiTa), the Czech National Corpus, HUN-REN (emMorph, BEA),
     JÚĽŠ SAV (the Slovak National Corpus), Kielipankki (Lahjoita puhetta), Språkbanken (SVALex,
     Kelly), NIKL (Modu), AI4Bharat (IndicVoices, Aksharantar) and NINJAL (CSJ, BCCWJ);
   - legal opinions on the Arphic Public License, KanjiVG share-alike, medians traced over OFL
     outlines, and server-only GPL use (CAMeL databases).
7. **Variety and policy calls**, one per language:
   - the spoken forms taught first: sv dom/mej, fi puhekieli, cs Common Czech, hu eszek, ms
     tak/nak, ro o să;
   - the neighbour policies: hr, sk, gl (Spanish-origin words), ms (Indonesian), af (Kaaps);
   - the Romania–Moldova framing;
   - Korean speech levels, Hinglish, Egyptian plus MSA, and Mandarin simplified with traditional
     accepted.
8. **The script-concept category** (grammar as in ru and el, or pronunciation plus a reading
   gate as in the other five). See `../non-latin-foundation.md` §12.
9. **Editorial policies with never-auto-publish lists:**
   - Russia and Ukraine, and state media (ru);
   - Taiwan, Hong Kong, Xinjiang, Tibet, Tiananmen and the South China Sea (zh);
   - religion and regional conflict (ar, hi);
   - inter-Korean and Japan history (ko, ja);
   - Trianon (hu); the 1990s wars (hr); the WWII Slovak State (sk); apartheid (af);
   - race, religion and royalty (ms).

### Documents outside this folder that now disagree (second round)

These were not edited here:
- **`config.ts`:**
  - `speak.routing.recognisers` has no entry for 16 of the 19 (item 1 above);
  - `agentLanguages` uses `no`, not `nb`;
  - the comment on `multi` is out of date.
- **`docs/launch-languages.md`:** §1 and the §2.2 routing table have no rows for the nineteen.
  §2.4 still ties tier 3 to a beta label.

## Round 3: five more launch languages

**Owner decisions behind these briefs** (8 December 2026): Dutch, Turkish, Polish, Indonesian
and Vietnamese launch at full launch level, with no beta label, content as immersive as French
or Spanish, and **frequency first**: the spoken forms natives actually use are taught, and forms
natives rarely produce are recognition only. All five are Latin script, so none has a script
track. Each brief has §0–§9; every one has a §2.3 engine subsection ("Engine notes" for nl, pl
and id, "Engine requirements" for tr and vi, where the text layer is heavier).

| Code | Language | Brief | Concept map | Concepts |
|---|---|---|---|---|
| `nl` | Dutch (Netherlands standard, Belgian Dutch accepted) | [`nl.md`](nl.md) | [`../curriculum/nl.md`](../curriculum/nl.md) | 216 |
| `tr` | Turkish | [`tr.md`](tr.md) | [`../curriculum/tr.md`](../curriculum/tr.md) | 224 |
| `pl` | Polish | [`pl.md`](pl.md) | [`../curriculum/pl.md`](../curriculum/pl.md) | 216 |
| `id` | Indonesian | [`id.md`](id.md) | [`../curriculum/id.md`](../curriculum/id.md) | 202 |
| `vi` | Vietnamese (Northern taught, Southern accepted) | [`vi.md`](vi.md) | [`../curriculum/vi.md`](../curriculum/vi.md) | 200 |

All five maps pass `docs/curriculum/validate.py` (re-run 8 December 2026). `vi.md` uses 102 of
the 103 shared ids: it leaves out `question-intonation`, as Vietnamese marks questions with
particles.

### Combined view (round 3)

**How to read it.** The short forms are as above; **N3** is Deepgram Nova-3. "Config today" is
what `config.ts` holds now: `nl` is the only round-3 language with a recogniser entry
(`liveTagged`). All five are in `agentLanguages`. Every other route is a proposal, to be set
from a bake-off. Feed-supply notes are summary judgements [I]; each brief's §3 lists the
channels it checked.

| Code | Dialect taught | Orthography | Caption ASR | Live / learner ASR | TTS | LLM tier | Feed supply note | Biggest risk |
|---|---|---|---|---|---|---|---|---|
| `nl` | Netherlands standard; Belgian Dutch heard from A2 and accepted in all grading; Surinamese Dutch accepted in speech | Taalunie *Woordenlijst* (woordenlijst.org) | YT → Scribe ("Excellent") → N3 `nl` / `nl-BE` → Azure → Omni; LLM pass with English-span tagging | **Config today: `liveTagged`** (N3 `multi`); `nl-BE` `liveTarget` fallback if Flemish is weaker. Agents: yes | ElevenLabs (all models incl. Flash v2.5), 54 standard and 15 Flemish voices on the first library page; Azure (3 `nl-NL`, 2 `nl-BE`) | 1 + *de*/*het* and NL/BE consistency checks | About 40 channels tagged NL or BE; NOS Journaal in Makkelijke Taal, Wablieft | Belgian speech unmeasured (no Azure `nl-BE` scorer; `multi` untested on Flemish); CGN and SoNaR licences |
| `tr` | Istanbul-based Standard Turkish; spoken forms (*bi*, *-iyo*) from A1 | TDK *Yazım Kılavuzu*; missing circumflex and ASCII-typed chat accepted | YT → Scribe ("Excellent") → Azure → N3 `tr` → LLM pass | N3 `tr` (`liveTarget`; not in the `multi` code-switching set) + LLM span detection. Agents: yes | ElevenLabs v4, v4 Turbo, v3, Multilingual v2; Azure (Emel, Ahmet, Aydın, Elif) | **1 or 2** (owner decision; MT ratio 0.93) + morphology audit | 36 channels confirmed by name; polarised media need a balance review | Dotted and dotless i breaking casing, search and grading; long suffix chains |
| `pl` | Standard Polish as spoken; cases taught as chunks before tables | Spelling rules in force from 1 January 2026; older spellings accepted | YT → Scribe ("Excellent") → Azure → LLM pass | N3 `pl` (`liveTarget`; not in `multi`); Azure real-time second. Agents: yes | ElevenLabs (all models); Azure (Agnieszka, Marek, Zofia) | 1 + morphology and gender audit | Broadcasters, radio and news all reachable; balance rule for polarised media | Case and gender morphology in generated text and grading; GPL/NC default models |
| `id` | Standard (*baku*) plus Jakarta colloquial in two layers from A1 | EYD V; KBBI VI | YT → Scribe ("Excellent") → N3 `id` → Azure → Omni | N3 `id` (`liveTarget`); `multi` to test for per-word tags. Agents: yes | ElevenLabs v4, v4 Turbo, v3, Multilingual v2 (60+ voices); Azure (6) | 1 + Malaysian-lexicon check | Large; about 45 channels | Gap between written and colloquial Indonesian; Malaysian Malay leaking in |
| `vi` | Northern (Hanoi); Southern accepted, Central recognised from C1 | Standard *chữ Quốc ngữ*, NFC; both tone-mark placements and *i*/*y* variants accepted | YT → Scribe ("Excellent") → Azure → N3 `vi` → LLM pass (tone marks, NFC) | N3 `vi` (`liveTarget`; not in `multi`). Agents: yes | ElevenLabs v4, v4 Turbo, v3, Flash v2.5 (**not Multilingual v2**); Azure (HoaiMy, NamMinh, Linh) | 1 + tone-mark and pronoun audit | Very large; many look-alike fake channels, so confirm by channel ID | The text layer (NFC, tone marks, syllable-to-word segmenter); Omni CER 5.4 |

**Pronunciation feedback.** Azure pronunciation assessment covers `nl-NL` (not `nl-BE`), `pl-PL`
and `vi-VN`; there it is a benchmark for Okiri's own Omnilingual scorer. It does not cover
`tr-TR` or `id-ID`, so those two rely on Okiri's scorer with a native-rated test set. Vietnamese
also needs a tone check (hỏi, ngã, nặng), and Dutch a Flemish check (100 native-rated attempts).

**Effort, as the briefs estimate it** [I], in working days: nl 45–60 (routing already in place,
German word-order grader reused); tr 60–85; pl 55–80; id 50–70 (about a third less for the
engine if built with `ms`); vi 60–85.

### Shared work in round 3

| Shared piece | Used by |
|---|---|
| Central Unicode normalisation (NFC first) and locale-aware casing | vi (two encodings, tone-mark placement, *i*/*y*), tr (Turkish casing and folding everywhere, including all-caps UI), nl (*IJ*, diaeresis), pl |
| Restoration of chat typed without diacritics, accepted with a note in informal tasks | tr, pl, vi (plus Telex/VNI input), id (chat spellings) |
| A morphological analyser with permissive licence, and tap-to-learn that splits words | tr (Zemberek, TRmorph), pl (Morfeusz 2 + SGJP), id with ms (shared affix stripper), vi (pyvi or underthesea segmenter) |
| Colloquial-to-standard normaliser for taps, counts and grading | id (Jakarta forms), tr (*-iyo*, *gelcem*), pl (spoken forms), nl (reduced pronouns) |
| Neighbour and variety leak checks on generated text | nl (NL/BE mixing), id (Malaysian Malay), af and ms (from round 2) |
| LLM span detection for code-switching where N3 `multi` gives no tags | tr (Turkish–English, Turkish–German), pl, vi, id (until tested) |

### Cross-language owner decisions (round 3)

The per-language decisions are in each brief's §0 and in the reports.

1. **Recogniser entries in `config.ts`.** `tr`, `pl`, `id` and `vi` have no
   `speak.routing.recognisers` entry, so the journal and Say it have no route for them.
   - Proposed after a bake-off: `liveTarget` on N3 monolingual for tr, pl, vi and id.
   - `id` could become `liveTagged` if N3 `multi` returns reliable per-word tags, which also
     needs the `liveTagged` definition in `config.ts` widened beyond the 10-language set.
   - `nl`: keep `liveTagged`, or add an `nl-BE` `liveTarget` fallback, from a bake-off scored
     separately for Netherlands, Belgian and Surinamese speech.
2. **Deepgram `multi` is described two ways.** The nl, tr, pl and vi briefs read Deepgram's
   10-language code-switching set (without tr, pl, vi); the id brief reads Deepgram's newer page,
   where `language=multi` covers 55 languages including Indonesian (and the round-2 decisions
   above say 50+). Settle this with one per-word-tag test across the five before setting routes.
3. **LLM tiers:** tier 1 for nl, pl, id and vi, each with its own check. Turkish: tier 1 as
   `launch-languages.md` says, or tier 2 for shared content until LX-2 re-measures.
4. **The recognition-only exemption** (FE-21) for the grammar concepts listed in
   `../curriculum/README.md`.
5. **Native review.** Every example form in all five maps is [I]. Reviewers proposed: nl
   (Netherlands, Flanders, an NT2 teacher, a Surinamese Dutch adviser); tr (one a teacher of
   Turkish as a foreign language); pl (a teacher of Polish as a foreign language, one reviewer
   from outside Warsaw, Silesian and Kashubian community review); id (Jakarta and outside Java,
   ideally a BIPA teacher); vi (Hanoi and Ho Chi Minh City teachers).
6. **Licence enquiries and rules:**
   - enquiries: Instituut voor de Nederlandse Taal (CGN, SoNaR), CENTAL at UCLouvain (NT2Lex),
     the SUBTLEX-NL and SUBTLEX-PL authors, METU (Spoken Turkish Corpus), Mersin University
     (Turkish National Corpus), PELCRA (Spokes), IPI PAN (KWJP);
   - never ship: VnCoreNLP (GPL-3.0), spaCy Polish models (GPL-3.0), Aksara (AGPL-3.0), VNLP
     (AGPL-3.0); no models trained on UD Turkish-IMST or UD Polish-PDB (non-commercial);
     kamus-alay only with permission; PhoBERT's licence conflict (MIT on GitHub, AGPL-3.0 on its
     Hugging Face card) to resolve.
7. **Variety and spelling policies:**
   - nl: Belgian Dutch accepted everywhere, and a learner-selectable Belgian setting; the
     stigmatised spoken forms (*hun* as subject, *als* after a comparative) recognised with a
     note, never modelled;
   - tr: which spoken forms are accepted in informal typed answers; the circumflex policy;
     "Türkiye" or "Turkey" in English copy;
   - pl: how long pre-2026 spellings stay accepted; grading by the learner's own gender, chosen
     at onboarding;
   - id: the two-layer colloquial policy and a register badge on tap cards;
   - vi: which tone-mark placement and *i*/*y* spelling Okiri displays; Kiri's default pronoun
     pair; leniency on hỏi/ngã for Southern speakers.
8. **Editorial policies with never-auto-publish lists:**
   - colonial history, Zwarte Piet, Belgian community politics, migration debates, the royal
     families (nl);
   - Atatürk, 1915, Kurdish politics, Cyprus (tr);
   - political news under a balance rule (pl);
   - SARA topics, Papua, 1965, 1998, the head of state (id);
   - the one-party state, the two flags and 30 April 1975, the East Sea and the islands; whether
     BBC, VOA and RFA Vietnamese are in the feed (vi).

### Documents outside this folder that now disagree (round 3)

These were not edited here:
- **`docs/launch-languages.md` §2.2** lists "DG multi [V]" for Turkish, Polish and Vietnamese;
  the tr, pl and vi briefs found none of the three in Deepgram's code-switching set today.
- **`docs/launch-languages.md` §2.4** puts Turkish in tier 1, while
  `docs/language-expansion.md` row 17 records 0.93 against MT, outside the tier-1 rule.
- **`config.ts`:** `speak.routing.recognisers` has no entry for `tr`, `pl`, `id` or `vi`, and the
  comment on `liveTagged` still calls `multi` a 10-language set.


## Round 4: Amharic, Yoruba, Tigrinya, Hausa and Oromo

**The owner's question (8 December 2026):** how well could Okiri serve these five, which are
under measured review and not yet on the launch list, at **full launch level**, and what is
online to close each gap?

**Constraints:**
- no native or volunteer reviewer panel (a paid professional linguist, one-off, is proposed as
  an owner decision);
- no AI likeness of real people;
- commercial licences only, or flagged.

**Where to read:**
- the plain-English owner summary: [`round4-readiness.md`](round4-readiness.md);
- the measurements: `ios/tools/language-readiness/round4/RESULTS.md`. Its numbers are now
  filled into the five briefs, tagged [M round 4]. The round-4 validator re-computed every ASR
  WER from the raw outputs and got the same figures.

| Code | Language | Brief | Concept map | Concepts | Verdict |
|---|---|---|---|---|---|
| `ha` | Hausa | [`ha.md`](ha.md) | [`../curriculum/ha.md`](../curriculum/ha.md) | 197 | Launch with listed work, the closest of the five (about 75–110 days); linguist one-off recommended for tone and length |
| `am` | Amharic | [`am.md`](am.md) | [`../curriculum/am.md`](../curriculum/am.md) | 209 | Launch with listed work (about 90–125 days); linguist one-off required for the reading aid |
| `yo` | Yoruba | [`yo.md`](yo.md) | [`../curriculum/yo.md`](../curriculum/yo.md) | 203 | Launch with listed work (about 95–135 days), gated on a tone-error check and a voice that passes; linguist one-off required |
| `om` | Oromo (Afaan Oromoo, West Central) | [`om.md`](om.md) | [`../curriculum/om.md`](../curriculum/om.md) | 205 | Hold: no big-vendor voice, open ASR 65% WER. About 75–110 days once a voice and an ASR route pass |
| `ti` | Tigrinya (Eritrean and Tigray) | [`ti.md`](ti.md) | [`../curriculum/ti.md`](../curriculum/ti.md) | 216 | Hold: weakest writing, ASR 52–61% with wrong-script output, no big-cloud speech. About 120–160 days once unblocked |

### Combined view (round 4)

ASR figures are open models on read or elicited speech (no real feed clips, no vendor API);
chrF++ is Okiri's writer model on 40 FLORES-200 devtest sentences, with
NLLB-200-600M in brackets. Google Translate was not measured.

| Code | Variety and script | Caption ASR | Live / learner ASR | TTS | Writing, measured (chrF++ English→) | Biggest risk |
|---|---|---|---|---|---|---|
| `ha` | Kano-based standard; Boko with hooked letters (hooks folded in grading); tone and length unwritten | No YouTube auto-captions. Bake-off: Scribe ("Good"), Chirp 3, Deepgram `ha`, AWS (batch), Azure LLM Speech, Omnilingual. **Omnilingual 24.2% / MMS 24.7% WER** on FLEURS; hooks partly dropped [M] | Deepgram Nova-3 `ha` (`liveTarget`) if it passes; else `chunked`. Agents accept `ha` | ElevenLabs v4 and v3, Gemini Flash and Flash-Lite, Spitch [I]; designed voices only; no Azure | **50.9** (48.0) [M] | Tone and length unmarked and unverified; hooks dropped in real text |
| `am` | Standard Addis Ababa Amharic; fidel, homophone letters folded in grading | No captions on sampled clips. Bake-off: Chirp 3, Azure, AWS, Deepgram `am`, Scribe ("Moderate"), Omnilingual. **MMS 28.4%; Omnilingual 49.0% raw, 22.9% after clitic re-join**, space-free CER 5.5 [M] | Deepgram Nova-3 `am` (`liveTarget`) if it passes; else Azure or AWS streaming; else `chunked`. `am` not in `agentLanguages` | Azure (Mekdes, Ameha), ElevenLabs v4, Gemini Flash and Flash-Lite; Spitch and Addis AI unconfirmed | **38.9** (37.8) [M] | Reading aid: gemination and the sixth-order vowel are unwritten |
| `yo` | Standard Yoruba, 1966 orthography; tone marks shown from A1, unmarked learner input accepted | No YouTube auto-captions. Bake-off: Chirp 3, Azure LLM Speech, Deepgram `yo`, Scribe, Intron, Spitch, Omnilingual. **Omnilingual 48.6% / MMS 53.8% WER**; tone marks kept [M] | Deepgram Nova-3 `yo` (`liveTarget`) if it passes; else `chunked`. Agents accept `yo` | **ElevenLabs v3 only**, Spitch [I]; no Azure, Google or Gemini (contradicts `african-languages.md`) | **35.5** (24.2); 88.8% of aligned words with exact tone marks [M] | Residual tone errors in generated text (rate unknown); thin voice supply |
| `om` | West Central Oromo; Qubee (apostrophe and h folded) | No YouTube auto-captions. Bake-off: Addis Scribe (API or OpenMDW model), Chirp 2, Azure LLM Speech, Omnilingual, CC BY fine-tunes. **MMS 64.7% / Omnilingual 69.4% WER** [M] | `chunked`; Addis Scribe streaming (`liveTarget`) if it passes. No Agents | **None from big vendors** [M]; Addis Voices 2 only (terms and voice consent unread) | **40.5** (29.1) [M] | One regional voice vendor; ASR needs a fine-tune or vendor route |
| `ti` | One core, learner picks Eritrean or Tigray; fidel, own `ti-fidel-v1` fold (never the Amharic one) | No big-cloud ASR at all. Bake-off: Addis Scribe, Intron, Omnilingual, own fine-tune. **Omnilingual 52.0% WER** (WAXAL spontaneous), 60.7% (Common Voice), **2 of 17 clips in Arabic script** [M] | Addis Scribe streaming if terms allow; else `chunked`. No Agents | **Gemini 3.8 Flash TTS only** [M]; Addis Voices 2 announced | **24.5** (20.9), weakest [M] | Weakest writing and no big-cloud speech; variety politics |

### Shared work in round 4

| Shared piece | Used by |
|---|---|
| Ethiopic script track and fidel input (one engine, two separate fold tables) | am, ti (build Amharic first: saves about 20–25 days for ti) |
| Ethiopic-only output mask on Omnilingual (it has no language conditioning) and a clitic re-join | am, ti |
| HornMorpho analyser on the server only (GPL-3.0) | am, ti, om |
| Diacritic restorers in the caption and writing pipelines | yo (tone marks), ha (hooked letters) |
| Own Omnilingual fine-tune and GOP pronunciation scorer (no vendor scores any of the five) | all five |
| Own turn-based call loop (Agents cannot run the language) | ti, om (and am if its Agents test fails) |
| Commercial-terms enquiries with African vendors | Addis AI (am, ti, om), Spitch (yo, ha, am), Intron (all) |

### Cross-language owner decisions (round 4)

The full list is in [`round4-readiness.md`](round4-readiness.md) under "Owner decisions". The
main ones:
1. **A paid linguist one-off per language**, in two steps: a 2–4-hour writing check of about 50
   generated sentences (ti and om first), then the full engagement for languages that proceed:
   am 8–12 days, yo 10–14, ti 12–16 (both varieties), ha 8–12 (recommended), om 8–12.
2. **API keys for a vendor ASR bake-off** on the same clip sets (cents per language).
3. **Share-alike data** (WAXAL, BibleTTS, Horn-ASR) and the African Voices terms.
4. **Voices and the likeness rule:** designed vendor voices only; and whether an own voice
   trained on one consenting, paid speaker counts as an AI likeness (the ti brief says it does;
   the ha and om briefs propose such voices).
5. **Orthography and variety policies:** the Yoruba tone gate, Amharic homophone folding, Hausa
   'y or ƴ, the Tigrinya default variety, Oromo naming.
6. **The FE-21 recognition-only exemption** for the grammar concepts listed in
   `../curriculum/README.md`.

### Documents outside this folder that now disagree (round 4)

These were not edited here:
- **`docs/african-languages.md`** marks Gemini TTS "yes" for Yoruba; the Gemini API table read
  on 8 December 2026 lists Amharic, Hausa and Tigrinya but not Yoruba or Oromo.
- **Gemini TTS model names:** round 4 names Gemini 3.8 Flash and Flash-Lite TTS; round 4b's
  RESULTS.md names Gemini 3.1 Flash TTS Preview and 2.5 Pro Preview TTS for the same page; the
  Addis AI benchmark cited in `am.md` names Gemini 3.1 Flash TTS. Recheck.
- **`docs/language-expansion.md` row 40** (Amharic: score 45, Whisper WER 140.3, 2023 LLM/MT
  ratio 0.25) is superseded by the round-4 numbers.
- **Scorer drift:** `yo.md` and `ha.md` re-scored the earlier FLEURS outputs with their own
  scorers (Yoruba 51.4%, Hausa 24.9% WER); the round-4 scorer reproduces the published 48.6% and
  24.2% in `docs/omnilingual-vs-mms.md`.
- **Spitch Amharic:** `am.md` found no Amharic on Spitch's pages; RESULTS.md infers it from the
  SDK's voice names. Both are unverified.
- **Addis AI** was not in RESULTS.md's TTS check, so its "no commercial Oromo voice" means none
  from the big vendors; the om and ti briefs found Addis Voices 2.
- **`config.ts`:** `speak.routing.recognisers` has no entry for any of the five;
  `agentLanguages` has `yo` and `ha` but not `am`, `ti` or `om`.

## Round 4b: isiZulu, Kikongo and Fula

**The owner's question (8 December 2026):** how well could Okiri serve these three at **full
launch level**, and what is online to close each gap?

**Constraints:**
- no native or volunteer reviewer panel (a paid professional linguist, one-off, is proposed as
  an owner decision);
- no AI likeness of real people;
- commercial licences only, or flagged.

**Where to read:**
- the plain-English owner summary: [`round4b-readiness.md`](round4b-readiness.md);
- the measurements: `ios/tools/language-readiness/round4b/RESULTS.md`. Its numbers are now
  filled into the three briefs, tagged [M: round4b].

| Code | Language | Brief | Concept map | Concepts | Verdict |
|---|---|---|---|---|---|
| `zu` | isiZulu | [`zu.md`](zu.md) | [`../curriculum/zu.md`](../curriculum/zu.md) | 197 | Launch with listed work (about 55–80 days); linguist one-off recommended |
| `kg` | Kikongo, taught as Kikongo ya Leta / Kituba (`ktu`) | [`kg.md`](kg.md) | [`../curriculum/kg.md`](../curriculum/kg.md) | 177 | Hold: no ASR or test set; voice untested. About 90–130 days after a speech-data purchase; after Lingala |
| `ff` | Fula, taught as Pulaar (Pular accepted) | [`ff.md`](ff.md) | [`../curriculum/ff.md`](../curriculum/ff.md) | 207 | Hold: weakest measured text and ASR; variety decision first. About 95–140 days plus a 12–15-day linguist |

### Combined view (round 4b)

| Code | Variety taught | Caption ASR | Live / learner ASR | TTS | LLM / MT, measured (chrF++ English→) | Biggest risk |
|---|---|---|---|---|---|---|
| `zu` | Standard isiZulu; urban mixed speech accepted | YouTube auto-captions → second recogniser (Deepgram, Chirp, Azure, AWS, Scribe, Vulavula or Omnilingual). **Omnilingual 1B 28.4% WER / 5.5% CER** on FLEURS read speech; clicks kept 50–92% [M] | Deepgram Nova-3 `zu` (`liveTarget`) if it wins a learner test; else `chunked`. Agents accept `zu` | ElevenLabs v4 / v4 Turbo; Azure (2 voices) | **52.5 / 55.5** (NLLB-600M 49.2 / 52.6) [M] | Generated text unchecked by a native speaker; real-clip caption accuracy unmeasured |
| `kg` | Kituba, western DRC norm | **None anywhere**; not measurable (no test set; no model lists Kongo or Kituba) [M/V]. Own Omnilingual fine-tune on licensed data | `chunked` on the own model; no Agents | Gemini API "Kongo" only, untested | **47.6** when asked for Kituba (NLLB 44.9); 28.7 when the model chose Kongo-proper forms [M] | No speech data or recogniser; variety confusion (FLORES `kon` is Kituba) |
| `ff` | Pulaar | No YouTube captions. Measured only on Nigerian Fulfulde: **MMS 46.4%, Omnilingual 53.3% WER** (FLEURS), 56–59% (WAXAL spontaneous). MMS drops ɓ/ɗ [M]. Pulaar fine-tune (Apache-2.0) to bake off | `chunked` on the Pulaar fine-tune or an own model; no Agents | ElevenLabs v4 "Fula (Pulaar)", designed voices only; Gemini "Nigerian Fulfulde" | **23.1** when asked for Nigerian Fulfulde, 19.1 unprompted (NLLB 19.0 / 15.6) [M] | Unreliable generated text; every benchmark is the wrong variety |

### Shared work in round 4b

| Shared piece | Used by |
|---|---|
| Own turn-based call loop (Agents reject the language) | kg, ff (with ln, ht, jam, pcm, kea, tw) |
| Own Omnilingual fine-tune in the speech worker, and GOP pronunciation scoring on it | zu (scorer; clicks need calibration), kg (recogniser and scorer), ff (recogniser and scorer) |
| A variety gate on generated text, named in every prompt | kg (Kituba vs Kongo and Lingala), ff (Pulaar vs Pular and Eastern) |
| A Jehovah's Witness and Bible filter on web text | kg (94% of the Kituba web), ff, zu |
| A morphological splitter for taps, counts and grading | zu (ZulMorph), kg (prefix stripper), ff (to build; none exists) |
| Hook and variant folding in grading and ASR scoring | ff (ɓ ɗ ƴ ŋ ñ), zu (spelling variants; clicks never folded) |

### Cross-language owner decisions (round 4b)

The full list is in [`round4b-readiness.md`](round4b-readiness.md) under "Owner decisions". The
main ones:
1. **A paid linguist one-off per language:**
   - zu: 6–8 days, recommended;
   - kg: 8–10 days, required;
   - ff: 12–15 days, required.
2. **Varieties:** Kituba for `kg`, tagged `ktu`; Pulaar or Nigerian Fulfulde for `ff`.
3. **Kituba speech data:** a Labari quote, a licence for the Kituba-TTS dataset, or Radio Okapi
   permission plus paid transcription.
4. **Voices:**
   - zu: listen to Azure and ElevenLabs v4 before choosing;
   - kg: test Gemini "Kongo", with a voice actor as the fallback;
   - zu and ff: an optional commissioned performer each.
5. **Share-alike data:**
   - the WAXAL Fula sets;
   - the isiZulu learner corpus and Belebele, for evaluation only.
6. **The FE-21 recognition-only exemption** for the grammar concepts listed in
   `../curriculum/README.md`.

### Documents outside this folder that now disagree (round 4b)

These were not edited here:
- **`docs/african-languages.md`:**
  - its "Kongo" rows (NLLB 45.3 / 42.9, Gemini "Kongo") describe Kituba, because FLORES+ now
    labels the set `ktu_Latn`, "Kituba (DRC)";
  - its "Fula 46.4% WER" was measured on FLEURS `ff_sn`, which is Nigerian Fulfulde text read
    aloud, not Senegalese Pulaar.
- **Gemini TTS model names:** the kg and ff briefs name Gemini 3.8 Flash and Flash-Lite TTS,
  while RESULTS.md names Gemini 3.1 Flash TTS Preview and 2.5 Pro Preview TTS for the same page.
  Recheck the names.
- **`config.ts`:** `speak.routing.recognisers` has no `zu`, `kg` or `ff` entry, and
  `agentLanguages` has `zu` but not `kg` or `ff`.
