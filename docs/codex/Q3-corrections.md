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

_pending_
