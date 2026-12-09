# C7 script primers

- [x] 1. Create the progress record.
- [x] 2. Specify the primer schema.
- [x] 3. Implement and test validation.
- [BLOCKED] 4. Japanese. 217 symbols in both scripts, 386 qualifying uses; 32 have fewer than two distinct verified words. See ja/SOURCE.md and run --strict with the private rank table.
- [BLOCKED] 5. Korean. 51 modern jamo and cluster forms. Nine have fewer than two distinct words in the complete eligible top bands; see ko/SOURCE.md. Both reviews resolved.
- [x] 6. Russian.
- [x] 7. Greek. 24 letters, 48 verified examples, four cumulative readings and two resolved reviews.
- [BLOCKED] 8. Arabic draft. A findings open, B pending; C1 Egyptian classification and trace order unavailable.
- [BLOCKED] 9. Hindi draft. Three lexical holds. See pending review work in stop report.
- [BLOCKED] 10. Simplified Chinese. 150 measured characters, 63 romanisation/tone symbols and two resolved reviews. Thirteen characters have only one distinct word among the eligible 2,000. Reproduce with the private lexicon and --strict; per-symbol causes in zh/SOURCE.md.
- [BLOCKED] 11. Amharic stopped after source survey and 298 ranked dictionary matches; no primer.
- [x] 12. Partial report records coverage and source rights.
- [x] 13. Every item has a disposition at the owner-requested stopping point.

## Decisions made

The package permits C7-prefixed documents only, so the generic C1 progress filename in the embedded instructions maps to this C7 ledger. The primer branch starts at the remote main commit a23d9e8222780611f3cce172599f1a80117b544d. Every reading will have an explicit ordered decomposition to verify against the taught inventory.

## Next step

When work restarts, resolve Arabic A, conduct Arabic B, resolve Hindi reviews, then build Ethiopic units from the prepared inventory.

## Commit log

85c40d8 opens the C7 ledger and records its base.

55c803b specifies the schema. The validator checkpoint tests word-attestation identity, NFC, canonical Hangul composition, RTL joining, reading replay, duplicate symbols and bidirectional drills.

b84fe4f added private rank and sequence verification. Russian now has two independent review receipts with all actionable findings resolved.

5e1133e published the Russian primer. The Mandarin checkpoint preserves the measured top 150 and the remaining distinct-word holds.

a83cce1 published the measured Mandarin draft and exceptions. Greek now passes strict attestation and taught-before-use validation.

bf1581f published the reviewed Greek primer. Japanese now has exact dictionary spelling/reading/entry replays and all rare-key exclusions remain visible.

The Japanese two-script primer and Korean Hangul sequence passed their content checks; Korean records nine exact lexical holds.

bf32315 published the Korean inventory. The owner requested an immediate stop before the final three primers qualified.
