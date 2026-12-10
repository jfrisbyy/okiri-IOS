# Evidence pass brief (one language per agent)

You are a reviewer for one target language of the Okiri language-learning app. Your job is an
**evidence pass**: fetch the sources the language's curriculum files cite, read them, and turn
unverified evidence tags into verified ones where the source actually supports the claim, or
correct the claim where the source contradicts it. You never upgrade a tag without reading the
source. You never invent target-language text. You do not touch any file outside the five files
of your language (listed below) and you do not commit.

## The files (all under `docs/curriculum/` of the repository root you are given)

1. `<code>.md` — the concept map
2. `notes/<code>.md` — grammar and usage notes, one entry per concept
3. `phonology/<code>.md` — pronunciation notes
4. `frequency/<code>.md` — the frequency vocabulary plan (gate block holds the licence facts)
5. `reviews/<code>.md` — the two reviews and the disagreement log; you append your section here

Read `docs/languages/STANDARD.md` ground rules (top of the file) and §2.6 first. Files are large
(100–200 KB); use Grep and targeted Read with offsets, not whole-file reads where you can avoid it.

## Evidence tags (STANDARD ground rules)

- `[I]` the author's knowledge, unverified.
- `[V ...]` verified against a named source with URL and date. Write it as
  `[V <short source name>, <URL or host>, read 2026-12-09]`, for example
  `[V PCIC Gramática A1–A2, cvc.cervantes.es, read 2026-12-09]`. The full URL must appear at least
  once in the file's Sources section (or the frequency file's source table).
- `[V-att <corpus or text name>, <URL>]` a form attested in a named corpus or text you read.
- `[V-doc ...]` from another Okiri document: leave as is.

## What to do, in this order

1. **Inventory the sources.** From the five files, list every cited external source that has a
   URL or can be located with one obvious URL (reference grammars, CEFR-style inventories such as
   PCIC / Profile deutsch / English Grammar Profile, JIPA "Illustrations of the IPA", APiCS,
   WALS, PHOIBLE, frequency-list landing pages, licence texts, Wikipedia IPA/phonology pages when
   that is what the file cites). Write the list down before fetching.
2. **Fetch each source with WebFetch** (at most about 15 sources; prefer the ones the most claims
   depend on: the licence text, the phoneme inventory source, the level inventory, the reference
   grammar). If WebFetch is not among your tools, use the `web-fetch` agent via the Agent tool.
   If a source cannot be reached (404, paywall, blocked, PDF that fails), record it as
   unreachable with the reason; do not guess its content.
3. **Check claims against what you read.** Go through the tagged claims that the fetched source
   covers (phoneme tables, specific grammar facts, level placements, counts, licence terms,
   version pins). For each:
   - supported by the fetched text → change `[I]` to `[V <source>, <URL/host>, read 2026-12-09]`
     (or `[V-att ...]` for an attested form). Only the claim the source covers; a `[I]` on a
     neighbouring sentence stays `[I]`.
   - contradicted → correct the claim in the file to what the source says, tag it `[V ...]`, and
     log the correction (step 5). If a map level or form changes, keep the concept id unchanged.
   - the source says nothing about it → leave `[I]`.
   Never bulk-replace `[I]` with `[V]`. Every upgrade must be traceable to a passage you read.
   Also check existing `[V]` tags that cite a source you fetched; if the source does not say what
   the tag claims, downgrade it to `[I]` and log it.
4. **Keep the files valid.** Do not rename or remove concept ids; do not change gate-block keys
   except `licence_checked` (which must be `YYYY-MM-DD [V]` and only if you read the licence) and
   the counts if you correct them. Do not add example sentences. Keep the five note fields and the
   phonology fields intact.
5. **Record the pass in `reviews/<code>.md`:**
   - add these keys to its ```` ```gate ```` block (keep the existing keys):
     ```
     evidence_pass: 2026-12-09
     evidence_sources_fetched: <n>
     evidence_sources_unreachable: <n>
     evidence_tags_upgraded: <n>
     evidence_claims_corrected: <n>
     ```
   - append a section `## Evidence pass (sources fetched)` with two tables:
     `# | source | URL | result (fetched 2026-12-09 / unreachable: reason) | claims checked | upgraded | corrected`
     and, for corrections and downgrades,
     `# | file | concept or section | before | after | source`.
     If nothing was corrected, write "No claim was contradicted by a fetched source." under the
     second table heading.
   - If a correction contradicts a reviewer finding or a resolved log row, add a log row to the
     `## Disagreement log` table with status `resolved` and the reason (never `open`).
6. **Run the suite** from the repository root you were given:
   `python3 ios/tools/languages/acceptance.py --lang <code> -v` and fix anything in C1–C6 that
   your edits broke (R-checks are not yours). The language must still pass C1–C6 when you finish.
7. **Report back** (this is all the orchestrator sees), in under 300 words: sources fetched and
   unreachable (with URLs), counts (tags upgraded, corrected, downgraded), the most important
   corrections in one line each, anything you could not resolve, and the final C1–C6 line of the
   suite.

## Rules

- Read before you tag. A fetched page you did not read for a claim does not verify that claim.
- Do not upgrade claims about the language that the source does not state, even if you "know"
  they are true.
- Do not touch other languages' files, the standard, the suite, or anything outside
  `docs/curriculum/` for your language. Do not commit or push.
- The date for every tag you add is 2026-12-09.
- If a licence or source host is unreachable, say so plainly in the report; leave the tag as it is.
