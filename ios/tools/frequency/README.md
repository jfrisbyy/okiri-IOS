# Frequency analysis scripts

These are the scripts behind `docs/vocabulary-frequency-plan.md`. They take every input path as
an argument; see the top of each script. The datasets (Lexique 4.15, Lexique 3.83 and
FrequencyWords) are not committed. Download them into a scratch folder, treat them as
untrusted data, and run the scripts with `python3 -I`.

`analyse.py` builds the coverage curves and audits the app's vocabulary against the top-N
lemmas. Its arguments are, in order: Lexique 4, Lexique 3, FrequencyWords, the content JSON,
the taxonomy source, the models source, and an output directory.

## The server lexicon (FE-5)

`../build_frequency_resource.py` turns a licensed source into the load files of the server
lexicon (`lemmas.tsv`, `forms.tsv`, provenance and licence), which
`backend/tools/lexicon/load_lexicon.sh` loads into the database (migration 0010). It applies
the Lexique 4.15 repair and the normalisations used by `analyse.py`, maps parts of speech onto
a universal tag set, reads the reviewed flag lists in `../frequency-flags/`, and fails on the
language's sanity checks. `../stamp_foundation_lemmas.py` stamps Okiri's own items with lemma
ids and bands through the `lexicon` Edge Function. Neither is run against real data in the repo;
see `backend/tools/lexicon/README.md`.

Tests (synthetic placeholder fixtures in `fixtures/`, no real data):

    python3 -I ios/tools/frequency/test_build_frequency_resource.py
    python3 -I ios/tools/frequency/test_stamp_foundation_lemmas.py
