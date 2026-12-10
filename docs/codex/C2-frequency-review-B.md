# Independent B supplemental frequency check

Content revision a0355c9065e5f20651b66c21aa9a37c3336dfc43. Read only C1's actual local FrequencyWords-derived rank/form outputs; no ranked word list is included. C1 provenance SHA-256 prefixes: de 4c9afb9e7d50e8c4; es b746182b1bda9af5; it ebe244043b2e9fa9. German and Spanish use observed UD r2.15 forms; Italian uses the sparse ranked subset. These provisional results can flag problems; coverage gaps and homographs preclude certifying every word.

| Language | Skills | Distinct surfaces summed by skill | No attested rank | Above cutoff for all available readings |
|---|---:|---:|---:|---:|
| de | 70 | 2,562 | 231 | 313 |
| es | 40 | 1,367 | 66 | 196 |
| it | 22 | 872 | 180 | 45 |

Count each casefolded alphabetic token in item/probe example sentences once per skill; use minimum rank among attested lemmas and surface identities. Thresholds are 1,000 for A1 and 2,000 for A2 in these plans. Proper names, words specifically taught by the concept, and missing readings require manual adjudication. These are review candidates rather than error counts.

| Skill | Incidental word | Recommendation |
|---|---|---|
| de questions-w-and-verb-first.4 | ursprünglich (2,845) | Woher alone conveys the question. Remove the unnecessary adverb from this A1 origin exercise and its probe. |
| de present-regular-verbs.7 | Bahnhof (2,356) | Use hier/heute with the regular verb when the venue is incidental. |
| es ser-vs-estar.7 | madera (1,828) | Introduce the material noun explicitly as a concept exception or replace with a common identity/location contrast. |
| it present-are-ere-ire.10 | finestra (1,329) | Prefer a taught word or a simpler argument to a regular-conjugation task. |
| it c-e-ci-sono.10 | frigo (1,377) | Use familiar existence examples without making fridge vocabulary a prerequisite. |

Keep the release-band gate open until each unranked or high incidental surface is replaced, justified as taught/proper name or adjudicated with superior word-level evidence. The working private analysis is in /tmp/c2-bands-b.py and its per-language results in /tmp/c2-band-b-a0355c9-*.json.
