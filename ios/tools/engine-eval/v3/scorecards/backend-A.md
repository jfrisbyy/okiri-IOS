**33 of 33 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| backend-feed | D1.A1.news | PASS | 4.0000 | 4.0000 | A1 limit 30: news items after official+discover+reverse merges equal the planned news quota |
| backend-feed | D1.A1.official | PASS | 1.0000 | 1.0000 | A1: the official item supplied (5 rows) survives the later merges |
| backend-feed | D1.A1.discover | PASS | 1.0000 | 1.0000 | A1: the discover item supplied (3 rows) survives the reverse merge |
| backend-feed | D1.A1.vocab | PASS | 1.0000 | >=1.0000 | A1: the vocab source item (learner lemmas) is not cut from the tail |
| backend-feed | D1.A1.search | PASS | 1.0000 | >=1.0000 | A1: the search source item is not cut from the tail |
| backend-feed | D1.A1.length | PASS | 30.0000 | 30.0000 | A1: final page keeps the requested 30 items |
| backend-feed | D1.B1.news | PASS | 4.0000 | 4.0000 | B1 limit 30: news items after official+discover+reverse merges equal the planned news quota |
| backend-feed | D1.B1.official | PASS | 1.0000 | 1.0000 | B1: the official item supplied (5 rows) survives the later merges |
| backend-feed | D1.B1.discover | PASS | 1.0000 | 1.0000 | B1: the discover item supplied (3 rows) survives the reverse merge |
| backend-feed | D1.B1.vocab | PASS | 1.0000 | >=1.0000 | B1: the vocab source item (learner lemmas) is not cut from the tail |
| backend-feed | D1.B1.search | PASS | 1.0000 | >=1.0000 | B1: the search source item is not cut from the tail |
| backend-feed | D1.B1.length | PASS | 30.0000 | 30.0000 | B1: final page keeps the requested 30 items |
| backend-news | D4.bucket_overlap | PASS | 6.0000 | 6.0000 | story S1 ranked in both country and intl buckets (slots 3+3, 6 distinct stories): distinct news items served |
| backend-feed | D6.disliked_child | PASS | 0.0000 | 0.0000 | topics [1201 a=0.9, child 12011 a=-1]: entries of the disliked child in the interest source params |
| backend-feed | D6.session_dislike_vs_profile | PASS | 0.0000 | 0.0000 | session affinity 1201 a=-0.9 with profile weight 0.6: topics sampled (session dislike must win) |
| backend-news | D3.le_monde_common | PASS | 0.0000 | 0.0000 | namesOutlet: 'tout le monde' is not a mention of Le Monde |
| backend-news | D3.lequipe_common | PASS | 0.0000 | 0.0000 | namesOutlet: the common noun 'l'équipe' is not a mention of L'Équipe |
| backend-news | D3.le_point_common | PASS | 0.0000 | 0.0000 | namesOutlet: 'le point' is not a mention of Le Point |
| backend-news | D3.20_minutes_common | PASS | 0.0000 | 0.0000 | namesOutlet: '20 minutes' is not a mention of 20 Minutes |
| backend-news | D3.liberation_common | PASS | 0.0000 | 0.0000 | namesOutlet: 'libération' is not a mention of Libération |
| backend-news | D3.le_monde_mention | PASS | 1.0000 | 1.0000 | namesOutlet: a real 'Selon Le Monde' mention is detected |
| backend-news | D3.lequipe_typographic | PASS | 1.0000 | 1.0000 | namesOutlet: a real mention with the typographic apostrophe (L’Équipe) is detected |
| backend-lexicon | D2.profile_oe_resolved | PASS | 1.0000 | 1.0000 | 'Mon cœur bat pour ma sœur. Un œuf.' with rows stored as coeur/soeur/oeuf: share of cœur, sœur, œuf resolved to their rows |
| backend-lexicon | D2.profile_oov | PASS | 0.0000 | 0.0000 | same text: stats.oov (every word is in the lexicon) |
| backend-lexicon | D2.answer_forms_oe | PASS | 1.0000 | 1.0000 | answerForms(['cœur','Cœur','sœur','œuf']): share returning the stored lemma id |
| backend-lexicon | D8.on_le_fait | PASS | 1.0000 | 1.0000 | 'On le fait.': fait resolves to the verb reading (faire), not the noun |
| backend-lexicon | D8.je_le_porte | PASS | 1.0000 | 1.0000 | 'Je le porte.': porte resolves to the verb reading (porter), not the noun |
| backend-lexicon | D8.le_as_pron | PASS | 1.0000 | 1.0000 | 'On le fait.': le is read as PRON (object clitic), not DET |
| backend-lexicon | D12.profile_daccord | PASS | 1.0000 | 1.0000 | 'D'accord.' with d'accord in the lexicon: resolves to the single d'accord lemma |
| backend-lexicon | D12.answer_daccord | PASS | 1.0000 | 1.0000 | answerForms(['d'accord']) returns the d'accord lemma id, not accord |
| backend-lexicon | D15.nonascii_hyphen | PASS | 1.0000 | 1.0000 | 'est‑à‑dire' (U+2011 hyphens) tokenises to est, à, dire |
| backend-lexicon | D15.title_abbrev_name | PASS | 1.0000 | 1.0000 | 'Bonjour M. Homme est là': Homme after the title abbreviation M. is a name |
| backend-lessons | D10.lesson_coverage_oov | PASS | 0.8182 | 0.8182 | lesson bandProfiler + expectedCoverage, 9 band-1 tokens and 2 OOV, learner knows band 1 only: coverage |
