# Catalogue manifests (metadata only)

Status: being built, 8 December 2026. Design: `docs/content-library-spec.md`.

One JSONL file per collection. Metadata only: no full texts, images or audio. Every row is a
candidate; the ingest functions re-check every item (rights record, strict PD rule, per-item
licence) before anything is fetched in full.

Row: `{collection, id, url, language, title, creators [{name, role, died}], first_published,
licence, tier, strict_pd_pass (true|false|"unknown"), storefront_blocks [], formats
[text|audio|images], kids_suitable ("guess_yes"|"guess_no"|"unknown"), notes}`.

Files so far: `aozora_bunko.jsonl`, `project_gutenberg.jsonl`, `project_gutenberg_en.jsonl`.
Full counts, exact source URLs and regeneration steps follow when the build finishes.
