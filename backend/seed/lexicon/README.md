# Lexicon load files: NOT committed

The server lexicon (`lemmas`, `lemma_forms`, migration 0010) is loaded from files that
`ios/tools/build_frequency_resource.py` derives from a licensed frequency source (for French,
Lexique, CC BY-SA 4.0). Those files hold the rank list, which stays on the server
(pass-3 evening decision), and they are share-alike data: they are built in a scratch
folder and loaded straight into the database. They are never committed, and the
`.gitignore` here keeps any copy out of git.

    python3 -I ios/tools/build_frequency_resource.py --language fr --source "Lexique 4.15" \
        --lexique <scratch>/Lexique4.tsv --licence <scratch>/LICENSE.txt \
        [--book <scratch>/Lexique383.tsv] --flags-dir ios/tools/frequency-flags --out <scratch>/lexicon-fr-v1
    DATABASE_URL=… bash backend/tools/lexicon/load_lexicon.sh fr 1 <scratch>/lexicon-fr-v1

See `backend/tools/lexicon/README.md` for the whole procedure.
