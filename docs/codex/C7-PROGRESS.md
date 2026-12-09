# C7 script primers

- [x] 1. Create the progress record.
- [x] 2. Specify the primer schema.
- [x] 3. Implement and test validation.
- [ ] 4. Japanese.
- [ ] 5. Korean.
- [x] 6. Russian.
- [ ] 7. Greek.
- [ ] 8. Arabic.
- [ ] 9. Hindi.
- [ ] 10. Simplified Chinese.
- [ ] 11. Amharic.
- [ ] 12. Report exact coverage, exceptions and source rights.
- [ ] 13. Reconcile the checklist and publish the branch.

## Decisions made

The package permits C7-prefixed documents only, so the generic C1 progress filename in the embedded instructions maps to this C7 ledger. The primer branch starts at the remote main commit a23d9e8222780611f3cce172599f1a80117b544d. Every reading will have an explicit ordered decomposition to verify against the taught inventory.

## Next step

Author the independent script primers using the pinned source inventories and qualifying evidence.

## Commit log

85c40d8 opens the C7 ledger and records its base.

55c803b specifies the schema. The validator checkpoint tests word-attestation identity, NFC, canonical Hangul composition, RTL joining, reading replay, duplicate symbols and bidirectional drills.

b84fe4f added private rank and sequence verification. Russian now has two independent review receipts with all actionable findings resolved.
