# Russian (ru): pronunciation and phoneme notes

```gate
language: ru
variety: Standard Russian (the literary norm) as really spoken, with the Moscow-based orthoepic pronunciation; other national and regional pronunciations accepted and recognised (as in the map header)
inventory_source: Yanushevskaya, I. & Bunčić, D. (2015). Russian. Illustrations of the IPA. Journal of the International Phonetic Association 45(2). doi:10.1017/S0025100314000395 [V, full text read 9 Dec 2026 at cambridge.org via doi.org]; Avanesov orthoepic tradition [I]
pronunciation_concepts: 21
written_by: session 8 migration agent, 9 Dec 2026, from the interim notes/ru.md §3 and its pronunciation blocks (reviewed by reviewers A and B), plus the JIPA article read today
```

**Status.** The full pronunciation notes for Russian, in the format of
`docs/languages/STANDARD.md` §2.3. The substance comes from the interim `notes/ru.md` §3 and its
21 pronunciation blocks, which both AI reviewers saw and the resolver corrected (findings A2,
A6–A9, A15, A17; `reviews/ru.md`). New in the migration (not seen by the reviewers): the IPA
tables and the statements tagged [V] below, checked against the JIPA Illustration of Russian
read today; every other phonetic claim keeps its [I] tag. **AI only:** no native speaker or
phonetician has checked this file.

**Two descriptive traditions.** The JIPA article transcribes phonemes in the St Petersburg
framework, with six vowel phonemes including /ɨ/; the Moscow school (Avanesov) treats [ɨ] as an
allophone of /i/ after hard consonants [V: the article states both views]. For teaching it makes
no difference: `the-y-vowel` is a separate target either way.

## Inventory

### Vowels

Stressed vowels, phonemic, with the main allophones. Source: Yanushevskaya & Bunčić (2015),
"Vowels" and "Stress and intonation" [V, read 9 Dec 2026]; the table layout is ours.

| Phoneme | Letters (stressed) | Main realisations | Note |
|---|---|---|---|
| /i/ | и (after soft consonants and initially) | [i] | |
| /ɨ/ | ы (after hard consonants) | [ɨ], often diphthongised towards [ɨi] word-finally | Allophone of /i/ in the Moscow school |
| /e/ | е, э | front and closer between soft consonants; retracted after hard ones | |
| /a/ | а, я | open central [a] after hard consonants; fronted to [æ] between soft ones | |
| /o/ | о, ё | a diphthongoid, rounding weakening through the vowel | |
| /u/ | у, ю | [u] | |

**Unstressed vowels** [V, same source]: only /i ɨ a u/ occur unstressed in standard
pronunciation (/e/ and /o/ do not, except in a handful of loans). Two degrees of reduction: the
first degree in the syllable just before the stress (and word-initially), where /a/ (spelt а or
о) is [ɐ] (Moscow) or [ʌ] (St Petersburg); the second degree in all other unstressed syllables,
where it is [ə]. After soft consonants unstressed /a/ merges with /i/ as [ɪ] (ikanye). After the
hard hushers unstressed е and а move towards ы [I; the article names the term ykan'e]. In
unstressed endings я and а are a weak schwa [I]. Spelling does not show any of this, so stress
controls the sound (`vowel-reduction`). No phonemic vowel length; unstressed vowels are shorter.

### Consonants

Phonemes, hard (non-palatalised, velarised) and soft (palatalised). Source: Yanushevskaya &
Bunčić (2015), "Consonants" [V, read 9 Dec 2026]. The article's own consonant chart is an image
that was not read; the cells below are placed from the article's prose and the standard
description [I for the layout].

| Manner | Labial | Dental | Postalveolar / alveolo-palatal | Palatal | Velar |
|---|---|---|---|---|---|
| Plosive | p pʲ, b bʲ | t tʲ, d dʲ | | | k kʲ, ɡ ɡʲ |
| Affricate | | t͡s (hard only) | t͡ɕ (soft only) | | |
| Fricative | f fʲ, v vʲ | s sʲ, z zʲ | ʂ ʐ (hard only; [ʃˠ ʒˠ] or [ʂ ʐ]); ɕː (written /ʃʲː/ in the article; soft only) | | x xʲ |
| Nasal | m mʲ | n nʲ | | | |
| Lateral | | l [ɫ], lʲ | | | |
| Trill / tap | | r (trill in careful speech), rʲ (usually a tap [ɾʲ]) | | | |
| Approximant | | | | j | |

Facts read at source [V]: the hard/soft opposition covers almost all consonants; /ʃ ʒ/ and the
hard affricate have no soft partner, and the soft affricate and /ʃʲː/ no hard partner (the
article prints the affricate symbols as images, so their identity as t͡s and t͡ɕ is [I]); hard
consonants are velarised, most audibly /l/ [ɫ] and /ʃ ʒ/; soft /tʲ dʲ/ are normally affricated;
soft velars are fronted; /v vʲ/ are often weak or approximants in spontaneous speech; voiceless
plosives are unaspirated; only voiceless obstruents occur word-finally; a preceding consonant is
voiced before a voiced obstruent other than /v vʲ/; long consonants arise across morpheme
boundaries and in loans; clusters of three or more are often simplified. The older
bisegmental pronunciation of щ is obsolete.

**Tone and pitch accent:** none. Stress is free and mobile (Prosody).

## Sound and spelling

What a learner needs to read aloud and to spell from sound [I unless tagged]:
- **Consonant letters** map nearly one to one onto consonants; whether a consonant is hard or
  soft is shown by the **following letter**: а, о, у, ы, э after a hard consonant; я, ё, ю, и, е
  after a soft one; ь after a soft consonant with no vowel (`script-vowel-letter-pairs`,
  `hard-and-soft-consonants`).
- **Exceptions to the softening:** ж, ш, ц are hard and ч, щ soft whatever follows; in many
  loans the consonant before е stays hard, learnt per word [V: the article notes hard consonants
  before /e/ in loans].
- **Я, Ю, Е, Ё** add a y-sound [j] at the start of a word, after a vowel and after ь or ъ.
- **Ъ** separates a prefix from a following я, ю, е, ё; **ь** also marks infinitives in -ть and
  many feminine nouns.
- **Spelling rules after velars and hushers:** и, а, у (not ы, я, ю) after ж, ш, ч, щ; и after
  к, г, х (`script-hushing-letters`, `adjective-agreement-nominative`).
- **Vowel letters depend on stress:** unstressed о is read as а-like, unstressed е and я as
  и-like after soft consonants (Inventory). Learner text prints stress marks that fade per word,
  and always prints ё (`script-yo-and-stress-marks`); ordinary text writes ё as е.
- **Frequent exceptions** (`spelling-pronunciation-exceptions`): г said as в in -ого/-его and in
  the word for today; ч said as ш in что and the -чн- set; -тся/-ться as one long ц; сч, зч, жч
  as long щ; silent letters in -лнц-, -рдц-, -вств-, -стн-; long consonants at prefix joins and
  in double letters.
- **Letter names and spelling aloud:** `alphabet-and-spelling-aloud`; Latin letters said the
  Russian way in emails and brands.

## Prosody

- **Word stress** [V: Yanushevskaya & Bunčić 2015]: free (any syllable); prominence is mainly
  duration and vowel quality; in most words stable through the paradigm, but a large number of
  common words move it (the city/cities type). Stress distinguishes homographs [I]
  (`mobile-word-stress`, `stress-patterns-in-paradigms`). No tone, no pitch accent.
- **Rhythm:** stress-timed in effect, with strong reduction away from the stress and clitics
  leaning on the next word (`rhythm-and-reduction`) [I].
- **Intonation** [V for the two facts tagged, same source]: question-word questions fall like
  statements [V]; yes/no questions have no final rise but a rise-fall (H*L) on the focally
  accented syllable [V]. Okiri teaches Bryzgunova's intonation constructions: IK-1 (statement),
  IK-2 (question-word question), IK-3 (yes/no question, the only marker when there is no
  particle such as ли or разве and no tag), IK-4 (the "and what about…?" question) at A1–A2,
  IK-5 to IK-7 (exclamation, surprise, irony) at C1 [I]. Note: the JIPA article says Bryzgunova
  (1977) distinguishes **five** basic contours [V]; the seven-construction system used here is
  her later description as taught in Russian-as-a-foreign-language courses [I], to be checked
  (review log D10).

## Connected speech

- **Voicing assimilation** inside words and across word boundaries: a voiced obstruent other
  than в voices the consonant before it; a voiceless one devoices it; sonorants and в never
  trigger voicing [V: Yanushevskaya & Bunčić 2015, for the trigger rule]
  (`devoicing-and-assimilation`). Final devoicing in every word [V].
- **Prepositions and не** are proclitics, said as one word with what follows: voicing across the
  join, the extra -о (во, со, ко) before some clusters, and stress moving onto a preposition or
  не in set pairs (`prepositions-and-clitics-in-speech`) [I].
- **Assimilation of softness and place** in some clusters (the article's examples include с
  before a soft ч said as a soft ш) [V]; the hushers never soften to a following soft consonant
  [V].
- **Cluster simplification** of three or more consonants [V]; silent letters in fixed clusters
  (Sound and spelling) [I].
- **Fast-speech reductions** heard constantly in the feed: the clipped hello, "now", "what",
  "says", shortened patronymics (`fast-speech-forms`, `everyday-spoken-forms`; recognition only)
  [I]. Subtitles normalise them away (`frequency/ru.md`, Checks).

## Varieties

- **Taught:** the Moscow-based literary standard (orthoepic dictionaries) [I]. The JIPA speaker's
  [ɐ] versus [ʌ] in the first degree of reduction is one Moscow/St Petersburg difference [V].
- **Accepted and recognised, never marked as error:** Russian as spoken in Belarus, Kazakhstan,
  Ukraine, the Baltic states, Israel and elsewhere; northern okanye (unstressed о kept as о),
  the southern fricative г [ɣ], and other regional features (`regional-pronunciation-recognition`
  C1, `regional-accents` C2, `social-meaning-of-variation` C2) [I].
- **Non-standard, flagged gently:** a softened ц, and softened ш and ж, are non-standard [V: the
  article calls them non-standard], heard in some regional accents; feedback only.
- **What the learner hears:** recognisable regional and national accents in the feed from B2
  (map, feed media) *(judgement)*.

**Hardest contrasts per native language** (summary; detail in `ru.md` §5) [I]:

| Native | Hardest | Positive transfer |
|---|---|---|
| en | hard/soft pairs, ы, vowel reduction placement, rolled r, stress placement | reduction exists in English |
| es | reduction (reads every о as о), ы, ш/щ, clusters | trilled r, five vowels |
| zh-Hans | clusters (vowel insertion), final consonants, voicing, stress heard as tone | pinyin sh and r give a start on ш and ж (partial) |
| hi | palatalisation, ы, clusters at word edges | dental т/д, retroflex-like ш |
| pt-BR | ы, hard/soft beyond t/d, the strong r (velar or glottal fricative) used for р | reduction, palatalised t/d before i, the intervocalic tap |
| fr | stress (fixed final in French), hard/soft, rolled r | ш/ж (French ch, j), tu/vous habits for register |

## Concept notes

One entry per pronunciation concept of the map (21), in map order. The level is shown at the
start of each target. Minimal pairs are labels or single words, tagged; no sentences are
invented.

### `hard-and-soft-consonants`
- **Target:** (A1) velarised (hard) versus palatalised (soft) consonants for most pairs (t/tʲ, l/lʲ, n/nʲ…) [V JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015), doi.org/10.1017/S0025100314000395, read 2026-12-09]; ж, ш, ц always hard; ч, щ, й always soft [I]. Named target: the dark, velarised hard л versus soft ль; es, fr, pt and hi learners use a clear l for both.
- **Common errors:** en, es, fr, pt produce no palatalisation or add a full y-glide; hi has no palatalisation contrast.
- **Minimal pairs:** Families by label: hard versus soft final consonant (a word with and without ь); hard versus soft before а/я; hard л versus soft ль. Single words: мат/мать, брат/брать, угол/уголь, лук/люк [I].
- **Scoring:** transcript-only today (did ASR hear the intended word); phoneme scoring later. Minimal-pair families by label: hard versus soft final consonant (word with and without ь); hard versus soft before а/я; hard л versus soft ль. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: listening discrimination first (pairs), then imitation; mastery is listening accuracy (pronunciation excluded from level-up, D8).
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `mobile-word-stress`
- **Target:** (A1) stress can fall anywhere and move within a paradigm; stress distinguishes words (homographs).
- **Common errors:** en stress by English pattern; fr final stress; es/pt penultimate default.
- **Minimal pairs:** Stress homographs: за́мок/замо́к, му́ка/мука́, пла́чу/плачу́ [I]; stress moving in one paradigm: го́род/города́ [V: cited in Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026]].
- **Scoring:** stress position is judged by ASR word match plus, later, a stress classifier; marks on all A1 learner text. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: tap-to-hear, stress-mark tasks (mark the stressed vowel); mastery: stress-marking accuracy on known words.
- **Sources:** ZAL [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `vowel-reduction`
- **Target:** (A1) unstressed о and а merge (akanye), in two degrees: a-like just before the stress, a weak schwa elsewhere [V JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015), doi.org/10.1017/S0025100314000395, read 2026-12-09]; before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa, not и [I].
- **Common errors:** es, fr, hi read every о as о (spelling pronunciation); pt positive transfer.
- **Minimal pairs:** Not a minimal-pair concept: the same root with о stressed and unstressed (вода́/во́ды type) [I]; words that merge under reduction (лиса/леса type, ikanye) [I].
- **Scoring:** transcript-only; unreduced о is an accent marker, rarely an intelligibility problem. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: listen-and-spell (which letter?) tasks, linking to stress; mastery: listening-spelling accuracy.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `the-y-vowel`
- **Target:** (A1) ы (close central unrounded) versus и; ы follows hard consonants.
- **Common errors:** all native languages substitute и or a diphthong.
- **Minimal pairs:** был/бил, мыл/мил, быть/бить (hard consonant + ы versus soft + и) [I].
- **Scoring:** minimal pairs by label (hard consonant + ы versus soft + и); transcript-only. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: discrimination then imitation; mastery: listening discrimination ≥ 90%.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `devoicing-and-assimilation`
- **Target:** (A1) final devoicing (b→p, d→t, z→s, v→f, g→k, zh→sh) and regressive voicing assimilation across obstruent clusters [V JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015), doi.org/10.1017/S0025100314000395, read 2026-12-09]; the exact trigger set (voiceless obstruents voice only before б, г, д, ж, з; в, which itself devoices, and the sonorants м, н, л, р, й never trigger voicing) [I].
- **Common errors:** en, fr voice final consonants; spelling-based voicing.
- **Minimal pairs:** Word-final homophones: луг/лук, код/кот, плод/плот [I]; the year form god said with a final [t] [V: Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026]].
- **Scoring:** transcript-only; spelling-pronunciation cases flagged. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: "spelt X, said Y" listening tasks; mastery: dictation accuracy on devoiced words.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `hushing-sounds`
- **Target:** (A1) hard ш, ж (retroflex-like) versus soft long щ; ч soft; ц hard [I].
- **Common errors:** ш/щ merged (all); ц as s plus t in two syllables (zh pinyin c helps).
- **Minimal pairs:** ш versus щ: шёлк/щёлк [I]; ш versus с: шил/сил [I]; ц heard as one affricate, not т + с (label).
- **Scoring:** transcript-only; ш/щ minimal pairs by label. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: discrimination drills; mastery: listening accuracy on ш/щ.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `rolled-r`
- **Target:** (A1) tap/trill р and soft рʲ.
- **Common errors:** en approximant; fr uvular; pt-BR: the intervocalic tap transfers (positive), but the strong r (velar or glottal fricative) must not be used for р; es positive transfer.
- **Minimal pairs:** р versus л: рад/лад, рак/лак [I]; hard р versus soft рь: рад/ряд [I].
- **Scoring:** a clear tap is accepted; an approximant (en), a uvular (fr) or a velar or glottal fricative (pt-BR strong r) is feedback, not a fail. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: imitation with slowed audio; not gated.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Target:** (A1) letter names (э, ы, ь, ъ names), spelling names and addresses aloud; Latin letters as Russians say them in emails and brands.
- **Common errors:** using English letter names for Latin letters in Russian speech.
- **Minimal pairs:** Letter names by label: е versus э, и versus ы, ь versus ъ; Latin letters as said in Russian (label) [I].
- **Scoring:** listening-to-typing (spelled dictation). Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: dictation of spelled names and emails; mastery: dictation accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; notes entry in `notes/ru.md` [V-doc]

### `question-intonation`
- **Target:** (A1) yes/no question (IK-3: sharp rise on the questioned word, then fall) versus statement (IK-1); in a yes/no question without ли, разве or a tag, this rise is the only marker [I]; question-word questions fall (IK-2) [V JIPA Illustration of Russian (Yanushevskaya & Bunčić 2015), doi.org/10.1017/S0025100314000395, read 2026-12-09].
- **Common errors:** en, fr, pt final rise instead of a rise on the focus word; zh hearing pitch as tone.
- **Minimal pairs:** By label only: the same words said as a statement (IK-1) and as a yes/no question (IK-3 on the focus word); no sentence is written here (no invented text).
- **Scoring:** not scored automatically; listening discrimination scored. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: audio-only: question or statement? then imitation; mastery: discrimination accuracy.
- **Sources:** Bryzgunova [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `consonant-clusters`
- **Target:** (A2) long initial and final clusters without epenthetic vowels; silent consonants in a few frequent clusters (-вств-, -стн-, -здн-, -лнц-, -рдц- type); сч, зч, жч read as long щ; -тся/-ться as one long ц; long consonants at prefix joins and in double letters (long in careful speech) [I].
- **Common errors:** zh, hi, es, pt insert vowels; en usually fine.
- **Minimal pairs:** By label: words with long initial clusters said with and without an inserted vowel; silent letters in a frequent greeting and in -стн-, -здн- words [I].
- **Scoring:** transcript-only; an inserted vowel that changes the word fails ASR. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: build-up drills (from the end of the cluster); not gated.
- **Sources:** Avanesov [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `spelling-pronunciation-exceptions`
- **Target:** (A2) г said as в in -ого/-его and сегодня; ч as ш in что and the -чн- list (конечно and a short set of others); -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-; loanwords with a hard consonant before е (flagged per word) [I].
- **Common errors:** spelling pronunciation (all).
- **Minimal pairs:** By label: что (ш) versus чтобы (ш as well) versus почта (ч); -ого (г said as в) versus много (г said as г) [I].
- **Scoring:** transcript-only; reading-aloud tasks. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: "spelt X, said Y" cards; mastery: reading-aloud accuracy on the list.
- **Sources:** Avanesov [I]; notes entry in `notes/ru.md` [V-doc]

### `intonation-constructions`
- **Target:** (A2) IK-1 (statement), IK-2 (question word, emphasis), IK-3 (yes/no), IK-4 ("and what about…?") [I].
- **Common errors:** final rise everywhere; IK-2 heard as rude by en speakers.
- **Minimal pairs:** By label: IK-3 versus IK-4 on the same incomplete question; IK-1 versus IK-2 on a question-word question.
- **Scoring:** not automatic; listening discrimination scored. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: discrimination, then imitation with pitch display; not gated.
- **Sources:** Bryzgunova [I]; notes entry in `notes/ru.md` [V-doc]

### `rhythm-and-reduction`
- **Target:** (B1) stress-timed rhythm; second-degree reduction far from the stress; clitics leaning on hosts.
- **Common errors:** syllable-timed reading (es, fr, hi).
- **Minimal pairs:** By label: a function word said in full versus leaning on the next word; stressed versus far-pretonic syllable in one long word.
- **Scoring:** not automatic; listening tasks. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: shadowing with captions; not gated.
- **Sources:** Avanesov [I]; notes entry in `notes/ru.md` [V-doc]

### `fast-speech-forms`
- **Target:** (B1) heavily reduced forms of fast speech (says, now, hello, shortened patronymics).
- **Common errors:** failure to map reduced to full form.
- **Minimal pairs:** By label: the full form versus the reduced fast-speech form of the same word (says, now, hello, a patronymic); recognition only.
- **Scoring:** recognition only. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: match reduced audio to the written form; mastery: recognition accuracy.
- **Sources:** Avanesov [I]; [I] (judgement); notes entry in `notes/ru.md` [V-doc]

### `prepositions-and-clitics-in-speech`
- **Target:** (B1) preposition + word as one phonetic word; voicing assimilation across the join (в, с, к), triggered only by a voiced obstruent, never by a sonorant or в; во, со, ко before some clusters; stress shifting onto the preposition (на́-, за́-, по́- in set pairs) or onto не (with был, было, были) [I].
- **Common errors:** pausing after prepositions; stress kept on the noun in set pairs; не stressed never.
- **Minimal pairs:** в/во and с/со before some clusters (label); stress moving onto a preposition or не in set pairs (на́ пол type, label) [I]; voicing across the join (с + voiced obstruent) [V: Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026]].
- **Scoring:** transcript-only; listening segmentation tasks. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: segmentation listening (where are the word breaks?), imitation; not gated.
- **Sources:** Avanesov [I]; ZAL [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `stress-patterns-in-paradigms`
- **Target:** (B2) main mobile stress patterns (fixed stem, fixed ending, shifts in plural, shifts in past feminine) [I, ZAL].
- **Common errors:** stress kept fixed across the paradigm.
- **Minimal pairs:** Stress classes by label: stable stem, stable ending, mobile; руки́ (genitive singular) versus ру́ки (nominative plural) [I]; го́род/города́ [V: Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026]].
- **Scoring:** stress position in read-aloud tasks; transcript-only today. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: pattern groups; mastery: stress-marking on unseen forms of known words.
- **Sources:** ZAL [I]; Yanushevskaya & Bunčić 2015 (JIPA) [V, read 9 Dec 2026] for the phonetic facts it states (see Inventory); notes entry in `notes/ru.md` [V-doc]

### `contrastive-stress-intonation`
- **Target:** (B2) moving the main accent (IK-2) for contrast and correction.
- **Common errors:** contrast by word order alone; en-style final rise.
- **Minimal pairs:** By label: the same phrase with the main accent on different words, each answering a different question.
- **Scoring:** not automatic. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: "which word is contrasted?" listening; not gated.
- **Sources:** Bryzgunova [I]; notes entry in `notes/ru.md` [V-doc]

### `expressive-intonation`
- **Target:** (C1) IK-5 to IK-7 (exclamation, admiration, irony/impatience) [I, Bryzgunova].
- **Common errors:** reading irony literally.
- **Minimal pairs:** By label: IK-5 to IK-7 on the same short exclamation or reply.
- **Scoring:** not automatic; listening interpretation. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: emotion identification in clips; not gated.
- **Sources:** Bryzgunova [I]; notes entry in `notes/ru.md` [V-doc]

### `regional-pronunciation-recognition`
- **Target:** (C1) northern okanye, southern fricative г, and the standard as spoken in Belarus, Kazakhstan, Ukraine, the Baltics, Israel and elsewhere [I].
- **Common errors:** treating regional forms as mistakes.
- **Minimal pairs:** By label: standard plosive г versus the southern fricative [ɣ]; standard akanye versus northern okanye (unstressed о kept as о).
- **Scoring:** recognition only; never a production target or error. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: listening comprehension across varieties; mastery: comprehension accuracy.
- **Sources:** Avanesov [I]; notes entry in `notes/ru.md` [V-doc]

### `prosody-for-precision`
- **Target:** (C2) full control of stress, rhythm, melody for fine distinctions.
- **Common errors:** residual L1 rhythm.
- **Minimal pairs:** By label: contrasts of focus, rhythm and melody in long utterances; no minimal pairs.
- **Scoring:** not automatic; rubric on recordings later. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: shadowing and reading aloud; not gated.
- **Sources:** Bryzgunova [I]; notes entry in `notes/ru.md` [V-doc]

### `regional-accents`
- **Target:** (C2) regional and national varieties at natural speed.
- **Common errors:** none expected at this level beyond fatigue with unfamiliar varieties.
- **Minimal pairs:** By label: the same passage in several national and regional varieties; comprehension only.
- **Scoring:** comprehension only. Pronunciation concepts never count for level-up (owner decision D8); transcript matching catches errors that change the word, not accent quality. Teaching: varied authentic audio; mastery: comprehension accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; notes entry in `notes/ru.md` [V-doc]

**What the pronunciation card shows** (from the interim notes) [I]: the word with its stress
mark and ё; a reduction hint (unstressed о shown as "sounds like а"); hard/soft notation for the
consonant in focus; the minimal-pair family by label; tap-to-hear normal and slowed audio; for a
recognition-only concept, a "listen only" badge.

## Speech technology notes

- **Speech recognition** [I unless tagged]: Russian is high-resource; Whisper-class and
  MMS-class recognisers transcribe it well. Transcript-only scoring (owner decision D8) can
  judge word identity (stress errors that change the word, hard/soft pairs that change the word,
  inserted vowels) but not reduction quality or intonation. Not measured for Okiri's recordings.
- **Benchmark:** Azure pronunciation assessment lists `ru-RU` [V-doc: `ru.md` §4, read
  8 Dec 2026], usable to check the MMS-based scorer on the same recordings; the scorer stays the
  MMS-based one (owner decision).
- **Speech synthesis** [I]: good quality; the risks are **stress on homographs and rare words**
  and ё/е confusion when the input lacks ё. Feed TTS text with ё restored and, for homographs,
  explicit stress marks (brief §E.2) *(judgement)*. Stress-mark generation accuracy for captions
  is a map judgement call (8); not measured.
- **Numbers, abbreviations, loans** [I]: numerals must be expanded in the right case before
  TTS (the case depends on the noun and the preposition), initialisms read as letters or as
  words (`acronyms-and-stump-compounds`), and loanwords with a hard consonant before е may be
  read with a soft one; content should pass expanded, stress-marked text. Not measured.
- **Variety:** recognisers trained on standard speech may do worse on regional accents; regional
  speech is a listening target, never scored as error. Not measured.
- **Not scored, feedback only:** intonation construction, rhythm, regional variants.

## Sources

- Yanushevskaya, I. & Bunčić, D. (2015). Russian. *Illustrations of the IPA*, Journal of the
  International Phonetic Association 45(2). https://doi.org/10.1017/S0025100314000395 (resolves to
  https://www.cambridge.org/core/product/identifier/S0025100314000395/type/journal_article).
  Re-read in the evidence pass 2026-12-09 through a page summary (the article text is not
  reproduced by the fetch tool); only claims the summary states were upgraded.
- Avanesov, Bryzgunova, Zaliznyak (ZAL): reference works, not opened [I].
