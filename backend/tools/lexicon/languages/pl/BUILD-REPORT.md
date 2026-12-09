# pl frequency lexicon

**BUILT**. [V] 37,569 lemmas and 108,809 distinct form–lemma pairs at the recorded edition. The builder used the Python standard library and wrote four local artifacts.

[V] Count only the manually selected lexical readings for each orthographic segment in the NKJP 1M TEI morphology files. Split subtitle counts according to these observed form-specific readings; keep unobserved forms outside the assigned mass. No native analyser or third-party Python module is used.

[V] The 170,796,368-byte original archive contains 3,889 TEI morphology documents. The builder streamed 964,084 selected word tokens into the form/lemma counts. It read the disambiguated interpretation for each segment and ignored unused alternatives. FrequencyWords primary-token counts determine the published ranks; NKJP occurrence counts supply the relative readings.

[V] The primary supplied 237,307,833 tokens, of which 210,889,815 carry an admitted reading. Source-script exclusions have mass 0.

| Top ranked lemmas | Fraction of total primary tokens covered |
|---:|---:|
| 100 | 51.16% |
| 500 | 68.05% |
| 1,000 | 74.14% |
| 2,000 | 79.70% |
| 5,000 | 85.26% |

[V] Rank edges 500, 1,000, 2,000, 3,000, 5,000, 8,000, 12,000. Script histogram {'LATIN': 37569}.

[V] Top twenty for the function-word and register check: nie, być, to, się, on, w, ja, z, na, i, co, że, mieć, ten, ty, do, tak, o, móc, jak.

[I] NKJP supplies observed contextual readings. A form absent from that 1M-word sample may still be ordinary Polish. This does not generate every SGJP paradigm or apply manually forced teaching bands. [Curriculum frequency plan](https://github.com/jfrisbyy/okiri-IOS/blob/cd099a1da3b7ae549aa89448cc62e19ea8acbbcd/docs/curriculum/frequency/pl.md)

## Inputs and grants

| Input | SHA-256 | Source |
|---|---|---|
| frequencies | `8b69a097e502a32a42db6ca37a74781f66ddc4027fe5d66b6d98b6467abae3cf` | [data](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/pl/pl_full.txt) |
| frequency_declaration | `a92fcc50e27f7b2d5860ec1c1ce794dc4c892d945bfa4c8c3136cdfd213ee710` | [evidence](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md) |
| frequency_terms | `28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5` | [terms](https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt) |
| nkjp | `1ad87f5a653bf30c986bd791fa64d0b93989f8056887dbc28957596747ef953e` | [data](https://clip.ipipan.waw.pl/NationalCorpusOfPolish?action=AttachFile&do=get&target=NKJP-PodkorpusMilionowy-1.2.tar.gz) |
| nkjp_declaration | `fb71188177fed6108da1344ffa5f2f4223db1ba4758823f54ef8d9205e37e157` | [evidence](https://nkjp.pl/index.php?page=14&lang=1) |
| nkjp_terms | `57d33c705b7c53f0affabd5497b8f5863dbaca3f694406d814f8fadfcd4d82e1` | [terms](https://creativecommons.org/licenses/by/3.0/pl/legalcode.pl) |
| nkjp_unported_notice | `e6bc9e9c474700b708f568bac9e5a8a9bcb2b1dad53442f5ba449fcb848b8e76` | [notice](https://raw.githubusercontent.com/spdx/license-list-data/main/text/CC-BY-3.0.txt) |

[V] **CC-BY-SA-4.0**. Hermit Dave, FrequencyWords 2018 (OPUS OpenSubtitles 2018). “CC-by-sa-4.0 for content.” Attribute the source and changes; share adapted frequency database under CC BY-SA 4.0. [Declaration](https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md)

[V] **CC-BY-3.0-PL**. National Corpus of Polish (NKJP) consortium, manually annotated one-million-word subcorpus, edition 1.2. “Podkorpus dostępny jest na licencji CC BY 3.0 PL (Uznanie autorstwa 3.0 Polska).” Attribute NKJP and identify changes. The exact archive README names the Polish 3.0 port. Its English translation links to unported 3.0, also reproduced. The project overview describes 4.0. This build uses the explicit Polish-language grant attached to the archived edition. [Declaration](https://clip.ipipan.waw.pl/NationalCorpusOfPolish?action=AttachFile&do=get&target=NKJP-PodkorpusMilionowy-1.2.tar.gz)

[V] The official overview uses CC BY 4.0. The edition README in Polish identifies CC BY 3.0 PL. Its English wording names “CC BY 3.0 PL” but links to the unported text. The build retains the Polish grant and includes the English unported legal text. The SGJP BSD distribution is outside the C1 grant list and is excluded from this build. [NKJP project overview](https://nkjp.pl/index.php?page=14&lang=1)

## Reproduce

```sh
python3 -I backend/tools/lexicon/build_lexicon.py pl --out /tmp/lex-pl --dry-run
```
