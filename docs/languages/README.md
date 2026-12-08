# Launch readiness briefs, one per language

**Status:** proposal for owner review, 8 December 2026. Documents only; no config or code was
changed. Each brief pairs with the concept map of the same code in `../curriculum/` (index:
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

## Other briefs in this folder (second mapping round)

These come from a separate mapping round, which owns their index rows and combined table:
[`cs.md`](cs.md) Czech, [`da.md`](da.md) Danish, [`fi.md`](fi.md) Finnish,
[`gl.md`](gl.md) Galician, [`hr.md`](hr.md) Croatian, [`hu.md`](hu.md) Hungarian,
[`nb.md`](nb.md) Norwegian Bokmål, [`ro.md`](ro.md) Romanian, [`sk.md`](sk.md) Slovak,
[`sv.md`](sv.md) Swedish.
