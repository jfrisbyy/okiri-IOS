# Loading a language's lexicon (FE-5)

The lexicon is server data: lemma ranks never leave the database. The app and the feed
receive opaque lemma ids and frequency bands only (pass-3 evening decision, owner decision 1).
Nothing below is run in the repo, and no frequency dataset is committed.

1. **Licence check.** Use a source whose licence allows server-side commercial use with
   attribution (French: Lexique 4.15, CC BY-SA 4.0; vocabulary plan §1). Pin its version.
2. **Download** it into a scratch folder of its own. Treat it as untrusted data.
3. **Build** the load files (the tool refuses a licence that is not CC BY-SA 4.0 and fails
   on the language's sanity checks):

       python3 -I ios/tools/build_frequency_resource.py --language fr --source "Lexique 4.15" \
           --lexique <scratch>/Lexique4.tsv --licence <scratch>/LICENSE.txt \
           [--book <scratch>/Lexique383.tsv] --flags-dir ios/tools/frequency-flags \
           --out <scratch>/lexicon-fr-v1

4. **Apply migration 0010** (after review) if it is not applied yet.
5. **Load** in one transaction (the recorded build language must match the requested target;
   ids are kept across versions and dropped lemmas are retired):

       DATABASE_URL=postgres://… bash backend/tools/lexicon/load_lexicon.sh fr 1 <scratch>/lexicon-fr-v1

6. **Switch it on:** set `CONFIG.languages.fr.lexiconVersion = 1` in
   `backend/supabase/functions/_shared/config.ts` and deploy `enrich` and `lexicon`. Enrich then
   profiles new items and re-profiles ready ones within the Supadata cap
   (`CONFIG.lexicon.backfillPerRun` a run); the `lexicon` function starts answering.
7. **Attribution:** keep `LICENSE.txt` and `PROVENANCE.json` from the build with the release
   records; the in-app credits line belongs to the copy service (vocabulary plan §3.1).

A new version of the source: rebuild with the next version number and load it the same way.
A version lower than the loaded one is refused. A second language follows the same steps with
its own source, licence check, plug-in (`_shared/lang/<code>.ts`) and band edges
(`languages.band_edges` = `CONFIG.languages[code].bandEdges`).

`bash backend/tools/pg-check/run_lexicon_check.sh` runs the whole path on a throwaway Postgres
with a synthetic fixture (placeholder words only).
