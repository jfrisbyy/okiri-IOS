# Codex handoff: four independent work packages (9 Dec 2026)

**For the owner.** Paste one package prompt (§3–§6) into one Codex orchestrator task. All four can run at the same time. Each one:
- works on its **own branch**;
- writes only into **its own directories**;
- never touches `main`, `claude/*`, `expo/` or production;

so nothing collides with the Claude sessions running now. If a Codex run stops early, paste the **resume prompt** (§7) into a new task with the same package name.

**Model names.** I can't verify which OpenAI model names your Codex plan offers today. The prompts ask for "the most capable GPT-5-series Codex model available" and set a reasoning effort per role. If you know the exact names (for example `gpt-5-codex`, or a newer `gpt-5.x-codex`), replace the placeholder `<BEST_CODEX_MODEL>` in each prompt before pasting.

| Package | Branch | What it produces | Writes only in |
|---|---|---|---|
| C1 Lexicons | `codex/p24-lexicons` | Licensed frequency-lexicon builders for all 44 languages: scripts, pinned sources, provenance, tests. Never the word lists themselves. | `backend/tools/lexicon/languages/`, `backend/tools/lexicon/build_lexicon.py`, `backend/tools/lexicon/tests/`, `docs/codex/C1-*.md` |
| C2 Foundation content | `codex/p24-content` | A1–A2 teaching content plus 3 probes per concept for es, de, it, pt-BR, nl, sv, pl, tr and id, in the FoundationContent v2 schema. | `content/foundation/`, `ios/tools/validate_language_content.py`, `docs/codex/C2-*.md` |
| C3 Content library tooling | `codex/p24-library` | The ingest, rights and lineage, and work/edition/atom pipeline over `backend/seed/catalogue/*.jsonl`, plus tests. | `backend/tools/content-library/`, `docs/codex/C3-*.md` |
| C4 Rhymes & tales catalogue | `codex/p24-rhymes` | Public-domain nursery rhymes, fables, proverbs and folk tales for all 44 languages, with sources and rights. Needs internet. | `marketing/ideas/data/rhymes/`, `content/rhymes/`, `docs/codex/C4-*.md` |

---

## 1. The shared contract (it is inside every prompt; kept here for reference)

```
EXECUTION CONTRACT — READ FIRST, FOLLOW EXACTLY

1. YOU DO NOT STOP UNTIL THE CHECKLIST IS FINISHED.
   - Your job is the WHOLE checklist in this prompt, not one item.
   - Finishing an item, a milestone, a language, a commit or a push is NOT a reason to stop or
     to report back. After each item: update PROGRESS.md, commit, push, and IMMEDIATELY start the
     next unchecked item in the same run.
   - Do not ask the user questions. Do not ask for confirmation. Do not offer options.
     Do not summarise and wait. Nobody is watching this run.
   - If something is ambiguous, choose the most conservative option that obeys the rules below,
     write the choice in PROGRESS.md under "Decisions made", and continue.
   - If an item is impossible (no network, missing input, failing tool), mark it BLOCKED in
     PROGRESS.md with the exact reason and the exact command or error, then CONTINUE with the
     next item. A blocked item never ends the run.
   - The run ends ONLY when every checklist item is DONE or BLOCKED and the final report is
     written. Before ending, re-read the checklist and confirm in writing that nothing is
     unchecked.
   - If your context or time is running out, first write a precise "Next step" line in
     PROGRESS.md (file, item, what is half-done), commit and push, so a resumed run can continue
     exactly there.

2. PROGRESS FILE. Keep docs/codex/<PACKAGE>-PROGRESS.md. Create it as the very first action.
   It must contain:
   - the full checklist with [ ] / [x] / [BLOCKED];
   - "Decisions made";
   - "Next step" (always one line, always current);
   - a log of commits.
   Update it after every item.

3. GIT RULES.
   - Work only on your branch (named in the prompt), created from origin/main.
   - Commit small, frequently, with clear messages.
   - Push after every item: git push -u origin <branch>. Retry up to 4 times on a network error.
   - NEVER push to main, any claude/* branch, any other codex/* branch, or force-push.
   - NEVER merge anything into main. Never open or merge pull requests.
   - Before each push, git fetch origin and make sure you only changed files in your allowed
     paths: git diff --name-only origin/main...HEAD must list only allowed paths.

4. PATH RULES.
   - Write ONLY in the allowed paths listed in your prompt.
   - Read anything.
   - NEVER modify: expo/, ios/Okiri/**, ios/OkiriKids/**, backend/supabase/**,
     backend/migrations/**, docs/curriculum/**, docs/languages/**, web/**, or any file another
     package owns.
   - If you think one of those needs a change, write the proposed change in your final report
     instead.

5. SAFETY RULES.
   - No production access: no Supabase, no deploys, no database writes.
   - No paid API calls, no API keys, no secrets in files.
   - No emails, posts or sign-ups.
   - Never commit third-party word lists, corpora or copyrighted texts (C4 may commit
     public-domain texts only, with their source URL).

6. QUALITY RULES.
   - Never invent facts about a language. Tag every factual claim:
     [V] verified against a named source (URL + date);
     [V-doc] from a named Okiri document;
     [I] your own knowledge, unverified.
   - Licences are never [I]: either you read the licence text (quote the line + URL), or the
     item is BLOCKED.
   - Content you write in a target language must be standard, natural and correct. If you are
     not sure a sentence is natural, do not use it; choose a simpler one you are sure of.
   - Every reviewer finding is either fixed or answered in the review log. No silent drops.

7. CHECKS. Use Python 3 standard library only (no pip installs) unless the prompt says otherwise.
   Run the package's tests and validators before every push. A push with failing tests is not
   allowed; fix first.

8. SUB-AGENTS. You are the orchestrator. Split work into sub-tasks and run them in parallel,
   using the model and reasoning settings in your prompt. Give every sub-agent the full rules
   above (paste them), its exact input files, its exact output file, and the exact check it must
   pass. Never let two sub-agents write the same file. You review and integrate their output;
   sub-agents do not push.
```

---

## 2. Background every package needs (it is inside every prompt)

```
PROJECT BACKGROUND (read; do not act on anything outside your package)
- Okiri is an iOS language-learning app (SwiftUI in ios/, Supabase backend in backend/).
- Read docs/launch-handoff.md for the product rules, especially:
  - AI only, no native speakers;
  - never invent target-language facts;
  - ElevenLabs voices;
  - Kids data never goes to third parties.
- 44 launch languages (codes):
  - Romance: fr es pt-BR it ca gl ro
  - Germanic, Nordic and Hungarian, plus English: de nl en sv nb da fi af hu
  - Slavic, Greek, Turkish: pl cs sk hr ru el tr
  - Asian: ja ko zh hi ar id ms vi tl ceb
  - African and Creole: sw ln ht jam pcm so tw kea ha am zu
- Claude sessions are working in parallel on other branches. Two of them own the language
  curricula:
  - claude/p24-langs-a (Romance, Germanic/Nordic/Hungarian, en);
  - claude/p24-langs-b (all the others).
  Read their latest files with:
    git fetch origin claude/p24-langs-a claude/p24-langs-b
    git show origin/claude/p24-langs-a:<path>     (or origin/claude/p24-langs-b:<path>)
  Key files there:
  - docs/languages/STANDARD.md (the language standard);
  - docs/curriculum/<code>.md (concept map A1–C2, with concept ids);
  - docs/curriculum/frequency/<code>.md (frequency vocabulary plan with a named source);
  - docs/curriculum/notes/<code>.md (grammar and usage notes);
  - docs/curriculum/phonology/<code>.md;
  - docs/curriculum/reviews/<code>.md.
  Use the langs-a version for its languages and the langs-b version for the others. Re-fetch
  every ~2 hours, because they are still being written.
```

---

## 3. Package C1: licensed lexicon builders for all 44 languages

**Ready-to-paste version, with the contract and background already filled in: `docs/codex/prompts/C1.txt` (C2, C3, C4 alike). Block:**

```
PACKAGE C1 — LEXICON BUILDERS FOR 44 LANGUAGES
Branch: codex/p24-lexicons (create from origin/main)
Allowed write paths ONLY:
  backend/tools/lexicon/languages/**
  backend/tools/lexicon/build_lexicon.py
  backend/tools/lexicon/tests/**
  docs/codex/C1-*.md

MODELS AND REASONING
- Orchestrator (you): <BEST_CODEX_MODEL>, reasoning effort HIGH.
- Licence researchers (one per language): <BEST_CODEX_MODEL>, reasoning HIGH.
- Script writers: <BEST_CODEX_MODEL>, reasoning MEDIUM.
- Test runners and formatting: <BEST_CODEX_MODEL>, reasoning LOW.
- Run up to 8 language sub-agents in parallel.

[paste §1 EXECUTION CONTRACT here, with <PACKAGE> = C1]
[paste §2 PROJECT BACKGROUND here]

GOAL
For every one of the 44 languages, a reproducible, licence-checked build of a frequency lexicon:
- lemmas with rank and band;
- forms mapped to lemmas;
- the output format that backend/tools/lexicon/load_lexicon.sh already loads.

Loading into production is NOT your job; you produce the builders and the evidence.

READ FIRST (all of it, before writing code)
1. backend/tools/lexicon/seed_lexicon.sh, load_lexicon.sh and README.md: the French path, which
   is the model.
2. ios/tools/build_frequency_resource.py: the French builder. Do NOT modify it; read it to learn
   the output format: lemmas.tsv header
     "lemma\tpos\trank\tbook_rank\tflags\tsyllables"
   and forms.tsv header
     "form\tlemma\tshare\tpos\tsyllables"
   plus PROVENANCE.json and LICENSE.txt.
3. docs/vocabulary-frequency-plan.md §1 (licence rules and the band edges).
4. For each language: docs/curriculum/frequency/<code>.md, from the langs-a or langs-b branch as
   described in the background. It names the chosen source(s). If a language has no frequency
   file yet, use docs/languages/<code>.md and docs/vocabulary-frequency-plan.md, and mark the
   source choice [I] in your notes.

CHECKLIST (do every item; do not stop between items)
[ ] 1. Create docs/codex/C1-PROGRESS.md with this checklist.
[ ] 2. Write backend/tools/lexicon/build_lexicon.py, a generic, language-agnostic driver:
       - Usage:
           python3 -I backend/tools/lexicon/build_lexicon.py <code> --out <dir> [--dry-run]
       - It reads backend/tools/lexicon/languages/<code>/manifest.json.
       - It downloads each pinned source into a fresh temp dir (never into the repo).
       - It verifies the SHA-256 against the manifest pin and refuses on mismatch.
       - It calls the language adapter backend/tools/lexicon/languages/<code>/adapter.py to
         parse the source into (lemma, pos, rank, forms).
       - It assigns bands with the shared band edges.
       - It writes lemmas.tsv, forms.tsv, PROVENANCE.json (sources, SHA, licence, counts,
         coverage at 100/500/1000/2000/5000) and LICENSE.txt (the source licence texts).
       - --dry-run never connects to a database.
       - Standard library only (urllib, zipfile, gzip, csv, json, hashlib, unicodedata).
       - Normalise to Unicode NFC.
[ ] 3. Write backend/tools/lexicon/languages/README.md: the manifest schema, the adapter
       interface and the licence rules:
       - allowed: CC0, CC BY, CC BY-SA (share-alike noted), ODbL with notes, public domain;
       - research-only / non-commercial: NOT allowed, except as BLOCKED with the reason.
[ ] 4. Write tests in backend/tools/lexicon/tests/:
       - each adapter is tested on a tiny hand-made fixture of at most 30 lines, in the source's
         format, written by you and containing no real corpus data;
       - the band assignment;
       - the TSV headers;
       - NFC;
       - duplicate-lemma handling;
       - SHA refusal.
       Run with: python3 -m unittest discover backend/tools/lexicon/tests
[ ] 5–48. One item per language, in this order:
       es de it pt-BR nl sv pl tr id
       ca gl ro en nb da fi af hu
       cs sk hr ru el
       ja ko zh hi ar ms vi tl ceb
       sw ln ht jam pcm so tw kea ha am zu
       (French already exists: add only a manifest that points at the existing Lexique 4.15 pin,
       for completeness, as item 49.)
       For each language <code>, a sub-agent does:
       a. Read the frequency plan. Identify the source(s): name, URL, version, file.
       b. Open the licence page or file and quote the exact licence line with its URL. If the
          licence is unclear, research-only or non-commercial, the language is BLOCKED for that
          source; look for the alternative the plan names. Never guess a licence.
       c. Write languages/<code>/manifest.json: sources with url, version, sha256, licence id,
          licence quote, licence URL and attribution; band edges if the plan overrides them;
          script and normalisation notes (e.g. Turkish dotted/dotless i, German ß, Japanese
          tokenisation: if the source is a token list without lemmas, say so).
       d. Write languages/<code>/adapter.py (parse → rows) and its fixture test.
       e. If network access works: run build_lexicon.py <code> --out /tmp/lex-<code> --dry-run.
          Record the real SHA-256, the counts and the coverage in
          languages/<code>/BUILD-REPORT.md. NEVER commit the TSVs or the downloaded files.
          If there is no network: write the manifest with "sha256": "PENDING-NO-NETWORK", mark
          the item DONE-WITHOUT-BUILD, and continue.
       f. Sanity checks in BUILD-REPORT.md:
          - the top 20 lemmas look like the language's function words (list them);
          - no lemma is in the wrong script;
          - more than 5,000 lemmas, or explain why fewer.
       g. Commit and push. Update PROGRESS. Next language immediately.
[ ] 50. docs/codex/C1-REPORT.md:
        - one table row per language: source, licence, status (BUILT / DONE-WITHOUT-BUILD /
          BLOCKED + reason), lemma count, coverage@1000, notes;
        - the exact commands a maintainer runs to load each built language into production
          (via load_lexicon.sh);
        - every licence question that needs a lawyer.
[ ] 51. Re-read the checklist; confirm every item is [x] or [BLOCKED]; final push.

DONE WHEN item 51 is complete. Do not stop before.
```

---

## 4. Package C2: A1–A2 foundation content for nine languages

**Ready-to-paste version, with the contract and background already filled in: `docs/codex/prompts/C1.txt` (C2, C3, C4 alike). Block:**

```
PACKAGE C2 — FOUNDATION TEACHING CONTENT, A1–A2, NINE LANGUAGES
Branch: codex/p24-content (create from origin/main)
Allowed write paths ONLY:
  content/foundation/**
  ios/tools/validate_language_content.py
  docs/codex/C2-*.md

MODELS AND REASONING
- Orchestrator (you): <BEST_CODEX_MODEL>, reasoning effort HIGH.
- Writer (one per language): <BEST_CODEX_MODEL>, reasoning HIGH.
- Reviewer A, linguistic accuracy: <BEST_CODEX_MODEL>, reasoning XHIGH (or the highest
  available).
- Reviewer B, pedagogy and level fit: <BEST_CODEX_MODEL>, reasoning HIGH.
- Resolver: <BEST_CODEX_MODEL>, reasoning HIGH.
- Validator runs and formatting: reasoning LOW.
- Reviewers A and B must be SEPARATE sub-agents that never see each other's output before
  writing their own review.
- Run up to 3 languages in parallel. Inside a language, batch by concept groups of 10.

[paste §1 EXECUTION CONTRACT here, with <PACKAGE> = C2]
[paste §2 PROJECT BACKGROUND here]

GOAL
For each language, in this order:
  es, de, it, pt-BR, nl, sv, pl, tr, id
write teaching content for EVERY A1 concept, then EVERY A2 concept, in that language's concept
map. It uses the same schema as the French file ios/Okiri/Resources/FoundationContent.json
("FoundationContent v2"). Each concept gets teaching material plus exactly 3 probes (check
questions), like the French file.

READ FIRST
1. ios/Okiri/Resources/FoundationContent.json: the schema and the quality bar. Read at least 10
   French skills fully: 5 at A1 and 5 at A2.
2. ios/tools/validate_foundation_content.py: the French validator (stable ids
   "<skillId>.<n>" / "<skillId>.p<n>", required fields, probes).
3. For each language, from the langs-a or langs-b branch:
   - docs/curriculum/<code>.md: the concept map. Concept ids, levels, descriptions,
     prerequisites, "Recognition only." markers.
   - docs/curriculum/notes/<code>.md: the grammar and usage notes for each concept. Your content
     must agree with them.
   - docs/curriculum/frequency/<code>.md: the vocabulary bands. Use the band 1–2 words for A1,
     up to band 3 for A2.
   - docs/languages/STANDARD.md: rules, especially "Never invent target-language text". For
     content, this means every sentence you write must be standard, natural and correct; when in
     doubt, use a simpler sentence you are sure of.
4. docs/launch-handoff.md (content rules).

CHECKLIST
[ ] 1. Create docs/codex/C2-PROGRESS.md.
[ ] 2. Write ios/tools/validate_language_content.py (a NEW file; do not edit the French
       validator).
       - Usage:
           python3 ios/tools/validate_language_content.py content/foundation/<code>.json --lang <code> [--level A1|A2] [--full]
       - It reads the concept ids and levels from the concept map, docs/curriculum/<code>.md,
         by parsing its machine-readable block. Fetch the map from the right branch into
         content/foundation/_maps/<code>.md, committed as a snapshot with the source commit hash
         in the first line.
       - It applies the same checks as the French validator: schema, stable ids, uniqueness, 3
         probes per concept, NFC, and no empty fields.
       - --full requires every concept of the requested level(s).
       - Recognition-only concepts must have recognition probes only (no production).
[ ] 3. Write content/foundation/README.md: file per language (content/foundation/<code>.json),
       schema = FoundationContent v2, "language" field added, how ids work, the review process.
[ ] 4–12. One item per language (es de it pt-BR nl sv pl tr id). For each:
       a. Snapshot the map. List the A1 concepts, then the A2 concepts. Skip none; if a concept's
          description is unclear, follow its notes file.
       b. WRITER: for each batch of 10 concepts, write the skills (teaching text in English for
          the learner, target-language examples, 3 probes each), using only vocabulary from the
          allowed bands plus words the concept itself teaches. Respect the map's variety policy
          (e.g. es: Latin American standard taught; Peninsular forms recognition only).
       c. REVIEWER A (accuracy, independent): check every target-language string for grammar,
          spelling, accents/diacritics, naturalness and agreement with the notes file. Write
          findings to docs/codex/C2-reviews/<code>-A.md as a table: skill id / string / problem /
          fix / severity.
       d. REVIEWER B (pedagogy, independent): level fit, prerequisites respected, probes test the
          concept and are unambiguous with one correct answer (or all accepted answers listed),
          no vocabulary above the band. Write findings to docs/codex/C2-reviews/<code>-B.md.
       e. RESOLVER: apply every fix, or answer each finding in docs/codex/C2-reviews/<code>-resolution.md.
          Where the two reviewers disagree, choose the more conservative content (simpler,
          clearly correct).
       f. Run the validator with --level A1 --full, then --level A2 --full. Both must exit 0.
       g. Commit and push after each batch of 10 concepts (never lose more than one batch).
          Update PROGRESS. Continue.
       h. After A1 is done for a language, do its A2. After A2, move straight to the next
          language.
[ ] 13. docs/codex/C2-REPORT.md: per language, concept counts by level, finding counts by
        severity, unresolved items, and any concept that could not be written (with the
        reason).
[ ] 14. Re-read the checklist; confirm all items are [x] or [BLOCKED]; final push.

DONE WHEN item 14 is complete. Do not stop before. This is a long job (around 700+ concepts);
that is expected.
```

---

## 5. Package C3: content library tooling (catalogue → works → editions → atoms)

**Ready-to-paste version, with the contract and background already filled in: `docs/codex/prompts/C1.txt` (C2, C3, C4 alike). Block:**

```
PACKAGE C3 — CONTENT LIBRARY INGEST AND RIGHTS TOOLING
Branch: codex/p24-library (create from origin/main)
Allowed write paths ONLY:
  backend/tools/content-library/**
  docs/codex/C3-*.md

MODELS AND REASONING
- Orchestrator (you): <BEST_CODEX_MODEL>, reasoning HIGH.
- Spec reader / designer: reasoning HIGH.
- Implementers (one per module): reasoning MEDIUM.
- Test writers: reasoning MEDIUM.
- Bulk runs and formatting: reasoning LOW.
- Up to 5 sub-agents in parallel, one per module below.

[paste §1 EXECUTION CONTRACT here, with <PACKAGE> = C3]
[paste §2 PROJECT BACKGROUND here]

GOAL
Offline, tested tooling that turns the seed catalogues in backend/seed/catalogue/*.jsonl
(13 files, about 71,000 rows) into the content-library model of docs/content-library-spec.md:
source → work → edition → atoms. It applies the strict public-domain rule and lineage-based
takedown. Output is local files plus SQL drafts for review. NO database access, NO production.

READ FIRST (fully)
- docs/content-library-spec.md
- docs/read-and-library-spec.md
- backend/seed/catalogue/README.md, plus 20 rows of each .jsonl file
- docs/okiri-kids-spec.md: only the sections on Kids content eligibility
- The rights rule: creators dead by 1955 and published by 1930, plus the storefront blocks
  described in the spec. If the spec and this summary disagree, the spec wins; note it.

MODULES (one sub-agent each; Python 3 standard library only)
1. catalogue_reader.py: stream every .jsonl and normalise it into one Source record type.
   Record per-file field-mapping notes.
2. rights.py: decide PUBLIC_DOMAIN / OPEN_LICENSED / BLOCKED / UNKNOWN for each record, with a
   machine-readable reason (death year, publication year, licence, storefront block). UNKNOWN
   when data is missing; never guess.
3. works.py: deduplicate sources into works (same title and author across catalogues, with
   normalised matching: NFC, case-fold, article stripping per language) and editions
   (translations, versions). Keep the lineage edges source → edition → work.
4. atoms.py: the atom model from the spec (chapter / passage / poem / rhyme). Implement the
   splitter interface and a plain-text splitter. Text download is OPTIONAL and only for
   PUBLIC_DOMAIN items when network access exists; otherwise the atom manifests are built from
   metadata only.
5. takedown.py: given a source id, compute every edition and atom that derives from it (lineage
   walk) and produce a takedown plan file.

CHECKLIST
[ ] 1. PROGRESS file.
[ ] 2. backend/tools/content-library/README.md: the design, mapped to the spec section by
       section.
[ ] 3–7. Modules 1–5, each with unit tests in backend/tools/content-library/tests/
         (python3 -m unittest). Use small fixtures you write yourself.
[ ] 8. cli.py, which runs the full pipeline over all 13 catalogues into
       /tmp/content-library-out/ (NOT committed). Commit only:
       - backend/tools/content-library/RUN-REPORT.md: counts per catalogue / rights state /
         language, duplicate-merge stats, top UNKNOWN reasons, run time;
       - a 200-row sample of the output.
[ ] 9. backend/tools/content-library/sql-draft/*.sql: DRAFT table definitions matching the
       spec. Clearly marked "DRAFT — not a migration; numbering is assigned by the Okiri lead".
       Never place files in backend/migrations/.
[ ] 10. docs/codex/C3-REPORT.md: what works, the counts, spec ambiguities found (each with a
        proposed resolution), and the next steps.
[ ] 11. Re-read the checklist; confirm; final push.

DONE WHEN item 11 is complete.
```

---

## 6. Package C4: Rhymes & tales catalogue for all 44 languages (needs internet)

**Ready-to-paste version, with the contract and background already filled in: `docs/codex/prompts/C1.txt` (C2, C3, C4 alike). Block:**

```
PACKAGE C4 — PUBLIC-DOMAIN RHYMES, FABLES, PROVERBS AND FOLK TALES, 44 LANGUAGES
Branch: codex/p24-rhymes (create from origin/main)
Allowed write paths ONLY:
  marketing/ideas/data/rhymes/** (add new <code>.json files; for de/es/fr/ht, only APPEND new
    entries, never change or delete existing ones)
  content/rhymes/**
  docs/codex/C4-*.md

MODELS AND REASONING
- Orchestrator (you): <BEST_CODEX_MODEL>, reasoning HIGH.
- Researchers (one per language): <BEST_CODEX_MODEL>, reasoning HIGH, with web browsing ON.
- Rights checker (separate sub-agent, independent of the researcher): reasoning XHIGH (or the
  highest available).
- Formatting: reasoning LOW.
- Up to 8 languages in parallel.

[paste §1 EXECUTION CONTRACT here, with <PACKAGE> = C4]
[paste §2 PROJECT BACKGROUND here]

NETWORK. This package needs web access. Check it first:
  curl -sI https://www.gutenberg.org | head -1
If there is no network, do item 1 and item 2, then for every language write candidate titles
only, tagged [I] with no texts, mark every language BLOCKED-NO-NETWORK, write the report, and
end.

GOAL
For each of the 44 languages, 15–30 short traditional pieces suitable for a 45–90-second video
and for Okiri Kids: nursery rhymes, counting rhymes, lullabies, fables, proverbs, riddles and
short folk tales. Each piece has a VERIFIED public-domain or openly licensed text from a cited
source.

READ FIRST
- marketing/ideas/data/rhymes/fr.json, es.json, de.json and ht.json: the existing schema. Follow
  it exactly; add fields only if needed, and document them.
- .claude/skills/social-rhyme/SKILL.md: the format and its rules (public-domain text from a
  cited source only; our own performance).
- docs/okiri-kids-spec.md: suitability for ages 4–12. Exclude violence, frightening content,
  stereotypes, and adult themes. Trickster stories are allowed but flagged.
- docs/content-sources/by-language/*.md: the per-language culture surveys, which already list
  likely pieces and sources.

RIGHTS RULE (strict)
- The text is from a source published by 1930 whose author (if known) died by 1955; OR it is
  traditional/anonymous with a specific printed public-domain source; OR it carries an open
  licence (CC0 / CC BY / CC BY-SA) on the cited page.
- Modern adaptations, translations and arrangements are NOT public domain unless they meet the
  rule themselves.
- Melodies: note whether the tune is traditional. Never cite a modern recording as the source.

CHECKLIST
[ ] 1. PROGRESS file.
[ ] 2. content/rhymes/README.md: the schema of content/rhymes/<code>/<slug>.md, one file per
       piece with these sections:
       - original text, exactly as in the source;
       - the source URL, edition and year;
       - the rights reasoning;
       - a literal English gloss line by line, marked "Okiri gloss";
       - age suitability;
       - flags.
[ ] 3–46. One item per language (order: fr es de it pt-BR nl sv pl tr id, then the remaining
       34). For each:
       a. RESEARCHER: find candidates. For each kept piece, copy the text verbatim from the
          cited public-domain source (Gutenberg, Wikisource, national digital libraries,
          archive.org scans with bibliographic data) and record the URL.
       b. RIGHTS CHECKER (independent): open each cited source and confirm the text matches and
          the rights rule holds. Mark each piece RIGHTS-OK / RIGHTS-FAIL / UNSURE (with
          reasons). Only RIGHTS-OK pieces stay in the catalogue; the others are listed in
          docs/codex/C4-rejected.md.
       c. Write content/rhymes/<code>/<slug>.md for each RIGHTS-OK piece, and append
          catalogue entries to marketing/ideas/data/rhymes/<code>.json.
       d. Commit, push, update PROGRESS, next language.
[ ] 47. docs/codex/C4-REPORT.md: per-language counts (kept / rejected / unsure), languages with
        fewer than 15 kept pieces and why, and sources used.
[ ] 48. Re-read the checklist; confirm; final push.

DONE WHEN item 48 is complete.
```

---

## 7. Resume prompt (paste into a new Codex task when a run stops early)

```
RESUME PACKAGE <C1|C2|C3|C4>.
1. git fetch origin and check out the branch codex/p24-<lexicons|content|library|rhymes>.
2. Read docs/codex/<PACKAGE>-PROGRESS.md and its "Next step" line, and
   docs/codex-handoff-2026-12-09.md (fetch it with:
   git show origin/claude/okiri-ios-handoff-f2gnkx:docs/codex-handoff-2026-12-09.md), section
   for this package.
3. Continue from "Next step" under the SAME execution contract, models and reasoning settings.
   Do not redo finished items. Do not stop until every checklist item is [x] or [BLOCKED] and
   the final report exists.
```

---

## 8. How this fits with the Claude sessions

- **C1 replaces** the "R3 lexicon build scripts" part of the paused Claude session P24-7b. **C2 replaces** its "R7 proving content" part. If P24-7b is resumed, it skips both.
- Claude session 1 (the integrator) lands Codex branches on `main` **only when the owner asks**, after its normal checks.
- Codex output is reviewed like any other branch. C2 content goes through the same validator plus the engine's review before it ships.
