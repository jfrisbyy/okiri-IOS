# Frequency analysis scripts

These are the scripts behind `docs/vocabulary-frequency-plan.md`. They take every input path as
an argument; see the top of each script. The datasets (Lexique 4.15, Lexique 3.83 and
FrequencyWords) are not committed. Download them into a scratch folder, treat them as
untrusted data, and run the scripts with `python3 -I`.

`analyse.py` builds the coverage curves and audits the app's vocabulary against the top-N
lemmas. Its arguments are, in order: Lexique 4, Lexique 3, FrequencyWords, the content JSON,
the taxonomy source, the models source, and an output directory.
