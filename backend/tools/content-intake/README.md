# French Personal beta content intake

**The three candidates are ready for editorial inspection. They add zero verified items to the configured Personal feed** for ordinary play or read, caption display, contextual annotation or exact return. The French catalogue has 4,575 distinct edition records. Current deployed eligibility is unknown. The December 8 deployment record reported 15 A1 and 12 A2 starter videos ready at that point. It lacks the item-level evidence to establish today's counts. [French inventory, scoped counts and historical evidence](inventory/README.md)

## Open these references

| Candidate | What an editor can inspect now | First action |
| --- | --- | --- |
| French **Qu’est-ce que tu fais ?**, story 7292, edition fr/0008 | Hélène’s translation, page 2, and the nine credited illustrations. The page names Monique Bournot-Trites as narrator. A playable archive comparison names Alexandra Danahy. The comparison’s page 2 measures 2.688 s. | Read the French page and record whether its language suits a beginner. Ask Contes en français to identify and license the exact Monique recording, then compare its page 2 audio to the printed line. [Pinned page](https://github.com/global-asp/storybooks-french/blob/82fa3996b32b57aeca92499dbe63f8a2a9b876ef/stories/fr/0008/index.html#L112-L128) · [Separate Canada audio comparison](https://gitlab.com/global-asp/gsn-audio/-/raw/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/fr/0008/mp3/02.mp3) · [French evidence](editions/fr-0008.json) |
| Amharic **ምን እየሰራህ ነው?**, story 7292, edition am/0008 | Mezemir Girma’s translation and page 2 with its exact Ethiopic text. The edition names Abenezer Chane as narrator. The referenced recording’s duration and rights remain unknown. | Have the Amharic reviewer inspect page 2 in this edition. Request the credited recording and its terms from the publisher before checking pronunciation, timing or transcript alignment. [Pinned page](https://github.com/global-asp/storybooks-african-languages/blob/11be00e351ba7085a238185d25c9aab5be2c9832/stories/am/0008/index.html#L98-L116) · [Amharic evidence](editions/am-0008.json) |
| French video **Du blé au pain**, C’est pas sorcier | A pinned third-party episode listing identifies YouTube ID `gdajFlDZ3B4` and lists 26 minutes. The watch page and oEmbed were inaccessible from this runner. The inspection link opens at 00:30. | Verify the uploader and per-video audience flag at the publisher. Watch 00:30–00:45 to determine spoken language, pace, credits and a useful cue. Record regional playback and the actual asset and caption terms before proposing any use. [Viewing reference](https://www.youtube.com/watch?v=gdajFlDZ3B4&t=30s) · [Pinned listing](https://github.com/w3cdotorg/c-est-pas-sorcier-tube/blob/716d404a3154af80205e606f8c4ea121dfa5b526/episodes.json#L1119-L1126) · [Video evidence](video/fr-gdajFlDZ3B4.json) |

The two translations share an original by Nina Orange and illustrations by Wiehan de Jager. Each edition has its own revision, credit line and audio identity. Both publisher pages label the story Level 1. This resolves publisher difficulty for one of the 29 French storybook records. The other 28 French storybook rows still lack a verified level in this intake. CEFR, Okiri beginner suitability, region and audience still need an editorial decision. The Amharic packet contributes evidence for that edition alone. [Original story](https://africanstorybook.org/reader.php?id=7292) · [Edition and asset evidence](editions/README.md)

## Decisions for editorial review

| Intended use | First evidence to resolve | Decision to record privately |
| --- | --- | --- |
| Ordinary reading | Both story translations have edition-specific text and attribution. Personal lacks an approved deliverable and a ready feed row. | Is this edition suitable for the intended beginner audience and region as a standalone reading? Specify target variety, scope, credit and decision reference. |
| Ordinary playback | Both stories lack a verified recording from the named narrator. Video uploader, metadata, playback and per-video audience status are unverified. | Which exact licensed asset may play, in which regions and for which audience? Verify duration and identity against the recording. |
| Captions or starter excerpt | The printed story page and video inspection link provide starting locations. Each needs a reviewed cue on verified media and the applicable display or excerpt permission. | Does the cue match what is spoken throughout the proposed window? Mark start/end, source language and exact revision. Decide caption display and excerpt separately. |
| Contextual annotation | Each candidate lacks a permitted annotation on a reviewed cue. | Which exact span has the intended sense here, and which reviewed examples apply? Record UTF-16 boundaries, sense and example IDs, edition, audience and use grant. |
| Exact return | Each candidate lacks a permitted return locator bound to a verified asset and cue. | May the learner reopen this asset, window and cue later? Record scope, region, expiry and the withdrawal decision reference. |

The review JSON uses the S06 `items[].media.evidence` and `cues` field names. Omitted or null inputs document unresolved fields. All three rows have pending review and empty use grants. The runtime’s first refusal is `unreviewed` for all five uses, including excerpt. The importer requires local checksummed playable bytes, references and an approved revision. **Zero candidate records met the dry-run requirements.** The complete synthetic French control separately passed the existing dry-run. A future reviewer can run `python3 -B backend/tools/target-pack/import_pack.py dry-run /path/to/complete-pack` once an owner supplies the reviewed manifest and referenced files. Keep private decisions and correspondence in the editorial system. [Importer and rights contract](../target-pack/README.md)

## Reproduce the receipt

Linux x86_64, Node 24.22.3 and Python 3.12.14. Run from the repository root with the S06 commit available locally. The inventory and feed replays work offline. They write no catalogue, registry or deployment state.

```sh
node --disable-warning=MODULE_TYPELESS_PACKAGE_JSON backend/tools/content-intake/inventory/french.mjs | diff -u backend/tools/content-intake/inventory/french.snapshot.json -
node --experimental-strip-types --no-warnings backend/tools/content-intake/replay/french.mjs
node --experimental-strip-types --no-warnings backend/tools/content-intake/check-review.mjs
python3 -B backend/tools/target-pack/import_pack.py dry-run backend/tools/target-pack/fixtures/fr-v1
```

| Check | Observed result |
| --- | --- |
| Count the catalogue by collection and edition ID | 4,222 French Gutenberg texts, 324 LibriVox recordings, 29 Global Storybooks editions. The storybook file has 326 rows across languages, including 29 Amharic. |
| Trace other learner paths | Nine French Read Library pieces when reading is unlocked, three in the Foundation bridge including one A1 dialogue. Eight sample news articles in the unconfigured build and zero curated Watch entries. |
| Replay a French A1 Personal request in France | The actual feed handler returned HTTP 200 and zero items from five empty local database ports for both starter and ordinary requests. A positive control nominated one A1 short through two sources and produced one card. Inventory access and scorer accuracy in production require a timestamped, read-only export from the feed owner. |
| Apply the real per-use evaluator to each candidate | Fifteen refusals for pending review and zero starter excerpts. Zero before and zero after for each of the four requested Personal capabilities in the checked-in supply. |
| Dry-run the complete synthetic French control | Importer returned `{"contentVersion":1,"language":"fr","status":"valid"}`. The synthetic item contributes zero to learner supply. |

All three producer pins were fetched by branch name and checked for ancestry. The intake branch starts from S06. S05 and S07 were inspected at their pinned objects. [S06 importer and active registry](https://github.com/jfrisbyy/okiri-IOS/commit/0d19055578be35a8f4bad5be8c12d103cec221ca) · [S05 script acceptance](https://github.com/jfrisbyy/okiri-IOS/commit/61cef413c5cb423ccaf7eb26cc9d5b26caecd858) · [S07 reader and return](https://github.com/jfrisbyy/okiri-IOS/commit/dd7c0c3d14d964b1d8ca7baa065537e68332122f) · [Independent replay and consumer trace](replay/README.md)

Two workers also ran the existing S06 media regression. It activates synthetic fixtures in disposable SQLite stores and removes them on exit. The four receipt commands above require no activation. The candidate records and checked-in registry received no activation, and production received no deployment.
