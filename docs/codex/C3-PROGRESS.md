# C3 progress

- [x] 1. Open progress ledger.
- [x] 2. Design and specification mapping.
- [x] 3. Stream and validate the thirteen catalogue inputs.
- [x] 4. Classify per-edition rights and storefront restrictions.
- [x] 5. Reconcile abstract works while retaining distinct editions.
- [x] 6. Create versioned atoms from authorized local text.
- [x] 7. Compute source withdrawal plans through derivative lineage.
- [x] 8. Run all catalogues, capture counts and a reproducible 200-row sample.
- [x] 9. Write draft-only schema.
- [x] 10. Write final report.
- [x] 11. Reconcile checklist, validate allowed changes and publish.

## Decisions made

Use the catalogue snapshot as metadata. An item-level licence string and a publication/death calculation support triage. Rights assessment in a source catalogue cannot activate a released item. Preserve explicit source-item identities across work grouping.

## Next step

No unchecked implementation items. Preserve this final package receipt for the source and integration owners.

## Commit log

39e848d opened the ledger. 9d029e2 introduced the reader, rights, identity, atoms, withdrawal, CLI and initial tests. 5e6b2ae captured the full inventory and schema draft. The final checklist commit includes exact territory evidence, a manifest for each edition, stable work keys, a replayed sample and the final report. The branch history records each implementation checkpoint and exact object ID.

[V] Optional item 4 received a real-edition replay after network access became available. It fetched one rights-checked Royal Danish Library dataset member into scratch and verified 99 populated line atoms and the precise withdrawal plan. See RUN-REPORT.md for provenance, numeric conservation checks and the separate metadata-only baseline.
