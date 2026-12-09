# C3 progress

- [x] 1. Open progress ledger.
- [x] 2. Design and specification mapping.
- [x] 3. Stream and validate the thirteen catalogue inputs.
- [x] 4. Classify per-edition rights and storefront restrictions.
- [x] 5. Reconcile abstract works while retaining distinct editions.
- [x] 6. Create versioned atoms from authorized local text.
- [x] 7. Compute source withdrawal plans through derivative lineage.
- [ ] 8. Run all catalogues, capture counts and a reproducible 200-row sample.
- [ ] 9. Write draft-only schema.
- [ ] 10. Write final report.
- [ ] 11. Reconcile checklist, validate allowed changes and publish.

## Decisions made

Use the catalogue snapshot as metadata. An item-level licence string and a publication/death calculation support triage. Rights assessment in a source catalogue cannot activate a released item. Preserve explicit source-item identities across work grouping.

## Next step

Complete full-run comparison, SQL draft and final receipt.

## Commit log

39e848d opened the ledger. The branch history records each implementation checkpoint and exact object ID.
