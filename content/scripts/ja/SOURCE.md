# Japanese kana primer

## Reading and vocabulary evidence

[V-doc] The Okiri Japanese script track uses modified Hepburn and teaches one mora at a time. Its Tokyo-oriented phonology distinguishes vowel length, a moraic nasal and the held consonant. A broad IPA value serves as a starting point. The form a nasal or consonant closure takes depends on adjacent sounds. Romanisation omits pitch accent. [Japanese phonology](https://github.com/jfrisbyy/okiri-IOS/blob/6de1b649fbaa1d088a27574445ab88c152522212/docs/curriculum/phonology/ja.md) · [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/6de1b649fbaa1d088a27574445ab88c152522212/docs/curriculum/frequency/ja.md)

[I] Hiragana comes first. Each script gets 46 modern base signs, 25 voiced or semivoiced signs, four small timing or glide signs and 33 contracted morae. The katakana section also introduces the long-vowel mark. The contractive combinations reuse their earlier component IDs. For example, き and small ゃ make one mora, きゃ. Readings assess decoding. An isolated string can have more than one meaning. Historical ゐ/ゑ and the extended foreign-sound repertoire are outside this introductory inventory.

[V] Every example retains its exact admitted vocabulary entry, printed dictionary reading, JMdict entry number and a separately identified kana practice spelling. The kana practice spelling can transcribe a normally kanji or katakana word into hiragana, or a Japanese word into katakana. The spelling used for practice does not supply another lexical attestation. The C1 join used a maximum lemma rank of 2,000 across both scripts. A form links to its exact inflected or variant spelling and its source lemma. The approved ranks and entries used in this authoring packet are internal evidence. An app export must remove ranks and respect the frequency plan's server-only conditions. [C1 Japanese build](https://github.com/jfrisbyy/okiri-IOS/blob/c3899f8e5461f4815db8bd620e2f5190768e7d2d/backend/tools/lexicon/languages/ja/BUILD-REPORT.md)

[V] I privately joined the approved spellings to readings and spelling restrictions in the Electronic Dictionary Research and Development Group's JMdict English snapshot. The compressed file contained 10,640,002 bytes at SHA-256 `ac05e84acc04950a0ec45a737f7a0bc0312b35f3fb565beaa9279f0b62cf4c3a`. English explanations and drill contexts were written individually. Entry IDs allow a reviewer to follow homographs: モノ “a thing” has ID 1502390 and ロック “rock music” has ID 2846323. Matching a dictionary ID establishes spelling and reading. The intended lexical sense still needs inspection. The published source files can change. [Dictionary project](https://www.edrdg.org/jmdict/j_jmdict.html) · [Official snapshot URL](https://www.edrdg.org/pub/Nihongo/JMdict_e.gz)

[V] Source checks on 9 December 2026 recorded the following terms.

| Source | Rights and use |
|---|---|
| wordfreq 3.1.1, Robyn Speer and contributors | “it includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license”. Its Japanese frequencies stay in the private join. Keep upstream attribution and identify adaptations when sharing covered material. [Declaration](https://github.com/rspeer/wordfreq/blob/912caf64b657478d1dff1138efdc078947d54bb1/README.md#license) · [Credits](https://github.com/rspeer/wordfreq/blob/912caf64b657478d1dff1138efdc078947d54bb1/NOTICE.md) · [Legal code](https://creativecommons.org/licenses/by-sa/4.0/legalcode.en) |
| Universal Dependencies Japanese GSD, release 2.17 and its credited contributors | “The treebank is licensed under the Creative Commons License Attribution-ShareAlike 4.0 International.” Observed forms provide evidence inside C1. [Upstream licence](https://github.com/UniversalDependencies/UD_Japanese-GSD/blob/r2.17/LICENSE.txt) · [Upstream credits](https://github.com/UniversalDependencies/UD_Japanese-GSD/blob/r2.17/README.md) |
| JMdict, Electronic Dictionary Research and Development Group and project contributors | “The dictionary files are made available under a Creative Commons Attribution-ShareAlike Licence (V4.0).” Preserve attribution and CC BY-SA 4.0 where its adaptation terms apply. Only individual teaching examples and entry pointers accompany this primer. [EDRDG licence](https://www.edrdg.org/edrdg/licence.html) · [Legal code](https://creativecommons.org/licenses/by-sa/4.0/legalcode.en) |
| KanjiVG, Ulrich Apel and contributors | “KanjiVG is copyright Ulrich Apel and released under the Creative Commons Attribution-Share Alike 3.0 licence”. Source metadata at the pinned revision lists all 92 base kana, all 50 voiced/semivoiced kana, all eight small marks and ー. Compound kana refer to two individual source paths. Future rendering must credit the creators, link the licence and indicate adaptations. This packet carries URLs alone. [Upstream grant](https://github.com/KanjiVG/kanjivg/blob/9b39713b8901dbd8ac7fc69d27935168e3e44553/README.md) · [Full licence](https://github.com/KanjiVG/kanjivg/blob/9b39713b8901dbd8ac7fc69d27935168e3e44553/COPYING) · [あ source](https://github.com/KanjiVG/kanjivg/blob/9b39713b8901dbd8ac7fc69d27935168e3e44553/kanji/03042.svg) · [ア source](https://github.com/KanjiVG/kanjivg/blob/9b39713b8901dbd8ac7fc69d27935168e3e44553/kanji/030a2.svg) |

## Remaining word evidence

[I] An infrequent spelling can be decoded before a second ordinary example enters the authorized vocabulary. The held signs stay out of the strict word-coverage pass. No count uses a pair of spelling variants of a single word to satisfy the two-word gate. The ordinary hiragana を is an object particle. The separate ヲ example in ヲタク is explicitly a stylized katakana spelling. Typed dependencies record when compound signs become available in both sections. Candidate cases found only via historical readings, product names, nonstandard spellings or uncommon specialist senses were withheld rather than inferred from a common homograph's frequency.

## Offline replay

[V] Run across the entire file and the private C1 build. On Python 3.11 or later, the optional second command checks all chosen example pairs against their exact JMdict entry, and verifies the compressed digest before opening the dictionary.

```sh
python3 content/scripts/tools/validate_primer.py content/scripts/ja/primer.json --lexicon /path/to/top-2000/ja
python3 content/scripts/ja/check_readings.py --jmdict /path/to/private/JMdict_e.gz
```

[I] Finger input, audio playback, pitch and on-device reading performance need separate verification.
