# Italian independent review A at b70a76e

Frozen input b70a76e765d8e315ec746237541edc8bc8c8564a. Scope: 52 A1 concepts, 520 teaching items, 156 probes. Read target headwords/sentences across all 52 and inspected inflection, gender, cloze keys, idiomatic classroom/register expressions and aligned English. Checked contextual sentences/glosses separately for the lexical and pronunciation sections and read the teaching rules. This is an independent language-model audit of authored text. It does not certify pronunciation, native-speaker use or vocabulary ranks.

| ID | Finding and correction | Severity |
|---|---|---|
| family-vocab.5 | “Sua figlia si chiama Ada” has a single grammatical possessor (or formal “your”), while “Their daughter's name is Ada” can imply shared ownership by several people, which would normally use loro. Add a named owner to the context, or use “His or her daughter's name is Ada.” | Medium |
| clothing-vocab.p1 | “Fa freddo al collo” sounds like a literal rendering of English. For someone's physical sensation use “Ho freddo al collo” or the more natural concise scene “Fa freddo. Che cosa puoi mettere intorno al collo?” | Medium |
| alphabet-and-spelling-aloud.3 | “Ho si scrive con acca” is decipherable but an awkward exemplar of metalanguage. Use “«Ho» si scrive con l’acca” and set the blank to acca with apostrophe-aware boundary handling, or use a whole phrase like “La prima lettera di «ho» è acca” if token boundaries require it. | Low |
| indefinite-article-forms.p2 | “Ho ___ idea” with un’ keyed and una offered mixes an intended elided spelling with the possible, less common unelided form. It visually puts a space after the blank although un’idea is joined. Ask specifically for the elided standard spelling and offer whole contrasting strings instead of implying all full forms are impossible. | Medium |
| home-vocab.p3, common-verbs.p3 | The target field fr contains an English authored instruction wrapped around the target phrase without a dedicated ask. The app will wrap it again as a cloze. Move English text to ask; retain Italian “fare la ___” and “Voglio ___ il giornale” as the respective cues. | Medium |

Standard gender/number contrasts, Lei with singular third-person agreement, common spoken past auxiliaries and the main common pronunciation spellings in this slice are coherent. Explicitly scoped use of printed minimal pairs and spelling recognition can support preparation only; no recording was part of this review.
