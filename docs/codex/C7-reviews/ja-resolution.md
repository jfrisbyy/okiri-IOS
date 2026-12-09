# Japanese resolution

Reviewer A and Reviewer B examined the immutable 8553b5c9 candidate. Resolved on SHA-256 `74924a5eff6a548017676ea82dfc5863785d9b246591d616c81cea6030fb7412`.

| ID | Resolution |
|---|---|
| A1 | Changed 中国 in both scripts to the country reading ちゅうごく, chūgoku, JMdict 1424270. Audited all authored word/reading/gloss combinations against exact dictionary metadata. Also fixed the cited dictionary senses for モノ “thing” and ロック “rock music”, removed an unsupported ハイ “yes” and the lexical-lemma mismatch ナシ “pear”. True spelling examples remain separate from phonetic rendering. |
| A2 | 注意 now has the nominal gloss “attention” in every example. |
| A3 | The IPA fields for ん/ン and っ/ッ give context-specific [ŋ] and [tː] respectively and distinguish abstract /N/ and /Q/ from those realizations. |
| A4 | The oyster label and leopard label have explicit seafood-counter and zoo prompts. All 42 readings state that the task assesses decoding and that the accompanying gloss is one interpretation. |
| B1 | Both unit titles now describe the nasal “with its own beat”. |
| B2 | アイ now has a learner prompt stating that love (愛) is being transcribed in katakana for the phonics exercise. Ordinary entries and phonetic views retain separate fields. |
| B3 | The inverse を prompt asks for the object particle in みず ___ のむ, with a meaning cue. The voiced partner cases distinguish the real words jikan, hanaji, mizu and tsuzuku. The ヲ prompt names the stylized fandom spelling. |
| B4 | The はなぢ reading now explicitly identifies a spelling illustration outside the ranked example ledger. It doesn't count as an eligible vocabulary entry. |

[V] The private C1 validator admitted all 386 example occurrences. The separate stdlib replay against the fresh official JMdict snapshot checked 233 distinct spelling/reading/entry tuples, 42 cumulative readings and all compound-symbol dependencies. Pinned KanjiVG Git tree metadata lists every single-kana asset named by the primer (151). Each of 66 contracted signs refers to two established sign IDs. The strict release gate still reports 32 symbol cases with fewer than two distinct suitable vocabulary examples. No physical audio, native UI or tracing test was performed.
