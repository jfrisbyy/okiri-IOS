# Lexicons

`ln.txt`, `fr.txt` and `en.txt` are word-frequency lists ("word<TAB>count") built with
`scripts/build_lexicon.py` from the **train** split transcripts of Google's FLEURS
(`ln_cd`, `fr_fr`, `en_us`), licensed CC-BY 4.0 (Conneau et al., 2022,
"FLEURS: Few-shot Learning Evaluation of Universal Representations of Speech").
Counts include FLEURS's repeated recordings of the same sentence.

They feed the code-switch text evidence (`okiri_speech/textlid.py`). None of the test-split
sentences used in the smoke run are in them. Replace or extend them with Okiri's own corrected
captions as the store grows.
