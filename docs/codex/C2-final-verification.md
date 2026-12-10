# Foundation final verification

On the final fetch, the reviewed langs-a map source was d65d1db538c922bf5b8b442884b7d991dd9f7b46 and langs-b was cd099a1da3b7ae549aa89448cc62e19ea8acbbcd. All 930 machine-readable A1/A2 rows were compared in full against the earlier e88933bd/cd099a1d working pins and matched, including order, description, prerequisites and recognition markers. The complete A1 and A2 commands passed on these exact FoundationContent JSON files. The two columns show authored/required mapped skills for the named level. The regression suite covered the validator and the private frequency screen.

| Language | A1 full | A2 full | Total skills | Practice items | Probes | Pack SHA-256 |
|---|---:|---:|---:|---:|---:|---|
| es | 55/55 | 48/48 | 103 | 1030 | 309 | 89c29559bc52e3cdaa96e44346e5dae5e70953f43be879c877ea58f293582a8e |
| de | 55/55 | 47/47 | 102 | 1020 | 306 | 4ebae9a521f0fd04fe8d926457f32b577fb2a6f2ce702c856904c38a39cd4093 |
| it | 52/52 | 45/45 | 97 | 970 | 291 | 6929f0a1e32d7edfdd82ad598234515c7611870882644f387b9e57917809cb8b |
| pt-BR | 51/51 | 49/49 | 100 | 1000 | 300 | 5dd115792eca90667f5c68b4827873f469405e680cf633a261c7bef414b4fc91 |
| nl | 56/56 | 47/47 | 103 | 1030 | 309 | 501db671c2edeb92db64d6fdc1ff7aad059626ff917b0c74fc3bf79fc5dee484 |
| sv | 58/58 | 47/47 | 105 | 1050 | 315 | 45e8489f7df96761e43cf5d99e7d32b7e26cdcbfb4d3192ed501826513038e81 |
| pl | 61/61 | 46/46 | 107 | 1070 | 321 | d73ffbd52dcffe34b7e68a45f143e20d8ce84ed1129b98a7a5aa79b7e53d8dc5 |
| tr | 65/65 | 47/47 | 112 | 1120 | 336 | 7c7a8efe8efb1a5f97ecd645e248948021a7206571666c02a4ac7af94d5d463a |
| id | 55/55 | 46/46 | 101 | 1010 | 303 | 260f245618db3beda4002f545b181d45a0195fc6016ff0cc60922a9d83f1b930 |

## Frequency eligibility

The following [V-computed] counts join authored target examples to the private C1 inputs whose digests appear below. Each surface counts once per skill. A1 admits rank 1–1,000 and A2 rank 1–2,000, plus words a particular concept explicitly teaches. “Possible in band” sums all-known-readings-within and mixed cases. The mixed column isolates words with readings on both sides of the cutoff, requiring contextual disambiguation. Above-limit and unmatched values include taught targets, proper names, inflections, ambiguous readings and incidental vocabulary. Read the per-language resolution logs for which contexts were simplified or manually checked. Neither column is an error rate.

| Language | Unique skill × surface | Possible in band | All known readings within | Mixed readings | All known readings above limit | Unmatched |
|---|---:|---:|---:|---:|---:|---:|
| es | 3852 | 3432 | 3013 | 419 | 262 | 158 |
| de | 4045 | 3203 | 2952 | 251 | 464 | 378 |
| it | 4265 | 3595 | 3527 | 68 | 563 | 107 |
| pt-BR | 4162 | 3446 | 3256 | 190 | 372 | 344 |
| nl | 4395 | 3747 | 3533 | 214 | 387 | 261 |
| sv | 4446 | 3768 | 3442 | 326 | 617 | 61 |
| pl | 3817 | 3049 | 2495 | 554 | 631 | 137 |
| tr | 3502 | 2604 | 2465 | 139 | 300 | 598 |
| id | 4103 | 3372 | 3282 | 90 | 296 | 435 |

The exact reproducible command is `python3 -B content/foundation/tools/audit_frequency.py content/foundation/<language>.json <private-tables>`. Add `--cases <private-file>.tsv` to locate outstanding authored forms for contextual review. The screen examines the Swedish corrected POS mapping and the listed per-language table digests. The verified C1 branch containing the improved PL and IT source builds was c3899f8e5461f4815db8bd620e2f5190768e7d2d. Refer to package C1 for per-language source admission decisions. Some tables are engineering or provisional inputs. Automated screening does not examine mixed-language distractors or questions for corpus rank.

| Language | Private table version | lemmas.tsv SHA-256 | forms.tsv SHA-256 |
|---|---|---|---|
| es | es | ac883b3da3563aa69553876a08964158d2161c00a2540a6958c3d42cc759c336 | 0a02f921ad1c411e2e14dddcdfab65a2c1c2805edfd6f6d4e25794caacf100cf |
| de | de | 3fcf006a076c65978619a3751ec3c357de74d4a5c14302dd15a55b7d46b1854f | 63a9246b8bd585981d4f75749668a3247bae993c63ae66bf4789efcf7fb7c39a |
| it | it-v3 | 88c4029ca5713f4589009846be3ab58128633cac0515b2168cc9138c66e00a41 | dcd2beccc3cbbbbfa022bf8d5d0da53b9e85eb92b697254c97edab470ebfdc67 |
| pt-BR | pt-BR | af796c2560c5daab92efbd65038f80948b4136e962b48ee6f92ad328b596ec0b | c33d3b439c6880ce1ece6ed5e19396fa7c70b26978d719e15668bb7ec16b2c9b |
| nl | nl | 6b9ade4373c9475b7d6248eb0cc57eaf9a8351113cac4fde9fdd642802be587d | 6eee074df47fdfe490ae2e748fdc33620831cc7950f24f3f6d99cef519e04484 |
| sv | sv-v2 | 778e6396446ddf6598d87509fc8239553a8ba31b03350472bd4d776f2ccec2f8 | 32d29ab881b3c8268ad9d59ca8423393287ec007528c781fedfb4439a1d221e7 |
| pl | pl-v2 | 53ab54850651012823502a1c082e2cdf266f8b4c0120b3edbb3a2a8ea53d2c36 | 18ec7ea662465ab8dcad64a6db5f0435ca39e0f5ad600a45a7d11a9add74c3de |
| tr | tr | 87df4c92fa16f9e1eb05992abc505179f4f1591b4f99b2bb37804f02a7b05a3e | 576d722cc05173a2096e3cbb0fcbbeec849d8d70c8435d5e7197821e499ad287 |
| id | id | 45f4c607cbdfd03c21cb368d5b86e7aeda5474103c7c725cfa69b6204346138b | 3e4665fea6060c8d62d647d48a55a6c9ab7a3c33cb3522863fe5c16b8d7078b2 |

All packs remain candidate authoring assets; no production activation or runtime data change was requested. Spoken discrimination is not an outcome established by written stimuli. See C2-REPORT.md for the distinction between complete authoring and open full-band evidence.
