# Staged A1/A2 content (merged into the app)

These eight files hold lessons for the 33 A1/A2 concepts that had none. Each group was
written by a French specialist agent, then worked through by a simulated English-speaking
learner. A second specialist then reviewed it, acting on or rejecting each learner finding.
Every group passed `validate_foundation_content.py`, and the full merge validated as
`OK: 82 skills, 998 items`.

They are merged into `ios/Okiri/Resources/FoundationContent.json` by
`merge_staged.py` (re-running it on the pre-merge file reproduces the shipped file byte
for byte). The merge first broke two engine simulations, both fixed in the engine:

- **Placement:** placement seeded only A1 base concepts, so an A2 learner got no credit
  for A2 vocabulary. Seeds are now every concept verified clean at or below its
  category's cleared band (firstrun-10-1, `PlacementEngine.seededConceptIds`).
- **Mastery:** `HeadlessDriverTests.expectMasteredCountTracksTruth` counted truth at a
  stricter line than the engine's own mastery standard, and at the matched standard the
  engine left lapsed concepts untaught for weeks (engine-8-3,
  `ConceptSelector.unfinishedConceptBonus`); some items of mastered concepts were never
  asked (engine-4-1, reserved review slots).

`flagged-for-human.json` lists the items the reviewers want a native speaker to check.

## Importing an active target pack

Export the active pack store, then stage the requested language and variety into an existing output directory.

```sh
python3 backend/tools/target-pack/import_pack.py export /path/to/store.sqlite /path/to/active.json
python3 ios/tools/content-staging/import_foundation_pack.py /path/to/active.json eo standard /path/to/staging
```

The exporter reports field coverage, approved review counts, and unresolved references. A successful
export writes `FoundationContent.<language>.<variety>.json`. The bundle loader reads this name and
the matching target embedded in the file. For runtime use, package the result in
`ios/Okiri/Resources` and use it with the active target's taxonomy and placement route. The
unqualified resource remains the French curriculum.

The active pack's probe options include the answer. The Foundation resource stores that answer
once and carries the other options as distractors. Foundation items keep their stable IDs and
accepted alternatives from `alts`. List every prerequisite in the pack's active concept references.

For isolated replays, both commands accept `--allow-synthetic`. The normal bundle reader skips
synthetic files. A test can use `FoundationContentLoader.load(from:target:allowSynthetic:)`.
