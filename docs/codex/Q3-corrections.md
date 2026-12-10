# Q3 · Corrections for session F8 (`claude/p24-codex-integration`)

Format: `file · id · field · current → corrected · reason`. Q3 does not edit the content files. Entries marked **bulk** describe a scripted change.

## Lessons

- `content/foundation/nl.json` · `er-is-er-zijn` · `teaching.rule` · "Introduce something that exists with er is plus a singular noun or er zijn plus a plural. A place or time can come at the front: Hier is er ... is possible, and Hier staat een fiets names what is there more specifically." → "Introduce something that exists with er is plus a singular noun or er zijn plus a plural. A place or time can come at the front, and then er is usually dropped: Hier is een winkel, Vandaag is er geen les. Hier staat een fiets names what is there more specifically." · the current wording teaches *Hier is er een …*, which Dutch does not use for presentation; with a fronted place adverb presentational *er* is dropped.
- `content/foundation/nl.json` · `alphabet-and-spelling-aloud.9` · `fr`, `ex` · "Zegt u de letters langzaam?" → "Kunt u de letters langzaam zeggen?" · stilted request; `blank` stays `langzaam`. (minor)
- `content/foundation/es.json` · `five-vowels.p3` · `en`, `options` · "i por e" / ["s por z", "o por u", "p por b"] → "i becomes e" / ["s becomes z", "o becomes u", "p becomes b"] · the ask is English; answer and distractors should be too. (minor)
- `content/foundation/it.json` · `likes-and-dislikes.p3` · `ask` · "Tu dici “Non mi piace questo film.” I feel the same. Which short reply fits?" → "You say “Non mi piace questo film.” I feel the same. Which short reply fits?" · stem language. (minor)
- **bulk** · `content/foundation/{de,it,nl,sv,tr,id}.json` · every probe · `mode` · "recognition" on probes of skills that have any `testable: true` item → remove the key · README contract: only recognition-only skills carry `mode: "recognition"`. Leave the key on probes of skills whose items are all `testable: false`.
- **bulk** · `content/foundation/{es,pt-BR}.json` · probes of skills whose items are all `testable: false` (es 11 skills, pt-BR 15 skills) · `mode` · absent → "recognition" · same contract.

- `content/foundation/nl.json` · `r-variants.p3` · `ex`, `exEn` · "De ring past goed." / "The ring fits well." → "De deur is zwaar." / "The door is heavy." · the example should contain the probed word. (minor)

## Rhymes

Format: `file · field · current → corrected · reason`. Rights, glosses and age lines need no change.

- `content/rhymes/hi/choose-your-words.md` · Original text, line 1 · `बोलै बोल बिचारि के,` → `बोलै बोल बिचारि कै,` · print (1912 Kabir edition, page image n165) reads कै.
- `content/rhymes/hi/water-in-a-boat.md` · Original text, line 1 · `जो जल बाढ़ै नाव में, घर में बाढ़ै दाम ।` → `जो जल बाढ़ै नाव मैँ, घर मैँ बाढ़ै दाम ।` · print reads मैँ (both).
- `content/rhymes/hi/water-in-a-boat.md` · Original text, line 2 · `यहि सज्जन को काम ॥` → `यहि सज्जन कौ काम ॥` · print reads कौ.
- `content/rhymes/hi/the-ant-and-the-elephant.md` · Original text, line 1 · `दाया दिल में राखिये, तू क्यों निरदइ होय ।` → `दाया दिल मेँ राखिये, तू क्योँ निरदइ होय ।` · print reads मेँ and क्योँ.
- `content/rhymes/hi/the-ant-and-the-elephant.md` · Original text, line 2 · `कीड़ी कुंजर दोय ॥` → `कीड़ी कुंजर सोय ॥` · print reads सोय.
- `content/rhymes/hi/sharing-a-piece-of-bread.md` · Original text, line 1 · `सतही में सत बाँटई, रोटी में तैं टूक ।` → `सतही मैँ सत बाँटई, रोटी मैँ तैं टूक ।` · print reads मैँ (both).
- hi nasal-mark policy (one item, six files): the transcriber replaced the print's chandrabindu with anusvara. Restore the print forms: `gold-and-glass.md` `नाहीं` → `नाहीँ`, `क्यों` → `क्योँ`; `losing-and-winning.md` `मनहीं` → `मनहीँ`; `the-river-and-the-gift.md` `आँखों` → `आँखोँ`, `यों` → `योँ`; `the-colours-of-the-mind.md` `रंग` → `रँग` (both); `the-date-palm.md` `नहीं` → `नहीँ`; `the-ant-and-the-elephant.md` as above. Reason: README rule "preserve historical forms … never silently modernize"; F8 should apply these in one pass and add a Flags note "chandrabindu as printed".
- `content/rhymes/ko/early-herbs.md` · Original text and title · `못먹을나물정월부터난다` → `못먹을나물졍월부터난다` · Korean Repository 1896 page prints 졍월; every other ko dossier keeps the 1896 spelling.
- Optional, minor: `content/rhymes/ro/snow-indoors.md` · Original text and title · `În casă ninge și afară nu.` → `In casă ninge şi afară nu.` only if F8 wants the print's capital without circumflex and cedilla ş; not required.
- No change: `content/rhymes/so/rain-and-tracks.md`, `the-book-with-wings.md` "maḥæy" — glyph unresolved at scan resolution; leave unless a better scan is found.
- Coverage, for F8/F4 rather than a text fix: `content/rhymes/pcm/` is missing entirely and `content/rhymes/ln/` has one piece.
