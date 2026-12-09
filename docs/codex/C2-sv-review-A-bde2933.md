# Independent Swedish linguistic review, 79–88

Frozen `bde2933`, file `353e3227e1936ef9e535c8422afa1f5f4730c2096d22712f72a97920eedb7312`. Checked ten rules, 20 worked examples and 10 contrasts, 100 practice rows and 30 prompts plus 90 distractors and post-answer examples, against the Swedish `e88933bd` curriculum. Neutral `hemma/hem`, `lägga/ligga`, `hålla på att/med`, adjective/adverb distinctions and the corrected la/lade alternatives hold for this slice.

| Skill / string | Problem | Fix | Severity |
| --- | --- | --- | --- |
| `weak-adjective-after-possessive.p3` `ett nytt rum → mitt ___`, answer `mitt nya rum` | Filling the visible gap with its keyed string yields the impossible `mitt mitt nya rum`. Explanation switches to `Vår första lektion börjar nu`, obscuring the form just assessed. | Use `ett nytt rum → ___` if choices are complete noun phrases, or supply `nya rum` alone as the key. Give `Det här är mitt nya rum.` and its matching English as feedback. | Moderate |
| `travel-transport-vocab` worked example and `.p1` `Vi har ett byte i Uppsala.` | `ett byte` identifies a transport connection and need not specifically be a *train* change without mode context. | State the mode in the text, e.g. `På tågresan har vi ett byte i Uppsala`, or render/key the less specific “a change/connection” consistent with the Swedish. | Minor |
