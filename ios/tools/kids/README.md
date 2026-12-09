# Kids content build

Builds `ios/OkiriKids/Resources/KidsContent-fr.json` (decodes into `KidsContentPack`,
`ios/OkiriKids/Engine/KidsModels.swift`).

```
python3 -I ios/tools/kids/build_kids_content.py           # write the pack
python3 -I ios/tools/kids/build_kids_content.py --check   # fail if the pack is stale or invalid
```

**No French text is written here.** The script holds only choices: which entry, which emoji, which category and band.
Every French string is looked up by exact match in:

- `ios/Okiri/Resources/FoundationContent.json`: words come from skill items, teaching examples and probes, and
  sentences from the `ex` / `exEn` examples. The English gloss comes from the same entry. `accepted` holds the
  item's `blank` / `alts` plus the bare noun without its article.
- `rhymes-fr.json`: verbatim excerpts of the raw Wikisource wikitext (`index.php?title=<Page>&action=raw`, from the
  transcluded `Page:<File>.djvu/<n>`), with source URLs and the fetch date. The script re-derives each rhyme's lines
  from `raw.text` (de-hyphenation only) and fails if they differ from `lines`. To change a rhyme, re-fetch the page
  and copy it again; never type lines from memory. Only backlog items with an empty `sensitivity` list
  (`marketing/ideas/data/rhymes/fr.json`) are used. Rhyme `english` stays `null`, because we do not write our own
  translations.

Fox lines are English (the parent's interface language). They are scripted in the script, with 12 words at most.

The build fails on any of these: an English or French denylist hit (alcohol, violence, money, pain or illness,
romance, work), a duplicate id, picture or word, a word with no picture or source, sentence blocks that do not
rebuild the sentence, a sentence of more than 7 words, a rhyme keyWord that is not a pack word, or a missing activity
intro or sleep line. `ios/tools/kids_safety_lint.py` (K9) also lints the pack.
