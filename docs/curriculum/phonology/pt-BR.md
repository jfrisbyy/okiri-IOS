# Brazilian Portuguese (pt-BR): pronunciation and phoneme notes

**Status:** written 9 December 2026 to `docs/languages/STANDARD.md` §2.3, for the 22
pronunciation concepts of `docs/curriculum/pt-BR.md`. Documents only; nothing here changes
code. It deepens the map's §4 "Pronunciation inventory notes" and does not change any concept
id, level or count.

```gate
language: pt-BR
variety: Brazilian Portuguese of educated urban speakers of the Southeast (model accent with palatal t and d, h-like strong r, u-like coda l, coda s as s), 1990 Orthographic Agreement spelling; regional Brazilian features accepted at every level
inventory_source: Barbosa, P. A. & Albano, E. C. (2004). "Brazilian Portuguese." Illustrations of the IPA. Journal of the International Phonetic Association 34(2): 227-232. doi:10.1017/S0025100304001756 [V, full PDF read 2026-12-09 at https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/brazilian-portuguese/8EE69D52AE2D06C1EDA2841EA2E14FEC]
pronunciation_concepts: 22
```

**Evidence tags** (STANDARD ground rules):
- **[V]** read today, 9 December 2026. Unless another source is named, [V] means the JIPA
  illustration by Barbosa & Albano (2004) above, read in full as PDF (6 pages) from Cambridge
  Core. It describes an urban São Paulo State variety (one 21-year-old speaker from São Paulo
  city, living in Valinhos near Campinas). Where this variety differs from Okiri's model accent,
  the difference is noted.
- **[V-doc]** from an Okiri document, named.
- **[I]** my knowledge, not checked today. The reference to check it against is named where
  there is one: **Az** = Azevedo, M. M. (2005), *Portuguese: A Linguistic Introduction*,
  Cambridge University Press; **Câm** = Câmara Jr., J. M. (1970), *Estrutura da Língua
  Portuguesa*, Vozes (cited by the JIPA article [V]); **AO90** = the 1990 Orthographic Agreement.

**Transcription note.** The JIPA PDF uses an old IPA font that did not extract cleanly. The IPA
below is my reading of its symbols, checked against the article's prose descriptions (for
example, "velar fricative" for the strong r, "labial-velar approximant" for coda l). Symbols
are standard IPA: [ɾ] tap, [ʃ ʒ] postalveolar fricatives, [t͡ʃ d͡ʒ] affricates, [ɲ] palatal
nasal, [ʎ] palatal lateral, [ɐ] reduced a, [ɪ ʊ] reduced i and u, [w j] glides, the tilde for
nasalisation.

**No invented text.** Examples are single words. Words tagged [V] appear in the JIPA article's
word lists. Words tagged [I] are ordinary dictionary words that I have not checked in a
dictionary today. The only longer strings are labels.

---

## Inventory

### Consonants

Source: Barbosa & Albano (2004), consonant table and word list, p. 228 [V]. Allophones are in
parentheses, as in the article.

| | Bilabial | Labiodental | Dental | Alveolar | Postalveolar | Palatal | Velar |
|---|---|---|---|---|---|---|---|
| Plosive | p b | | t d | | | | k g |
| Affricate | | | | | (t͡ʃ) (d͡ʒ) | | |
| Nasal | m | | | n | | ɲ | |
| Tap | | | | ɾ | | | |
| Fricative | | f v | | s z | ʃ ʒ | | (x ~ ɣ) for /r/ |
| Lateral approximant | | | | l | | ʎ | |

Notes, all [V] unless tagged:
- **Plosives.** Voiceless p, t, k are **unaspirated**. The voicing contrast rests on clear,
  early voicing and a shorter total duration of b, d, g. Unlike European Portuguese, voiced
  plosives are seldom fricativised between vowels in Brazil.
- **Affricates.** [t͡ʃ d͡ʒ] are allophones of /t d/ before [i] and [ɪ] (see `t-d-palatalisation`).
  The article lists *Tita* and *dita* as their examples.
- **Strong and weak r.** Between vowels there is a phonemic contrast between strong /r/ and
  weak /ɾ/ (*carro* against *caro*). Weak /ɾ/ is always a tap. Strong /r/ varies a lot across
  Brazil. In the variety described it is a **velar fricative**, usually voiced between voiced
  sounds and voiceless elsewhere, and it may be a **glottal fricative** [h] in weak prosodic
  positions and casual speech. Okiri's "h-like" model r covers the [x ~ h] range
  [V-doc `pt-BR.md` header].
- **Palatal nasal.** /ɲ/ very often reduces to a **nasalised palatal approximant** [j̃].
- **Coda archiphonemes.** Only four consonantal archiphonemes appear in syllable codas: /R/,
  /S/, /N/, /L/ (D'Angelis 2002, reanalysing Câmara 1970, as cited). The article's near-complete
  set is *carta*, *casta*, *canta*, *calta*.
  - **/R/** varies widely (tap, velar and glottal fricatives). The article cites Callou, Moraes
    & Leite (1996) for an isogloss between São Paulo and Rio de Janeiro: the tap is more
    frequent from São Paulo southwards, the velar and glottal fricatives from Rio de Janeiro
    northwards. The authors note this still awaits instrumental confirmation. The JIPA speaker
    uses the tap. In infinitives, coda /R/ usually drops word-finally unless a vowel follows.
    The retroflex or "caipira" coda r of inland São Paulo, Minas Gerais and the Centre-West is
    not described in the article [I, Az]; Wikipedia describes an approximant [ɹ ~ ɻ] or r-coloured
    vowel for coda r in parts of São Paulo and neighbouring states, stereotypically the rural
    "caipira" dialect [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Portuguese_phonology, read 2026-12-09].
  - **/S/** is [s] or [z] and assimilates in voicing to the following sound. The postalveolar
    [ʃ ʒ] coda of Rio de Janeiro is not described in the article; Wikipedia says that in many
    dialects including Rio de Janeiro the coda sibilant is postalveolar, and in other Brazilian
    dialects only before consonants [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Portuguese_phonology, read 2026-12-09].
  - **/N/** nasalises the preceding vowel and may surface as a short nasal that takes the place
    of a following non-fricative consonant.
  - **/L/**, a velarised lateral "some generations ago", is becoming a labial-velar approximant
    [w] throughout Brazil. This makes *mau* and *mal* homophones.

### Oral vowels

Source: Barbosa & Albano (2004), p. 229 [V].

| Position | Vowels | Notes |
|---|---|---|
| Stressed | /i e ɛ a ɔ o u/ | Seven phonemes. Minimal set from the article: *sico*, *seco* (adj. [e]), *seco* (verb [ɛ]), *saco*, *soco* (verb [ɔ]), *soco* (noun [o]), *suco*. |
| Pretonic | [i e a o u] (+ 5 nasalised) | A ten-vowel phonetic contrast in which "the quality of the corresponding stressed vowel is roughly preserved". Regional variation in pretonic e and o (open in much of the Northeast) is not covered by the article [I, Az]. |
| Post-stressed | [ɪ ɐ ʊ] and a centralised e | The centralised e occurs only in non-final post-stressed position under antepenultimate stress (*ópera*, *número*). Final unstressed e, a, o are [ɪ], [ɐ], [ʊ] (*saque*, *saca*, *saco*). |

### Nasal vowels and diphthongs

Source: Barbosa & Albano (2004), pp. 229–230 [V].
- **Five nasalised vowels** [ĩ ẽ ɐ̃ õ ũ] in stressed position before /N/ ("phonological
  nasalisation": *cinto*, *sento*, *santo*, *sondo*, *sunto*). The same five appear before a
  nasal consonant in the next syllable ("phonetic nasalisation"). The article counts twelve
  contrasting stressed vowels in all.
- Nasalised vowels also occur before /N/ and /ɲ/ in pretonic position, and a five-way nasalised
  set occurs after the stress (*ímã*, *hífen*, *próton*, *álbum*), "even though minimal pairs
  cannot be found".
- **Nasal diphthongs.** [ẽ ɐ̃ õ ũ] combine with a nasal [j̃]. With a nasal [w̃], only [ɐ̃w̃] is
  possible. Two post-stressed nasal diphthongs exist: [ɐ̃w̃] (*bênção*) and [ẽj̃] (*hífen*).

### Oral diphthongs

Source: Barbosa & Albano (2004), p. 230 [V].
- Oral diphthongs are formed by the stressed oral vowels plus the offglides [j] and [w]. In the
  variety described, *[ij] is the only impossible combination.
- Vocalised coda /L/ adds diphthongs such as those in *sol* and *sul*, so Brazil has a larger
  diphthong inventory than European Portuguese.
- After [k], the onglide [w] forms rising diphthongs (*quando*) and "triphthongs" (*quais*).
- **Yodisation:** a vowel other than [i] before /S/ grows a [j] glide (*arroz*, *mas*).

### Tones and pitch accent

None. Portuguese has lexical stress, not tone [I, Az]. See `## Prosody`.

---

## Sound and spelling

Brazilian spelling follows the 1990 Orthographic Agreement, mandatory in Brazil since 1 January
2016 [V-doc `pt-BR.md` §7; I, AO90]. The rules below are [I, Az; AO90] unless tagged.

**Vowel letters.**
- **e and o** under stress are open or closed, and the spelling shows this only when an accent
  is written: *é ó* for open, *ê ô* for closed. Unaccented stressed e and o must be learnt word
  by word (*seco* adj. against *seco* verb is [V]). See `open-closed-e-o`.
- **Unstressed final -e, -o, -a** are [ɪ ~ i], [ʊ ~ u], [ɐ] [V]. A learner reads final -e as i,
  which then palatalises a t or d before it (*-te*, *-de*) [V for the process].
- **Nasality** is written with the til (*ã õ*), or with m or n after the vowel in the same
  syllable (*am em im om um*, *an en in on un*). Final -m after a vowel is never a full [m]
  closure; -em is [ẽj̃] [V for the diphthong; I for the spelling rule].

**Consonant letters and digraphs.**
- **c** is [k] before a, o, u and [s] before e, i. **ç** is [s] before a, o, u.
- **g** is [g] before a, o, u and [ʒ] before e, i. **gu** and **qu** are [g] and [k] before e
  and i, with a sounded u in some words (*linguiça*, *frequente*). The diaeresis that once marked
  this was abolished by AO90.
- **s** is [z] between vowels and [s] elsewhere at the start of a syllable. **ss** is [s]
  between vowels. **z** is [z].
- **x** has four values: [ʃ] (the most common), [ks], [z] (in *ex-* before a vowel) and [s].
  It must be learnt word by word.
- **ch** is [ʃ], **j** is [ʒ], **lh** is [ʎ] [V for the phonemes], **nh** is [ɲ] or a
  nasalised [j̃] [V].
- **r** at the start of a word, **rr**, and r after n, l, s is the strong /r/. A single r
  between vowels or after a consonant in the same syllable is the tap [ɾ] [I, consistent with
  the [V] /r/–/ɾ/ contrast].
- **h** is never pronounced: it is silent at the start of a word (*hoje*, *hora*) and after a hyphen in compounds and prefixed words (*pré-história*), and otherwise occurs only in the digraphs ch, lh, nh [I, AO90].
- **l** at the end of a syllable is [w] [V]. **s, z** at the end of a syllable follow
  `coda-s-variation`.
- **t, d** are [t͡ʃ d͡ʒ] before [i] and [ɪ] [V], including before written final -e.

**Diacritics.**

| Mark | Name (pt) | Marks | Example |
|---|---|---|---|
| ´ | acento agudo | stress, and open é ó; stress on a, i, u | *sábia*, *sabiá* [V] |
| ^ | acento circunflexo | stress, and closed ê ô; also â | *bênção* [V] |
| ~ | til | nasality, usually also stress | *ímã* [V] |
| ` | acento grave | crase: the merger of preposition a with article a | *à* [V, in the JIPA text] |
| ç | cedilha | [s] before a, o, u | *começou* [V, in the JIPA text] |

**Irregular and difficult spellings** [I]:
- open and closed vowels that are not marked (*gosto*, *jogo*, *olho* as noun and verb);
- plurals with an open vowel (*ovo*, *ovos*, closed in the singular and open in the plural);
- the value of x;
- final -l and final -u written differently but sounding the same (`coda-l-vocalisation`);
- words whose written form is pre-AO90 in older texts (*idéia*, *lingüiça*). Accept these in
  learner input and teach only the current forms [V-doc `pt-BR.md` §4].

---

## Prosody

**Word stress** [V unless tagged]:
- Lexical stress falls on the final, penultimate or antepenultimate syllable. Penultimate stress
  is the most frequent.
- Stress is contrastive. The article's minimal triplet is *sábia*, *sabia*, *sabiá*.
- In a formal, conservative style stress can fall on the fourth syllable from the end with an
  enclitic pronoun. Brazil strongly prefers proclisis.
- The main acoustic correlates of stress are **longer duration** of the stressed syllable-sized
  unit and an **intensity fall** from the stressed to the post-stressed syllable. Post-stressed
  vowels are non-peripheral (reduced).
- **The spelling rules** for stress [I, AO90]:
  - default penultimate stress for words ending in a, e, o (with or without s), em, ens, am;
  - default final stress for words ending in i, u, l, r, z, ã, õ, im, um and in consonants;
  - the acute and circumflex mark every exception;
  - all antepenultimate-stressed words carry a written accent.

**Rhythm** [V]:
- Duration is the main correlate of phrasal stress.
- Stress groups are marked by peaks in the duration of vowel-to-vowel units followed by a
  duration reset.
- The authors cite Barbosa (2000), which disputes the claimed stress-timing of Brazilian
  Portuguese and finds "a strong component of syllable timing". This matches the map's "more
  syllable-timed feel than European Portuguese" [V-doc `pt-BR.md` §4].
- Learners should keep unstressed vowels full rather than reducing them English-style, except
  the final raised -e and -o and the reduced -a [I].

**Intonation:**
- The article says only that intonation "serves mostly to signal major boundaries within the
  utterances, at least in lab speech" [V].
- Everything else here is [I, Az]:
  - statements end with a fall;
  - yes/no questions have the statement's word order and differ by the final pitch movement,
    a rise or, in many accents (including much of the Northeast), a rise-fall on the last
    stressed syllable;
  - question-word questions usually fall;
  - tag questions (the *né* type) rise or rise-fall on the tag;
  - lists rise on each non-final item and fall on the last;
  - contrastive focus is carried by pitch and lengthening on the focused word.

---

## Connected speech

Sources: Barbosa & Albano (2004) [V] where tagged, otherwise [I, Az].
- **Vowel sandhi.** In casual and fast speech, adjacent vowels across syllables and words
  usually merge into diphthongs, triphthongs or sequences of them. The article shows this with a
  labelled phrase, "the boy and his friend" [V].
- **Coda /S/ voicing.** Coda /S/ assimilates in voicing to the following sound [V]. Before a
  vowel in the next word it is resyllabified as [z]: the article's transcription shows *mais*
  with [z] before a vowel, and *dos* with [z] before the voiced d of *dois* [V].
- **Infinitive -r.** Coda r usually drops word-finally in infinitives unless a vowel follows
  [V].
- **Coda /N/.** Coda /N/ assimilates to the place of a following plosive [V].
- **Epenthesis.** An [i] or [ɪ] is inserted to break most two-obstruent sequences, one of which
  is always an apical (*psicologia*). The inserted vowel can then palatalise a preceding t or d
  [V].
- **Raising of /eN/.** Word-initial pretonic /eN/ is often [ĩ] (*então*, *embrulhava*) [V].
- **Reduction of /uL/.** Coda-l diphthong [uw] reduces to [u] (*sul*), and post-stressed /u/
  can reduce to near-deletion (*casaco*) [V].
- **Clitic reduction.** Unstressed function words reduce: *de* [d͡ʒi], *que* [ki], *o* [u],
  *e* [i] (the JIPA transcription shows *de*, *que*, *e*, *o* with high vowels) [V]. The
  frequent spoken forms *tá*, *tô*, *pra*, *pro*, *cê*, *né* are [I, Bagno 2011]; see
  `spoken-reductions-br`.
- **Monophthongisation.** Ou is pronounced [o] and ei before r, j, x is pronounced [e] in
  everyday speech [I, Az].

---

## Varieties

**Taught variety.** Educated urban Southeast Brazilian Portuguese [V-doc `pt-BR.md` header]:
- [t͡ʃ d͡ʒ] before i;
- h-like strong r;
- [w] for coda l;
- [s ~ z] for coda s;
- pretonic vowels as in the stressed form.

The JIPA reference speaker (urban São Paulo State) matches this, except that she uses a **tap
for coda r** where many Rio and much of the national media have a fricative [V for the speaker;
I for the media].

**Accepted Brazilian features** (accepted in learner speech at every level, taught for recognition
in `br-accent-recognition` and `regional-accents`):

| Feature | Where | Evidence |
|---|---|---|
| Coda r as tap | São Paulo southwards, more frequent | [V], citing Callou, Moraes & Leite 1996 |
| Coda r as velar or glottal fricative | Rio de Janeiro northwards, more frequent | [V], same |
| Coda r as retroflex approximant | parts of São Paulo and neighbouring states ("caipira" r) [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Portuguese_phonology, read 2026-12-09]; Minas Gerais, Goiás and the Paraná interior named specifically [I, Az] | see left |
| Strong r as a trill or uvular | parts of the South, older speakers | [I, Az] |
| Coda s as [ʃ ʒ] | Rio de Janeiro (carioca) and many other dialects [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Portuguese_phonology, read 2026-12-09]; Belém and Recife named specifically [I, Az] (verify regional extent) | see left |
| t and d not affricated before i | parts of the Northeast (e.g. Recife, much of the interior) and of the South | [I, Az] (verify) |
| Affrication of t and d | "quite common" in São Paulo State, "still more widespread" in Rio de Janeiro and Bahia | [V] |
| Open pretonic e and o | much of the Northeast | [I, Az] |
| Velarised coda l | the extreme South, mainly along the border dialects (full or velarised l) [V Wikipedia Portuguese phonology, en.wikipedia.org/wiki/Portuguese_phonology, read 2026-12-09]; Portugal [I] | [V] for "some generations ago" in Brazil (JIPA); corrected from "parts of the South" in the 2026-12-09 evidence pass |
| [j] for lh | some dialects | [V] ("a palatal approximant often substitutes for the palatal lateral") |

**European Portuguese** (recognition from B2, `european-portuguese-listening`) [V unless tagged]:
- much stronger vowel reduction, even deletion, giving long consonant sequences before the
  stress (the article compares *pagar* and *depenicar* in the two varieties);
- voiced plosives fricativised between vowels;
- no epenthesis;
- no affrication of t and d [I];
- velarised coda l [V for its past Brazilian form; I for Portugal];
- [ʃ ʒ] for coda s [I, Az].

**African varieties** (Angola, Mozambique) appear at C2 (`regional-accents`). They are not
described here [I].

---

## Concept notes

### `nasal-vowels-and-diphthongs`
- **Target:** the five nasal vowels [ĩ ẽ ɐ̃ õ ũ] and the nasal diphthongs [ɐ̃w̃] (ão, -am), [ɐ̃j̃] (ãe), [õj̃] (õe) and [ẽj̃] (-em), with the nasality on the vowel and no full consonant closure after it [V]. The learner should also recognise the "phonetic" nasalisation before a nasal consonant in the next syllable (*cima*, *soma*) [V].
- **Common errors:**
  - en: a vowel followed by a full [n] or [ŋ] instead of a nasal vowel; ão said as "ow" with no nasality [V-doc `pt-BR.md` §5; I].
  - es: a vowel plus n, or nasality dropped altogether, which merges pairs [V-doc §5].
  - zh-Hans: a full -n or -ng coda added (Mandarin has nasal codas but no nasal vowels) [V-doc §5].
  - hi: nasal vowels transfer well (Hindi has phonemic nasal vowels), but the nasal diphthongs ão and õe are new [V-doc §5].
  - fr: French nasal vowels help, but [ẽ] and [ĩ ũ] are closer, and there are no French nasal diphthongs [V-doc §5; I].
- **Minimal pairs:** *cinto*, *sento*, *santo*, *sondo*, *sunto* (a nasal-vowel set) [V]; oral–nasal pairs *lá* / *lã*, *mato* / *manto*, *vi* / *vim*, *pais* / *pães* [I, dictionary words].
- **Scoring:** transcript match catches an oral–nasal swap only when the swap makes a different, plausible word (*lá* for *lã*), and the recogniser's language model often restores the expected word anyway. It cannot judge the quality of nasality or detect an added [n]. Display-only, no mastery evidence (D8) [V-doc `pronunciation-scoring-design.md` §1; `curriculum-map.md` D8].
- **Sources:** Barbosa & Albano 2004 pp. 229–230 [V]; Azevedo 2005 [I]; contrasts from `pt-BR.md` §5 [V-doc].

### `unstressed-vowel-reduction`
- **Target:** final unstressed -e, -o, -a as [ɪ ~ i], [ʊ ~ u], [ɐ] (*saque*, *saco*, *saca*). Post-stressed vowels are non-peripheral. Pretonic vowels keep roughly the quality of the stressed vowel in the taught variety [V]. Regional open pretonics are for recognition only [I].
- **Common errors:**
  - en: English schwa-reduction applied to every unstressed vowel, or a full [e] and [o] at the end of the word [I].
  - es: words read as spelt, with full final [e] and [o], which marks the accent at once and hurts listening [V-doc §5].
  - zh-Hans: final vowels lengthened or given a tone-like pitch [I].
  - hi: final -e read as [e] [I].
  - fr: final -e dropped as in French [I].
- **Minimal pairs:** none lexical. The reduction is positional. Contrast sets for listening are *saque* / *saca* / *saco* (final [ɪ ɐ ʊ]) [V].
- **Scoring:** transcript match cannot detect it. A full final [e] or [o] is still recognised as the right word. Not scorable now; listening items only (D8) [V-doc `pronunciation-scoring-design.md` §1].
- **Sources:** Barbosa & Albano 2004 pp. 229–230 [V]; Azevedo 2005 [I].

### `t-d-palatalisation`
- **Target:** /t d/ as [t͡ʃ d͡ʒ] before [i] and [ɪ], including the [ɪ] of final -e (*Tita*, *dita*; the -te and -de endings in the JIPA transcription) [V]. Dental [t d] everywhere else [V].
- **Common errors:**
  - en: aspirated [tʰ] [V-doc §5]; no affrication before -e, because final -e is read as [e].
  - es: no affrication (absent in Spanish) [V-doc §5].
  - zh-Hans: an aspirated [tʰ] for t; the Mandarin q- and j- sounds are a fair starting point for the affricates [I].
  - hi: retroflex t and d from Indian English (Portuguese t and d are dental, like Hindi's dental series) [V-doc §5].
  - fr: no affrication; *tu*-like front rounding carried over [I].
- **Minimal pairs:** none. The affricates are allophones, so there are no minimal pairs [V: listed in parentheses as allophones]. Listening sets: *tata* / *Tita*, *data* / *dita* [V].
- **Scoring:** transcript match cannot detect it. Both the affricated and the plain forms map to the same word. A learner who does not affricate is understood (it is the Northeastern pattern) and must not be marked wrong (D8; regional acceptance, `pt-BR.md` header) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 228 [V]; regional extent [I, Az] (verify).

### `r-sounds-br`
- **Target:** tap [ɾ] between vowels and in clusters (*caro*); strong /r/ as [x ~ h] (voiced [ɣ ~ ɦ] between voiced sounds) at the start of a word, for rr, and after n, l, s (*carro*); coda r recognised in all its variants; infinitive -r dropped before a pause or consonant [V for the contrast, the velar or glottal realisation and the infinitive drop; I for the spelling contexts].
- **Common errors:**
  - en: English [ɹ] for both r's; the tap heard as d (it is close to the American t in "water") [V-doc §5].
  - es: a trill for strong r; Spanish jota [x] for Portuguese j, which is [ʒ] [V-doc §5].
  - zh-Hans: tap and l confused [V-doc §5].
  - hi: a trill for strong r [I].
  - fr: the French uvular r is a good strong r, but the tap must be learnt, and uvular r put in tap positions [V-doc §5].
- **Minimal pairs:** *caro* / *carro* [V]; *muro* / *murro*, *era* / *erra*, *coro* / *corro* [I, dictionary words].
- **Scoring:** transcript match catches tap–strong swaps only when the result is another plausible word (*caro* / *carro*), and context usually wins. It cannot judge an English r. Every regional coda r is correct (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 pp. 228–229, citing Callou, Moraes & Leite 1996 [V]; Azevedo 2005 [I].

### `stress-and-written-accents`
- **Target:** place lexical stress correctly (final, penultimate, antepenultimate); read the acute, circumflex, til and grave correctly; make the stressed syllable longer rather than only louder [V for the stress positions and the duration correlate; I, AO90 for the spelling rules].
- **Common errors:**
  - en: initial stress on cognates; unstressed vowels over-reduced [I].
  - es: Spanish stress kept on heterotonic cognates; the circumflex and til are new [V-doc §5].
  - zh-Hans: every syllable given equal weight, or stress heard as a tone [I].
  - hi: stress placed by syllable weight as in Hindi [I].
  - fr: phrase-final stress instead of lexical stress; French accents read with their French meaning [V-doc §5].
- **Minimal pairs:** *sábia* / *sabia* / *sabiá* [V]; *secretaria* / *secretária*, *país* / *pais*, *avó* / *avô* (stress and quality) [I, dictionary words].
- **Scoring:** transcript match sometimes catches stress errors that change the word (*sabia* / *sabiá*), but recognisers often normalise. Accent marks are scored in writing (dictation, typing), which is reliable [I]. Pronunciation itself is display-only (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V]; AO90 [I]; `pt-BR.md` §4 [V-doc].

### `sound-spelling-patterns-pt`
- **Target:** read ch [ʃ], lh [ʎ], nh [ɲ ~ j̃], ç [s], ss [s], single s between vowels [z], x (four values), c and g before e and i, qu and gu, and silent h [V for the phonemes; I for the spellings].
- **Common errors:**
  - en: s between vowels as [s]; lh as [l]+[j]; h pronounced; x always [ks] [I].
  - es: no phonemic /z/ or /ʒ/ ([z] only as an allophone of /s/ before voiced consonants), so intervocalic s as [z] and the *casa* / *caça* contrast are new [I]; lh and nh read through ll and ñ; v said as b (Portuguese keeps a labiodental v) [V-doc §5].
  - zh-Hans: aspiration instead of voicing for b, d, g against p, t, k [V-doc §5].
  - hi: v and w merged; z and zh replaced by j [V-doc §5].
  - fr: ch transfers; lh confused with French ill; final consonants left silent [I].
- **Minimal pairs:** *faca* / *vaca*, *chaga* / *jaca*, *galo* / *galho*, *pata* / *bata*, *cata* / *gata* [V]; *caça* / *casa*, *assa* / *asa*, *doce* / *doze* [I, dictionary words]. The [s]–[z] pair *saca* / *zaca* in the JIPA illustration is a list item, *zaca* not a common word: use it for illustration only, never as vocabulary [V for the list; review 2026-12-09].
- **Scoring:** transcript match catches some of these when they change the word (*vaca* / *faca*). Reading-aloud errors on rare words are masked by the language model. Spelling is reliably scored in writing [I]. Pronunciation is display-only (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 228 [V]; Azevedo 2005; AO90 [I].

### `alphabet-and-spelling-aloud`
- **Target:** the 26 letter names [I, AO90 added k, w, y]; accent names (*agudo*, *circunflexo*, *til*, *grave*, *cedilha*); the symbols for spelling an email address or ID number (at sign *arroba*, dot *ponto*, hyphen *hífen* or *traço*, underscore) [I].
- **Common errors:**
  - en: English letter names for e, i, g, j, which confuse g and j (and h) [I].
  - es: Spanish letter names, which are close but differ for g (*ge* against *gê*), h (*hache* against *agá*), x (*equis* against *xis*), y (*ye* or *i griega* against *ípsilon*) and w (*doble u* or *uve doble* against *dáblio*); *jota* is shared [I].
  - zh-Hans: pinyin or English letter names [I].
  - hi: English letter names [I].
  - fr: French e, i and j names: French j [ʒi] against *jota*; French g [ʒe] matches *gê* [I].
- **Minimal pairs:** confusable letter names *gê* / *jota*, *é* / *i*, *erre* / *agá* [I].
- **Scoring:** transcript match works reasonably for spelled sequences if the recogniser is set to pt-BR, but single letters are a known ASR weak spot (not measured) [I]. Score by typed answers. Pronunciation is display-only (D8) [V-doc].
- **Sources:** AO90 [I]; CEFR A1 spelling can-do via `can-do.md` [V-doc].

### `question-intonation`
- **Target:** yes/no questions with statement word order, marked by a final rise or a rise-fall on the last stressed syllable; statements end with a fall [I, Az]. The JIPA article says only that intonation mainly marks major boundaries in lab speech [V].
- **Common errors:**
  - en: inverting or adding a "do"-like particle; no rise [I].
  - es: largely positive transfer; the Brazilian rise-fall may be missed [I].
  - zh-Hans: adding a question particle; hearing the pitch as a lexical tone [V-doc §5].
  - hi: adding a question word at the start (Hindi kya) [I].
  - fr: positive transfer from intonation questions; Brazilian questions may be heard as statements [I].
- **Minimal pairs:** none; segmental pairs do not apply. The contrast is a statement against a yes/no question on the same word string (labels only) [I].
- **Scoring:** transcript match cannot detect intonation at all (punctuation in ASR output is a guess). Not scorable; listening items (statement or question?) only (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V for boundary marking]; Azevedo 2005 [I]; `pt-BR.md` §5 [V-doc].

### `open-closed-e-o`
- **Target:** stressed [ɛ] against [e] and [ɔ] against [o] as lexical contrasts. *seco* (adj.) has [e] and *seco* (verb) has [ɛ]; *soco* (noun) has [o] and *soco* (verb) has [ɔ] [V]. Also the noun–verb and singular–plural alternations (metaphony: *ovo* with [o], *ovos* with [ɔ]) [I, Az].
- **Common errors:**
  - en: one mid vowel used for both, or diphthongised [eɪ oʊ] [I].
  - es: five-vowel system, so no open–closed distinction [V-doc §5].
  - zh-Hans: e and o mapped to pinyin values ([ɤ], [uo]) [I].
  - hi: close transfer (Hindi has e and ɛ, o and ɔ), but they are not used in the right words [I].
  - fr: positive transfer of the contrast, but é and è spelling read with French values [I].
- **Minimal pairs:** *seco* / *seco*, *soco* / *soco* [V]; *avó* / *avô*, *sede* (thirst) / *sede* (seat), *gosto* (noun) / *gosto* (verb) [I, dictionary words].
- **Scoring:** transcript match cannot detect it. The homographs have the same spelling, so the transcript is identical. Not scorable before phoneme scoring; map §4 says not to score before A2 (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 229 [V]; Azevedo 2005; Câmara 1970 [I].

### `coda-l-vocalisation`
- **Target:** syllable-final l as [w] (*sol*, *sul*, *calta*); the resulting homophones (*mau* / *mal*) [V]. Recognise velarised [ɫ] from Portugal and parts of the South [V that it was the earlier Brazilian form; I for the regions].
- **Common errors:**
  - en: dark English [ɫ], which is acceptable as a regional variant but sounds foreign; spelling errors l/u in writing (*mal* / *mau*) [I].
  - es: clear Spanish [l] [I].
  - zh-Hans: l dropped or an -r-like coda; positive help from the glide [V-doc §5].
  - hi: clear [l]; v and w confusion [V-doc §5].
  - fr: clear French [l] [I].
- **Minimal pairs:** none in speech; *mau* / *mal* are homophones [V]. Writing pairs: *mau* / *mal*, *calda* / *cauda* [I, dictionary words].
- **Scoring:** transcript match cannot detect it (both pronunciations give the same word). The spelling confusion is scored in writing (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 pp. 229–230 [V]; Azevedo 2005 [I].

### `coda-s-variation`
- **Target:** coda /S/ as [s] or [z], assimilating in voicing to the following sound, and [z] before a vowel across words [V]. Recognise carioca [ʃ ʒ] [I, Az]. Yodisation before /S/ (*arroz*, *mas* with a [j] glide) is a feature to recognise [V].
- **Common errors:**
  - en: no voicing assimilation; final s always [s] [I].
  - es: no phonemic /z/ in Spanish ([z] occurs only as an allophone before voiced consonants, which helps coda voicing), and coda s aspirated or dropped by Caribbean and Andalusian speakers [V-doc §5; I for the allophone and the dialects].
  - zh-Hans: s codas dropped or a vowel added after them [V-doc §5].
  - hi: z replaced by j [V-doc §5].
  - fr: final s left silent [I].
- **Minimal pairs:** none lexical. *mas* / *más* / *mais* differ in writing and are often homophones because of yodisation [V for *mas*; I for the homophony].
- **Scoring:** transcript match cannot detect it. [s], [z], [ʃ] and a dropped s all usually give the same transcript. Every regional variant is correct (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 229 [V]; Azevedo 2005 [I] (verify regional extent).

### `am-ao-endings`
- **Target:** unstressed -am [ɐ̃w̃] against stressed -ão [ɐ̃w̃]. The vowel is the same nasal diphthong; stress tells the past (*falaram*) from the future (*falarão*) [V for [ɐ̃w̃] stressed and post-stressed (*bênção*); I for the verb forms].
- **Common errors:**
  - en: -am read as [æm] [I].
  - es: -am read as Spanish -an, and the stress not moved [V-doc §5].
  - zh-Hans: -ang said for both [I].
  - hi: nasality kept, but the stress not moved [I].
  - fr: -am read as French -an [ɑ̃], without the glide [I].
- **Minimal pairs:** *falaram* / *falarão*, *cantaram* / *cantarão*, *beberam* / *beberão* [I, dictionary words].
- **Scoring:** transcript match catches the swap sometimes, since both are real words, but the recogniser's language model picks by context. Reliable checking is in writing (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V]; Azevedo 2005 [I].

### `epenthetic-vowel-br`
- **Target:** recognise the [i] or [ɪ] inserted to break two-obstruent sequences (*psicologia* has two attested variants), always next to an apical consonant [V]. Recognise the extra syllable in English loans ending in a consonant (*internet*, *rock*) [I]. Production is optional: learners may imitate it [V-doc `pt-BR.md` §4].
- **Common errors:**
  - en: listening errors (word boundaries misheard: an English loan not recognised when it has an extra syllable) [I].
  - es: Spanish inserts e before s-clusters, not i between obstruents [I].
  - zh-Hans: positive transfer of vowel insertion, but with a different vowel [I].
  - hi: a schwa inserted instead of i [I].
  - fr: clusters kept intact, which is acceptable [I].
- **Minimal pairs:** none. Epenthesis creates no lexical contrast. Listening labels: the cluster in *psicologia* and the inserted syllable in *advogado* [V for *psicologia*; I for *advogado*].
- **Scoring:** transcript match cannot detect it and does not need to; both forms are correct. Listening comprehension only (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 227 [V]; Azevedo 2005 [I].

### `oral-diphthongs-pt`
- **Target:** falling oral diphthongs with [j] and [w] offglides. Open éi, éu, ói are marked with the acute only in final stressed syllables and monosyllables since the 1990 Agreement (*papéis*, *céu*, *herói*); in paroxytones they are unmarked but still open (*ideia*, *heroico*, *jiboia*) [I, AO90; corrected in the 2026-12-09 review]. Closed ei, eu, oi are never marked. Rising [kw] diphthongs (*quando*, *quais*) [V for the inventory and the [kw] forms; I for the spelling]. The casual reduction of ou to [o] and of ei to [e] before r, j, x [I, Az].
- **Common errors:**
  - en: closed and open diphthongs merged [I].
  - es: no open–closed distinction [V-doc §5].
  - zh-Hans: pinyin ei and ou values [I].
  - hi: monophthongised [ai] and [au] [I].
  - fr: French has few diphthongs; they are read as two syllables [I].
- **Minimal pairs:** *céu* / *seu*, *réis* / *reis* [I, dictionary words]; *sol* / *sul* (diphthongs from coda l) [V].
- **Scoring:** transcript match rarely catches open–closed errors (the pairs are usually distinguished by context). Not scorable (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V]; Azevedo 2005 [I].

### `connected-speech-pt`
- **Target:** recognise and use linking across words: coda s as [z] before a vowel, vowels merged into diphthongs and triphthongs across words, coda /N/ taking the place of the next consonant, and reduced function words (*de*, *que*, *o*, *e* with high vowels) [V].
- **Common errors:**
  - en: word-by-word delivery with glottal stops before vowels [I].
  - es: s not voiced across words; linking otherwise transfers [I].
  - zh-Hans: syllable-by-syllable delivery with glottal onsets [I].
  - hi: little linking across words [I].
  - fr: French liaison and enchaînement transfer well; s-linking is the same idea [I].
- **Minimal pairs:** none; connected speech has no lexical pairs. Listening labels: the [z] of *mais* and *dos* in linking and the vowel merger in the article's sample phrase [V].
- **Scoring:** transcript match cannot detect linking. It only fails when reduced speech is not recognised. Listening only (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 pp. 229–231 [V]; Azevedo 2005 [I].

### `sentence-intonation-pt`
- **Target:** statements fall; question-word questions mostly fall; tag questions (*né*) rise or rise-fall on the tag; lists rise and then fall; contrastive focus is marked by pitch and duration on the focused word [I, Az]. Duration peaks and resets mark stress groups [V].
- **Common errors:**
  - en: English-style high-rise on statements; stress-timed compression [I].
  - es: largely positive transfer [I].
  - zh-Hans: pitch heard and produced as lexical tone [V-doc §5].
  - hi: focus marked with particles instead of pitch [I].
  - fr: phrase-final rise on every non-final group is close; contrastive focus done with cleft structures instead of stress [I].
- **Minimal pairs:** none. Contrasts are on the same strings with different focus (labels only) [I].
- **Scoring:** transcript match cannot detect it. Not scorable (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V]; Azevedo 2005 [I].

### `br-accent-recognition`
- **Target:** identify Rio, São Paulo, Northeastern, Southern and Minas accents from coda r (fricative, tap, retroflex), coda s ([s] or [ʃ]), t and d (affricated or not) and pretonic vowels (open or closed) [V for the r isogloss and the affrication spread; I for the rest]. Comprehension only.
- **Common errors:** all natives: carioca [ʃ] heard as a different word; retroflex r heard as English r; non-affricated Northeastern t heard as a different word [I]. es: non-affricated t helps; fr: none specific [I]. en, zh-Hans, hi: no specific transfer beyond the above [I].
- **Minimal pairs:** none; this is recognition across varieties. Listening labels: the same word in two accents [I].
- **Scoring:** not a production concept; scored by listening items (which accent?), which do not involve ASR (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 pp. 228–229, citing Callou, Moraes & Leite 1996 [V]; Azevedo 2005 [I] (verify regional extent).

### `spoken-reductions-br`
- **Level:** A2 (re-levelled from B2 in the 2026-12-09 review, id unchanged; recognition first, because A1 and A2 input already uses these forms).
- **Target:** recognise and use *tá* (for *está*), *tô* (*estou*), *pra* and *pro* (*para*, *para o*), *cê* (*você*), *né* (*não é*), and how informal writing spells them [I, Bagno 2011].
- **Common errors:**
  - en, zh-Hans, hi: the full forms are used in speech, which sounds stiff; reduced forms are not recognised [I].
  - es: Spanish *pa'* transfers well [I].
  - fr: positive transfer from French reductions (*t'as*) [I].
  - all: reduced forms used in formal writing [I].
- **Minimal pairs:** reduced against full forms: *tá* / *está*, *pra* / *para* [I].
- **Scoring:** transcript match can fail on correct reduced speech when the recogniser writes the full form or the reduction, and the matcher must normalise both (see `## Speech technology notes`). Not scored for pronunciation (D8) [V-doc].
- **Sources:** Bagno 2011 [I]; Barbosa & Albano 2004, transcription (reduced function words) [V].

### `european-portuguese-listening`
- **Target:** follow European Portuguese:
  - strong reduction and deletion of unstressed vowels, giving long consonant sequences [V];
  - fricativised voiced plosives between vowels [V];
  - no epenthesis [V];
  - no t and d affrication [I];
  - [ʃ] for coda s [I];
  - velarised coda l [I];
  - a uvular strong r [I, Az].

  Comprehension only.
- **Common errors:** all natives: European speech heard as "missing vowels", and words not segmented. es: European [ʃ] coda and vowel deletion block the Spanish-cognate route [I]. en, zh-Hans, hi, fr: no specific transfer [I].
- **Minimal pairs:** none; recognition across varieties. Listening labels: *pagar* and *depenicar* in the two varieties [V].
- **Scoring:** listening items only, no ASR. The grader accepts European forms in learners' answers as correct-but-other-variety (D8; `pt-BR.md` header) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 227 [V]; Azevedo 2005 [I].

### `expressive-intonation`
- **Target:** pitch range, lengthening and voice quality for surprise, irony, impatience and warmth, and the lengthened stressed vowels of emphatic Brazilian speech [I, Az].
- **Common errors:**
  - en: flat range, read as uninterested [I].
  - zh-Hans: emotional pitch interfering with tone habits [I].
  - es, hi, fr: native expressive contours transferred, which are mostly understood [I].
- **Minimal pairs:** none; prosodic, with no segmental pairs (labels only) [I].
- **Scoring:** transcript match cannot detect it. Not scorable (D8) [V-doc].
- **Sources:** Azevedo 2005 [I]; CEFR C1 phonology can-do via `can-do.md` [V-doc].

### `regional-accents`
- **Target:** follow any Brazilian regional accent at natural speed, plus the accents of Portugal, Angola and Mozambique [V-doc `pt-BR.md`]. The features are those in `## Varieties`.
- **Common errors:** all natives: unfamiliar coda r and s variants and vowel qualities slow comprehension. African varieties are less exposed in media [I].
- **Minimal pairs:** none; recognition (labels only) [I].
- **Scoring:** listening items only, no ASR (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 pp. 227–229 [V]; Azevedo 2005 [I].

### `prosody-for-precision`
- **Target:** using stress placement, duration, pausing and pitch to disambiguate (focus, scope, contrast) at C2 [CEFR via `can-do.md`, V-doc]. Portuguese marks stress groups mainly by duration [V].
- **Common errors:** all natives: focus marked by word order or particles alone; English and Chinese learners shorten unstressed syllables too much [I].
- **Minimal pairs:** none; prosodic (labels only) [I].
- **Scoring:** transcript match cannot detect it. Not scorable (D8) [V-doc].
- **Sources:** Barbosa & Albano 2004 p. 230 [V]; CEFR via `can-do.md` [V-doc].

---

## Speech technology notes

Nothing below was measured for Okiri. Every claim is [I] unless tagged. Content and grader rules
should avoid the listed risks until they are measured.

**Variety.**
- Many ASR systems take a single "pt" language code that mixes Brazilian and European
  Portuguese. Some TTS providers offer separate pt-BR and pt-PT voices, others a single "pt"
  voice that may sound European or mixed [I].
- Every TTS voice used for pt-BR must be checked by ear for the model accent: [t͡ʃ d͡ʒ] before
  i, final -e as [i], no European vowel deletion [I]. Not measured.
- Whisper v2 FLEURS WER for Portuguese is 4.3 [V-doc `language-expansion.md` §2 table]. FLEURS
  Portuguese is recorded in Brazilian Portuguese [I, verify]. This does not measure learner
  speech [V-doc `language-expansion.md`: "No public benchmark; record 50 learner attempts"].
- Azure's phoneme-level labels exist only for en-US [V-doc `pronunciation-scoring-design.md`
  §1], so they cannot be used for pt-BR phoneme scoring.

**Numbers.**
- Gendered numerals: 1 and 2 are *um/uma* and *dois/duas*, and the hundreds from 200 to 900
  also agree. TTS reading digits may pick the masculine form wrongly [I]. Write numbers out in
  words where gender matters.
- Decimal comma and thousands point (Brazilian 1.000,50) against English 1,000.50. TTS and ASR
  may mis-read the other convention [I].
- Ordinals 1º and 1ª, the currency R$, times written 14h or 14h30, and dates dd/mm/aaaa may be
  read wrongly or literally [I]. Not measured.
- ASR output may give digits or words for the same answer. The matcher must normalise both [I].

**Abbreviations.**
- *Sr.*, *Sra.*, *Dr.*, *Dra.*, *Av.*, *R.* (rua), *nº* and *p.ex.* may be read as letters [I].
- Internet shorthand (*vc*, *tb*, *pq*, *blz*, *kkk*) is not reliably expanded by TTS [I].
- Expand abbreviations in TTS input [I].

**Homographs with open or closed vowels.** Noun–verb pairs (*seco*, *soco* [V for the pairs];
*gosto*, *jogo*, *olho*, *sede* [I]) and metaphonic plurals (*ovos*) are spelt the same with
different vowels. TTS picks one from context and can get it wrong [I]. Not measured. Prefer
contexts that disambiguate, or check these items by ear.

**Loanwords.** English loans (*internet*, *show*, *site*, *mouse*, *delivery*) are pronounced
the Brazilian way, with epenthesis [V for the process] and palatalisation [I]. TTS may read them
in English, and ASR may spell them in English or in Brazilian forms (*becape* against *backup*)
[I]. Accept both spellings in matching [I].

**Reduced speech.**
- ASR may transcribe *tá*, *tô*, *pra*, *cê* as the full forms *está*, *estou*, *para*,
  *você*, or the reverse [I]. Normalise reduced and full forms before transcript matching.
- The infinitive -r dropped before a pause [V] can make ASR return a different verb form (the
  third person singular). Accept that form in matching only where context makes the infinitive
  certain [I].

**Accent and recogniser bias.** Regional features (carioca [ʃ], retroflex coda r,
non-affricated t and d) are correct (`## Varieties`). A recogniser trained mostly on Southeast
speech may perform worse on them [I]. Not measured.

**Content guidance.**
- Audio content for A1–A2 uses the model accent.
- Do not let a TTS voice's regional or European features into minimal-pair items.
- All pronunciation concepts stay display-only until phoneme scoring is calibrated (D8)
  [V-doc `curriculum-map.md` D8; `pronunciation-scoring-design.md`].

---

## Sources (evidence pass, read 2026-12-09)

- Barbosa, P. A. & Albano, E. C. (2004), "Brazilian Portuguese", *Illustrations of the IPA*,
  JIPA 34(2): 227–232. https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/brazilian-portuguese/8EE69D52AE2D06C1EDA2841EA2E14FEC
  (DOI 10.1017/S0025100304001756). The article page was fetched; the PDF was fetched through
  the Cambridge content service and its text extracted and read in full (6 pages).
- Wikipedia, "Portuguese phonology": https://en.wikipedia.org/wiki/Portuguese_phonology
  (first 100,000 characters read; used only for the regional facts tagged above).
