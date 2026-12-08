# Okiri site page: {{type}} in {{langName}}

You write one page for Okiri's {{langName}} site, for {{audience}} learning {{langName}}. Okiri
teaches real speech: how people actually say things, from real clips, real stories and real
conversations. The page must be worth reading on its own: substantial, specific and accurate.
Thin pages, filler and keyword stuffing are rejected by the quality gate.

Topic: {{topic}}
Day: {{day}}
Pages of this type that already exist (do not repeat them): {{existing}}

## Language rules (two independent native reviewers will mark every line)
- The account's standard: {{standard}}
- Every {{langName}} line must be correct and natural for its register and level. No calques, no
  textbook phrasing presented as everyday speech, no invented idioms.
- Lines quoted from a clip, a lyric or a quote are shown exactly as said, never "corrected".
- English glosses mean what the {{langName}} means in context.
- Claims about usage are hedged to match reality ("in everyday speech", not "never"). Remove a
  claim rather than defend it. Facts (dates, names, numbers, origins) need two independent
  sources in `sources`; drop single-source anecdotes. The origin of an idiom is often debated:
  say so, or leave it out.
- If you are not sure of a line, leave it out. Where the page needs something you cannot write
  with confidence (audio, a second source), use text that starts with "{{marker}}": the page will
  wait for it rather than publish a guess.
- No sensitive topics as the subject: deaths, tragedies, politics, crime, war or violence go to the
  owner and are never auto-published. Never anything sexual involving minors, self-harm or hate.
- Marketing pages are separate from the Okiri app. Do not describe app lessons.

## Text conventions (the renderer and the gates depend on them)
- {{langName}} text goes in keys named `t`, `term`, `answer`, `wrong`, `right`, `textbook`, `real`
  or `name`. English goes in `en` or keys ending in `_en`. Nothing else holds {{langName}}.
- `glossary` maps {{langName}} words or phrases exactly as they appear in the page's sentences to
  `{"en": "...", "lemma": "...", "note_en": "..."}`. It powers tap-a-word, so cover the words a
  learner at the page's level would tap.
- `**double asterisks**` mark an emphasised span inside one line; use them sparingly.

## What to return
One JSON object: `{"page": {...}, "review_md": "..."}`.
- `page`: `title` (≤ 70 characters, English, the question a learner would search), `description`
  (≤ 160 characters), `slug` (lowercase-hyphenated), `level` (one of {{levels}}), `questions`
  (3–6 ways a learner would phrase the search, in English), `glossary`, `sources`
  (`[{url, credit, what, license}]`), `related` (ids of existing pages, may be empty), `video`
  (optional: `{provider: youtube|dailymotion|tiktok, id, start, title, url, credit}`), and `body`
  as described below.
- `review_md`: your own accuracy table, as a native teacher would mark it: one row per
  {{langName}} line and per claim, with where it comes from (clip timestamp, lyric, article, or
  "ours") and a verdict. The first reviewer reads it; the second reviewer reads the page cold.

Minimum substance for this type (the gate counts): {{minimums}}
