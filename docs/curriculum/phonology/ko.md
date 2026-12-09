# Korean (ko): pronunciation and phoneme notes

```gate
language: ko
variety: Standard Korean as spoken in Seoul (표준어), younger speakers' norm; Hangul in the 1988 orthography (NIKL)
inventory_source: Lee, Hyun Bok (1993), "Korean", Journal of the International Phonetic Association 23(1), Illustrations of the IPA [I, text not opened; its existence as PHOIBLE's Korean source confirmed at phoible.org/sources/kor_lee1993, read 2026-12-09; four allophone claims checked at en.wikipedia.org/wiki/Help:IPA/Korean]; Lee 1999, Handbook of the IPA pp. 120-123 (the Handbook illustration that Help:IPA/Korean cites) [I, not opened]; Sohn 1999 (The Korean Language, CUP) ch. 7 [I]; standard pronunciation rules (표준 발음법, 1988) [I]
pronunciation_concepts: 28
written_by: session 8 author agent, 9 Dec 2026 (interim notes §3 and the pronunciation blocks); migrated to STANDARD.md §2.3 by the session 8 migration agent, 9 Dec 2026
```

**Status:** the pronunciation, tone and phoneme notes for Korean, in the format of
`docs/languages/STANDARD.md` §2.3. Built in the migration of 9 December 2026 from the interim
`docs/curriculum/notes/ko.md` §3 (pronunciation, tone and phoneme notes), the 28 interim
pronunciation blocks and the map's "Pronunciation inventory notes" (`docs/curriculum/ko.md`). The
content was reviewed by two independent AI reviewers in its interim form (`reviews/ko.md`); the
re-arrangement into the seven sections, the per-concept "Common errors" lines and the source
attributions of the tables were done in the migration and were not seen by the reviewers (listed
in `reviews/ko.md`, Post-review changes). **AI only:** no native speaker or phonetician checked
any of this.

**Evidence.** Every statement is [I] (the author's knowledge, unverified) unless tagged; no
phonetic reference was opened in any pass. [V-doc] = another Okiri document, named. Korean forms
are single words, jamo or pronunciation-spelling labels, never sentences.

## Inventory

The tables give phonemes in IPA with the main allophones. Source for both tables: Lee 1993
(JIPA Illustration) and Sohn 1999 ch. 7, as remembered [I, neither opened]; the ㅐ/ㅔ merger and
the diphthong realisation of ㅚ/ㅟ describe younger Seoul speakers [I].

**Vowels** (Seoul, younger speakers; source: Lee 1993, Sohn 1999 [I]):

| | Front | Central / back unrounded | Back rounded |
|---|---|---|---|
| Close | /i/ ㅣ | /ɯ/ ㅡ | /u/ ㅜ |
| Mid | /e/ ㅔ, ㅐ (merged) | /ʌ/ ㅓ | /o/ ㅗ |
| Open | | /a/ ㅏ | |

- Seven monophthongs in practice; ㅐ and ㅔ merged as /e/; ㅚ and ㅟ mostly diphthongs [we] and
  [wi]. Glides /j w/ combine with the vowels (ㅑ ㅕ ㅛ ㅠ ㅒ ㅖ ㅘ ㅙ ㅝ ㅞ) [I].
- ㅢ is [ɯi] word-initially, [i] after a consonant, [e] as the possessive particle, [i] or [ɯi]
  elsewhere [I].
- Vowel length is historically distinctive but has mostly been lost in the spoken language [V Help:IPA/Korean, en.wikipedia.org/wiki/Help:IPA/Korean, read 2026-12-09]; "under about 50" is [I]; not
  taught.

**Consonants** (source: Lee 1993, Sohn 1999 [I]):

| | Bilabial | Alveolar | Alveolo-palatal | Velar | Glottal |
|---|---|---|---|---|---|
| Stop, lax | p ㅂ | t ㄷ | | k ㄱ | |
| Stop, aspirated | pʰ ㅍ | tʰ ㅌ | | kʰ ㅋ | |
| Stop, tense | p͈ ㅃ | t͈ ㄸ | | k͈ ㄲ | |
| Affricate, lax / aspirated / tense | | | tɕ ㅈ, tɕʰ ㅊ, t͈ɕ ㅉ | | |
| Fricative | | s ㅅ, s͈ ㅆ | | | h ㅎ |
| Nasal | m ㅁ | n ㄴ | | ŋ ㅇ (final only) | |
| Liquid | | l ~ ɾ ㄹ | | | |

- Lax stops and affricates are voiced between voiced sounds [V Help:IPA/Korean, en.wikipedia.org/wiki/Help:IPA/Korean, read 2026-12-09]; voiceless word-initially [I].
- ㅅ and ㅆ are palatalised before /i/ [ɕ ɕ͈] [V Help:IPA/Korean, en.wikipedia.org/wiki/Help:IPA/Korean, read 2026-12-09].
- ㄹ is a flap [ɾ] initially and between vowels, [l] finally and as ㄹㄹ [I].
- Stop codas are unreleased and neutralise to [k̚ t̚ p̚], and ㅇ is [ŋ] syllable-finally [V Help:IPA/Korean, en.wikipedia.org/wiki/Help:IPA/Korean, read 2026-12-09]; the full set of seven coda sounds [k̚ n t̚ l m p̚ ŋ] [I].
- ㅇ is silent as an initial and [ŋ] as a final.

**No lexical tone.** Seoul Korean has no lexical tone or stress; see Prosody. Gyeongsang and
Hamgyŏng dialects have lexical pitch accent (recognition only) [I].

### Hard contrasts by native language

| Native language | Hardest contrasts | Notes for the card |
|---|---|---|
| en | lax vs aspirated stops (en voiceless stops are aspirated; lax heard as aspirated or voiced); tense series; ㅓ/ㅗ, ㅡ/ㅜ; unreleased finals; final ㄹ | Show the pitch cue on the next vowel; cue "no puff, no voice, tight throat" for tense |
| es | aspiration is new; tense is new; ㅓ, ㅡ new; final consonants | Spanish tap transfers to intervocalic ㄹ (positive) |
| zh-Hans | tense series (Mandarin has aspirated vs unaspirated only); stop and ㄹ codas | Mandarin aspiration contrast helps lax vs aspirated |
| hi | the tense series matches neither Hindi series (often heard as unaspirated voiceless); ㅓ, ㅡ | Hindi has voicing contrast; Korean lax stops are voiceless initially |
| pt-BR | aspiration and tense new; epenthetic vowels after codas; palatalisation of /t d/ before /i/ transfers wrongly to ㅌ/ㄷ in non-palatalising contexts | Flag inserted vowels in loanwords |
| fr | no aspiration; ㅓ vs ㅗ; ㅡ unrounded | French lack of stress is a positive transfer for phrasing |

All rows [I] (author, interim notes §3).

## Sound and spelling

- **Morphophonemic spelling.** Hangul is close to phonemic at the morpheme level: the spelling
  keeps the stem shape and the sound changes apply on top. Reading aloud therefore needs both the
  letters (the A1 script track) and the rules (the A2–B1 sound-change concepts) [I].
- **Letters.** 24 basic letters (14 consonants, 10 vowels), 5 doubled consonants, 11 compound
  vowels, arranged in syllable blocks (initial, vowel, optional final); silent ㅇ fills an empty
  initial slot (`script-hangul-blocks` to `script-compound-vowels`) [I].
- **Finals (받침).** 27 written finals reduce to seven sounds; two-letter finals keep one sound
  before a consonant and link both before a vowel (`script-batchim-basics`,
  `script-double-batchim`) [I].
- **Spellings that sound alike.** ㅐ/ㅔ (and ㅙ/ㅚ/ㅞ) are spelling distinctions only in Seoul
  speech; 에 and the possessive 의 are both said [에]. Errors here are spelling notes, never
  grammar errors (map, Proving content item 4) [V-doc].
- **Cues in the spelling.** 사이시옷 (the interfix ㅅ written under the first part of a compound)
  signals tensification or n-insertion; the initial-sound rule 두음법칙 makes one Sino-Korean root
  appear with two spellings (녀/여, 력/역) (`tensification`, `sino-korean-roots`) [I].
- **Pronunciation spelling.** Dictionaries print how a word is said in Hangul brackets (같이
  [가치]); Okiri's tap-to-read shows it from A2, built with g2pk and reviewed against the NIKL
  dictionary pronunciation field (`docs/languages/ko.md` §E.2) [V-doc].
- **Romanisation.** The Revised Romanization of Korean (2000) is a reading aid inside the script
  track only, fading per letter (map, Script track) [V-doc].
- **Letter names** (기역, 니은, 디귿 …) and spelling aloud by block (`alphabet-and-spelling-aloud`) [I].

## Prosody

- **No lexical stress, no lexical tone** in Seoul Korean [I].
- **Accentual phrase** (Jun 1993/2005 [I]): speech is grouped into short accentual phrases with a
  rising pattern whose first syllable is high after aspirated and tense consonants and ㅅ/ㅎ, and
  low otherwise. This pitch is now the main cue separating lax from aspirated stops for younger
  Seoul speakers (tonogenesis in progress) [I] (`phrase-intonation-ko`, `three-way-stop-contrast`).
- **Intonation.** The final boundary tone carries sentence type in haeyo, where one ending serves
  statement, question, command and suggestion: rise for yes/no questions, fall for statements,
  varied for wh-questions (`question-intonation`) [I]. Endings such as -는데요, -거든요 and -잖아요
  carry characteristic final contours; -다고요 with a rise is neutral and with a fall can sound
  irritated (`checking-understanding`) [I].
- **Expressive prosody.** Aegyo and sarcasm use lengthening and exaggerated contours
  (`expressive-intonation`); phrasing disambiguates long modifier chains (`prosody-for-precision`) [I].
- **Rhythm.** Syllable-timed in effect; no vowel reduction in unstressed syllables, which helps
  learners from stress-timed languages read evenly [I].

## Connected speech

The sound changes make spelling and sound diverge in almost every sentence [I]:

| Change | What happens | Concept |
|---|---|---|
| Linking | a final moves into a following silent-ㅇ syllable | `script-linking-resyllabification` |
| Nasalisation | stop finals before ㄴ/ㅁ become ㅇ/ㄴ/ㅁ (-ㅂ니다 → [-ㅁ니다]) | `script-sound-change-preview`, `nasalisation-assimilation` |
| Tensification | lax → tense after stop finals, after the ㄹ of -(으)ㄹ forms, in compounds (사이시옷) | `tensification` |
| Aspiration and ㅎ weakening | ㅎ + lax → aspirate; ㅎ between voiced sounds weak or silent | `h-aspiration-and-weakening` |
| Palatalisation | final ㄷ/ㅌ before a grammatical morpheme beginning with 이 → [ㅈ]/[ㅊ]; never inside one morpheme | `palatalisation-and-n-insertion` |
| n-insertion | ㄴ inserted in compounds before 이 and y-vowels | `palatalisation-and-n-insertion` |
| Liquidisation | ㄴ + ㄹ / ㄹ + ㄴ → [ㄹㄹ]; Sino-Korean ㄹ → ㄴ after some finals | `liquidisation-and-rare-changes` |
| Seoul colloquial shifts | 오 → 우 in endings and particles (하고 → 하구), fast-speech reductions | `seoul-colloquial-sound-shifts` |

All rows [I], from the standard pronunciation rules as remembered (표준 발음법) and the interim
notes; the morpheme-boundary condition on palatalisation was added by the resolver (review A8).

## Varieties

- **Taught:** Seoul standard (표준어) as said by younger speakers: the ㅐ/ㅔ merger, diphthongal
  ㅚ/ㅟ, no vowel length, pitch-cued stop contrast [I]. Reference audio is Seoul standard.
- **Accepted in answers:** older Seoul speech that keeps ㅐ/ㅔ apart or vowel length; any
  pronunciation that a Seoul listener understands as the target word [I] *(judgement)*.
- **Recognised (not produced):** Gyeongsang (pitch accent, different endings), Jeolla and
  Chungcheong speech in film and TV from B2 without penalty, as concepts at C1–C2
  (`regional-dialect-recognition`, `regional-accents`); Jeju in subtitled clips only; the northern
  standard (문화어) at C2 (`northern-standard-recognition`), framed as a variety with its own
  norms [I].
- **Heritage learners** usually have native-like listening for family banmal; their gaps are in
  the spelling of sound changes, not in hearing them [I].

## Concept notes

One entry per pronunciation concept of the map (28: 17 at A1, of which 13 are the script track
with `alphabet-and-spelling-aloud`; 5 at A2; 2 at B1; 1 at B2; 1 at C1; 2 at C2). Pronunciation
concepts are outside level-up (`curriculum-map.md` D8) [V-doc]. Scoring follows owner decision D8:
today the speaking engine sees a recogniser's transcript, not phones, so most contrasts are
recognition-scored until the pronunciation card scores audio.

**What the pronunciation card must show** *(judgement)*: the Hangul spelling, the pronunciation
spelling in brackets where it differs, audio at normal and slow speed, the three-way series badge
for stop syllables (lax / aspirated / tense) with a pitch sketch of the following vowel, and the
named sound change that applies (one rule name per card).

### `script-hangul-blocks`
- **Target:** (A1) the block principle: initial + vowel (+ final); silent ㅇ in the empty initial slot. Hangul is an alphabet of 24 basic letters written in syllable blocks: an initial consonant, a vowel and sometimes a final; a block reads left to right, then top to bottom; a silent ieung fills an empty initial slot.
- **Common errors:** Reading a block in letter order rather than left-right then top-bottom; writing an empty initial without ㅇ.
- **Minimal pairs:** blocks differing in layout only (tall vs flat vowel placement) (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition and build items (`build` card, `non-latin-foundation.md` §2.2) [V-doc]. Sound first with three vowel blocks; mastery = build any CV block from jamo. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Hangeul orthography (한글 맞춤법) [I]; Sohn 1999 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-basic-vowels`
- **Target:** (A1) ㅏ ㅓ ㅗ ㅜ ㅡ ㅣ and the y-glide set ㅑ ㅕ ㅛ ㅠ. The six simple vowels and their y-glide partners; tall vowels sit to the right of the initial, flat vowels sit under it; taught sound first, with the stroke that marks the y-glide.
- **Common errors:** Placing a tall vowel under the consonant or a flat vowel to its right; confusing ㅓ/ㅕ and ㅗ/ㅛ by stroke direction.
- **Minimal pairs:** ㅓ/ㅗ, ㅜ/ㅡ, plain/y-glide (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition by sound and shape; audio scoring of ㅓ/ㅗ and ㅡ/ㅜ later (`korean-vowel-contrasts`). Per-letter romanisation for three exposures; mastery = two correct recognitions per letter (map, § Reading aids). Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Hangeul orthography [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-basic-consonants`
- **Target:** (A1) 14 basic consonants by shape family; ㅋ, ㅌ and ㅊ are ㄱ, ㄷ and ㅈ with an added stroke, and ㅍ is a related shape learnt on its own (it is not ㅂ plus a stroke). The basic consonants taught by shape family and frequency (ㄱ ㄴ ㅇ ㄹ ㅅ ㄷ ㅈ ㅁ ㅂ ㅎ first, then ㅋ ㅌ ㅍ ㅊ); ㅋ, ㅌ and ㅊ add a stroke to ㄱ, ㄷ and ㅈ for aspiration, and ㅍ is a related shape learnt on its own; ㅇ is silent as an initial and ng as a final.
- **Common errors:** Reading ㄹ as an English r or l in every position; treating ㅇ as a sound at the start of a block.
- **Minimal pairs:** ㄱ/ㅋ, ㄷ/ㅌ, ㅂ/ㅍ, ㅈ/ㅊ; ㅇ initial vs final (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition; production through typing. Frequency order from the map; mastery = two correct recognitions per letter, plus hear-and-type for each letter (profile S). Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Hangeul orthography [I]; letter frequency (judgement); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-tense-consonants`
- **Target:** (A1) ㄲ ㄸ ㅃ ㅆ ㅉ as one tense sound. The doubled letters for the tense series, read as one tense sound, not two; recognised in blocks next to their plain and aspirated partners.
- **Common errors:** Reading a doubled letter as two consonants or a long consonant (all).
- **Minimal pairs:** plain / aspirated / tense triplets (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition; the sound is scored in `three-way-stop-contrast`. Shape is easy, so one round; mastery = triplet identification in reading. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Hangeul orthography [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-compound-vowels`
- **Target:** (A1) ㅐ ㅔ ㅒ ㅖ ㅘ ㅙ ㅚ ㅝ ㅞ ㅟ ㅢ; ㅐ=ㅔ and ㅙ=ㅚ=ㅞ in Seoul speech; ㅢ varies by position (said [이] after a consonant, [에] as the possessive). The eleven compound vowels: ㅐ and ㅔ (said alike in Seoul speech), ㅒ ㅖ, the w-vowels and ㅢ, whose sound depends on position; ㅙ ㅚ ㅞ said alike.
- **Common errors:** Expecting ㅐ and ㅔ, or ㅙ, ㅚ and ㅞ, to sound different in Seoul speech; reading ㅢ the same in every position.
- **Minimal pairs:** none for ㅐ/ㅔ in sound; spelling pairs by word (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** reading recognition only; merged pairs are spelling knowledge, not a sound test. Built from known parts; mastery = reading and typing compound vowels. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules (표준 발음법) [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-batchim-basics`
- **Target:** (A1) final consonants neutralise to seven sounds [k̚ n t̚ l m p̚ ŋ]. A final consonant is written under or after the vowel, and every final is said as one of seven sounds, so several letters sound alike at the end of a syllable.
- **Common errors:** Releasing finals or adding a vowel after them (pt-BR, es); saying the written final instead of one of the seven final sounds (all). By native language (map contrast notes): zh-Hans: Mandarin allows only nasal finals; Korean stop and ㄹ finals are new; pt-BR: Brazilian speakers add epenthetic vowels after final consonants (also in loanwords: `loanwords-and-konglish`).
- **Minimal pairs:** finals that sound alike (ㅅ ㅈ ㅊ ㅌ ㄷ ㅎ as [t̚]) (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** reading-aloud recognition; ASR cannot see neutralisation (spelling transcript). "which final do you hear" with spelling reveal; mastery = predict the final sound. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 4 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-linking-resyllabification`
- **Target:** (A1) final consonant moves into a following silent-ㅇ syllable. When a syllable ending in a consonant is followed by one starting with silent ㅇ, the final is said at the start of the next syllable; the first rule of reading aloud.
- **Common errors:** Pausing between a final and a following vowel instead of linking (all).
- **Minimal pairs:** word + particle pairs (consonant-final noun + vowel particle) (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** listening–reading match; the pronunciation spelling shows it. Reading aloud with the `reveal` card; mastery = read linked forms aloud at normal speed. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-confusable-letters`
- **Target:** (A1) the confusable sets in the map (ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, triplets, ㅇ/ㅎ, ㄹ/ㄷ handwriting). Minimal-pair reading and listening for the confusable sets: ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, the plain, aspirated and tense triplets, ㅇ/ㅎ and ㄹ/ㄷ in handwriting.
- **Common errors:** Confusing ㄹ and ㄷ in handwriting, and ㅇ and ㅎ, under time pressure.
- **Minimal pairs:** as listed; drawn only from real high-frequency words (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition, timed. `confusable` card; mastery = 90% under time. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Confusability sets (judgement); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-sound-change-preview`
- **Target:** (A1) the nasalised -ㅂ니다 [-ㅁ니다] and ㅎ weakening, previewed. The few sound changes a beginner meets in every sentence, previewed for recognition: the nasalised polite ending and h weakening; the full rules come at A2.
- **Common errors:** Reading -ㅂ니다 as written instead of [-ㅁ니다]; pronouncing every ㅎ in full.
- **Minimal pairs:** spelling vs pronunciation-spelling pairs (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition only. `reveal` card on real captions; mastery = recognise the two changes in listening. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 6 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-handwriting-strokes`
- **Target:** (A1) stroke order and direction; block proportions. Strokes go top to bottom and left to right; ㅇ is one stroke from the top; letters shrink to fit a square block; practised by finger tracing over the letter and then the block.
- **Common errors:** Writing strokes in the wrong order or direction, which distorts block proportions.
- **Minimal pairs:** n/a (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** tracing matcher (`non-latin-foundation.md` §3.2) [V-doc]; not counted for level-up. Tracing the 24 basic letters and 100 frequent blocks (map table); mastery = matcher pass on all basic letters. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Stroke order references (brief §E) [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-keyboard-input`
- **Target:** (A1) two-set layout (consonants left, vowels right, Shift for doubles); ten-key recognised. The standard two-set keyboard: consonants on the left, vowels on the right, Shift for doubled letters; the phone assembles blocks automatically; the ten-key layout recognised.
- **Common errors:** Typing letters in visual order rather than the initial–vowel–final sequence; not using Shift for doubles.
- **Minimal pairs:** n/a (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** typed answers in Hangul. Typing races on known words; mastery = type 10 dictated words without romanised input. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** iOS Korean keyboards [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-reading-fluency`
- **Target:** (A1) whole-word decoding without romanisation. Decoding whole words, signs, menus and captions at speed with no romanisation; the checkpoint where reading aids switch off by default.
- **Common errors:** Relying on romanisation and reading letter by letter instead of block by block.
- **Minimal pairs:** n/a (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** timed reading of signs and captions; the A1 reading gate. After all letter groups are proved; mastery = the gate in `non-latin-foundation.md` §2.4 [V-doc]. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Okiri script gate (judgement); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Target:** (A1) letter names (기역, 니은, 디귿 …) and spelling by block. The names of the consonant letters, spelling a name block by block, and writing foreign names in Hangul as natives do.
- **Common errors:** Using English letter names; spelling by letter where Koreans spell by block.
- **Minimal pairs:** irregular letter names (기역, 디귿, 시옷) (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** listening recognition of spelled names; transcript check of spelled-out input. Spell your name, then write foreign names in Hangul; mastery = spell and understand a spelled name. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Hangeul orthography ch. 1 [I]; loanword orthography [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `three-way-stop-contrast`
- **Target:** (A1) lax / aspirated / tense for ㄱ ㄷ ㅂ ㅈ; in Seoul speech lax vs aspirated is carried mainly by pitch on the following vowel (low after lax, high after aspirated and tense) [I]. The three-way contrast in stops and affricates; in Seoul speech pitch on the following vowel helps separate plain from aspirated and tense; scored at the pronunciation card.
- **Common errors:** Hearing lax stops as voiced or aspirated (en, es, fr, pt-BR); the tense series matches no native series (all six). By native language (map contrast notes): en: English has two series; plain stops are heard as aspirated or voiced; es: Spanish has a voicing contrast and no aspiration; all three series are new categories; zh-Hans: Mandarin contrasts aspiration (helps with aspirated against plain) but has no tense series; hi: Hindi has aspiration and voicing contrasts; the Korean tense series matches neither (often heard as unaspirated voiceless); pt-BR: no aspiration in Portuguese; fr: French has no aspiration.
- **Minimal pairs:** ㅂ/ㅍ/ㅃ + vowel; ㄷ/ㅌ/ㄸ + vowel; ㄱ/ㅋ/ㄲ + vowel; ㅈ/ㅊ/ㅉ + vowel; word-medial voicing of lax stops (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** transcript only where the series change yields another word; audio scoring later. Hear-and-pick triplets, then shadowing; mastery tracked but outside level-up (D8). Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Sohn 1999 ch. 7 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `korean-vowel-contrasts`
- **Target:** (A1) ㅓ [ʌ] vs ㅗ [o], ㅡ [ɯ] vs ㅜ [u]; ㅐ/ㅔ merged. ㅓ against ㅗ, ㅡ against ㅜ, and the ㅐ and ㅔ merger in Seoul speech (spelled apart, said alike).
- **Common errors:** Rounding ㅡ or merging it with ㅜ; merging ㅓ with ㅗ (en, es, fr, pt-BR, hi). By native language (map contrast notes): en: ㅓ and ㅡ do not exist in English; es: five Spanish vowels against seven Korean; ㅓ, ㅡ and ㅐ/ㅔ are new; pt-BR: nasal vowels and vowel reduction do not transfer; ㅓ and ㅡ are new; fr: French /ø œ/ do not help with ㅓ; French speakers may round ㅡ.
- **Minimal pairs:** 어/오 and 으/우 in one-syllable words (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** transcript where a different word results; otherwise audio later. Lip-rounding cue cards; mastery = 85% hear-and-pick. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Sohn 1999 ch. 7 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `liquid-l-and-flap`
- **Target:** (A1) ㄹ as flap [ɾ] between vowels and initially, [l] in finals and for ㄹㄹ. One letter, two sounds: a flap between vowels and at the start of a syllable, a clear l at the end of a syllable and when doubled.
- **Common errors:** An English dark l or approximant r for ㄹ (en); a trilled r (es); a single [l] where ㄹㄹ is needed. By native language (map contrast notes): es: the Spanish tap transfers to intervocalic ㄹ; zh-Hans: Mandarin allows only nasal finals; Korean stop and ㄹ finals are new; hi: Hindi distinguishes r and l; Korean has one liquid.
- **Minimal pairs:** single vs double ㄹ across a syllable boundary (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later; transcript cannot see it. Es and hi speakers transfer the flap; en speakers need final [l] without velarisation. Mastery (recognition, achievable today) = hear-and-pick single vs double ㄹ at ≥ 90% over 10 items on two days; production waits for audio scoring. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `question-intonation`
- **Target:** (A1) final rise (yes/no question) vs fall (statement) on the same haeyo form; wh-questions often fall. In the polite haeyo style a statement and a yes/no question have the same form; a final rise makes the question, a fall the statement.
- **Common errors:** Rising on wh-questions where the haeyo form usually falls; a flat question that is heard as a statement.
- **Minimal pairs:** same form, two melodies (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** pitch from audio later; transcript cannot score it. Hear-and-pick statement vs question; mastery = 90% recognition on two days. Production is practised by shadowing and is not part of mastery until the pronunciation card can score pitch. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Sohn 1999 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `script-double-batchim`
- **Target:** (A2) two-letter finals (ㄳ ㄵ ㄶ ㄺ ㄻ ㄼ ㄽ ㄾ ㄿ ㅀ ㅄ): one said before a consonant, both before a vowel. Two-letter finals in frequent words: which letter is said before a consonant, and both before a vowel.
- **Common errors:** Saying both consonants of a two-letter final before a consonant; picking the wrong one of the pair.
- **Minimal pairs:** the same stem before a consonant vs a vowel ending (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** reading recognition; pronunciation spelling. The frequent ones only (없, 읽, 많, 앉, 괜찮; 있 has the doubled letter ㅆ, not a two-letter final, and is taught beside them); mastery = read 15 frequent forms correctly. Mastery profile S (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 4 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `nasalisation-assimilation`
- **Target:** (A2) stop finals before ㄴ/ㅁ become ㅇ/ㄴ/ㅁ. A stop before a nasal becomes a nasal: the rule behind the formal ending and many common words.
- **Common errors:** Reading stop finals before ㄴ/ㅁ as written (all); not recognising the nasalised word in listening.
- **Minimal pairs:** -ㅂ니다 forms; compounds with stop + nasal (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** transcript cannot see it; audio later; recognition by listening–reading match. `reveal` card; mastery = predict the pronunciation spelling (≥ 90% over 10 items on two days). It is a teaching link for `hapnida-style`, not its prerequisite. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `tensification`
- **Target:** (A2) lax → tense after stop finals, after the ㄹ of -(으)ㄹ forms, and in compounds; in a compound the spelling often shows it with 사이시옷, the interfix ㅅ written under the first part when it ends in a vowel (the 바닷가 and 햇빛 type) [I]. A plain consonant becomes tense after a stop final, after the ㄹ of the future and relative endings, and in compounds, where the spelling often shows it with 사이시옷.
- **Common errors:** Leaving lax consonants lax after stop finals or after -(으)ㄹ; missing the 사이시옷 cue in compounds.
- **Minimal pairs:** stop-final + lax initial; -(으)ㄹ + lax initial; compounds with and without 사이시옷 (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later. Listening–spelling match, with 사이시옷 taught as the spelling cue; mastery = recognition (≥ 90% on two days); reading aloud waits for audio scoring. A missing or extra 사이시옷 in typed answers is a spelling note, not an error. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 6 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `h-aspiration-and-weakening`
- **Target:** (A2) ㅎ + lax → aspirate; ㅎ between voiced sounds weak or silent. ㅎ next to a plain stop makes it aspirated; ㅎ between voiced sounds weakens or disappears in normal speech.
- **Common errors:** Pronouncing ㅎ fully between voiced sounds; not aspirating the neighbour of ㅎ.
- **Minimal pairs:** ㅎ-final stems + endings; 못 + ㅎ verbs (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later. `reveal` card; mastery = read 좋다-type forms correctly. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `phrase-intonation-ko`
- **Target:** (A2) accentual phrases with a rising pattern (initial pitch depends on the first consonant in Seoul speech); boundary tones on endings [I]. No lexical stress: Seoul speech groups words into short phrases with a rising pitch pattern; a final ending carries the sentence melody.
- **Common errors:** Putting English-style word stress on Korean words (en, es, pt-BR); a falling contour on every phrase. By native language (map contrast notes): fr: both languages lack lexical stress; French phrase-final rises partly resemble Korean phrasing (some positive transfer).
- **Minimal pairs:** phrasing that changes attachment (where the break falls) (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later; not transcript-scorable. Shadowing; outside level-up. Mastery (recognition, achievable today) = hear-and-pick where the phrase break falls, ≥ 90% over 10 items on two days. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Jun 1993/2005 on Seoul Korean intonation [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `palatalisation-and-n-insertion`
- **Target:** (B1) a final ㄷ/ㅌ before a grammatical morpheme (ending or particle) beginning with 이 → [ㅈ]/[ㅊ], and ㄷ + 히 → [ㅊ]; never inside a single morpheme (the 마디 and 견디다 type stays [디]); ㄴ insertion in compounds before 이, 야, 여, 요, 유, often at a boundary written with 사이시옷 [I]. A final ㄷ or ㅌ before a grammatical ending or particle beginning with 이 (and ㄷ before 히) becomes ㅈ or ㅊ, but not inside a single morpheme; an n sound is inserted in some compounds, often where 사이시옷 is written.
- **Common errors:** Palatalising inside a single morpheme (마디, 견디다 type); leaving out n-insertion in compounds.
- **Minimal pairs:** stem + 이 forms against single morphemes with 디/티; compound boundaries (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later; pronunciation spelling. `reveal` card; mastery = predict the pronunciation spelling (≥ 90% on two days); reading aloud waits for audio scoring. pt-BR speakers already palatalise /t d/ before /i/ and must not do it inside morphemes. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 5, 7 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `liquidisation-and-rare-changes`
- **Target:** (B1) ㄴ + ㄹ / ㄹ + ㄴ → ㄹㄹ; Sino-Korean ㄹ → ㄴ after some finals. ㄴ next to ㄹ becomes ㄹ, and the rarer changes of Sino-Korean words.
- **Common errors:** Reading ㄴ + ㄹ as written instead of [ㄹㄹ].
- **Minimal pairs:** Sino-Korean compounds (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later. Reading aloud; mastery = read 20 such words. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Standard pronunciation rules ch. 5 [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `seoul-colloquial-sound-shifts`
- **Target:** (B2) 오 → 우 in endings and particles (하고 → 하구, 나도 → 나두 as labels), shortened forms, fast-speech reductions. Online spellings such as 여 for 요 are a written style and belong to `informal-messages`, not to speech. 오 becoming 우 in endings and particles, shortened forms and fast-speech reductions in Seoul speech; recognition in listening, production waits for audio scoring.
- **Common errors:** Producing the 오 → 우 shift in formal speech or writing; reading online spellings as speech.
- **Minimal pairs:** standard vs colloquial forms of the same ending (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition only in listening; production not required. Caption vs audio comparison; mastery = recognise 15 shifts. `cando.b2.phonology` production (clear, natural pronunciation) waits for audio scoring (notes §1, open item). Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** Spoken Seoul observation [I]; map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `expressive-intonation`
- **Target:** (C1) pitch and lengthening for surprise, sarcasm, aegyo, emphasis. Intonation for surprise, sarcasm, whining (aegyo) and emphasis.
- **Common errors:** Using aegyo-style lengthening in neutral or formal speech; missing sarcasm carried by contour only.
- **Minimal pairs:** same ending, different attitude (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later; listening recognition now. Recognition then shadowing. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** CEFR (shared id); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `prosody-for-precision`
- **Target:** (C2) phrasing and pitch to disambiguate long sentences. Using phrasing and pitch to separate meanings in long sentences.
- **Common errors:** Phrasing a long sentence in a way that attaches a modifier to the wrong noun.
- **Minimal pairs:** attachment ambiguities by phrasing (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** audio later. Shadowing; outside level-up. Mastery profile P (`notes/ko.md`, Mastery profiles).
- **Sources:** CEFR (shared id); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

### `regional-accents`
- **Target:** (C2) fast regional speech, Gyeongsang pitch accent, Jeju in subtitled clips. Following fast regional speech, including Jeju speech in subtitled clips; recognition only.
- **Common errors:** Treating regional speech as an error or a joke; expecting Gyeongsang pitch to carry Seoul meanings.
- **Minimal pairs:** pitch-distinguished words in Gyeongsang [I] (families described by label; members to be drawn from the NIKL dictionary when authored [I]).
- **Scoring:** recognition only. Recognition only. Mastery profile R (`notes/ko.md`, Mastery profiles).
- **Sources:** CEFR (shared id); map row, `docs/curriculum/ko.md` [V-doc]; interim notes block, reviewed in `docs/curriculum/reviews/ko.md` [V-doc]

## Speech technology notes

- **Recognition quality.** Omnilingual reports CER 5.8 for `kor_Hang`; ElevenLabs Scribe puts
  Korean in its "Good" bucket [V-doc: `docs/languages/ko.md` S5 and S1]. Azure pronunciation
  assessment `ko-KR` exists as a benchmark (`docs/languages/ko.md` §4) [V-doc].
- **What a transcript can score** (map, Pronunciation inventory notes) [V-doc]: weakly, a wrong
  stop series or vowel only where it yields another word (불/풀/뿔; 어/오), a wrong ending, or
  missing linking where the recogniser outputs a different word; and only when decoding is not
  biased towards the expected answer (`speaking-engine-design.md`).
- **What it cannot score:** the ㅐ/ㅔ merger, the sound changes (the transcript is in standard
  spelling), aspiration and tenseness when the word is still recognised, pitch and phrasing.
  These wait for the pronunciation card's audio scoring (MMS or Omnilingual, owner decision) [V-doc].
- **TTS.** Seoul-standard voices produce the sound changes correctly in most cases [I, not
  measured]. Review a sample of the pronunciation-spelling layer against TTS output for the top
  1,000 words before release *(judgement)*.
- **Numbers.** Native and Sino-Korean numbers are both written with digits; TTS and the
  recogniser can read a digit in the wrong system (세 시 vs 삼 시) [I, not measured]. Content
  writes the counter next to the number and checks the audio of every price, time and age item.
- **Loanwords and Latin script.** English words and brand names in Latin script inside Korean
  text are read unpredictably [I, not measured]; content writes loans in Hangul (loanword
  orthography).
- **Variety.** Recognisers are trained mostly on standard speech; dialect clips in the feed are
  not used for speaking items [I].

## Sources

**From other Okiri documents [V-doc]:** `docs/curriculum/ko.md` (Pronunciation inventory notes,
Contrast notes, Script track), the interim `docs/curriculum/notes/ko.md` §3 and pronunciation
blocks (now migrated), `docs/languages/ko.md` (§4 speech stack, §E.2 pronunciation spelling, S1,
S5), `docs/non-latin-foundation.md` §2, `docs/curriculum-map.md` D8, `speaking-engine-design.md`.

**From knowledge, not opened [I]:** Lee, Hyun Bok (1993) "Korean", *Journal of the International
Phonetic Association* 23(1), Illustrations of the IPA; Sohn, H.-M. (1999) *The Korean Language*,
CUP, ch. 7; the standard pronunciation rules (표준 발음법, 1988); Jun, S.-A. (1993, 2005) on Seoul
Korean intonational phonology; work on the pitch-based lax/aspirated contrast in Seoul Korean.

## Sources checked in the evidence pass (9 December 2026)

- Help:IPA/Korean (English Wikipedia, a secondary summary built on Lee 1999): https://en.wikipedia.org/wiki/Help:IPA/Korean, read 2026-12-09.
- PHOIBLE source page for Lee (1993), JIPA 23: https://phoible.org/sources/kor_lee1993, read 2026-12-09 (one Korean inventory; no segment list on that page).
- Not opened: the JIPA illustration itself (the Cambridge article URL answered HTTP 404).
