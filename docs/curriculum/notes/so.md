# Somali (so): grammar and usage notes

```gate
language: so
concepts: 219
written_by: Claude (session 8 author agent), 9 December 2026, with the workflow resolver's revision the same day; migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 9 December 2026
```

**Status.** `docs/languages/STANDARD.md` §2.2: one entry per concept of `docs/curriculum/so.md`,
in map order, with the five fields Form, Use, Pitfalls, Teach and prove, Sources. **AI only:** no
native speaker or Somali linguist has reviewed the map or these notes, and none is assumed or
promised. The two independent AI reviews, the resolution and the disagreement log are in
`docs/curriculum/reviews/so.md`.

**What the migration did (9 December 2026).** The interim notes (format of
`docs/curriculum/notes/README.md`) were re-laid into the standard without dropping content:
- the old §1 completeness table is now the map's `## Completeness checklist` (coverage block);
- the old §2 blocks are the entries below. Old field names map as follows: *Form*, *Scope*,
  *Scope and size*, *Contrast* and *Frame by label* → **Form** (with *Each entry carries*,
  *Frequency band* and *Also in the slot* appended); *Meaning and use*, *Situation* and
  *Register boundary* → **Use**; *Typical errors* plus the map's contrast notes for the id
  (and, for pronunciation, the old hard-contrast table rows) → **Pitfalls**; *Teach and test*,
  *Scored how*, *Minimal-pair families* and *Mastery* → **Teach and prove**; the map row's
  source column plus the tags already in the block → **Sources**;
- where an old block had no text for a field, the migration filled it from the map row's
  description (marked "As the map describes it" or "Scope as in the map row") or, for
  Pitfalls, with a category default marked "(migration default)". These fills are listed in the
  review file's "Post-review changes (migration)"; the reviewers did not see them;
- the old §3 (pronunciation, tone and phonemes) is `docs/curriculum/phonology/so.md`;
- the old §4 (frequency plan) is `docs/curriculum/frequency/so.md`;
- the old §5 open questions are owner rows in the review file and judgement calls 13–26 of the
  map; the old §6 sources are at the end of this file.

**Variety taught (from the map):** Standard Somali, the Northern-based standard of national
radio and TV, BBC Somali and VOA Somali, written in the official Latin alphabet of October 1972.
Benaadir (Mogadishu) forms and the dh/r spellings are accepted in grading and labelled; Maay is
a separate language, recognised at C2 only. Diaspora English mixing and the Arabic religious
formulas are taught as real usage, never required [V-doc: `docs/curriculum/so.md`, "Dialect,
orthography and the code-switching decision"].

**Evidence tags** (`docs/languages/STANDARD.md` ground rules): **[V]** read today at a named
source; **[V computed]** counted today by Okiri's own script (counts are in
`docs/curriculum/frequency/so.md`); **[V-doc]** from another Okiri document (readings the map
made on 8 December are tagged [V-doc: so.md …]); **[V-att]** attested in a named corpus or
text; **[I]** from knowledge, unverified (Saeed 1999 and 1993, Orwin 1995, Zorc and Osman 1993,
cited from memory). Corpus counts say where a form occurs; they do not verify a gloss or an
analysis. Somali forms below are morphemes, markers, particles, function words and single
citation forms used as labels; **there are no invented example sentences** (`can-do.md` §3).
Multi-word fragments appear only where attested ([V-att] or [V-doc] to an attestation).

**Recognition-only concepts** (map grading note 1, and the future `recognitionOnlyIds`):
`vowel-harmony-so`, `pitch-accent-so`, `pitch-in-connected-speech`, `expressive-intonation`,
`north-south-accent-recognition`, `clan-and-lineage-awareness`, `youth-and-diaspora-slang`,
`strong-language-awareness`, `religious-register-recognition`, `alliteration-and-verse-forms`,
`maay-and-benaadir-recognition`, `regional-accents`.

**Evidence on the two paths** (resolver, 9 Dec 2026). Every entry's Teach and prove ends with a
mastery rule, either written for it or the default for its category ("default (preamble)").
- **Lesson path** (lesson, review and chat items) gives recognition *and* productive evidence:
  multiple choice, listen-and-choose, fill-the-suffix, frame completion, typed or spoken recall,
  Kiri chat turns.
- **Feed path** gives **recognition evidence only**: a tap-to-learn on a caption span tagged with
  the concept; a comprehension question on a caption span that contains the form or marker; a
  fused-form segmentation item ("which markers are in this word?") on a clip. Passive exposure
  (a clip watched) is logged but is never evidence. Productive evidence always comes from lesson
  or chat items.
- **Category defaults:** grammar = 8/10 recognition items (at least 3 of them from the feed)
  plus correct form in 2 of 3 fresh recall or production items; vocabulary = 80% recall with the
  article on a review set plus 8/10 clip taps answered; phrasing = the frame produced with the
  right register in 4/5 role-play or chat turns; register = 8/10 choices of the appropriate
  form, plus one productive use where the concept is productive; pronunciation (not counted for
  level-up) = 8/10 listen-and-choose plus the transcript-only check where scored;
  recognition-only = 7/10 comprehension or listen-and-choose, lesson or feed. An entry without
  its own mastery wording uses its category default.

Native-language codes: en, es, zh-Hans, hi, pt-BR, fr. "Heritage" means Somali-British and
Somali-American learners who understand more than they produce.

**What was verified on 9 December 2026** (details and URLs in `docs/curriculum/frequency/so.md`
and the sources below): the FineWeb-2 card and licence, ODC-By 1.0, the Common Crawl terms, the
FLEURS card and the FLoRes README [V]; the FineWeb-2 `som_Latn` test split and the FLEURS `so_so`
transcripts counted [V computed]; Leipzig, FrequencyWords, wordfreq and Universal Dependencies
checked and found not to serve Somali [V]. Everything else about Somali grammar and sound is [I]
or [V-doc].


## A1

### `noun-gender-so`
- **Form:** masculine and feminine; the *written* bare noun rarely shows which; gender surfaces in
  the article (*-ka* against *-ta*), demonstratives, possessives and verb agreement (*t-* forms). In
  speech the accent largely predicts it: high pitch on the second-last mora for most masculines, on
  the last mora for most feminines [I, Sae99; verify]. Weak ending tendencies: nouns in *-e* mostly
  masculine, many in *-o* feminine [I].
- **Use:** grammatical, with natural sex for people and animals; many gender pairs differ only in
  pitch (`pitch-accent-so`).
- **Pitfalls:** en, zh-Hans: ignore gender; es, pt-BR, fr, hi: carry over their own noun's gender,
  which rarely matches; heritage: usually right by ear, wrong in writing. Map contrast notes: en:
  English has no grammatical gender; plurals that switch gender surprise everyone; es: grammatical
  gender is familiar, but the Somali gender of a noun rarely matches the Spanish one, and plurals
  can switch gender; pt-BR: gender helps the idea of agreement but not the assignments; fr: gender
  is familiar but assignments differ.
- **Teach and prove:** every noun card shows the article form (*-ka*/*-ta*), never the bare noun
  alone; test by choosing the article for a pictured noun, then a free definite answer. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I, Sae99; verify], [I].

### `definite-article-ka-ta`
- **Form:** *-ka*/*-ta* with sound-conditioned variants: *-ga*, *-ha*, *-a* (masc.); *-da*, *-sha*,
  *-dha* (fem.), chosen by the noun's last sound.
- **Use:** definiteness and the carrier of gender; no indefinite article (bare noun = a, some).
  Attested *magaalada* [V-doc: so.md, attested there 8 Dec in BBC Somali].
- **Pitfalls:** all: always *-ka*/*-ta* without assimilation; en, fr, es: look for a free article
  word; writing the article as a separate word. Map contrast notes: zh-Hans: Mandarin has almost no
  inflection; the suffixes are the main load. Teach them visually, one slot at a time.
- **Teach and prove:** chunk the 20 commonest nouns with article first, then the assimilation table
  by final sound; test with fill-the-suffix and dictation; mastery = right variant on an unseen noun
  of a taught ending. A1 productive items avoid a definite, non-focused subject (which needs
  *-ku*/*-tu*, `subject-case-ku-tu`, A2) except in listed chunks such as the introduction frame.
- **Sources:** Map row source: Sae99 [I]; Sae93 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec in BBC Somali].

### `independent-pronouns-so`
- **Form:** *aniga, adiga, isaga, iyada, annaga, innaga, idinka, iyaga* (with short variants *ani,
  adi* in speech).
- **Use:** standalone answers, emphasis, after *iyo*, before focus markers; not the normal subject
  marker (the clitic is).
- **Pitfalls:** en, es, fr: use them where the clitic belongs; zh-Hans: drop the clitic because
  Mandarin repeats the pronoun instead.
- **Teach and prove:** contrast "who? – me" answers with ordinary statements; test by choosing
  pronoun or clitic in a gap. Mastery: grammar default (preamble): 8/10 recognition (3+ from the
  feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `inclusive-exclusive-we-so`
- **Form:** *annaga* (we, not you) and *innaga* (we, including you), with clitics *aannu* and
  *aynu*.
- **Use:** inclusive when the listener is part of the group; the map flags that Southern and
  diaspora speech may blur it (verify).
- **Pitfalls:** the contrast is new to en, es, fr, pt-BR and hi speakers; zh-Hans speakers may know
  the northern *zánmen*/*wǒmen* split, a useful parallel.
- **Teach and prove:** picture items (speaker and listener inside or outside a circle); accept
  either form in grading until the reviewers settle variation; mastery = correct choice in 4/5.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `waa-declarative`
- **Form:** *waa* and its fusions with subject clitics: *waan, waad, wuu, way, waannu, waynu,
  waydin*.
- **Use:** the plain statement marker when nothing is focused; one of three marker choices
  (`information-structure-choice`). Very frequent (*waa* in the top 20 forms of both corpora counted
  today [V computed, `frequency/so.md`]).
- **Pitfalls:** all: leaving the marker out; heritage: overusing *waa* where focus is expected. Map
  contrast notes: en: English marks focus with stress; Somali marks it with a word. Heritage
  speakers often overuse *waa* or drop markers.
- **Teach and prove:** teach *waan* + verb as the first frame; test by restoring the missing marker
  and by choosing the fused form for a given subject. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V computed, §4].

### `subject-clitics-so`
- **Form:** *aan, aad, uu, ay, aannu, aynu, aydin, ay*, fused onto *waa, baa, ma, in*, conjunctions
  and question words.
- **Use:** the near-obligatory subject marker; the independent pronoun is extra.
- **Pitfalls:** es, pt-BR, fr: treat the clitic as optional (pro-drop transfer the wrong way); en:
  write clitic and marker apart. Map contrast notes: es: pro-drop transfers well; the clitics are
  like a second set of pronouns. (Reviewer C: the map note concerns leaving out the independent
  pronoun, which Somali also allows; the subject clitic itself stays near-obligatory, so the
  error above still applies [I].)
- **Teach and prove:** one slot at a time on a colour-coded "marker + clitic" tile; test fused forms
  by recall; mastery = right fused form in a free sentence frame. Word division below B1: a split
  form (*waa aan* for *waan*) is accepted and flagged, never failed (map grading note 2).
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `copula-ahay-present`
- **Form:** *ahay, tahay, yahay, nahay, tihiin, yihiin*; the copula is usually absent after *waa*
  with a third-person noun predicate.
- **Use:** identity and description (I am a teacher, she is tall); with adjectives it fuses
  (`adjectival-verbs-yahay`).
- **Pitfalls:** en, fr, es: insert the copula everywhere; hi: put it in the wrong slot.
- **Teach and prove:** introductions frame (`introducing-yourself`); test person forms by recall and
  the zero-copula case by recognition. Mastery: grammar default (preamble): 8/10 recognition (3+
  from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `verb-agreement-so`
- **Form:** person endings on the tense suffix: *-aa* (I, he), *-taa* (you, she), *-naa* (we),
  *-taan* (you pl.), *-aan* (they), with assimilations (*-daa*, *-saa*).
- **Use:** agreement in person, number and gender; "you" and "she" share forms.
- **Pitfalls:** zh-Hans: no inflection habit; en: drops endings; all: the *t*-assimilation after
  some roots. Map contrast notes: zh-Hans: Mandarin has almost no inflection; the suffixes are the
  main load. Teach them visually, one slot at a time.
- **Teach and prove:** paradigm grid on the most frequent verbs first; test by choosing the form for
  a subject; mastery = correct endings on 3 verbs not drilled.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `present-general-aa`
- **Form:** root + *-aa* + person endings.
- **Use:** habits, facts, general truths; contrasts with the progressive for now.
- **Pitfalls:** en, es: use it for actions in progress; all: wrong vowel length (*-a* for *-aa*),
  which changes the form.
- **Teach and prove:** daily-routine frame; minimal contrast with `present-progressive-ayaa` in
  picture items. Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus
  correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `present-progressive-ayaa`
- **Form:** root + *-ayaa* (with person endings: *-aysaa*, *-aynaa*, *-ayaan*).
- **Use:** happening now and arranged near future; very frequent in speech and news.
- **Pitfalls:** confusing *-ayaa* with the focus marker *ayaa* (same shape, different slot); fr, es:
  overuse for habits.
- **Teach and prove:** now-vs-usually picture pairs; test by recognition then recall of the ending.
  Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of
  3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `past-simple-ay`
- **Form:** root + *-ay* + person endings (*-tay*, *-nay*, *-teen*, *-een*).
- **Use:** completed events; the tense of posts and reports.
- **Pitfalls:** all: hearing *-ay* as *-aa* (diphthong vs long vowel, `diphthongs-so`); en: no
  gender distinction for she in the past.
- **Teach and prove:** "what did you do" in a family-chat frame; dictation of *-ay*/*-aa* pairs.
  Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of
  3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `negation-ma-so`
- **Form:** *ma* + negative verb forms. Present by person: *-o* (I), *-tid* (you), *-o* (he), *-to*
  (she), *-no* (we), *-taan* (you pl.), *-aan* (they); past in *-in* for all persons; negative
  progressive *-ayo*, *-aysid*, *-ayso* … met as chunks at A1, the most frequent negative in speech
  (full set in `negative-paradigms-full`) [I, verify]; negative copula; answer *maya*.
- **Use:** main-clause negation; the negative past is invariant, a relief for learners.
- **Pitfalls:** confusing negative *ma* with question *ma* (they differ in pitch and in the verb
  form that follows); keeping *waa* in a negative.
- **Teach and prove:** flip affirmative frames to negative; test by choosing the verb form after
  *ma*; mastery = correct negative past and present in free answers.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I, verify].

### `yes-no-questions-ma`
- **Form:** *ma* fused with clitics (*miyaad, muu, may*); *miyaa* = *ma* + the focus marker (a
  question about a focused phrase, or stand-alone "really?"), not an English-style tag; the tag-like
  devices are *ma aha?* (444 bigram tokens in FineWeb-2 [V computed]) and sentence- initial
  *saw*/*sow*; answers *haa*/*maya* [I unless counted].
- **Use:** the standard yes/no question; intonation alone is not the main device (map judgement; the
  recognition point stays in `phonology/so.md`).
- **Pitfalls:** en, es, fr, pt-BR: rely on rising intonation and drop *ma*; heritage: use the tag
  only.
- **Teach and prove:** question-answer pairs cut from attested captions; test by forming the fused
  question word from a given subject. Mastery: grammar default (preamble): 8/10 recognition (3+ from
  the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I unless counted], [V computed].

### `focus-baa-ayaa-intro`
- **Form:** *baa*, *ayaa* after the focused phrase, as chunks in question-word questions and their
  answers.
- **Use:** marks the new or asked-about phrase; full choice at A2 and B1.
- **Pitfalls:** using *waa* in answers to who/what questions; en: stressing instead.
- **Teach and prove:** recognition first (find the focused word), then answer frames as fixed
  chunks. **A1 mastery** = 8/10 recognition items plus the listed answer chunks produced in 2 of 3
  recall items; free placement of the marker is A2 (`focus-baa-ayaa`). A1 productive items avoid
  subject-focus verbs except as listed chunks.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `question-words-so`
- **Form:** *maxaa, yaa, kuma/tuma, xaggee* (standard [I]; *xagee* accepted: 27 vs 34 in FineWeb-2
  [V computed]), *halkee, goorma, immisa, meeqa, sidee, kee, tee*; 'why' = *maxaa* / *maxay* … *u*
  (with the preposition *u* before the verb) [I].
- **Use:** they take the focus position and fuse with focus and clitics; *yaa* is attested in BBC
  Somali headlines [V-doc: so.md, attested there 8 Dec]. *yaa* asks about the subject, so its verb
  is in the reduced form (`reduced-verb-paradigm`): taught at A1 as fixed chunks with the frequent
  verbs, never analysed here.
- **Pitfalls:** zh-Hans: leave the word in situ; en: expect inversion; all: the k/t choice for
  which. Map contrast notes: zh-Hans: question words in the focus position, not in place as in
  Mandarin.
- **Teach and prove:** chunk the frequent fused forms, including the *yaa* + reduced-verb chunks;
  test listening for which question was asked; mastery = right question word in 4/5 recall items and
  8/10 listening items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I], [V computed], [V-doc: so.md, attested there 8
  Dec].

### `possessive-suffixes-so`
- **Form:** *-kayga/-tayda, -kaaga/-taada, -kiisa/-tiisa, -keeda/-teeda, -kayaga/-tayada,
  -keenna/-teenna, -kiinna/-tiinna, -kooda/-tooda*, with assimilation and short kin forms (*-ay*,
  *-aa*).
- **Use:** possession on the noun; the two "our" follow inclusive/exclusive.
- **Pitfalls:** all: wrong k/t choice; heritage: short kin forms on non-kin nouns; en: separate word
  order.
- **Teach and prove:** "my" with family and name first; test by suffix choice; the map flags the kin
  forms (verify). Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus
  correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `demonstratives-so`
- **Form:** *-kan/-tan* (this), *-kaas/-taas* (that), free *kan, tan, kaas, taas*, plural *kuwan,
  kuwaas*.
- **Use:** pointing in shops and directions; also as pronouns.
- **Pitfalls:** k/t choice; writing as a separate word after the noun.
- **Teach and prove:** market items (this one, that one); test by suffix choice and by recognition
  in audio. Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct
  form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `adjective-after-noun`
- **Form:** noun + adjective; a second adjective after *oo*; the article goes on the noun.
- **Use:** attributive description; predicative use is `adjectival-verbs-yahay`.
- **Pitfalls:** en, zh-Hans, hi: adjective first; es, fr: putting the article on both.
- **Teach and prove:** describe a picture with one then two adjectives; plural adjectives wait for
  `adjective-plural-reduplication-so`. Mastery: grammar default (preamble): 8/10 recognition (3+
  from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `numbers-with-nouns`
- **Form:** number + counted noun; *kow* is the counting 'one' and *hal* the 'one' before a noun
  (*hal* 1,770, *kow* 72 in FineWeb-2 [V computed]); *laba*, *saddex* and up are feminine nouns and
  take feminine articles; some feminine counted nouns take a genitive form in *-ood* [I, verify].
- **Use:** prices, ages, quantities.
- **Pitfalls:** plural noun after the number (en, es, fr, pt-BR, hi); zh-Hans: look for a
  classifier.
- **Teach and prove:** prices and family size; test number + noun recall with audio. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I, verify], [V computed].

### `have-leeyahay`
- **Form:** *leeyahay, leedahay, leenahay, leedihiin, leeyihiin*; negative forms; *leh* after a noun
  (having, with).
- **Use:** possession and family; *leh* builds descriptions.
- **Pitfalls:** using a regular verb pattern; confusing *leh* with *la* (with).
- **Teach and prove:** family-size frame; test paradigm by recall; *leh* by recognition first.
  Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of
  3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `location-joog-and-yaal`
- **Form:** *joog* (be at, people), *yaal* (be placed, things), *ku nool* (live in) [V-doc: so.md,
  attested there 8 Dec in Radio Ergo], *xaggee* (or accepted *xagee*) in questions.
- **Use:** where people and things are; the people/things split is the trap.
- **Pitfalls:** en, es, fr, pt-BR: one verb for both; es and pt-BR: transfer *estar*.
- **Teach and prove:** picture items (person vs object); test by choosing the verb. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec in Radio Ergo].

### `iyo-and-la-with`
- **Form:** *iyo* (and, between nouns), *la* before the verb (with someone).
- **Use:** joining nouns; clause joining waits for `clause-linking-na-oo`.
- **Pitfalls:** en, es, fr: using *iyo* between clauses; using *iyo* for with.
- **Teach and prove:** family and shopping lists; test *iyo* vs *la* choice. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `imperative-so`
- **Form:** bare root (one person); positive plural by verb class: *-a* (class 1), *-ya* (class 2),
  *-ada*/*-ta* (class 3 middle verbs); negative *ha* + *-in* (one person), *ha* + *-ina* (several)
  (*ha wiiqin* attested [V-doc: so.md, attested there 8 Dec in Hadhwanaag]); irregular
  *kaalay*/*kaalaya* [I, Sae99].
- **Use:** commands, instructions, signs; softened by `polite-requests`.
- **Pitfalls:** using *ma* for prohibition; forgetting the plural ending; using *-ina* (negative
  plural) for a positive plural command.
- **Teach and prove:** classroom and kitchen instructions; test by forming the prohibition. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I, Sae99], [V-doc: so.md, attested there 8 Dec in
  Hadhwanaag].

### `existential-waxaa-jira`
- **Form:** chunks *waxaa jira* and *baa jira*; the verb *jir*.
- **Use:** there is, there are, and "exist" in news.
- **Pitfalls:** using *waa* + location; en: looking for "there".
- **Teach and prove:** taught as a chunk; analysed after `waxaa-cleft`; test by recognition and a
  chunk recall. Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus
  correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `everyday-vocab`
- **Form:** ~400 everyday content lemmas not covered by a themed id, taken from the speech-ranked
  `frequency/so.md` list (FLEURS plus the first pool transcripts), with news-domain lemmas
  (*sheegay, dalka, gobolka* …) excluded from A1–A2 and the A1 set pinned by hand. Each entry
  carries: gender with article form, plural, pitch pattern (audio), loan origin tag, Benaadir
  variant if any. Frequency band: ranks 1–1,000 (`frequency/so.md`).
- **Use:** As the map describes it: Core high-frequency words for people, objects and daily life,
  each noun learnt with its gender.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture and audio recognition, then recall with the article; mastery = recall
  plus correct article on 80% of a review set.
- **Sources:** Map row source: CEFR; frequency list [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `numbers-time`
- **Form:** 0–1,000s, prices in shillings and US dollars, phone numbers, clock times, dates. Each
  entry carries: gender of the number noun; the time frame (*saacadda*) [I].
- **Use:** As the map describes it: Numbers into the thousands, prices in shillings and US dollars,
  phone numbers, clock times and dates.
- **Pitfalls:** all: the number noun's own gender in agreement; en: reading US dollar amounts in
  English inside a Somali frame (accepted in chat, flagged in formal items).
- **Teach and prove:** listening to prices and phone numbers; mastery = 90% accuracy in dictation.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `family-vocab`
- **Form:** close and extended kin with separate paternal and maternal words (*adeer*, *abti*,
  *eedo*, *habaryar*). Each entry carries: gender, short possessive kin form, address use.
- **Use:** As the map describes it: Close and extended kin, with separate words for father's-side
  and mother's-side relatives (paternal uncle, maternal uncle, aunts).
- **Pitfalls:** en, es, fr, pt-BR: one word for uncle and aunt; hi: helped by its own split.
- **Teach and prove:** family-tree items; mastery = correct side and gender for 8 of 10 kin.
- **Sources:** Map row source: CEFR; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `food-drink-vocab`
- **Form:** everyday foods and drinks (*canjeero*, *shaah*, *caano*), meals, a small restaurant.
  Each entry carries: gender, countability, loan tag (Italian *baasto*-type loans) [I].
- **Use:** As the map describes it: Everyday foods and drinks, mealtimes and the words of a small
  restaurant.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture recognition, ordering frames (`everyday-transactions`). Mastery:
  vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip taps
  answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `home-vocab`
- **Form:** house, rooms, furniture, everyday objects (~80 lemmas). Each entry carries: gender,
  plural, article form.
- **Use:** As the map describes it: House, rooms, furniture and everyday objects.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture labelling; recall with demonstratives. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `colors-vocab`
- **Form:** basic colour words used as adjectives after the noun. Each entry carries: adjective
  plural if reduplicating.
- **Use:** As the map describes it: The basic colour words and how they follow the noun like
  adjectives.
- **Pitfalls:** placing the colour before the noun (en, zh-Hans).
- **Teach and prove:** picture description; mastery = colour after noun with correct article.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `body-vocab`
- **Form:** body parts with gender and plurals; feeds `health-vocab`. Each entry carries: gender,
  plural (several are irregular) [I].
- **Use:** As the map describes it: Body parts, with their gender.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture labelling and "my … hurts" chunk recognition. Mastery: vocabulary
  default (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `weather-vocab`
- **Form:** heat, rain, wind, dry spells; rain and drought are everyday talk [V-doc: map]. Each
  entry carries: gender; link to the four seasons in `days-months-seasons`.
- **Use:** As the map describes it: Heat, rain, wind and dry spells, the weather that matters in the
  Horn of Africa.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** weather icons; listening to a forecast clip at A2. Mastery: vocabulary
  default (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: map].

### `places-town-vocab`
- **Form:** market (*suuq*), mosque, shop, hospital, school, bus station, money-transfer office.
  Each entry carries: gender, the sign spelling.
- **Use:** As the map describes it: Market, mosque, shop, hospital, school, bus station and
  money-transfer office, as on signs.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** sign reading; where-is items with `location-joog-and-yaal`. Mastery:
  vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip taps
  answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `directions-vocab`
- **Form:** left, right, straight on, near, far; place nouns for in front, behind, next to. Each
  entry carries: which preverbal preposition it takes.
- **Use:** As the map describes it: Left, right, straight on, near and far, and the place nouns for
  in front of, behind and next to.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** map tasks; listening to directions. Mastery: vocabulary default (preamble):
  80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `jobs-vocab`
- **Form:** common jobs with masculine and feminine forms (*macallin*, feminine *macallimad* [I]).
  Each entry carries: both gender forms and plural.
- **Use:** As the map describes it: Naming jobs, with masculine and feminine forms.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** introductions frame; recall of the feminine form. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `days-months-seasons`
- **Form:** Arabic-origin day names, Gregorian and Islamic months, the four seasons (*gu', xagaa,
  dayr, jiilaal*). Each entry carries: gender; season order and rain meaning; open question on
  whether the week is taught from Saturday (map call 12).
- **Use:** As the map describes it: The days of the week (Arabic-origin names), Gregorian and
  Islamic months, and the four seasons of the pastoral year.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** calendar items; recognition of Islamic months in religious greetings.
  Mastery: vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip
  taps answered.
- **Sources:** Map row source: CEFR; [I] (verify presentation) [V-doc: `docs/curriculum/so.md`, map
  row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry
  are [I] unless tagged otherwise.

### `common-adjectives`
- **Form:** the ~60 most frequent adjectives (big, small, good, new, long, hot). Each entry carries:
  plural reduplicated form where it exists; adjectival-verb negative.
- **Use:** As the map describes it: The most frequent adjectives (big, small, good, new, long, hot).
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers. Category traps for
  adjectives (reviewer C, replacing a noun-only migration default): putting the adjective before
  the noun (`adjective-after-noun`); using it as a predicate without the copula form
  (`adjectival-verbs-yahay`); single for double vowels; c/x/h confusions that change the word
  (`pharyngeals-c-x`) [I].
- **Teach and prove:** opposites pairs; picture description. Mastery: vocabulary default (preamble):
  80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; frequency list [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `common-verbs`
- **Form:** the ~120 most frequent verbs as roots (singular command form), with irregulars flagged.
  Each entry carries: root, past 3rd person, usual preverbal preposition, derivation family.
- **Use:** As the map describes it: The most frequent verbs, learnt as the root (the singular
  command form).
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers. Category traps for verbs
  (reviewer C, replacing a noun-only migration default): citing a conjugated or infinitive form
  instead of the root (the singular command form) as the word; learning the verb without its
  usual preverbal preposition (`preverbal-prepositions`); single for double vowels in roots and
  endings; c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture-action recall; mastery = present and past of 20 verbs.
- **Sources:** Map row source: CEFR; frequency list [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `five-vowels-and-length`
- **Form:** *a e i o u* short vs long (*aa ee ii oo uu*); length changes word and ending.
- **Use:** As the map describes it: Five vowels, each short or long; long vowels are written double
  and length changes meaning, so it is the first thing the card checks.
- **Pitfalls:** Map contrast notes: en: English vowel reduction blurs final vowels, which carry
  tense and agreement (-aa, -ay, -o). Length must be heard before it can be spelled; es: the same
  five qualities, an advantage; length is new; pt-BR: Brazilian vowel reduction and nasal vowels
  must be suppressed; Somali has neither; fr: French has no contrastive length; Djibouti Somali
  carries French loans [I], which French speakers may hear in the feed. Hard-contrast table (old
  notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*; vowel length (English reduces
  final vowels that carry endings); geminates; pitch as grammar; intervocalic *b d g* heard as
  fricatives (*d* like *th* in *the*); es: pharyngeals; length (same five qualities, an advantage);
  diphthongs as one syllable; intervocalic *b d g* lenition is familiar from Spanish (an advantage);
  pt-BR: vowel reduction and nasal vowels to suppress; pharyngeals; *dh*; fr: no length contrast;
  pharyngeals (French uvular r is not *x*); uvular r helps *q* [I].
- **Teach and prove:** listen-and-choose length first, then dictation; spelling of length is the
  writing proof. Scored how: transcript-only today (does ASR output match the target spelling's
  length); phoneme-level duration scoring later. Minimal-pair families: short/long pairs in roots
  and in endings (*-a*/*-aa*), from attested words only. Mastery: pronunciation default (preamble):
  8/10 listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `pharyngeals-c-x`
- **Form:** *c* (voiced pharyngeal) vs zero and vs *'*; *x* (voiceless pharyngeal) vs *h*.
- **Use:** As the map describes it: c is the voiced pharyngeal and x the voiceless pharyngeal, both
  made deep in the throat; learners drop c and say h for x, which changes words and names.
- **Pitfalls:** Map contrast notes: en: none exist in English; the most frequent heritage gap too
  [I]. Prioritise in feedback; es: Spanish *j* is close to *kh*, not to *x*; the throat sounds are
  new; pt-BR: new sounds; Brazilian initial r (a back fricative) is sometimes heard as x by
  learners; fr: the French uvular r is not *x*; *x* is further down in the throat. Hard-contrast
  table (old notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*; vowel length
  (English reduces final vowels that carry endings); geminates; pitch as grammar; intervocalic *b d
  g* heard as fricatives (*d* like *th* in *the*); es: pharyngeals; length (same five qualities, an
  advantage); diphthongs as one syllable; intervocalic *b d g* lenition is familiar from Spanish (an
  advantage); hi: pharyngeals; Roman-Hindi *dh*/*x* habits; retroflex *dh* is an advantage; pt-BR:
  vowel reduction and nasal vowels to suppress; pharyngeals; *dh*; fr: no length contrast;
  pharyngeals (French uvular r is not *x*); uvular r helps *q*; heritage: *c*/*x*/*q*/*dh* replaced
  by English sounds; length in writing; focus markers by ear but not in writing [I].
- **Teach and prove:** throat-position animation and audio; the first item in heritage feedback.
  Scored how: transcript-only (c/x/h confusions change the recognised word); later phoneme scoring.
  Minimal-pair families: *x*/*h* initial pairs; word-initial *c* against the unwritten glottal onset
  of vowel-initial words; names (*Cali*). Mastery: pronunciation default (preamble): 8/10
  listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `uvular-q-and-kh`
- **Form:** *q* vs *k* (further back, often voiced or fricative between vowels); *kh* in Arabic
  loans vs *x* and *h*.
- **Use:** As the map describes it: q is made further back than k (and often voiced or fricative
  between vowels); kh is the throat fricative of Arabic loans.
- **Pitfalls:** Map contrast notes: en: none exist in English; the most frequent heritage gap too
  [I]. Prioritise in feedback; fr: the French r position helps with q, an advantage. Hard-contrast
  table (old notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*; vowel length
  (English reduces final vowels that carry endings); geminates; pitch as grammar; intervocalic *b d
  g* heard as fricatives (*d* like *th* in *the*); fr: no length contrast; pharyngeals (French
  uvular r is not *x*); uvular r helps *q* [I].
- **Teach and prove:** listen-and-choose; fr speakers' uvular r helps. Scored how: transcript-only;
  q/k confusion counted as an error. Mastery: pronunciation default (preamble): 8/10
  listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `retroflex-dh`
- **Form:** *dh* (retroflex) vs *d*; between vowels often *r* in the South (accepted).
- **Use:** As the map describes it: dh is a retroflex d (tongue tip curled back); between vowels
  many speakers, especially in the South, say r instead (A2 `dh-r-variation`).
- **Pitfalls:** Map contrast notes: en: none exist in English; the most frequent heritage gap too
  [I]. Prioritise in feedback; hi: Hindi retroflex ड is close, an advantage; pt-BR: new sounds;
  Brazilian initial r (a back fricative) is sometimes heard as x by learners. Hard-contrast table
  (old notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*; vowel length (English
  reduces final vowels that carry endings); geminates; pitch as grammar; intervocalic *b d g* heard
  as fricatives (*d* like *th* in *the*); hi: pharyngeals; Roman-Hindi *dh*/*x* habits; retroflex
  *dh* is an advantage; pt-BR: vowel reduction and nasal vowels to suppress; pharyngeals; *dh* [I].
- **Teach and prove:** hi speakers' retroflex helps; en speakers need the tongue-curl cue. Scored
  how: transcript-only; *dh*/*r* both accepted (`dh-r-variation`). Mastery: pronunciation default
  (preamble): 8/10 listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `glottal-stop-apostrophe`
- **Form:** presence vs absence of a glottal stop inside and at the end of words, written with an
  apostrophe. It is never *written* word-initially [V-doc: so.md (secondary reading, 8 Dec)];
  phonetically every vowel-initial word starts with an unwritten glottal onset [V Wikipedia Somali phonology, en.wikipedia.org/wiki/Somali_phonology, read 2026-12-09], so the card must
  not teach "no glottal stop at the start".
- **Use:** As the map describes it: The apostrophe marks a glottal stop inside or at the end of a
  word; it is never written word-initially, where every vowel-initial word starts with an unwritten
  glottal onset; often left out in chat.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** recognition in listening; spelling in formal writing only. Scored how: not
  scored at launch; the apostrophe is never required in grading. Only 0.54% of FineWeb-2 tokens
  carry an apostrophe [V computed, `frequency/so.md`], showing how often it is dropped. Mastery:
  pronunciation default (preamble): 8/10 listen-and-choose plus the transcript-only check where
  scored.
- **Sources:** Map row source: Somali alphabet [V] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [I], [V computed, §4], [V-doc: so.md (secondary
  reading, 8 Dec)].

### `geminate-consonants`
- **Form:** single vs double *b d g l m n r* (held longer).
- **Use:** As the map describes it: Double consonants (bb, dd, gg, ll, mm, nn, rr) are held longer
  than single ones and are written double.
- **Pitfalls:** Map contrast notes: es: Spanish *rr* helps with *rr*; other double consonants are
  new. Hard-contrast table (old notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*;
  vowel length (English reduces final vowels that carry endings); geminates; pitch as grammar;
  intervocalic *b d g* heard as fricatives (*d* like *th* in *the*); zh-Hans: pinyin letter values
  (*x, q, c*); voiced *b d g*; geminates; pitch is grammatical, not per syllable [I].
- **Teach and prove:** listen-and-choose; dictation; es *rr* helps for *rr* only. Scored how:
  transcript-only. Minimal-pair families: single/double medial consonants in attested words.
  Mastery: pronunciation default (preamble): 8/10 listen-and-choose plus the transcript-only check
  where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `alphabet-and-spelling-aloud`
- **Form:** letter names and values of the 1972 alphabet; *c, x, q, dh, kh, sh*; doubled vowels; no
  *p, v, z* in native words.
- **Use:** As the map describes it: The 1972 Latin alphabet with no p, v or z in native words, the
  digraphs dh, kh and sh, c and x for the pharyngeals, doubled vowels, and spelling a name aloud.
- **Pitfalls:** zh-Hans (pinyin *x, q, c*), hi (Roman-Hindi *dh*, *x*), en (*x* = ks). Map contrast
  notes: zh-Hans: pinyin letter values mislead (x, q, c are different sounds); hi: Roman-script
  Hindi habits (dh for an aspirated stop, x for ks) mislead; Somali dh is retroflex and unaspirated,
  x is pharyngeal. Hard-contrast table (old notes §3, now `phonology/so.md`): zh-Hans: pinyin letter
  values (*x, q, c*); voiced *b d g*; geminates; pitch is grammatical, not per syllable; hi:
  pharyngeals; Roman-Hindi *dh*/*x* habits; retroflex *dh* is an advantage [I].
- **Teach and prove:** name spelling, then dictation; mastery = 90% letter accuracy. Scored how:
  spelling items scored by text; spelling aloud scored transcript-only.
- **Sources:** Map row source: Somali alphabet [V] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `introducing-yourself`
- **Form:** *magac* 'name' + *-ayg-* (my) + subject article *-u* (*-gu*), then *waa* + name, taught
  as one unanalysed chunk (subject case is analysed at A2, `subject-case-ku-tu`); *waxaan* + *ahay*
  + job; *ka* + place (from); *ku nool* + place; address terms.
- **Use:** first meeting, a class, a family visit. Register boundary: neutral; elders get address
  terms (`kin-and-address-terms`).
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** role-play with Kiri; mastery = name, origin, residence and job given
  unprompted.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `likes-and-dislikes`
- **Form:** *jecel* (like, love) with noun or infinitive; *rab* (want); negative forms.
- **Use:** food, activities, music.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** picture preferences; mastery = like and dislike with one reason.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `everyday-transactions`
- **Form:** *immisa* (how much), demonstratives, numbers, a polite opener; bargaining as a polite
  counter-offer.
- **Use:** market, shop, bus, taxi, bajaaj. Register boundary: greet before asking; never a bare
  demand.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** shop role-play; listening to prices; mastery = complete purchase.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `simple-online-posts`
- **Form:** past *-ay* forms, *jecel*, greetings, a short form with name fields.
- **Use:** family group chat, short post about what you did.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** write 2–3 lines; graded on frame, not spelling of length (chat item).
  Mastery: phrasing default (preamble): the frame produced with the right register in 4/5 role-play
  or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `relaying-simple-information`
- **Form:** numbers, place nouns, *wuxuu yidhi* chunk (recognition).
- **Use:** passing a name, price, time or place to a parent or grandparent.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** listen, then relay the one fact; mastery = fact correct in Somali or the
  learner's language as the item specifies.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `greetings-politeness`
- **Form:** *iska warran*, *nabad*, *mahadsanid*, time-of-day greetings, leave-taking.
- **Use:** every exchange; a greeting comes before any question or request. Register boundary:
  expected positive reply to how-are-you; thanks to elders more formal.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** greeting exchanges cut from captions; mastery = full exchange without
  prompts.
- **Sources:** Map row source: Orw95 [I]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `islamic-everyday-formulas`
- **Form:** *inshaa Allaah*, *mashaa Allaah*, *alxamdulillaah* (spelling variants accepted).
- **Use:** salaam greeting and reply, God willing, praise be to God, condolence and thanks formulas
  in ordinary speech. Register boundary: understood by all learners; use is optional and never
  required.
- **Pitfalls:** Map contrast notes: hi: Urdu-influenced speakers recognise many Arabic-origin words
  and formulas; check false friends (`false-friends`).
- **Teach and prove:** recognition in clips (8/10); one productive item that is scored: the reply to
  the salaam greeting (*wacalaykum salaam*, spelling variants accepted). Other formulas stay
  optional in production and are never required in other items. Mastery: register default
  (preamble): 8/10 choices of the appropriate form, plus one productive use if the concept is
  productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `kin-and-address-terms`
- **Form:** *walaal* (peer or stranger), *adeer* and *eedo* (older man, woman), *hooyo*, *aabbe*
  (elders).
- **Use:** addressing strangers, elders, peers. Register boundary: no polite pronoun; respect is in
  the term. Kiri never asks a learner's lineage.
- **Pitfalls:** Map contrast notes: hi: respect through kin terms is familiar.
- **Teach and prove:** choose the term for pictured people; mastery = right term in role-play.
- **Sources:** Map row source: Orw95 [I]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `northern-standard-awareness`
- **Form:** *yidhi*/*yiri*; dh/r; Maay named as a separate language.
- **Use:** meeting Benaadir and Northern speech in the feed. Register boundary: both standard-region
  forms accepted; Maay never graded.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** short explainer and recognition item; no productive test. Mastery: register
  default (preamble): 8/10 choices of the appropriate form, plus one productive use if the concept
  is productive.
- **Sources:** Map row source: Somali language [V, secondary] [V-doc: `docs/curriculum/so.md`, map
  row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry
  are [I] unless tagged otherwise.

### `diphthongs-so`
- **Form:** *ay, aw, ey, ow, oy* as one syllable vs the long vowels *aa, ee, oo* (*-ay* past ending
  vs *-aa* present).
- **Use:** As the map describes it: The diphthongs written ay, aw, ey, ow and oy, said as one
  syllable and kept apart from the long vowels (ay against ee, aw against oo), because endings such
  as the past -ay depend on them.
- **Pitfalls:** es, fr: split into two syllables; en: diphthongise long vowels. Hard-contrast table
  (old notes §3, now `phonology/so.md`): es: pharyngeals; length (same five qualities, an
  advantage); diphthongs as one syllable; intervocalic *b d g* lenition is familiar from Spanish (an
  advantage) [I].
- **Teach and prove:** listen-and-choose past vs present endings, then dictation. Scored how:
  transcript-only; the ending contrast is what matters. Mastery: pronunciation default (preamble):
  8/10 listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.


## A2

### `subject-case-ku-tu`
- **Form:** subject article *-ku*/*-tu* (with variants *-gu, -hu, -u; -du, -shu, -dhu*) on a
  definite, non-focused subject before the verb; many nouns also change pitch.
- **Use:** marks the subject when it is not the focus; a focused subject (before *baa*/*ayaa*) keeps
  the plain *-ka*/*-ta* form.
- **Pitfalls:** all: *-ka* on every subject; heritage: correct in speech, absent in writing; es, fr:
  confuse it with an object marker.
- **Teach and prove:** contrast pairs (focused vs non-focused subject) from captions; test by
  choosing *-ka* or *-ku*; mastery = correct form in a two-clause story. Learners have met *-gu* in
  the A1 introduction chunk (`introducing-yourself`); this concept analyses it.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `remote-article-kii-tii`
- **Form:** *-kii/-tii* (with the same assimilations as *-ka/-ta*); subject forms *-kii/-tii*
  unchanged in writing (pitch differs) [I]. Attested *maalintii* [V-doc: so.md, attested there 8 Dec
  in Caasimada].
- **Use:** already mentioned, absent or past referents; the article of stories and news.
- **Pitfalls:** en, es, fr: read it as "the" only and miss its pastness.
- **Teach and prove:** story retelling; recognition in news; test the near/remote choice. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I], [V-doc: so.md, attested there 8 Dec in Caasimada].

### `noun-plurals-so`
- **Form:** *-o*, *-yaal*, *-ooyin*, partial reduplication (*buugag*), pitch-only plurals.
- **Use:** the plural is learnt with each noun; pitch-only plurals are spelled like the singular.
- **Pitfalls:** all: adding one ending everywhere; en, es: expect -s.
- **Teach and prove:** noun cards carry the plural; test by recall with audio. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `plural-gender-polarity`
- **Form:** many plurals take the opposite gender's article (masc. singular → *-ta*/*-da* plural,
  and the reverse).
- **Use:** affects articles and demonstratives; verbs take plural agreement.
- **Pitfalls:** everyone, including es and fr speakers who know gender. Map contrast notes: en:
  English has no grammatical gender; plurals that switch gender surprise everyone.
- **Teach and prove:** pairs of singular/plural with article; recall test; mastery = right article
  on 5 plurals not drilled.
- **Sources:** Map row source: Sae99 [I]; Somali language [V, secondary] [V-doc:
  `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I];
  Somali forms in this entry are [I] unless tagged otherwise.

### `genitive-possession-so`
- **Form:** possessed noun + article + possessor; some feminine possessors take a genitive ending;
  institution names (*Codka Mareykanka* [V-doc: so.md, attested there 8 Dec in VOA]).
- **Use:** of-phrases, names of ministries, organisations, places.
- **Pitfalls:** en: possessor first; hi: postposition order.
- **Teach and prove:** reading signs and outlet names; build two-noun phrases. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec in VOA].

### `preverbal-prepositions`
- **Form:** *u, ku, ka, la*, placed before the verb, not the noun.
- **Use:** to/for, in/on/with, from/about/than, with; each verb has habitual ones. *ka*, *ku* and
  *u* are among the five most frequent forms in both corpora [V computed, `frequency/so.md`].
- **Pitfalls:** all: putting the preposition next to the noun; en, es, fr: translating their own
  preposition choice. Map contrast notes: en: English prepositions sit before the noun; Somali's sit
  before the verb; hi: Hindi postpositions follow the noun; Somali's stand before the verb.
- **Teach and prove:** verb + preposition chunks as vocabulary; test by gap-fill; mastery = right
  preposition with 10 common verbs.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V computed, §4].

### `object-clitics-so`
- **Form:** *i, ku, na, ina, idin*; none for him, her, them.
- **Use:** me, you, us objects before the verb.
- **Pitfalls:** inventing a third-person clitic; confusing *ku* (you) with *ku* (in).
- **Teach and prove:** request chunks (help me, call me); recognition then recall. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `preposition-fusion`
- **Form:** *ii, kuu, noo, idiin, ugu, uga, ula, kaga, kula, kala* and others. *kala* here is *ka* +
  *la*; the adverbial *kala* 'apart' (`directional-soo-sii`) is a homonym.
- **Use:** prepositions fused with pronouns and each other; learnt as chunks (*ii* (*i* + *u*) +
  imperative, by label).
- **Pitfalls:** writing unfused sequences; mis-segmenting in listening.
- **Teach and prove:** chunk recognition in audio; produce the four most frequent request chunks.
  Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of
  3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `impersonal-la`
- **Form:** *la* (one, someone) and fusions *loo, lagu, laga, lala* (*loo hadlayo* [V-att: FLEURS]);
  *lagu*, *loo*, *laga* are in the top 30 FLEURS forms [V computed, `frequency/so.md`].
- **Use:** Somali's passive equivalent; signs, rules, news.
- **Pitfalls:** looking for a passive verb ending; confusing with *la* (with).
- **Teach and prove:** sign and headline recognition; transform active to *la* frame. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed, §4], [V-att: FLEURS].

### `reflexive-is`
- **Form:** *is* (self, each other), *isku* (together, alike).
- **Use:** reflexive and reciprocal; *isku* also feeds `equality-and-similarity-so`.
- **Pitfalls:** using an independent pronoun for self.
- **Teach and prove:** picture items (wash oneself vs each other); gap-fill. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `past-progressive-ayay`
- **Form:** root + *-ayay* (*-aysay*, *-aynay*, *-ayeen*).
- **Use:** background actions in past stories.
- **Pitfalls:** confusing with *-ayaa*; overusing in place of the simple past.
- **Teach and prove:** story frames with background and event; choose form. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `past-habitual-jiray`
- **Form:** infinitive (*-i*, *-n*) + *jiray* forms.
- **Use:** used to; childhood, how things were.
- **Pitfalls:** using the simple past for habits (es, fr have an imperfect and do better).
- **Teach and prove:** "when I was a child" frame; recall. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `future-doon`
- **Form:** infinitive + *doonaa* (*doontaa*, *doonnaa*, *doontaan*, *doonaan*).
- **Use:** future and predictions; arranged plans often take the progressive.
- **Pitfalls:** conjugating the main verb as well; confusing with *doon* (want).
- **Teach and prove:** plans frame; contrast with progressive plans. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `optative-ha-and-lets`
- **Form:** *ha* + *-o* forms (wishes, indirect commands); *aan* + *-no* (let's).
- **Use:** blessings, wishes, suggestions; links to `occasion-and-condolence-formulas`.
- **Pitfalls:** confusing optative *ha* with prohibitive *ha* + *-in*.
- **Teach and prove:** suggestion role-play; recognition of blessing formulas. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `irregular-verbs-so`
- **Form:** prefixing verbs: be (*ahay*, past *ahaa*), say (*yidhi*/*yiri*), come (*yimid*), be
  placed (*yiil*), know (*yiqiin*), with person prefixes (*t-*, *n-*).
- **Use:** among the most frequent verbs; *yiri* outnumbers *yidhi* in FineWeb-2 (2,765 vs 1,550) [V
  computed, `frequency/so.md`], so both spellings are frequent.
- **Pitfalls:** regularising with suffixes; missing the prefix change.
- **Teach and prove:** paradigm chunks; recognition in reported speech. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed, §4].

### `focus-baa-ayaa`
- **Form:** *baa*/*ayaa* after the focus, fused *baan, baad, buu, bay*, *ayaan, ayaad, ayuu*.
- **Use:** choosing the focused phrase. Subject focus takes the reduced verb
  (`reduced-verb-paradigm`): produced here for the frequent persons, met as chunks with *yaa* at A1.
  Written counts lean to *ayaa*: free-standing *ayaa* 44,880 vs *baa* 940, and with the fused forms
  on both sides (*ayaa/ayuu/ayay/ayaan/ayaad/ayey/ayaynu/ayaannu* vs
  *baa/buu/bay/bey/baan/baad/baynu/baannu*) 54,002 vs 2,604, about 21:1, in the FineWeb-2 test split
  [V computed, resolver]. Caveats: *baa* cliticised onto the preceding word is not counted, and
  *ayaan* includes the personal name *Ayaan*. The speech ratio waits for the clip-pool counts.
- **Pitfalls:** en: stress instead of marker; focus on the verb (not possible with these). Map
  contrast notes: en: English marks focus with stress; Somali marks it with a word. Heritage
  speakers often overuse *waa* or drop markers; zh-Hans: Mandarin *shì … de* gives a useful parallel
  for focus; fr: *c'est … qui* gives a useful parallel.
- **Teach and prove:** question-answer pairs; choose what is focused; mastery = right marker
  placement in free answers.
- **Sources:** Map row source: Sae99 [I]; Somali language [V, secondary] [V-doc:
  `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I];
  Somali forms in this entry are [I] unless tagged otherwise; tags carried in this entry: [V
  computed, resolver].

### `waxaa-cleft`
- **Form:** *waxaa*/*waxa* + clitic (*waxaan, waxaad, wuxuu, waxay*); focus after the verb.
- **Use:** the normal frame for want, name, job (*waxaan* + verb, by label); *waxay*, *waxa*,
  *wuxuu* are top-60 forms in both corpora [V computed].
- **Pitfalls:** using *waa* in these frames. *waxa* and *waxaa* overlap in the cleft (both accepted
  there), but *waxa* is also *wax* + *-a* 'the thing that', a relative head
  (`indirect-questions-so`), so they are not pure spelling variants.
- **Teach and prove:** chunk at A1, analysed here; test by frame completion. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `clause-linking-na-oo`
- **Form:** *-na* on the first word of the second clause; *oo* between verbs and clauses with one
  subject; *laakiin*, *ama*, *mise*.
- **Use:** and, but, or between clauses; *mise* in questions.
- **Pitfalls:** using *iyo* between clauses; putting *-na* on the verb.
- **Teach and prove:** combine two clauses; recognition of *-na* in audio. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `adjectival-verbs-yahay`
- **Form:** adjective + copula fused (*-yahay*, *-tahay* and so on), with negative forms.
- **Use:** predicative adjectives (it is big); feeds feelings vocabulary.
- **Pitfalls:** separate copula word; wrong negative.
- **Teach and prove:** describe states; recall affirmative and negative. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `comparatives-ka-ugu`
- **Form:** *ka* + adjective (than), *ugu* + adjective (most); *ugu waaweyn* [V-doc: so.md, attested
  there 8 Dec].
- **Use:** comparison without a "more" word.
- **Pitfalls:** en, es, fr: looking for more/plus/más; misplacing *ka*.
- **Teach and prove:** compare two pictures; superlative in a set. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec].

### `can-want-modals`
- **Form:** infinitive + *kar* (can), *rab* and *doon* (want), *jecel* (like).
- **Use:** ability and desire; *ka soo bixi kara* attested [V-att: FLEURS].
- **Pitfalls:** conjugating both verbs; confusing *doon* want with future *doon*.
- **Teach and prove:** ability questions; recall the infinitive + *kar* frame. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V-att: FLEURS].

### `shopping-money-vocab`
- **Form:** shops, quantities, change, mobile money, *xawaalad*. Each entry carries: gender; loan
  origin; the usual verb + preposition.
- **Use:** As the map describes it: Shops, quantities, change, mobile money and money transfer
  (xawaalad), the normal ways to pay and send money.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** paying scenarios; listening to amounts. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `travel-transport-vocab`
- **Form:** bus, taxi, bajaaj, flights, tickets, fares. Each entry carries: gender, loan tag
  (English/Italian), Benaadir variant.
- **Use:** As the map describes it: Buses, taxis, bajaaj, flights, tickets and fares.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** booking and asking for a fare. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `health-vocab`
- **Form:** illness, pain, pharmacy, clinic. Each entry carries: gender; Arabic-origin formal vs
  everyday word.
- **Use:** As the map describes it: Illness, pain, the pharmacy and the clinic.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** symptom description; pharmacy role-play. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `daily-routine-vocab`
- **Form:** daily activities including the prayer times. Each entry carries: verb root, usual
  preposition, prayer-time names as recognition.
- **Use:** As the map describes it: Daily activities, including the prayer times many days are
  organised around.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** describe a day with `present-general-aa`. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `leisure-sports-vocab`
- **Form:** football, music, visits, weekend, family events. Each entry carries: loan tags (football
  terms often English).
- **Use:** As the map describes it: Football, music, visits, the weekend and family events.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** weekend plans; recognition in sports clips. Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `describing-people`
- **Form:** appearance and character. Each entry carries: adjective plural, adjectival-verb
  negative.
- **Use:** As the map describes it: Appearance and character.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** describe a family member; politeness about appearance (avoid blunt terms).
  Mastery: vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip
  taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `feelings-vocab`
- **Form:** emotions and states, many as adjectival verbs. Each entry carries: adjectival-verb
  paradigm note.
- **Use:** As the map describes it: Emotions and states, many as adjectival verbs.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** how-do-you-feel items with pictures. Mastery: vocabulary default (preamble):
  80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `nature-and-animals-vocab`
- **Form:** animals, plants, landscape; livestock at the centre (*geel*, *ari*). Each entry carries:
  gender; collective vs single-animal words.
- **Use:** As the map describes it: Animals, plants and landscape, with the livestock words (camels,
  goats, sheep, cattle) at the centre.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture recognition; feeds `camel-and-pastoral-vocab`. Mastery: vocabulary
  default (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `clothing-vocab`
- **Form:** everyday and Somali garments (*garbasaar*, *guntiino*, *macawis*). Each entry carries:
  gender; who wears it (cultural note).
- **Use:** As the map describes it: Everyday clothes and Somali garments.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** picture recognition; shopping frames. Moved from A1 by the map. Mastery:
  vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip taps
  answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `loanword-layers`
- **Form:** how loans are adapted and gendered; Arabic, Italian and English layers. Each entry
  carries: origin tag; adapted spelling (*p* → *b*, *v* → *f*).
- **Use:** As the map describes it: How loans are adapted and given a gender; the Arabic layer of
  religion, law and education, the Italian layer heard more in the South, and the English layer of
  technology and the diaspora.
- **Pitfalls:** Map contrast notes: pt-BR: Italian loans in Somali are often transparent to
  Portuguese speakers.
- **Teach and prove:** guess-the-origin items; recognition of adapted spellings. Mastery: vocabulary
  default (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: Somali language [V, secondary] [V-doc: `docs/curriculum/so.md`, map
  row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry
  are [I] unless tagged otherwise.

### `pitch-accent-so`
- **Form:** one high mora within the last two morae of the word (a long vowel counts two). For most
  nouns, high on the second-last mora = masculine, high on the last mora = feminine; the accent also
  marks singular/plural and subject/object, and shifts or is lost in phrases (subject case, noun +
  modifier) [I, Sae99 and Hyman's mora analysis; verify]. Scholars debate tone vs pitch accent
  [V-doc: so.md (secondary reading, 8 Dec)]. **Recognition only** (map grading note 1).
- **Use:** As the map describes it: Pitch is part of the word: one high mora within the last two
  morae (a long vowel counts two); for most nouns high on the second-last mora goes with masculine
  and high on the last with feminine; it can separate gender pairs, singular and some plurals, and
  subject from object, and shifts or is lost in phrases; not written, modelled in audio, not scored
  at launch. Recognition only.
- **Pitfalls:** Map contrast notes: zh-Hans: pitch matters, which Mandarin speakers grasp quickly;
  warn that Somali pitch marks grammar (gender, case), not each syllable's meaning. Hard-contrast
  table (old notes §3, now `phonology/so.md`): en: *c*, *x* (vs *h*), *q*, *dh*; vowel length
  (English reduces final vowels that carry endings); geminates; pitch as grammar; intervocalic *b d
  g* heard as fricatives (*d* like *th* in *the*); zh-Hans: pinyin letter values (*x, q, c*); voiced
  *b d g*; geminates; pitch is grammatical, not per syllable [I].
- **Teach and prove:** listen-and-choose (which one is the woman?); zh-Hans speakers warned that
  pitch is grammatical, not lexical per syllable. Scored how: not scored at launch; the card plays
  the pattern; recognition items only. Minimal-pair families: masc./fem. pairs, sing./pl. pairs,
  from attested audio only. Mastery: recognition-only default (preamble): 7/10 comprehension or
  listen-and-choose, lesson or feed.
- **Sources:** Map row source: Sae99 [I]; Somali language [V, secondary] [V-doc:
  `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I];
  Somali forms in this entry are [I] unless tagged otherwise; tags carried in this entry: [I, Sae99
  and Hyman's mora analysis; verify], [V-doc: so.md (secondary reading, 8 Dec)].

### `vowel-harmony-so`
- **Form:** front vs back vowel quality across a word, unwritten. **Recognition only.**
- **Use:** As the map describes it: Each vowel has a front and a back quality that harmonise across
  a word, not shown in spelling; recognition only, never scored.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** awareness note and listening examples. Evidence (recognition): a
  listen-and-choose item (front or back variant of the same word); mastery = 7/10. No productive
  item demands it. Scored how: never scored.
- **Sources:** Map row source: Somali language [V, secondary] [V-doc: `docs/curriculum/so.md`, map
  row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry
  are [I] unless tagged otherwise.

### `dh-r-variation`
- **Form:** intervocalic *dh* (North) vs *r* (much of the South): *yidhi*/*yiri* (1,550 vs 2,765),
  *odhan*/*oran* (224 vs 175) in FineWeb-2 [V computed].
- **Use:** As the map describes it: Between vowels the North keeps dh and much of the South says and
  writes r (yidhi or yiri, odhan or oran); both are understood and both spellings are accepted.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers. Likely traps
  (reviewer C, replacing a production-oriented migration default): treating *r* spellings such as
  *yiri* as misspellings, although both are accepted; reading *dh* as English *th*
  (`retroflex-dh`) [I].
- **Teach and prove:** recognition of both; Okiri's text uses *dh* (map policy). Scored how: both
  accepted in speech and spelling at every level. Mastery: pronunciation default (preamble): 8/10
  listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `everyday-connectors`
- **Form:** *iyo*, *-na*, *laakiin*, *kadib*, *maxaa yeelay*, *sidaas darteed*.
- **Use:** joining simple sentences in speech and messages.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** join sentence pairs; recognition in a short story. Mastery: phrasing default
  (preamble): the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `invitations-and-arrangements`
- **Form:** *aan* + *-no*, *ma* questions, *inshaa Allaah* as soft acceptance.
- **Use:** inviting, suggesting, accepting, declining, fixing time and place. Register boundary:
  refusals are softened (`indirectness-and-face-so` at B1).
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** role-play; mastery = arrange a meeting with time and place.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `online-transactions`
- **Form:** confirmation words, numbers, sender/receiver names.
- **Use:** mobile money, transfer companies, ticket booking.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** read a confirmation SMS-style text (Okiri-written, not invented dialogue).
  Mastery: phrasing default (preamble): the frame produced with the right register in 4/5 role-play
  or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `relaying-the-main-point`
- **Form:** *wuxuu yidhi*, *waxay sheegtay*, connectors.
- **Use:** passing on the gist of a notice, voice note or announcement.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** listen and relay the main point. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `group-task-language`
- **Form:** let's (*aan* + *-no*), what do you think (*ka qab* in a *maxaa* question; verify),
  *adigu* + task.
- **Use:** dividing a simple task in a group.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** group task simulation with Kiri. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `polite-requests`
- **Form:** *fadlan*, *ii* + verb, *ma* question, address terms.
- **Use:** asking for things in shops, offices, families. Register boundary: bare imperatives to
  elders are rude.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** request role-play; mastery = polite request with address term.
- **Sources:** Map row source: Orw95 [I]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `informal-messages`
- **Form:** shortened greetings, single for double vowels (*aya* for *ayaa*: 214 vs 44,881 in
  FineWeb-2, 10 vs 693 in FLEURS [V computed]), dropped apostrophes, English words.
- **Use:** chat and voice notes. Register boundary: accepted in chat items; flagged in formal items
  from B1.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** read real-style chat (Okiri-written labels, not invented dialogue); write
  short messages. Mastery: register default (preamble): 8/10 choices of the appropriate form, plus
  one productive use if the concept is productive.
- **Sources:** Map row source: [I]; FLEURS spelling [V] [V-doc: `docs/curriculum/so.md`, map row].
  Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I]
  unless tagged otherwise; tags carried in this entry: [V computed].

### `occasion-and-condolence-formulas`
- **Form:** *Allaha u naxariisto* and the expected replies; Eid wishes.
- **Use:** death, Eid, Ramadan, wedding, birth. Register boundary: condolence formulas are fixed;
  humour never.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** match formula to occasion; produce the condolence formula. Mastery: register
  default (preamble): 8/10 choices of the appropriate form, plus one productive use if the concept
  is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `diaspora-english-mixing`
- **Form:** English roots with Somali articles and verb endings.
- **Use:** diaspora vlogs and family talk. Register boundary: accepted, never required; not in
  formal items.
- **Pitfalls:** Map contrast notes: en: heritage learners already mix; reassure them that the mixed
  Somali they hear at home is real Somali, and teach the Somali word alongside.
- **Teach and prove:** recognition and reassurance for heritage learners; Somali equivalents taught
  alongside. Mastery: register default (preamble): 8/10 choices of the appropriate form, plus one
  productive use if the concept is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `vocative-ow-ey-so`
- **Form:** masculine *-ow*, feminine *-ey*/*-ay* on names and address terms (verify the variants);
  blunt calling words *waryaa*, *naa* (recognition only; 5 and 52 FineWeb-2 tokens [V computed], so
  rare in writing).
- **Use:** calling someone, songs, emotional speech.
- **Pitfalls:** using the bare name only (acceptable but flat); using *waryaa*/*naa* to strangers or
  elders (rude).
- **Teach and prove:** recognition in clips; produce the vocative of a kin term; *waryaa*/*naa*
  never produced. Mastery: grammar default (preamble): 8/10 recognition (3+ from the feed) plus
  correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `indefinite-and-negative-pronouns-so`
- **Form:** *qof, wax, meel, mar, cid*; negative with *-na*/*-ba* under *ma* (*waxba* 770, *cidna*
  146 FineWeb-2 tokens [V computed]).
- **Use:** someone, something, nobody, nothing, nowhere, never.
- **Pitfalls:** en, fr, es, pt-BR: look for a negative pronoun and omit *ma*.
- **Teach and prove:** answer "what did you buy? – nothing"-type items by frame; recall. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `quantifiers-so`
- **Form:** *dhammaan*, *oo dhan*, *kasta*, *walba*, *qaar*, *badan*, *yar*, *kuwa*.
- **Use:** all, every, some, many, few; *kasta* (3,213) and *qaar* (2,424) are frequent in FineWeb-2
  [V computed].
- **Pitfalls:** placing *kasta* before the noun; spelling *dhammaan* as *dhaman* (8 vs 1,578 in
  FineWeb-2) [V computed].
- **Teach and prove:** picture sets; gap-fill. Mastery: grammar default (preamble): 8/10 recognition
  (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V computed].

### `directional-soo-sii`
- **Form:** *soo* (towards), *sii* (away, onwards), with prepositions (*ka soo* [V-att: FLEURS], *u
  soo*, *ku soo*); *soo* is a top-15 form in both corpora [V computed]. Also in the slot: the
  adverbials *wada* (together, all, completely; 3,753 FineWeb-2 tokens) and *kala* (apart,
  separately, between; 9,032 tokens, which include the homonym *ka* + *la*) [V computed; glosses I].
- **Use:** come back, bring, send, return, go on; meaning often lexicalised.
- **Pitfalls:** all: dropping *soo* (meaning drifts); confusing *sii* with the verb *sii* (give).
- **Teach and prove:** verb + *soo* chunks as vocabulary; direction pictures. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed; glosses I], [V computed], [V-att: FLEURS].

### `equality-and-similarity-so`
- **Form:** *sida* (like, as; 167 in FLEURS [V-att and V computed]), *la mid*, *isku mid*, *le'eg*
  (verify).
- **Use:** equality and similarity alongside *ka*.
- **Pitfalls:** using *ka* for equality.
- **Teach and prove:** compare pictures (same/different); gap-fill. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-att and V computed].

### `time-frequency-duration-so`
- **Form:** *mar*, *kasta*, *maalin kasta*, *muddo*, *ka hor* (ago), *ilaa* (until; since use
  verify).
- **Use:** how often and how long.
- **Pitfalls:** en: "ago" before the number; misusing *ilaa*.
- **Teach and prove:** routine and history questions; recall. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Orw95 [I]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `adjective-plural-reduplication-so`
- **Form:** first-syllable reduplication on many short adjectives (*waaweyn* [V-att: BBC Somali; 724
  FineWeb-2 tokens, V computed]).
- **Use:** adjective agreement with plural nouns.
- **Pitfalls:** reduplicating every adjective; never reduplicating.
- **Teach and prove:** adjective cards carry the plural; picture description of groups. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-att: BBC Somali; 724 FineWeb-2 tokens, V computed].

### `need-and-permission-so`
- **Form:** *u baahan* (*baahan* 1,831 and the bigram *u baahan* 1,139 FineWeb-2 tokens [V
  computed]), *ma* + *kar* (may I), *oggol*, *bannaan*, *mamnuuc* (sign word; 32 tokens).
- **Use:** need, permission, allowed/forbidden.
- **Pitfalls:** *baahan* without *u*; transferring "may" to the future.
- **Teach and prove:** sign reading; ask-permission role-play. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Orw95 [I]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V computed].


## B1

### `relative-clauses-so`
- **Form:** head noun with article + clause with no relative pronoun; the verb takes its relative
  (reduced) form; attested *qoysas ku nool* [V-doc: so.md, attested there 8 Dec in Radio Ergo].
- **Use:** who, which, that; everywhere in news and radio.
- **Pitfalls:** en, es, fr, pt-BR: look for a relative word; putting the article on the verb. Map
  contrast notes: en: no who, which or that.
- **Teach and prove:** headline reading; combine two clauses; mastery = correct relative with
  subject and object gaps.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec in Radio Ergo].

### `reduced-verb-paradigm`
- **Form:** when the subject is focused or relativised: final *-aa* shortens to *-a*; the
  second-person *t-* forms and plural agreement are neutralised toward the 3rd masc. form; 3rd fem.
  keeps *t-* and 1st pl. keeps *n-* (present general by person: *-a, -a, -a, -ta, -na, -a, -a*) [I,
  Sae99; verify per tense].
- **Use:** the verb form after *baa*/*ayaa* subjects and in relatives and headlines.
- **Pitfalls:** full agreement where reduced is required; heritage learners usually right by ear.
- **Teach and prove:** already met as *yaa* chunks (A1) and in subject focus (A2); here the full
  paradigm across tenses; contrast pairs; recognition first, then gap-fill. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I, Sae99; verify per tense].

### `in-complement-clauses`
- **Form:** *in* + clitic (*inaan, inaad, inuu, inay*); *in* is a top-10 form and *inay*, *inuu*,
  *inaad* top-60 in both corpora [V computed].
- **Use:** that-clauses after say, want, know, think.
- **Pitfalls:** dropping *in*; main-clause verb forms inside.
- **Teach and prove:** opinion and report frames; gap-fill. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `subordinate-verb-forms`
- **Form:** subordinate endings in *-o* (present), and the related forms after *in, haddii, si, ha*.
- **Use:** every embedded clause uses them.
- **Pitfalls:** main-clause *-aa* inside subordinate clauses.
- **Teach and prove:** contrast main vs subordinate; mastery = correct form in 3 clause types.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `conditional-haddii`
- **Form:** *haddii* + subordinate verb; *haddii kale* (otherwise).
- **Use:** real conditions.
- **Pitfalls:** future in the if-clause (es, fr, en "will").
- **Teach and prove:** if-then frames; listening. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I]; Orw95 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `conditional-lahaa`
- **Form:** infinitive + *lahaa* (would, would have).
- **Use:** hypotheticals and polite wishes.
- **Pitfalls:** conjugating the main verb.
- **Teach and prove:** wishes frame; recognition in drama clips. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `time-clauses-markii`
- **Form:** *markii* (when, past), *marka* (when, whenever; attested [V-att: FLEURS]), *ka hor*,
  *kadib*, *ilaa*.
- **Use:** sequencing events.
- **Pitfalls:** *marka* for one past event; *markii* for habits.
- **Teach and prove:** story sequencing; gap-fill. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-att: FLEURS].

### `reported-speech-yidhi`
- **Form:** quotation with *yidhi*/*yiri*; indirect with *sheeg* + *in* (*sheegtay in* [V-doc:
  so.md, attested there 8 Dec in Hiiraan]); *sheegay* is a top-30 FineWeb-2 form [V computed]; no
  back-shift.
- **Use:** news and gossip; hearsay *la yidhi* chunks.
- **Pitfalls:** back-shifting tenses (en, es, fr).
- **Teach and prove:** news summary; transform quote to report. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed], [V-doc: so.md, attested there 8 Dec in
  Hiiraan].

### `obligation-waa-in`
- **Form:** *waa in* + clitic + subordinate verb (*waa inaad*); *waa in la*; *khasab*.
- **Use:** must, have to.
- **Pitfalls:** main-clause verb after *waa in*.
- **Teach and prove:** rules and advice; gap-fill. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `purpose-si-u`
- **Form:** *si* + clitic + *u* + subordinate verb; *si* for manner.
- **Use:** so that, in order to; *si* is a top-20 form [V computed].
- **Pitfalls:** dropping *u*; infinitive transfer from en, es, fr.
- **Teach and prove:** reasons for actions; gap-fill. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `verb-derivation-classes`
- **Form:** plain verbs; causatives (*-i*, *-si*); middle *-o* verbs (*bar* teach / *baro* learn);
  inchoatives from adjectives (*-aw*).
- **Use:** verb families; middle verbs carry "for oneself".
- **Pitfalls:** confusing *bar*/*baro*; treating each verb as unrelated.
- **Teach and prove:** family grids; choose teach/learn type pairs. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `verbal-nouns-so`
- **Form:** infinitive (*-i*, *-n*) and verbal-noun endings (*-id*, *-is*, *-n*) [I].
- **Use:** subjects and objects; heavy in news.
- **Pitfalls:** using a finite verb where a noun is needed.
- **Teach and prove:** headline recognition; nominalise frames. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `negative-paradigms-full`
- **Form:** negative progressive by person (*-ayo, -aysid, -ayo, -ayso, -ayno, -aysaan, -ayaan* [I,
  verify]), negatives of the habitual, future and conditional; *aan* in subordinate negatives.
- **Use:** full negation across tenses.
- **Pitfalls:** *ma* in subordinate clauses; wrong negative ending.
- **Teach and prove:** flip items across tenses; mastery = correct negatives in 4 tenses.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I, verify].

### `information-structure-choice`
- **Form:** *waa* vs *baa*/*ayaa* vs *waxaa* by what is new.
- **Use:** the choice that makes speech sound Somali.
- **Pitfalls:** heritage: *waa* everywhere; en: always *waxaa*. Map contrast notes: en: English
  marks focus with stress; Somali marks it with a word. Heritage speakers often overuse *waa* or
  drop markers.
- **Teach and prove:** context-question-answer triples from captions; choose the marker; graded at
  the marker level (map grading note 3). Mastery: grammar default (preamble): 8/10 recognition (3+
  from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `work-and-study-vocab`
- **Form:** workplace, school, university, exams. Each entry carries: gender; Arabic- vs
  English-origin variants (diaspora vs Horn).
- **Use:** As the map describes it: Workplace, school, university and exam words.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** CV and timetable items. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `technology-internet-vocab`
- **Form:** phones, apps, internet; Somali coinages next to English loans. Each entry carries: both
  forms; which is more frequent (from the `frequency/so.md` list).
- **Use:** As the map describes it: Phones, apps and the internet: Somali coinages next to the
  English loans most people use.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** recognition of both; production of either accepted. Mastery: vocabulary
  default (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `housing-vocab`
- **Form:** renting, rooms, rent, utilities, repairs, neighbours. Each entry carries: gender, verb +
  preposition.
- **Use:** As the map describes it: Renting, rooms, rent, utilities, repairs and neighbours.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** rental ad reading (Okiri-written labels). Mastery: vocabulary default
  (preamble): 80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `everyday-admin-vocab`
- **Form:** forms, ID, passports, offices, fees; three-part Somali names on forms. Each entry
  carries: formal vs everyday term.
- **Use:** As the map describes it: Forms, ID, passports and travel documents, offices, appointments
  and fees; Somali names (given, father's, grandfather's) on forms.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** fill a form; explain name order. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `false-friends`
- **Form:** loans whose meaning shifted (English, Arabic, Italian), keyed by native language. Each
  entry carries: source-language sense vs Somali sense.
- **Use:** As the map describes it: Loans whose Somali meaning has shifted from the source, keyed by
  native language (English, Arabic, Italian).
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** choose the Somali meaning. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `camel-and-pastoral-vocab`
- **Form:** camels and ages, herds, wells, grazing, moves. Each entry carries: gender; collective
  forms; proverb links.
- **Use:** As the map describes it: The pastoral vocabulary that runs through poetry, proverbs and
  news: camels and their ages, herds, wells, grazing, nomadic moves.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** recognition in news on drought and livestock; poetry later. Mastery:
  vocabulary default (preamble): 80% recall with the article on a review set plus 8/10 clip taps
  answered.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `large-numbers-and-ordinals`
- **Form:** thousands, millions, ordinals (*-aad*: *saddexaad* [V-doc: so.md, attested there 8
  Dec]), percentages, years. Each entry carries: ordinal form.
- **Use:** As the map describes it: Thousands and millions, ordinals (first, third), percentages,
  years and the money amounts in news.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** news numbers dictation. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec].

### `connected-speech-so`
- **Form:** clitic fusion (*waan*, *buu*, *loo*), vowel merging across word edges, intervocalic
  lenition of *b, d, g* to fricatives (*d* can sound like English *th* in *the*) [I], shortening in
  fast speech.
- **Use:** As the map describes it: Clitics fusing with markers (waan, buu, loo), vowels merging
  across word edges, the voiced stops b, d, g softening to fricatives between vowels, and the
  shortened forms of fast speech.
- **Pitfalls:** Hard-contrast table (old notes §3, now `phonology/so.md`): es: pharyngeals; length
  (same five qualities, an advantage); diphthongs as one syllable; intervocalic *b d g* lenition is
  familiar from Spanish (an advantage) [I].
- **Teach and prove:** segmenting items (how many words?); dictation of fused forms. Scored how:
  listening only; transcript-only for production. Mastery: pronunciation default (preamble): 8/10
  listen-and-choose plus the transcript-only check where scored.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I].

### `north-south-accent-recognition`
- **Form:** Northern (Hargeisa, Djibouti) vs Benaadir; Kenyan and Ethiopian Somali. **Recognition
  only.**
- **Use:** As the map describes it: Recognising Northern (Hargeisa and Djibouti) and Benaadir
  (Mogadishu) accents in the feed, and Somali spoken in Kenya and Ethiopia's Somali Region; recognition only.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** which-region items from labelled clips. Scored how: never penalised. Mastery:
  recognition-only default (preamble): 7/10 comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `spoken-fillers`
- **Form:** inventory from attested captions only (verify); links to `discourse-particles-so`.
- **Use:** holding the floor, stalling, softening.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** recognition; one productive use in speaking tasks. Mastery: phrasing default
  (preamble): the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: [I]; CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `idioms`
- **Form:** attested captions only (map grading note 6).
- **Use:** frequent fixed expressions, many pastoral.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** match idiom to meaning; never invented. Mastery: phrasing default (preamble):
  the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `sequencing-a-story`
- **Form:** past forms, *-kii/-tii*, *markii*, *kadib*.
- **Use:** telling a story or plot.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** retell a clip; mastery = 5-event retelling with connectors.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `expressing-opinion`
- **Form:** *qab* + *in* (think that), *aniga ahaan* (verify), *raacsan* (agree; verify).
- **Use:** giving a view with reasons.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** opinion prompts; mastery = view plus reason.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `cause-and-consequence`
- **Form:** *maxaa yeelay*, *sababtoo ah*, *waayo*, *sidaas darteed*.
- **Use:** explaining why and what follows.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** connect cause and effect pairs. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `complaints-and-problems`
- **Form:** polite openers, *dhibaato* (problem), request forms.
- **Use:** explaining a problem, asking for a fix. Register boundary: indirect, never blunt with
  elders or officials.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** service role-play. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `hopes-plans-ambitions`
- **Form:** future *doon*; *rab* 'want' + *in* + subordinate verb; *inshaa Allaah*.
- **Use:** plans and hopes.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** talk about next year with Kiri; mastery = two plans and one hope with the
  correct future or *rab* + *in* frame in 2 of 3 fresh prompts.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `online-comments-and-replies`
- **Form:** chat spelling accepted; reply frames.
- **Use:** commenting on posts and videos.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** write a reply; recognition of tone. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `summarising-a-short-text`
- **Form:** *sheeg* + *in*, connectors.
- **Use:** passing on a short news item.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** read then summarise in 2–3 lines. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `checking-understanding`
- **Form:** *ma* questions, the verb *ula jeed* (mean) inside one (verify).
- **Use:** repeating back, asking do you mean.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** clarification role-play. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `informal-go-between`
- **Form:** reported speech, address terms.
- **Use:** relaying between an elder and an English-speaking relative. Register boundary: respect to
  the elder in both directions.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** mediation task. Mastery: phrasing default (preamble): the frame produced with
  the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `formal-register`
- **Form:** *Mudane*, *Marwo*, Arabic-origin formal words, full forms, *ayaa*.
- **Use:** news, offices, public speech.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** register-matching items. Mastery: register default (preamble): 8/10 choices
  of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `indirectness-and-face-so`
- **Form:** softeners, *inshaa Allaah* as non-commitment, address terms.
- **Use:** refusing, giving bad news.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** read indirect answers correctly; produce a soft refusal. Mastery: register
  default (preamble): 8/10 choices of the appropriate form, plus one productive use if the concept
  is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `formal-letter-conventions`
- **Form:** openings and closings (*Ujeeddo* subject line; *Mahadsanid*) (verify).
- **Use:** applications, requests, complaints.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** write a short formal email. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `already-still-yet-so`
- **Form:** *weli* (still, yet; 1,253 FineWeb-2 tokens [V computed]), *hore*/*horay*, *dhowaan*
  (393), *hadda*.
- **Use:** perfect-like meanings without a perfect tense.
- **Pitfalls:** en, es, fr, pt-BR: look for a perfect; *weli* with an affirmative for "already".
- **Teach and prove:** timeline items; recognition then recall. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `indirect-questions-so`
- **Form:** relative heads (*meesha*, *waxa*, *qofka*, *goorta*) + relative clause; whether with
  *haddii* or *in* (verify).
- **Use:** I don't know where, ask whether.
- **Pitfalls:** keeping the direct question word and marker inside.
- **Teach and prove:** transform direct to indirect; recognition in interviews. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `discourse-particles-so`
- **Form:** *bal* (405 FineWeb-2 tokens), *dee* (41), *saw* (27), *haye*, *haa* [V computed]; all
  rare in written text, so the inventory and force come from clip-pool captions.
- **Use:** soften, urge, seek agreement, back-channel.
- **Pitfalls:** overuse; *dee* to elders can sound pushy (verify).
- **Teach and prove:** recognition in clips first; one productive use in chat items. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `standard-spelling-and-word-division-so`
- **Form:** doubled vowels, fused markers as one word (*waan, buu, loo, ugu*), hyphenated compounds
  (*Af-Soomaali*), apostrophe kept.
- **Use:** the target in formal writing from B1.
- **Pitfalls:** single vowels (*aya*), split clitics, dropped apostrophes (all frequent in web text
  [V computed]).
- **Teach and prove:** proofread items; formal writing scored on these; chat items exempt. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: Somali alphabet [V, secondary]; [I] [V-doc: `docs/curriculum/so.md`,
  map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this
  entry are [I] unless tagged otherwise; tags carried in this entry: [V computed].


## B2

### `headline-news-style`
- **Form:** subject + *oo* + reduced verb (attested headlines [V-att: Caasimada, Hiiraan, per map]);
  heavy *ayaa*; *la* passives; verbal nouns.
- **Use:** the shape of Somali headlines and bulletins.
- **Pitfalls:** reading *oo* as "and"; missing the reduced verb.
- **Teach and prove:** headline paraphrase; mastery = 8/10 headlines glossed correctly.
- **Sources:** Map row source: News sites [V]; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise; tags carried in this entry: [V-att: Caasimada, Hiiraan, per map].

### `relatives-with-prepositions`
- **Form:** relative clauses with the gap kept by a preverbal preposition (*ku*, *ka*, *u*, *la*).
- **Use:** the house I live in, the pen I wrote with.
- **Pitfalls:** dropping the preposition.
- **Teach and prove:** combine clauses; recognition in news. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `concessive-inkastoo`
- **Form:** *inkastoo* (567 FineWeb-2 tokens [V computed]), *xitaa haddii*.
- **Use:** although, even if.
- **Pitfalls:** main-clause verb forms after *inkastoo*.
- **Teach and prove:** concession frames. Mastery: grammar default (preamble): 8/10 recognition (3+
  from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V computed].

### `counterfactual-past`
- **Form:** *haddii* + *lahaa* in both clauses.
- **Use:** if only, regrets.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** regret prompts; recognition in drama. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `stacked-prepositions`
- **Form:** two-preposition clusters and fusions with *la* and object clitics; the verbal-group
  order: marker, subject clitic, object clitic + prepositions, adverbial (*soo*, *sii*, *wada*,
  *kala*), verb [I, verify].
- **Use:** long verb complexes in news and talk.
- **Pitfalls:** wrong order; unfused sequences.
- **Teach and prove:** segmenting items; gap-fill. Mastery: grammar default (preamble): 8/10
  recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I, verify].

### `modifier-linkers-oo-ee`
- **Form:** *oo* and *ee* linking nouns to adjectives, relatives and appositions; both are top-10
  forms [V computed].
- **Use:** the choice signals restrictive vs non-restrictive or other nuance (map: analysis [I]).
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** recognition first; choose linker in context. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [I], [V computed].

### `topic-and-word-order`
- **Form:** fronted topics, phrases moved around the verb.
- **Use:** long-sentence information flow.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** reorder items; recognition in speeches. Mastery: grammar default (preamble):
  8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or production items.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `potential-mood-show`
- **Form:** *show* and the potential forms (verify).
- **Use:** perhaps, might; *show* produced at B2, the potential paradigm recognised at B2 and
  produced from C1.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** B2 mastery = 8/10 recognition of the potential in captions plus *show* used
  correctly in 2 of 3 fresh hedging prompts (productive evidence via *show*, so no FE-21 exemption
  is needed).
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `news-and-media-vocab`
- **Form:** broadcast and online news (*wararka* [V-doc: so.md, attested there 8 Dec in Hiiraan]).
  Each entry carries: formal vs everyday form.
- **Use:** As the map describes it: Broadcast and online news vocabulary.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** news recognition. Mastery: vocabulary default (preamble): 80% recall with the
  article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise; tags carried in this entry: [V-doc: so.md, attested there 8 Dec in Hiiraan].

### `society-politics-vocab`
- **Form:** government, parliament, federal member states, elections, security, humanitarian terms.
  Each entry carries: neutral wording for every polity (`docs/languages/so.md` §6).
- **Use:** As the map describes it: Government, parliament, federal member states, elections,
  security and humanitarian terms, in neutral wording for every polity.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** news gist items. Mastery: vocabulary default (preamble): 80% recall with the
  article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `business-and-economy-vocab`
- **Form:** trade, remittances, livestock export, prices, jobs.
- **Use:** As the map describes it: Trade, remittances, livestock export, prices and jobs.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** economic news recognition. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `science-environment-vocab`
- **Form:** drought (*abaar*), rainfall, climate, health, agriculture.
- **Use:** As the map describes it: Drought, rainfall, climate, health and agriculture.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** reports on drought and health. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `arts-culture-vocab`
- **Form:** songs, theatre, poetry, film, genre names (*hees*, *gabay*).
- **Use:** As the map describes it: Songs, theatre, poetry, film and the names of their genres.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** cultural programme recognition. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `word-building`
- **Form:** agent, abstract and place nouns; verb families. Each entry carries: derivation link.
- **Use:** As the map describes it: Nouns from verbs and adjectives (agent, abstract and place
  nouns) and verb families from derivation.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** derive and recognise. Mastery: vocabulary default (preamble): 80% recall with
  the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `arabic-loan-layer`
- **Form:** Arabic-origin religion, law, administration, education words and Somali near-synonyms.
  Each entry carries: origin, register.
- **Use:** As the map describes it: The Arabic-origin vocabulary of religion, law, administration
  and education, and its Somali near-synonyms with a different register.
- **Pitfalls:** Map contrast notes: hi: Urdu-influenced speakers recognise many Arabic-origin words
  and formulas; check false friends (`false-friends`).
- **Teach and prove:** register choice items. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: Somali language [V, secondary]; [I] [V-doc: `docs/curriculum/so.md`,
  map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this
  entry are [I] unless tagged otherwise.

### `focus-prosody-so`
- **Form:** pitch and stress on the focused phrase; list and unfinished melodies.
- **Use:** As the map describes it: Pitch and stress on the focused phrase, the melody of lists and
  unfinished utterances, and how focus markers carry prosody.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** which-word-is-focused listening items. Scored how: not scored at launch;
  recognition. Mastery: pronunciation default (preamble): 8/10 listen-and-choose plus the
  transcript-only check where scored.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `pitch-in-connected-speech`
- **Form:** hearing subject, plural and gender pitch at normal speed.
- **Use:** As the map describes it: Hearing subject marking, plural and gender pitch in normal-speed
  speech where spelling gives no clue. Recognition only.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** listen-and-choose from natural clips. Scored how: **Recognition only** (map
  grading note 1); mastery = 7/10 listen-and-choose. Mastery: the pronunciation category default
  (preamble).
- **Sources:** Map row source: Sae99 [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `argument-connectors`
- **Form:** *sidoo kale*, *balse*, *dhanka kale* (verify), *intaa* … *dheer* as a chunk (verify).
- **Use:** structured argument.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** connect argument points. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `concession-and-opposition`
- **Form:** *inkastoo*, *balse*, *halka*.
- **Use:** although, despite, whereas.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** contrast prompts. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `facilitating-a-discussion`
- **Form:** Scope as in the map row: Inviting reactions and building on others' ideas.
- **Use:** inviting reactions, building on ideas.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** discussion simulation with Kiri. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `hedging-and-nuance`
- **Form:** *show*, *u eg* (seem, look like; verify), conditional.
- **Use:** tentative claims.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** hedge a claim. Mastery: phrasing default (preamble): the frame produced with
  the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `online-collaboration`
- **Form:** Scope as in the map row: Linking to others' contributions and handling misunderstandings
  in a group thread.
- **Use:** group threads, misunderstandings.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** reply in a thread. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `polite-disagreement`
- **Form:** Scope as in the map row: Disagreeing while keeping face, in person and online.
- **Use:** disagree and keep face. Register boundary: never blunt to elders; address terms soften.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** disagreement role-play. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `reformulating`
- **Form:** *si kale* (in another way) as a chunk head (verify), restating.
- **Use:** clearing misunderstanding.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** restate a statement. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `relaying-detailed-arguments`
- **Form:** Scope as in the map row: Passing on the arguments and significance of a detailed text or
  talk.
- **Use:** passing on detailed arguments.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** mediation of a talk. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `structuring-an-argument`
- **Form:** Scope as in the map row: Introducing, developing and concluding an argument.
- **Use:** introduce, develop, conclude.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** short structured talk. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `verb-noun-collocations`
- **Form:** from the `frequency/so.md` list's collocation pass (attested only).
- **Use:** fixed verb-noun pairs differing from the learner's language.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** choose the verb for a noun. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `professional-writing-register`
- **Form:** Scope as in the map row: Reports, minutes and official email in standard Somali.
- **Use:** reports, minutes, official email.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** write a short report; formal spelling scored. Mastery: register default
  (preamble): 8/10 choices of the appropriate form, plus one productive use if the concept is
  productive.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `north-south-lexical-differences`
- **Form:** pairs from the clip pool (verify list).
- **Use:** everyday words differing by region; English and Italian loan layers. Register boundary:
  both accepted.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** recognition of both forms. Mastery: register default (preamble): 8/10 choices
  of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: [I]; (verify list) [V-doc: `docs/curriculum/so.md`, map row]. Saeed
  (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless
  tagged otherwise.

### `code-switching-awareness-so`
- **Form:** Scope as in the map row: Somali-English mixing in diaspora talk shows and vlogs, Arabic
  in religious speech, and where each is or is not appropriate.
- **Use:** where mixing fits and where it does not.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** judge appropriateness in clips. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `clan-and-lineage-awareness`
- **Form:** Scope as in the map row: Recognising lineage and clan references in news and
  conversation, why asking someone's clan is sensitive, and why Okiri never asks; recognition only.
- **Use:** lineage references in news and talk. **Recognition only.** Register boundary: asking clan
  is sensitive; Kiri never asks; never produced.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** recognition and explanation items only. Mastery: recognition-only default
  (preamble): 7/10 comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.


## C1

### `reference-tracking-long-text`
- **Form:** *-kii/-tii*, demonstratives, clitics instead of repeated nouns.
- **Use:** clarity over long text.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** resolve references in long news; write with pronoun tracking. Mastery:
  grammar default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh
  recall or production items.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `literary-word-order`
- **Form:** fronting, inversion, freer order in prose, song, oratory.
- **Use:** literary effect; recognition and limited production.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** paraphrase literary lines (from cited texts only). Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `impersonal-la-formal`
- **Form:** *la* passives and verbal nouns in official statements.
- **Use:** As the map describes it: la-passives and verbal nouns in official statements, reports and
  academic writing.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** convert plain to official style; recognition in reports. Mastery: grammar
  default (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall
  or production items.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `academic-lexicon`
- **Form:** academic and specialised standard Somali. Each entry carries: origin and register.
- **Use:** As the map describes it: The vocabulary of academic and specialised writing in standard
  Somali.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** reading academic text. Mastery: vocabulary default (preamble): 80% recall
  with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `proverbs-and-references`
- **Form:** *maahmaah* in speech, media and writing, and their allusions; attested sources only (map
  grading note 6).
- **Use:** As the map describes it: Proverbs (maahmaah) as used in speech, media and writing, and
  their shortened allusions; attested sources only.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** match proverb to situation; explain. Mastery: vocabulary default (preamble):
  80% recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `synonym-precision`
- **Form:** Somali, Arabic-origin and English-origin near-synonyms.
- **Use:** As the map describes it: Choosing among Somali, Arabic-origin and English-origin
  near-synonyms by register and meaning.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** choose by register and meaning. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `poetry-genres-vocab`
- **Form:** *gabay*, *geeraar*, *jiifto*, *buraambur*, *hees* and the talk about poets.
- **Use:** As the map describes it: The names and roles of the main verse and song forms (gabay,
  geeraar, jiifto, buraambur, hees) and the vocabulary used to talk about poets and poems.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** genre recognition in recitals. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `youth-and-diaspora-slang`
- **Form:** current youth slang in the Horn and the diaspora. **Recognition only.**
- **Use:** As the map describes it: Current slang of Somali youth in the Horn and the diaspora,
  including mixed Somali-English forms; recognition only, never graded as production **Recognition
  only.**.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** recognition from attested captions; never graded as production. Mastery:
  recognition-only default (preamble): 7/10 comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `expressive-intonation`
- **Form:** surprise, irony, doubt, emphasis; expressive lengthening.
- **Use:** As the map describes it: Intonation for surprise, irony, doubt and emphasis, and
  expressive vowel lengthening. Recognition only.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** identify attitude in clips. Scored how: **Recognition only** (map grading
  note 1); mastery = 7/10 attitude items. Mastery: the pronunciation category default (preamble).
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `fast-colloquial-speech-so`
- **Form:** fast overlapping speech in talk shows, comedy, vlogs.
- **Use:** As the map describes it: Following fast, overlapping speech in talk shows, comedy and
  vlogs.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** gist and detail from fast clips. Scored how: listening comprehension only.
  Mastery: pronunciation default (preamble): 8/10 listen-and-choose plus the transcript-only check
  where scored.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `debate-and-persuasion`
- **Form:** Scope as in the map row: Persuading and countering at length.
- **Use:** persuading and countering at length.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** debate simulation. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `explaining-cultural-references`
- **Form:** Scope as in the map row: Explaining proverbs, poems, religious and historical references
  and customs to outsiders and to diaspora relatives.
- **Use:** explaining proverbs, poems, customs to outsiders and diaspora relatives.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** mediation tasks. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `idiomatic-fluency`
- **Form:** Scope as in the map row: Fluent use of idioms and fixed expressions in conversation.
- **Use:** fluent idiom use in conversation.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** idiom use in role-play (attested idioms only). Mastery: phrasing default
  (preamble): the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `irony-and-understatement`
- **Form:** Scope as in the map row: Recognising and using irony, indirect criticism and
  understatement.
- **Use:** indirect criticism, understatement.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** detect irony in clips. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `steering-a-discussion`
- **Form:** Scope as in the map row: Guiding a group with open questions, summarising and weighing
  views.
- **Use:** guiding a group.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** moderation simulation. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `storytelling-and-anecdote`
- **Form:** Scope as in the map row: Oral storytelling (sheeko) conventions and anecdotes.
- **Use:** *sheeko* conventions and anecdotes; openings and closings of tales from cited collections
  only.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** retell a story with conventions. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `synthesis-of-sources`
- **Form:** Scope as in the map row: Combining long, complex sources into one account.
- **Use:** combining long sources.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** written synthesis of two news reports. Mastery: phrasing default (preamble):
  the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `wordplay-and-humour`
- **Form:** Scope as in the map row: Puns, double meanings and comic registers in media and
  conversation.
- **Use:** puns, double meanings, comic registers; ideophones recognised here.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** explain a joke from a clip. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `written-cohesion`
- **Form:** Scope as in the map row: Linking long written text with connectors, reference and
  paragraphing.
- **Use:** connectors, reference, paragraphing in long text.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** write a structured essay; standard spelling scored. Mastery: phrasing default
  (preamble): the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `register-switching`
- **Form:** Scope as in the map row: Moving between formal, everyday and mixed Somali as the
  situation changes.
- **Use:** formal, everyday and mixed Somali.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** rewrite in another register. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `online-tone-and-register`
- **Form:** Scope as in the map row: Adapting tone and register to online audiences and platforms.
- **Use:** adapting tone online.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** rewrite a post for another audience. Mastery: register default (preamble):
  8/10 choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `strong-language-awareness`
- **Form:** Scope as in the map row: Recognising insults, curses and taboo words and how strong they
  are, and why learners should not use them. **Recognition only.**
- **Use:** insults, curses, taboo words and their force. **Recognition only.** Register boundary:
  learners are told not to use them; items never quote them as models.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** force-rating recognition items from attested captions only. Mastery:
  recognition-only default (preamble): 7/10 comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `literary-and-journalistic-register`
- **Form:** Scope as in the map row: The registers of the novel, the short story, the editorial and
  broadcast news.
- **Use:** novel, short story, editorial, broadcast news.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** identify register; summarise. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `religious-register-recognition`
- **Form:** Scope as in the map row: Recognising the register of sermons, religious programmes and
  quoted Arabic in news and speech, treated with respect. **Recognition only.**
- **Use:** sermons, religious programmes, quoted Arabic. **Recognition only.** Register boundary:
  treated with respect; never parodied.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** recognition items only. Mastery: recognition-only default (preamble): 7/10
  comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.


## C2

### `alliteration-and-verse-forms`
- **Form:** one alliterating sound through a whole poem, metre, poetic licence. **Recognition only**
  (needs the FE-21 recognition-only grammar exemption, map grading note 1).
- **Use:** classical verse analysis.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers. Likely traps for this
  recognition concept (reviewer C, replacing a production-oriented migration default): looking
  for end rhyme instead of alliteration on the first sound of words; not treating vowel-initial
  words as alliterating with one another [I, from knowledge of Andrzejewski's descriptions;
  verify].
- **Teach and prove:** identify the alliterating sound and genre in cited public-domain or licensed
  texts. Mastery: recognition-only default (preamble): 7/10 comprehension or listen-and-choose,
  lesson or feed (FE-21 exemption).
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `maay-and-benaadir-recognition`
- **Form:** Benaadir grammar and vocabulary; Maay forms as a separate language. **Recognition only**
  (FE-21 exemption).
- **Use:** understanding Southern speech.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers. Likely traps for this
  recognition concept (reviewer C, replacing a production-oriented migration default): taking
  Maay forms for errors in Standard Somali or for a Southern accent (the map treats Maay as a
  separate language); confusing Benaadir variants with Maay [I].
- **Teach and prove:** recognition from labelled clips; never graded as error. Mastery:
  recognition-only default (preamble): 7/10 comprehension or listen-and-choose, lesson or feed
  (FE-21 exemption).
- **Sources:** Map row source: Somali language [V, secondary]; [I] [V-doc: `docs/curriculum/so.md`,
  map row]. Saeed (1999, 1993) and Orwin (1995) are cited from memory [I]; Somali forms in this
  entry are [I] unless tagged otherwise.

### `fine-aspect-mood-choice`
- **Form:** all tenses, moods and focus constructions.
- **Use:** exact stance and emphasis under pressure.
- **Pitfalls:** No concept-specific error was recorded by the author or the reviewers; the general
  traps apply (migration default): leaving out the sentence marker or the subject clitic, the k/t
  gender choice in suffixes, and single for double vowels in endings [I].
- **Teach and prove:** choose between near-equivalent forms and justify. Mastery: grammar default
  (preamble): 8/10 recognition (3+ from the feed) plus correct form in 2 of 3 fresh recall or
  production items.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `connotation-and-nuance`
- **Form:** connotation of near-synonyms and loans.
- **Use:** As the map describes it: Connotation and social meaning of near-synonyms and loans.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** rank by connotation. Mastery: vocabulary default (preamble): 80% recall with
  the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `rare-and-literary-lexicon`
- **Form:** literary, archaic, pastoral, poetic words; beyond the web-corpus range
  (`frequency/so.md`).
- **Use:** As the map describes it: Literary, archaic, pastoral and poetic vocabulary.
- **Pitfalls:** No word-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): learning the noun without its article and so without its gender
  (`noun-gender-so`), plurals that switch gender (`plural-gender-polarity`), single for double
  vowels in spelling, and c/x/h confusions that change the word (`pharyngeals-c-x`) [I].
- **Teach and prove:** recognition in cited verse. Mastery: vocabulary default (preamble): 80%
  recall with the article on a review set plus 8/10 clip taps answered.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `prosody-for-precision`
- **Form:** pitch, stress and timing for fine meaning.
- **Use:** As the map describes it: Using pitch, stress and timing so finer points of meaning are
  clear.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** listening discrimination. Scored how: not scored at launch. Mastery:
  pronunciation default (preamble): 8/10 listen-and-choose plus the transcript-only check where
  scored.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `regional-accents`
- **Form:** Northern, Benaadir, Djibouti, Ethiopian Somali Region, Kenyan Somali, Somali of Maay
  speakers. **Recognition only.**
- **Use:** As the map describes it: Following Northern, Benaadir, Djibouti, Ethiopian Somali Region
  and Kenyan Somali accents, and Somali spoken by Maay speakers; recognition only.
- **Pitfalls:** No error specific to this concept was recorded by the author or the reviewers
  (migration default): learners whose languages lack the feature hear it as noise and do not
  reproduce it; the per-language hard contrasts are in `docs/curriculum/phonology/so.md` [I].
- **Teach and prove:** accent identification from labelled clips. Mastery: recognition-only default
  (preamble): 7/10 comprehension or listen-and-choose, lesson or feed.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `allusion-and-wordplay`
- **Form:** Scope as in the map row: Allusions to proverbs, poems and songs, and wordplay.
- **Use:** allusions to proverbs, poems, songs.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** explain allusions in clips. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `building-consensus`
- **Form:** Scope as in the map row: Guiding discussion of complex topics towards agreement.
- **Use:** guiding towards agreement.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** mediation simulation. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `explaining-how-a-text-works`
- **Form:** Scope as in the map row: Explaining a text's slant, register, understatement and irony.
- **Use:** slant, register, irony of a text.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** written analysis. Mastery: phrasing default (preamble): the frame produced
  with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `fine-modification`
- **Form:** Scope as in the map row: Precise degree and qualification.
- **Use:** precise degree and qualification.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** rewrite with finer qualification. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `genre-conventions`
- **Form:** Scope as in the map row: Conventions of reviews, reports, speeches and the main verse
  forms.
- **Use:** reviews, reports, speeches, verse forms.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** genre identification and short production in prose genres. Mastery: phrasing
  default (preamble): the frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `managing-online-friction`
- **Form:** Scope as in the map row: Anticipating and calming misunderstandings and emotional
  reactions online.
- **Use:** calming misunderstandings online, including regional and political friction. Register
  boundary: neutral across polities (`docs/languages/so.md` §6).
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** de-escalation simulation. Mastery: phrasing default (preamble): the frame
  produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `self-repair-and-restructuring`
- **Form:** Scope as in the map row: Restructuring around a difficulty so smoothly others hardly
  notice.
- **Use:** smooth restructuring.
- **Pitfalls:** No frame-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): leaving the sentence marker (*waa*, *baa*/*ayaa*, *waxaa*) out of
  the frame, a request or question without the greeting or address term that should come first
  (`greetings-politeness`, `kin-and-address-terms`), and the native language's word order carried
  over [I].
- **Teach and prove:** speaking tasks with interruption. Mastery: phrasing default (preamble): the
  frame produced with the right register in 4/5 role-play or chat turns.
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `social-meaning-of-variation`
- **Form:** Scope as in the map row: What Northern or Southern speech, English mixing, Arabic-heavy
  speech and youth slang say about a speaker, in the Horn and in the diaspora.
- **Use:** what Northern, Southern, mixed, Arabic-heavy and slang speech signal.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** discussion and analysis items. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993) and
  Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `institutional-and-diplomatic-register`
- **Form:** Scope as in the map row: Parliamentary, legal and diplomatic Somali.
- **Use:** parliamentary, legal, diplomatic Somali.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** recognition and formal summary. Mastery: register default (preamble): 8/10
  choices of the appropriate form, plus one productive use if the concept is productive.
- **Sources:** Map row source: CEFR; [I] [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999,
  1993) and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

### `cross-cultural-mediation`
- **Form:** Scope as in the map row: Mediating between communities: Somali-speaking regions, the
  Horn and the diaspora, generations within a family, and the learner's own.
- **Use:** mediating between regions, generations and the diaspora.
- **Pitfalls:** No form-specific error was recorded by the author or the reviewers; the category
  traps apply (migration default): a form too blunt for an elder or a stranger
  (`kin-and-address-terms`), formal or religious wording where the situation is casual or the
  reverse, and treating an accepted regional or mixed form as an error [I].
- **Teach and prove:** mediation tasks. Mastery: register default (preamble): 8/10 choices of the
  appropriate form, plus one productive use if the concept is productive. ---
- **Sources:** Map row source: CEFR [V-doc: `docs/curriculum/so.md`, map row]. Saeed (1999, 1993)
  and Orwin (1995) are cited from memory [I]; Somali forms in this entry are [I] unless tagged
  otherwise.

---

## Sources

Read on 9 December 2026:
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `som_Latn` listings: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/som_Latn/test and …/train [V]; test parquet downloaded and counted [V computed]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md [V; re-read in the migration]
- FLoRes README (licences): https://raw.githubusercontent.com/facebookresearch/flores/main/README.md [V, resolver; re-read in the migration]
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V, migration]
- Resolver recount of the FineWeb-2 test parquet (fused focus forms, *u baahan*, *xaggee*/*xagee*, *kow*/*hal*, *wada*/*kala*, *ma aha*) [V computed, resolver]
- FLEURS `so_so` transcripts: https://huggingface.co/datasets/google/fleurs/resolve/main/data/so_so/train.tsv (and dev, test) [V; counted]
- Leipzig Corpora Collection API: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no Somali]; https://wortschatz.uni-leipzig.de/en/download/Somali [V; bot challenge, not read]
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/so/so_50k.txt [V; HTTP 404]
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V; no Somali]
- GitHub search, UniversalDependencies organisation, "UD_Somali": https://api.github.com/search/repositories?q=UD_Somali+org:UniversalDependencies [V; 0 results]

- Wikipedia, "Somali phonology": https://en.wikipedia.org/wiki/Somali_phonology [V, read 2026-12-09; glottal onset before word-initial vowels]

From knowledge, not re-read [I]: Saeed (1999) *Somali*; Saeed (1993) *Somali Reference
Grammar*; Orwin (1995) *Colloquial Somali*; Zorc and Osman (1993) *Somali-English Dictionary*;
Andrzejewski on Somali verse.

Okiri documents used [V-doc]:
- `docs/curriculum/so.md` (the map, incl. its 8 December [V, secondary] and [V-att] readings)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`;
  `docs/languages/STANDARD.md`
- `docs/languages/so.md` (§2 frequency plan, §4 speech routing, §6 sensitivity)
- `docs/content-sources/by-language/african-creole.md` §6 (Somali)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning)
