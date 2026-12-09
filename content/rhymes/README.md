# Rhymes and tales

Each `<target>/<slug>.md` is one reviewed piece for a recited, chanted or sung educational segment. The target code follows the Okiri launch roster, including variety when the edition evidences it. Match each piece to the catalogue entry with the same ID in `marketing/ideas/data/rhymes/<target>.json`. Existing catalogue entries include historical pitches at varying stages of verification.

## Required sections

- **Original text.** Include the exact lines in the cited edition. Identify an excerpt, its beginning and end, and any layout-only joining of typographic wraps. Preserve historical forms, punctuation and diacritics. Never substitute words or silently modernize an edition.
- **Source.** Give editor, author or traditional attribution as supported, edition, place, publication year, section and precise page, paragraph or plain-text line locator. Link the exact edition and record the date checked. Identify the transcription as distinct from the underlying work.
- **Rights.** Record the authority for dates, source terms and independently checked text match. The project permits public-domain texts here. An open licence on a modern translation does not make the translation public domain. Uncertain sources stay in the rejection/research ledger. Record tune rights separately for a sung item. Recited items use no sourced melody.
- **Okiri gloss.** Give one literal English gloss for each source line, in order, clearly labelled as Okiri's. Explain opaque historical wording separately when needed.
- **Age suitability.** State an age band and the concrete child-friendly topic. Editorial suitability and release authorization are separate. A short proverb can fill the format by performing it, explaining a word and illustrating a simple application. Timing belongs to the eventual performance.
- **Flags.** Include historical orthography, region, trickster motif and other relevant sensitivities. Keep out frightening, violent, stereotyped or adult themes. Use Okiri's own performance and graphics.

[V-doc] Source of these conventions: `.claude/skills/social-rhyme/SKILL.md` and `docs/okiri-kids-spec.md`. [V] marks a dated, opened primary source or catalogue; [I] marks an editorial classification or unverified candidate. Only a verified source text may appear in the original-text field.

Catalogue kind `riddle` identifies a question/answer piece. The current video type gate has no riddle kind. Keep these as catalogue candidates pending an explicit renderer mapping. A rights decision applies only to the stated territory and use.

Catalogue kind `game_verse` denotes a documented traditional recitation or verse-matching game. For Japanese karuta the current records preserve classical period romanization and the authors traditionally credited in the historical anthology. Modern script teaching requires a separately verified script source.
[V-doc] The social-rhyme script accepts `poem`, `counting_rhyme` and `nursery_rhyme`. Catalogue records use those kinds for historical couplets and folk stanzas, counting-out recitations and fingerplays. The dossier retains the narrower form. Traditional sayings use the catalogue kind `proverb`.

A present catalogue with an empty `items` array means the intake found zero verified pieces for that target. Nigerian Pidgin uses this representation. The coverage report records the exact evidence still needed.
