# ar lexicon build

[V-doc] Curriculum source and requested morphology at the pinned revision. [Frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/d0240afd72cb5392cc55feb919c849fd847f1315/docs/curriculum/frequency/ar.md)

[V] Reviewed source declarations and digest pins on 2026-12-09. Edition **99bfbcb394b70e43d6f4ff21a9f61496808b3574**.

**BLOCKED.** [V] Pinned multi-dialect MASC transcript CSVs contain no approved Egyptian/MSA segment classification. The required dialect decision and compatible morphology have no archived input. Mixed Arabic cannot be labeled an Egyptian teaching lexicon. Inspected rows: {'dev': 19521, 'test': 18006, 'train': 875873}.

Reproduce the refusal with `python3 -I backend/tools/lexicon/build_lexicon.py ar --out /tmp/lex-ar --dry-run`. No lemma, frequency, script or coverage result is claimed. [V-doc] The curriculum requests separate Egyptian and MSA treatment. The adapter accepts approved analyses bound to each exact transcript digest.


## Inputs and grants

| Input | Type | SHA-256 | Edition |
|---|---|---|---|
| transcript_dev | data | `e8d5220c186686827d25657cb88fc247f8eac5da8d81ed83503b5479f77ddf50` | [source](https://huggingface.co/datasets/pain/MASC/resolve/99bfbcb394b70e43d6f4ff21a9f61496808b3574/transcript/dev/dev.csv) |
| transcript_test | data | `8a1d13a6f7d428387f546b0ca2ebf0ff14651f5a6df2906d202c10be63bcd67a` | [source](https://huggingface.co/datasets/pain/MASC/resolve/99bfbcb394b70e43d6f4ff21a9f61496808b3574/transcript/test/test.csv) |
| transcript_train | data | `dc843ac611b1b3aedf80b31fc424ad73644b6a2400a837264d5fdda8fda30067` | [source](https://huggingface.co/datasets/pain/MASC/resolve/99bfbcb394b70e43d6f4ff21a9f61496808b3574/transcript/train/train.csv) |
| masc_declaration | evidence | `94977b2cef12621fffb51da7efb59add7998fae176246c5f2509d528fef5fdcb` | [source](https://huggingface.co/datasets/pain/MASC/resolve/99bfbcb394b70e43d6f4ff21a9f61496808b3574/README.md) |
| masc_license | terms | `9ba9550ad48438d0836ddab3da480b3b69ffa0aac7b7878b5a0039e7ab429411` | [source](https://creativecommons.org/licenses/by/4.0/legalcode.txt) |

[V] **CC-BY-4.0** — MASC (Massive Arabic Speech Corpus), pain/MASC dataset authors, Hugging Face. Underlying channels and speaker rights require separate review for redistribution. “- cc-by-4.0” Attribute the authors and identify changes. Retain the same licence on adaptations when share-alike applies. [Declaration](https://huggingface.co/datasets/pain/MASC/resolve/99bfbcb394b70e43d6f4ff21a9f61496808b3574/README.md)

The manifest maps each grant to its individual data inputs and the terms included in the local output.
