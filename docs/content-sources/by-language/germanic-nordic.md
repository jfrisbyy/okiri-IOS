# Germanic, Nordic and Hungarian: what each culture offers, and what Okiri may use

Status: research only, 8 December 2026. Nothing is built, deployed or committed. Part of the
per-language survey decided on 8 December (`redesign-pass3-notes.md`, "every language used to the
fullest"). Languages: German, Dutch, English (as a target for non-native speakers), Swedish,
Norwegian (Bokmål), Danish, Finnish, Afrikaans, Hungarian.

Evidence tags as elsewhere in `docs/`:

- **[V]**: read or measured today at the source named (URL given, or a measurement listed in §11);
- **[V-doc]**: taken from another Okiri document (named);
- **[I]**: inferred, unverified, from a search snippet or secondary source, or my reading of terms.

**Not legal advice.** Every "usable" is a reading of published terms for a lawyer to check.

**What this builds on (not repeated here):** `beyond-youtube.md` (LibriVox counts per language,
Pepper&Carrot coverage, Global Voices sites, Lingua Libre counts, tagesschau CC videos, the
broadcaster-player verdicts: ZDF, ARD and the rest are non-commercial), `podcasts-radio.md` (feeds
per language; broadcaster RSS terms; DW, SR Klartext, Yle Selkouutiset, NRK), `open-archives.md`
(VOA, Europeana), the readiness briefs `docs/languages/nl.md`, `sv.md`, `nb.md`, `da.md`, `fi.md`,
`af.md`, `hu.md` (§3 of each lists YouTube channels, broadcasters, news outlets and music artists;
not repeated here; there is no German or English brief, so those two get fuller tables),
`read-and-library-spec.md` §6 (tiers A/B/C/X and the strict public-domain rule: every creator in
the edition died **1955 or earlier** and the work was first published **1930 or earlier**, in 2026)
and `okiri-kids-spec.md` (main Okiri rejects `madeForKids` videos; Okiri Kids admits only them, from
an owner-approved allowlist).

**"Use" column:** *embed* = official YouTube upload through the existing player (seed channel;
every video still passes the per-video checks); *self-host* = `ok:` item on R2; *rewrite* =
levelled versions allowed (Tier A/B); *excerpt* = verbatim only (Tier C); *partnership* = outreach
list, not the build list. **Kids** = Okiri Kids only (made-for-kids videos are rejected by the main
app). **Priority:** P1 now, P2 later, OUT = outreach.

**YouTube figures** are read today from each channel's own page header (subscribers, videos) by a
script (§11); YouTube rounds them. "Official" means the channel presents itself as the rights
holder's; confirm on the rights holder's site before allowlisting [I].

---

## Group-wide traps (read before building any catalogue below)

1. **Modernised editions are not public domain.** The PD originals of Asbjørnsen & Moe (1840s
   Dano-Norwegian), H.C. Andersen (1830s Danish spelling), the Kalevala and old Afrikaans are hard
   for learners. The modern-spelling editions people actually read were made by editors who are
   alive or recently dead (`read-and-library-spec.md` §6.3, "modern editions"). Example: the Royal
   Danish Library's Andersen texts include a **1990 critical edition** whose publisher holds the
   copyright [I: KB page seen as a search result]. **Workaround:** start from the PD first edition,
   and let Okiri write its own modern-spelling level versions (Tier A allows rewrites). This is the
   single most important build decision for Norwegian, Danish and Afrikaans.
2. **National text portals restrict reuse even for PD texts.** MEK (Hungary): "only for personal,
   non-commercial use … without alteration" [V]. Bokselskap (Norway): private, non-commercial use
   free, "All annen bruk skal avtales skriftlig" [V]. DBNL (Dutch) restricts its copyrighted
   holdings and needs KB permission for bulk download, **but its public-domain collection is free
   "voor elk doel"** [V]. Litteraturbanken (Swedish) and Projekt Runeberg (Nordic) state no reuse
   licence on their pages [V: pages read, nothing found]. **Rule:** take the text from Gutenberg,
   Wikisource or DBNL-PD; treat portal-only editions as Tier X until a written yes.
3. **The 1955/1930 rule bites on favourites.** Fail today: Astrid Lindgren, Tove Jansson
   (Moomins), Annie M.G. Schmidt (d. 1995 [V]), Dick Bruna (Miffy), Erich Kästner, Alf Prøysen,
   Thorbjørn Egner, Fekete István (Vuk), A.A. Milne (d. 1956: Pooh passes the rule on 1 Jan 2027)
   [I], J.H. Pierneef's illustrations in Totius's *Trekkerswee* (d. 1957) [I], e.o.plauen's *Vater
   und Sohn* (author d. 1944 but published 1934–37, fails the US cut-off) [I]. Pass: Grimm, Busch
   (d. 1908 [V]), Hoffmann, Andersen, Lagerlöf (d. 1940 [V]), Elsa Beskow (d. 1953 [V]; pre-1930
   books only), John Bauer (d. 1918 [V]), Kittelsen (d. 1914 [V]), Topelius (d. 1898 [V]),
   Benedek Elek (d. 1929 [V]), Arany (d. 1882 [V]), Langenhoven (d. 1932 [V]), Eugène Marais
   (d. 1936 [I]).
4. **Public broadcasters' players are non-commercial** (ZDF, ARD [V-doc]); SVT, NRK, DR, Yle, NPO,
   VRT, MTVA, SABC are assumed the same [I]. Their **official YouTube uploads** are the usable route
   (embed), plus a partnership email for their easy-language news.

---

## 1. German

### 1.1 Culture-first picks

- **Märchen and Kinderreime.** Grimm, Bechstein, Hauff (all PD); *Struwwelpeter* (Hoffmann, 1845)
  and *Max und Moritz* (Busch, 1865), the ancestor of the comic strip: PD with PD pictures, a ready
  **comic card** [I]. Kinderlieder (*Alle meine Entchen*, *Hänschen klein*, *Kommt ein Vogel
  geflogen*) are traditional; source the text from *Des Knaben Wunderhorn* or a 19th-century
  songbook on Wikisource, perform it ourselves (Rhymes & tales). Three Grimm tales are already
  candidates in `marketing/ideas/data/rhymes/de.json` [V].
- **Hörbuch culture.** Germany listens: LibriVox German is the second-largest language (878 books
  [V-doc]) and pairs with Gutenberg (2,483 German texts [V]) for read-along: Kafka (d. 1924;
  *Die Verwandlung*), Fontane, Storm, Heine, Rilke, Karl May (d. 1912).
- **Explainer TV.** *Die Sendung mit der Maus*, Terra X, logo! and tagesschau are national
  institutions; tagesschau's ~126 CC BY-SA explainers are the only self-hostable broadcaster video
  in the whole survey [V-doc].
- **Three countries.** Austria (ORF) and Switzerland (SRF) give accent variety; tag by country.
- Fails the rule (embed or skip): Kästner, Ende, Preußler, *Die drei ???*, *Benjamin Blümchen*.

### 1.2 Sources

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | Project Gutenberg (gutendex API) | PD (strip PG header) | Yes | 2,483 [V] | rewrite | adult, kids | S | P1 |
| Books | de.wikisource.org | PD texts, CC BY-SA transcriptions | Yes (B for edits) | 19,133 works, 58,362 articles [V] | rewrite | both | S | P1 |
| Books | Deutsches Textarchiv | XML CC BY-SA 4.0; **plain text "ohne jegliche Einschränkungen"**; scans non-commercial [V] | Yes (plain text) | ~1600–1900 canon [I] | rewrite | adult | M | P2 |
| Books | Projekt Gutenberg-DE (Spiegel), Zeno.org | Bot-walled / 503 today; terms unread [V]; Gutenberg-DE known to restrict reuse [I] | No (X) | — | avoid | — | — | — |
| Audiobooks | LibriVox | PD, "even to sell them" [V-doc] | Yes | 878 books [V-doc] | self-host, read-along | both | M | P1 |
| Comics | *Max und Moritz*, *Struwwelpeter* (Wikisource / Commons scans) | PD [I] | Yes | 2 classics, ~15 episodes [I] | comic card | kids | S | P1 |
| Comics | Pepper&Carrot (de 100%) | CC BY 4.0 + "AI derivation prohibited" [V-doc] | Tier C | ~40 episodes [V-doc] | excerpt | both | M | P2 |
| Tales & rhymes | Grimm, Bechstein, Hauff; Kinderlieder | PD | Yes | hundreds [I] | Rhymes & tales | both | S | P1 |
| Video (CC) | tagesschau "Kurzerklärt"; Terra X CC clips | CC BY-SA 4.0 [V-doc]; Terra X CC BY / BY-SA [I-doc] | Yes (B) | ~126 [V-doc]; "a good 100"+ [I-doc] | self-host | adult | M | P1 |
| Video | tagesschau `@tagesschau` | YouTube embed | Yes | 2.29M subs, 38K videos [V] | embed | adult | S | P1 |
| Video | Terra X History `@TerraXHistory` | embed | Yes | 1.44M, 907 videos [V] | embed | adult | S | P1 |
| Video | Easy German `@EasyGerman` | embed; podcast has VTT transcripts [V-doc] | Yes (embed) | 3.41M, 1.7K videos [V] | embed; creator programme | adult | S | P1 / OUT |
| Video | Deutsch lernen mit der DW `@dwlearngerman` | embed; DW content terms unknown [V-doc] | embed only | channel exists [V] | embed | adult | S | P1 |
| Kids | Die Maus `@DieMaus` (WDR), KiKA `@KiKA`, logo! `@logo` (ZDF kids news) | embed | Yes | channels exist [V] | embed | kids | S | P2 |
| News | tagesschau.de, Deutschlandfunk, Spiegel, Zeit, SZ, FAZ, DW, ORF (AT), SRF and NZZ (CH) | seeds for the auto-vetted agent; facts-only rewrite | facts only | — | rewrite | adult | — | P1 |
| Easy news | nachrichtenleicht (Deutschlandfunk), DW Top-Thema / Langsam gesprochene Nachrichten, ORF "einfach" | Deutschlandfunk unreachable today [V]; DW terms not found [V-doc]; ORF page seen in search [I] | Licence | daily/weekly [V-doc] | partnership | adult | — | OUT |
| Podcasts | Easy German, DW LGN, tagesschau in 100 Sekunden, SBS German | licence needed [V-doc] | No | — | partnership | adult | — | OUT |
| Other | Lingua Libre (26,364 recordings), Global Voices German | CC BY-SA / CC BY [V-doc] | Yes | as stated | word audio; discover | adult | S | P1 |

### 1.3 Gaps and workaround

Almost none in volume. The gap is **modern written fiction** (all in copyright) and **easy news
with audio** (licence). Workaround: Okiri's levelled news plus the tagesschau CC explainers for
B1–B2; *Max und Moritz* and Grimm for A2 story and comic cards; Kafka and Fontane excerpts for the
Read section.

### 1.4 Top 5 actions (German)

1. LibriVox × Gutenberg read-along, German second after French (878 audiobooks).
2. tagesschau CC explainers as `ok:` clips once the media worker exists.
3. *Max und Moritz* and *Struwwelpeter* as the first PD comic cards (public-domain art, no AI).
4. Seed the embed list: tagesschau, Terra X History, Easy German, DW, Die Maus (Kids).
5. One outreach email covering nachrichtenleicht and DW Learn German (easy news with audio).

---

## 2. Dutch

### 2.1 Culture-first picks

- **Sinterklaas** (5 December) and the *Sinterklaasjournaal* (NTR channel `@NTRSinterklaas`
  exists [V]), Koningsdag, Elfstedentocht: seasonal feed spikes. Traditional Sinterklaas songs
  (*Sinterklaas kapoentje*) and rhymes (*Altijd is Kortjakje ziek*, *In de maneschijn*) are PD;
  source the text from DBNL-PD or Wikisource.
- **DBNL's public-domain collection is the Dutch Aozora Bunko:** 7,447 titles, 1,394 rows tagged
  *jeugdliteratuur*, XML and .txt, metadata CSV, "Iedereen mag ze dus voor elk doel gebruiken" [V].
  Multatuli (*Max Havelaar*), Hildebrand (*Camera Obscura*), Hendrik Conscience (*De Leeuw van
  Vlaanderen*, Flemish), Couperus, Gezelle poems.
- **Kids TV culture:** *Jeugdjournaal*, *Het Klokhuis*, *nijntje* (Miffy; copyrighted, embed only),
  Studio 100 (Kabouter Plop, Bumba; Flemish). Annie M.G. Schmidt (*Jip en Janneke*) fails the rule.
- **Belgian comics** (Suske en Wiske, Kuifje) are all in copyright; Pepper&Carrot is the open comic.
- **NL and BE:** tag by country (the readiness brief does).

### 2.2 Sources (channels and news outlets: `docs/languages/nl.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | DBNL public-domain collection (`/extern/titels_pd.php` CSV) | "voor elk doel" [V] | Yes | 7,447 titles; 2,465 poetry, 1,394 youth rows [V] | rewrite | both | M | P1 |
| Books | Project Gutenberg; nl.wikisource | PD | Yes | 1,127 [V]; 22,497 articles [V] | rewrite | both | S | P1 |
| Audiobooks | LibriVox | PD | Yes | 214 books [V-doc] | read-along | both | M | P1 |
| Comics | Pepper&Carrot (nl 100%) | Tier C [V-doc] | excerpt | ~40 [V-doc] | excerpt | both | M | P2 |
| Tales & rhymes | Sinterklaas songs, kinderrijmen, Dutch fairy tales (DBNL-PD youth rows) | PD | Yes | 1,394 youth rows [V] | Rhymes & tales | kids | S | P1 |
| Video | Easy Dutch `@EasyDutch` | embed | Yes | 101K subs, 256 videos [V] | embed; creator programme | adult | S | P1 |
| Video | NOS Jeugdjournaal `@jeugdjournaal`; Het Klokhuis `@HetKlokhuis` | embed | Yes | 980K / 18K videos; 304K / 5K videos [V] | embed (A2–B1 explainers) | both | S | P1 |
| Easy news | NOS Journaal in Makkelijke Taal (YouTube); Wablieft (BE) | embed; Wablieft site terms unread | embed | 74.8K subs [V-doc] | embed / partnership | adult | S | P1 / OUT |
| Kids | nijntje `@nijntje`; Studio100 KIDS `@Studio100KIDS`; KETNET `@Ketnet`; NPO Zapp `@npozapp` | embed | Yes | 329K / 1.4K; 468K / 1.8K; exists; exists [V] | embed | kids | S | P2 |
| News | NOS, VRT NWS, NRC, Volkskrant, nu.nl, De Standaard, RTL Nieuws, HLN | seeds [V-doc nl.md] | facts only | — | rewrite | adult | — | P1 |
| Podcasts | NOS Met het Oog op Morgen, Echt Gebeurd, Easy Dutch | licence [V-doc] | No | — | partnership | adult | — | OUT |
| Other | Europeana open video (mostly Dutch, old) [V-doc]; Global Voices Dutch; Lingua Libre 1,841 | per item / CC BY / CC BY-SA | Yes | as stated | self-host (vetted) | adult | M | P2 |

### 2.3 Gaps and workaround

Strong on old texts and kids TV; weak on **modern open fiction** and **pronunciation audio**
(Lingua Libre only 1,841). Workaround: DBNL-PD youth books rewritten at A1–B1 with Okiri TTS, and
Okiri word audio; Easy Dutch as the real-speech bridge.

### 2.4 Top 5 actions (Dutch)

1. Ingest the DBNL-PD CSV, filter `jeugdliteratuur` and `proza`, run the 1955/1930 rule per row.
2. LibriVox × Gutenberg/DBNL read-along (214 audiobooks).
3. A Sinterklaas Rhymes & tales batch for next November (songs are PD; the *Journaal* is embed-only).
4. Seed Easy Dutch, Jeugdjournaal, Klokhuis and NOS Makkelijke Taal (main app) and nijntje,
   Studio 100 (Kids).
5. Outreach: Wablieft and NOS (easy-language text with audio).

---

## 3. English (as a target for non-native speakers)

### 3.1 Culture-first picks

- **Global English, not one country:** US, UK, Australian, Irish, Indian, Nigerian and South
  African voices; tag accent. Learners come from Spanish, Portuguese, Hindi, Arabic and others, so
  **reverse videos run the other way too** (their native viral clips with English subtitles).
- **The biggest PD library on earth:** Gutenberg 63,390 English texts [V], LibriVox 19,702
  audiobooks [V-doc], **Standard Ebooks** (CC0 for its own work, ~1,550 carefully modernised
  ebooks, OPDS feed and bulk downloads) [V]. Its modern typography and spelling make it the best
  base for level rewrites.
- **Kids' classics that pass:** Mother Goose, Aesop, Beatrix Potter (d. 1943) [I], *Alice*,
  *The Wizard of Oz*, Kipling's *Just So Stories*, Sherlock Holmes (Doyle d. 1930). Comics: *Little
  Nemo* (McCay d. 1934) and pre-1930 *Krazy Kat* [I]. **Fail:** Pooh (until 1 Jan 2027),
  golden-age comics from Digital Comic Museum (published after 1930; US non-renewal status needs
  the lawyer) [I].
- **Learner-made English is abundant and public domain:** VOA Learning English (8,364 videos,
  levelled) [V-doc `open-archives.md`].

### 3.2 Sources

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | Standard Ebooks (standardebooks.org) | CC0 dedication of its own work [V] | Yes | ~1,550 [V: 130 pages × 12] | rewrite | both | S | P1 |
| Books | Project Gutenberg; en.wikisource | PD | Yes | 63,390 [V]; 1.14M articles [V] | rewrite | both | S | P1 |
| Reference | Simple English Wikipedia | CC BY-SA | Yes (B) | 286,868 articles [V] | discover at A2–B1 | both | S | P2 |
| Audiobooks | LibriVox | PD | Yes | 19,702 [V-doc] | read-along | both | M | P1 |
| Comics | *Little Nemo*, pre-1930 *Krazy Kat* (Commons scans); Pepper&Carrot (en 100%) | PD [I]; Tier C | Yes / excerpt | hundreds of strips [I] | comic card | both | M | P2 |
| Tales & rhymes | Mother Goose, Aesop, Andersen and Grimm in PD translations | PD (check translator) | Yes | hundreds [I] | Rhymes & tales | kids | S | P1 |
| Video (PD) | VOA Learning English (site + `@VOALearningEnglish`) | PD own material [V-doc] | Yes | 8,364 videos [V-doc]; 3.09M subs, 6.5K videos [V] | self-host + embed | adult | M | P1 |
| Video | BBC Learning English `@BBCLearningEnglish` | embed; content licence for rewrite [V-doc] | embed | exists [V] | embed | adult | S | P1 |
| Kids | Sesame Street, Peppa Pig, Bluey, Super Simple Songs official channels | embed | Yes | 30.5M / 4.1K; 45.2M / 5.9K; 15.1M / 1.8K; 47.4M / 909 [V] | embed | kids | S | P2 |
| Kids | Hungarian Folk Tales `@hungarianfolktales` (English dubs of *Magyar népmesék*) | embed | Yes | channel exists [V] | embed | kids | S | P2 |
| Storybooks | African Storybook, StoryWeaver, Book Dash, Global Storybooks (English) | CC BY per story [V-doc]; Book Dash CC BY 4.0 [V] | Yes | thousands [I] | story card | kids | M | P1 |
| News | AP, Reuters, BBC News, The Guardian, NPR, ABC (AU), CBC, RTÉ, The Hindu, Premium Times (NG) | seeds; facts only | facts only | — | rewrite | adult | — | P1 |
| News (CC) | Global Voices English | CC BY [V-doc] | Yes | daily [I] | show + rewrite | adult | S | P1 |
| Podcasts | VOA Learning English archive feeds | PD [V-doc] | Yes | ~250 episodes per feed [V-doc] | self-host | adult | M | P1 |
| Other | Lingua Libre English | CC per file | Yes | 111,735 [V-doc] | word audio | — | S | P1 |

Not usable: TED, Khan Academy (NC/ND) [V-doc]; News in Levels and Breaking News English
(all rights reserved) [I].

### 3.3 Gaps and workaround

No volume gap. The gap is **level**: most native media is B2+. Workaround: VOA Learning English
(A2–B1, PD), Standard Ebooks rewrites, storybooks for A1, and Okiri's levelled news.

### 3.4 Top 5 actions (English)

1. VOA Learning English pilot (already planned in `open-archives.md`).
2. Standard Ebooks (CC0) as the Read section's English base; Gutenberg for the long tail.
3. LibriVox read-along for the 200 most-read PD titles.
4. Accent-tagged embed seeds across six countries; Kids seeds (Sesame Street, Bluey, Peppa).
5. Global Voices English as shown-and-levelled CC news.

---

## 4. Swedish

### 4.1 Culture-first picks

- **Picture-book heritage that is now free:** Elsa Beskow (d. 1953 [V]; *Peter i Blåbärsskogen*
  1901, *Pelles nya kläder* 1912, *Tant Grön, tant Brun och tant Gredelin* 1918 [V]; *Tomtebobarnen*
  1910 [I]).
  Text and pictures pass the rule: **the best PD picture books in the group**. John Bauer's troll
  paintings (d. 1918 [V]) for *Bland tomtar och troll* visuals.
- **Selma Lagerlöf** (d. 1940 [V]): *Nils Holgerssons underbara resa* (1906–07), written as a
  geography reader for children: ideal for levelled chapters.
- **Visor and Bellman**, Strindberg (d. 1912), Fröding; Lucia and midsommar songs (traditional).
- **Easy Swedish is a national institution:** 8 Sidor (published by the government agency MTM)
  [V], SR Klartext [V-doc], UR (education broadcaster).
- In copyright (embed or skip): Astrid Lindgren, Gunilla Bergström (*Alfons Åberg*), Sven Nordqvist.

### 4.2 Sources (channels and news outlets: `docs/languages/sv.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | sv.wikisource | PD / CC BY-SA | Yes | 32,875 articles [V] | rewrite | both | S | P1 |
| Books | Project Gutenberg | PD | Yes | 257 [V] | rewrite | both | S | P1 |
| Books | Litteraturbanken; Projekt Runeberg | no reuse licence stated [V]; possible database right [I] | Unknown (X) | large [I] | partnership | — | — | OUT |
| Picture books | Elsa Beskow (Commons / Wikisource scans) | PD [V dates] | Yes | ~10 pre-1930 books [I] | story card, rewrite | kids | M | P1 |
| Audiobooks | LibriVox | PD | Yes | 14 [V-doc] | read-along | both | S | P2 |
| Comics | Pepper&Carrot (sv 59%) | Tier C | excerpt | partial [V-doc] | excerpt | both | — | P2 |
| Tales & rhymes | Swedish folk tales, Bauer annuals, *Små grodorna*, Lucia songs | PD (check each) | Yes | dozens [I] | Rhymes & tales | kids | S | P1 |
| Video | SVT `@svt`; SVT Barn `@svtbarn` | embed | Yes | 135K / 3.7K; 158K / 3.9K [V] | embed | adult; kids | S | P1 |
| Easy news | 8 Sidor `@8sidor` and 8sidor.se | embed; site "Copyright © 2026 8 Sidor", no reuse terms [V] | embed; text licence | 3.91K subs, 108 videos [V]; weekly paper [V] | embed + partnership | adult | S | P1 / OUT |
| Easy news | SR Klartext | web only since 2021 [V-doc] | Licence | daily [V-doc] | partnership | adult | — | OUT |
| Learner | Lätt Svenska `@lattsvenska` | embed | Yes | exists [V] | embed; creator programme | adult | S | P1 |
| News | SVT Nyheter, SR Ekot, DN, SvD, Expressen, Aftonbladet, GP, Svenska Yle (FI) | seeds [I] | facts only | — | rewrite | adult | — | P1 |
| Other | Global Voices Swedish; Lingua Libre 9,797 | CC BY; CC per file [V-doc] | Yes | as stated | discover; word audio | adult | S | P2 |

### 4.3 Gaps and workaround

Few PD audiobooks (14) and no clear text-portal licence. Workaround: Beskow and Lagerlöf from
Wikisource or Gutenberg with Okiri TTS; 8 Sidor as embed now, text by agreement.

### 4.4 Top 5 actions (Swedish)

1. Beskow picture books as the first Swedish story cards (PD art and text).
2. *Nils Holgersson* as a levelled serial in the Read section.
3. Embed 8 Sidor, SVT, Lätt Svenska; SVT Barn for Kids.
4. Outreach to MTM (8 Sidor text and audio) and SR (Klartext).
5. Ask Litteraturbanken and Runeberg for written reuse terms (a large Swedish catalogue).

---

## 5. Norwegian (Bokmål)

### 5.1 Culture-first picks

- **Asbjørnsen & Moe's *Norske folkeeventyr*** (trolls, Askeladden, *De tre bukkene Bruse*) with
  **Kittelsen's** troll pictures (d. 1914 [V]): the national canon, PD. The originals are
  Dano-Norwegian (trap 1): Okiri writes its own Bokmål level versions from the PD text.
- **Ibsen** (PD; plays in Dano-Norwegian; short scenes for B2).
- **NRK's youth drama culture** (*Skam* and successors) and NRK Super: embed only where NRK uploads
  officially.
- **Nynorsk is the other standard**; keep it as recognition material (Pepper&Carrot Nynorsk 100%).
- In copyright: Prøysen (*Teskjekjerringa*), Egner (*Folk og røvere i Kardemomme by*).

### 5.2 Sources (channels and news outlets: `docs/languages/nb.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | no.wikisource | PD / CC BY-SA | Yes | 15,441 articles [V] | rewrite (own Bokmål) | both | M | P1 |
| Books | Project Gutenberg | PD | Yes | 23 [V] | rewrite | adult | S | P2 |
| Books | Bokselskap.no (NSL with Nasjonalbiblioteket) | private non-commercial only; other use by written agreement; editors may own their contributions [V] | No (X) | "Over 400 bøker" [V] | partnership | both | — | OUT |
| Audiobooks | LibriVox | PD | Yes | 1 [V-doc] | — | — | — | — |
| Comics | Pepper&Carrot (Bokmål 90%, Nynorsk 100%) | Tier C | excerpt | [V-doc] | excerpt | both | M | P2 |
| Tales | Asbjørnsen & Moe + Kittelsen art (Wikisource, Commons) | PD | Yes | ~60 tales [I] | Rhymes & tales, story card | kids | M | P1 |
| Video | NRK `@NRK`; NRK Super `@nrksuper` | embed | Yes | exists; 106K / 271 videos [V] | embed | adult; kids | S | P1 |
| Easy news | NRK Ny i Norge `@nrknyinorge6669`; Klar Tale (klartale.no) | embed; Klar Tale © 2026, part paywall, weekly "Lydavis" audio [V] | embed; licence | exists [V]; weekly [V] | embed + partnership | adult | S | P1 / OUT |
| News | NRK, Aftenposten, VG, Dagbladet, TV 2, E24, Framtida | seeds [V-doc nb.md] | facts only | — | rewrite | adult | — | P1 |
| Podcasts | Norsklærer Karense; NRK (own app) | unknown / licence [V-doc] | No | — | partnership | adult | — | OUT |
| Other | Lingua Libre 5,901 | CC per file | Yes | [V-doc] | word audio | — | S | P1 |

### 5.3 Gaps and workaround

The thinnest Germanic catalogue: 23 Gutenberg texts, 1 LibriVox book, a portal that forbids
commercial use. Workaround: folk tales and Ibsen from Wikisource rewritten into Bokmål by Okiri
(A1–B1), NRK and Ny i Norge embeds, Klar Tale by agreement, and the creator programme.

### 5.4 Top 5 actions (Norwegian)

1. A troll-tale series (Asbjørnsen & Moe text, Kittelsen art) as Rhymes & tales and story cards.
2. Okiri Bokmål level versions from the PD originals (never from modern editions).
3. Embed NRK, NRK Super (Kids), Ny i Norge.
4. Outreach: Klar Tale (text and Lydavis audio) and NSL/Nasjonalbiblioteket (Bokselskap).
5. Creator programme for Learn Norwegian Naturally and similar (`nb.md` §3.1).

---

## 6. Danish

### 6.1 Culture-first picks

- **H.C. Andersen:** ~200 works in the SDU H.C. Andersen Centre index [V]; the PD first editions
  (1835 on) are on tekster.kb.dk and Runeberg [I: search results]. Vilhelm Pedersen's and Lorenz
  Frølich's illustrations are PD [I]. Use the first-edition text, not the 1990 critical edition
  (trap 1).
- **Poetry and song:** Kalliope holds **43,481 poems by 973 poets**, PD only, and says "det er
  tilladt at bruge indholdet i Kalliope til hvad man måtte ønske" [V]. The *Højskolesangbogen*
  tradition (Grundtvig, Ingemann: PD texts) gives singable Rhymes & tales.
- **Hygge, Danish humour, Danish pronunciation** (learners' famous pain point): audio-first cards.
- Kids: DR Ramasjang, *Ultra Nyt*. In copyright: *Rasmus Klump*, *Bamse og Kylling*.

### 6.2 Sources (channels and news outlets: `docs/languages/da.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Poems | Kalliope (kalliope.org) | "til hvad man måtte ønske" [V] | Yes | 43,481 poems [V] | Rhymes & tales, excerpt, rewrite | both | S | P1 |
| Books | Royal Danish Library ADL dataset (LOAR) | "free of copyright" [V] | Yes (PD works) | 156 works 1851–1945 [V] | rewrite | adult | M | P1 |
| Books | Project Gutenberg; da.wikisource | PD | Yes | 85 [V]; 4,067 articles [V] | rewrite | both | S | P2 |
| Tales | H.C. Andersen first editions (KB, Runeberg) + Pedersen art | PD text; edition rights to check [I] | Yes (PD edition) | ~200 works [V] | story card, Rhymes & tales | kids | M | P1 |
| Audiobooks | LibriVox | PD | Yes | 11 [V-doc] | read-along | both | S | P2 |
| Comics | Pepper&Carrot (da 97%) | Tier C | excerpt | [V-doc] | excerpt | both | M | P2 |
| Kids | Ramasjang `@DRRamasjang` | embed | Yes | 13.7K, 142 videos [V] | embed | kids | S | P2 |
| Easy news | Ultra Nyt `@drultranyt` (DR, ages 7–12) | embed | Yes | 71K subs [V-doc] | embed (A2–B1) | both | S | P1 |
| News | DR Nyheder, TV 2, Politiken, Berlingske, Jyllands-Posten, Information | seeds [V-doc da.md] | facts only | — | rewrite | adult | — | P1 |
| Podcasts | DR LYD | own app; no feed [V-doc] | No | — | partnership | adult | — | OUT |
| Other | Global Voices Danish; Lingua Libre (147 only) | CC BY; CC per file [V-doc] | Yes | small | discover | adult | S | P2 |

Not found: an "Easy Danish" channel of the Easy Languages network (`@EasyDanish` is an unrelated
7-video channel) [V].

### 6.3 Gaps and workaround

Few long PD texts in Gutenberg (85) and almost no open pronunciation audio (147). Workaround:
Andersen and Kalliope are enough to fill story and poem formats for a year; Okiri TTS plus native
review for pronunciation; DR's YouTube uploads for real speech.

### 6.4 Top 5 actions (Danish)

1. Andersen story cards from first editions, with Pedersen illustrations.
2. Kalliope poems and Højskole songs as Rhymes & tales (PD authors only).
3. Ingest the ADL dataset (156 PD works) into the Read section.
4. Embed Ultra Nyt and DR; Ramasjang for Kids.
5. Outreach to DR (Ultra Nyt text, DR LYD podcasts).

---

## 7. Finnish

### 7.1 Culture-first picks

- **Kalevala**, the national epic (13 Gutenberg hits, including the 1835 edition and a shortened
  1862 edition) [V]; Kalevala Day (28 February). Kanteletar folk poetry.
- **The largest PD shelf in the group per speaker:** Gutenberg holds **3,702 Finnish texts** [V],
  more than German. Aleksis Kivi (*Seitsemän veljestä*), Juhani Aho, Minna Canth, Eino Leino.
- **Topelius** (d. 1898 [V]) fairy tales: written in Swedish; use Finnish translations only if the
  translator passes the rule.
- **Moomins** (Tove Jansson, copyrighted): the Moomin Official channel posts the 1990s anime, in
  English ("7 HOURS of Full Episodes" [V title]); Moominvalley (2019) channel exists [V]. For Kids,
  and as a **reverse video** with Finnish subtitles, embed only.
- **Selkokieli** (easy Finnish) is an official register: Yle Selkouutiset daily on TV1 and weekends
  on Radio Suomi, with text articles [V].

### 7.2 Sources (channels and news outlets: `docs/languages/fi.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | Project Gutenberg | PD | Yes | 3,702 [V] | rewrite | both | S | P1 |
| Books | fi.wikisource | PD / CC BY-SA | Yes | 13,863 articles [V] | rewrite | both | S | P1 |
| Epic & folk poetry | Kalevala, Kanteletar | PD | Yes | 13 Kalevala items [V] | Rhymes & tales, excerpt | both | S | P1 |
| Audiobooks | LibriVox | PD | Yes | 17 [V-doc] | read-along | both | S | P2 |
| Comics | Pepper&Carrot (fi 97%) | Tier C | excerpt | [V-doc] | excerpt | both | M | P2 |
| Images | Finna.fi (museum and archive images, many CC) | per record [I]; API bot-walled today [V] | per record | large [I] | story visuals | both | M | P2 |
| Video | Yle Uutiset `@Yle_Uutiset`; Yle Areena `@yleareena` | embed | Yes | exist [V] | embed | adult | S | P1 |
| Kids | Moomin Official `@MoominOfficial`; Moominvalley `@moominvalley` | embed (English audio) | Yes | exist [V] | embed, reverse video | kids | S | P2 |
| Easy news | Yle Selkouutiset (yle.fi/selkouutiset) | no reuse terms on page [V] | Licence | daily TV, weekend radio, text [V] | partnership | adult | — | OUT |
| Learner | Finnished, Finnish Lesson | embed [V-doc fi.md] | Yes | — | embed; creator programme | adult | S | P1 |
| News | Yle, Helsingin Sanomat, Ilta-Sanomat, Iltalehti, MTV Uutiset, Turun Sanomat | seeds [I] | facts only | — | rewrite | adult | — | P1 |
| Podcasts | Yle Areena feeds | licence [V-doc] | No | — | partnership | adult | — | OUT |

Not found on YouTube: Pikku Kakkonen (Yle's kids brand) [V: handles tried]. Global Voices has no
Finnish site and Lingua Libre has only 219 recordings [V-doc].

### 7.3 Gaps and workaround

Texts are plentiful; **spoken colloquial Finnish (puhekieli) and kids video are scarce**.
Workaround: Yle embeds and creator programme for puhekieli; Kalevala and Kivi as rewritten
stories; Selkouutiset by agreement (the single best A2 source).

### 7.4 Top 5 actions (Finnish)

1. Gutenberg Finnish (3,702) into the Read pipeline; start with Kivi, Aho and Canth.
2. A Kalevala series (Rhymes & tales: one rune per video, Kalevala metre recited).
3. Outreach to Yle: Selkouutiset text and audio, plus Pikku Kakkonen for Kids.
4. Embed Yle Uutiset, Yle Areena, Finnished; Moomin Official for Kids and reverse videos.
5. Test the Finna API from the backend (it blocked this session) for CC BY images.

---

## 8. Afrikaans

### 8.1 Culture-first picks

- **Volksliedjies:** *Sarie Marais*, *Suikerbossie*, *Jan Pierewiet*, *Bobbejaan klim die berg*
  (traditional; verify each tune's origin) for Rhymes & tales.
- **Early Afrikaans literature (PD):** Langenhoven (d. 1932 [V]; wrote *Die Stem*), Leipoldt
  (*Kampstories*, *Oom Gert vertel*), Celliers, Totius, Eugène Marais (*Winternag*): all on
  Gutenberg (17 Afrikaans texts [V]). Spelling is pre-1930s; Okiri rewrites into modern Afrikaans.
  **Flag:** *Boesman-Stories* (G.R. von Wielligh) are colonial-era ethnography: owner review, never
  auto.
- **Kaaps** (Cape Afrikaans), braai, rugby, Afrikaans pop and *boeremusiek*; kykNET's TV culture.
- **Sensitivity** (`af.md`): apartheid history; political items never auto.
- In copyright: *Liewe Heksie*, *Haas Das se Nuuskas* (SABC).

### 8.2 Sources (channels and news outlets: `docs/languages/af.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | Project Gutenberg | PD (Pierneef art in *Trekkerswee* fails the rule) | Yes (text) | 17 [V] | rewrite | adult | S | P1 |
| Storybooks | Book Dash | "All Book Dash books are published under a Creative Commons CC BY 4.0 license" [V] | Yes | Afrikaans filter exists; count not measured [V] | story card, rewrite | kids | M | P1 |
| Storybooks | African Storybook | CC BY or BY-NC per story [V-doc] | filter to CC BY | 262 languages; Afrikaans count needs JS [V] | story card | kids | M | P1 |
| Storybooks | Nal'ibali (nalibali.org) | licence not shown; one old page cites CC BY-ND [I] | Unknown (X) | many Afrikaans stories [I] | partnership | kids | — | OUT |
| Audiobooks | LibriVox | — | — | 0 [V-doc] | — | — | — | — |
| Kids | Juffrou Linky `@juffroulinky` | embed | Yes | 68.7K subs [V] | embed | kids | S | P2 |
| Video | SABC Nuus `@SABCNuus`; kykNET `@kykNET`; RSG `@zarsg` | embed | Yes | 61.4K / 2.6K; exist [V] | embed | adult | S | P1 |
| News | Netwerk24, Maroela Media, Die Burger, Beeld, Rapport, SABC Nuus, RSG | seeds [V-doc af.md]; Netwerk24 paywall [I] | facts only | — | rewrite | adult | — | P1 |
| Podcasts | none verified [V-doc] | — | — | — | — | — | — | — |
| Other | Lingua Libre 2,961; NCHLT speech corpus (CC BY 3.0) [V-doc] | CC | Yes | as stated | word audio; ASR tests | — | S | P1 |

### 8.3 Gaps and workaround

**No audiobooks, no easy news, no comics, little long-form open text.** Workaround: open
storybooks (Book Dash CC BY 4.0 first, then ASb CC BY) for A1–A2; early-Afrikaans PD texts
rewritten by Okiri for B1; volksliedjies as Rhymes & tales; Okiri's levelled news for the rest;
creator programme for the missing vlogger layer.

### 8.4 Top 5 actions (Afrikaans)

1. Count Book Dash and ASb Afrikaans titles from their exports (one afternoon), then ingest CC BY.
2. Rewrite Langenhoven, Leipoldt and Marais excerpts into modern A2–B1 Afrikaans.
3. A volksliedjies Rhymes & tales batch (tunes verified traditional).
4. Embed SABC Nuus, kykNET, RSG; Juffrou Linky for Kids.
5. Outreach: Nal'ibali (licence for Afrikaans stories and audio) and SABC/RSG.

---

## 9. Hungarian

### 9.1 Culture-first picks

- **Népmesék:** Benedek Elek (d. 1929 [V]; *Magyar mese- és mondavilág*) and the animated
  *Magyar népmesék* (1977 on), a national icon. Its studio's channel **Kecskemetfilm Kids**
  (167K subs, 299 videos [V]) and the English-dub channel Hungarian Folk Tales exist [V]: embed only.
- **Classics that pass the rule:** Molnár Ferenc's *A Pál utcai fiúk* (1906; d. 1952 [I]),
  Gárdonyi's *Egri csillagok* (1899; d. 1922 [I]), Jókai, Petőfi and Arany (d. 1882 [V]) poems
  that every Hungarian knows by heart: short-poem Rhymes & tales.
- **Nursery rhymes** (*Boci, boci tarka*, *Süss fel nap*, *Csip-csip csóka*): traditional; the
  Kodály and Bartók collections show the culture (their arrangements are copyrighted).
- **National film heritage:** Nemzeti Filmintézet channel (41.3K subs, 2.5K videos [V]).
- **Polarised media** (`hu.md`): balance the news seeds; never-auto politics.
- In copyright: Fekete István (*Vuk*), *Mekk Elek*, *Pom Pom*.

### 9.2 Sources (channels and news outlets: `docs/languages/hu.md` §3)

| Type | Source | Licence / terms | Comm. OK? | Volume | Use | Aud. | Effort | Pri |
|---|---|---|---|---|---|---|---|---|
| Books | Project Gutenberg | PD | Yes | 655 [V] | rewrite | both | S | P1 |
| Books | hu.wikisource | PD / CC BY-SA | Yes | 21,823 articles [V] | rewrite | both | S | P1 |
| Books | MEK (mek.oszk.hu) | "only for personal, non-commercial use … without alteration" unless a CC licence is shown [V] | No (X) | large [I] | partnership | — | — | OUT |
| Tales | Benedek Elek collections (Gutenberg, Wikisource) | PD | Yes | hundreds of tales [I] | Rhymes & tales, story card | kids | S | P1 |
| Audiobooks | LibriVox | PD | Yes | 2 [V-doc] | — | — | — | P2 |
| Comics | Pepper&Carrot (hu 87%) | Tier C | excerpt | [V-doc] | excerpt | both | M | P2 |
| Kids | Kecskemetfilm Kids `@Kecskemetfilm` | embed | Yes | 167K / 299 videos [V] | embed | kids | S | P2 |
| Video | Nemzeti Filmintézet `@nemzetifilmintezet`; Easy Hungarian `@EasyHungarian` | embed | Yes | 41.3K / 2.5K; 6.54K / 393 [V] | embed; creator programme | adult | S | P1 |
| News | Telex, 444, HVG, Index, Magyar Nemzet, Népszava, Portfolio, hirado.hu | seeds, balanced [V-doc hu.md, I] | facts only | — | rewrite | adult | — | P1 |
| Easy news | none found [V: search] | — | — | — | Okiri's levelled news | — | — | — |
| Podcasts | Telex Podcast | unknown [V-doc] | No | — | partnership | adult | — | OUT |
| Other | Global Voices Hungarian; Lingua Libre 260 | CC BY; CC per file [V-doc] | Yes | small | discover | adult | S | P2 |

### 9.3 Gaps and workaround

No easy news, few audiobooks, little open pronunciation audio, and the national e-library is
non-commercial. Workaround: Gutenberg (655) and Wikisource for texts; Benedek Elek tales and
Petőfi/Arany poems as Rhymes & tales with our own recording; Okiri's levelled news fills A2–B1.

### 9.4 Top 5 actions (Hungarian)

1. Benedek Elek tale series (story cards and Rhymes & tales), with Okiri's own art, never the
   *Magyar népmesék* characters.
2. Gutenberg Hungarian into Read: *A Pál utcai fiúk* and *Egri csillagok* as levelled serials.
3. Petőfi and Arany short poems as Rhymes & tales.
4. Embed Kecskemetfilm Kids (Kids), Nemzeti Filmintézet and Easy Hungarian.
5. Outreach: OSZK/MEK (commercial terms for PD texts) and Kecskemétfilm (beyond embedding).

---

## 10. Cross-language summary (Germanic, Nordic, Hungarian)

### 10.1 Strongest reusable sources

| Source | Covers here | Why | Access |
|---|---|---|---|
| **Project Gutenberg** (gutendex) | en 63,390; de 2,483; fi 3,702; nl 1,127; hu 655; sv 257; da 85; no 23; af 17 [V] | PD, rewrite allowed | Gutendex JSON API (flaky today: several 503s) [V]; mirrors |
| **Wikisource** | en 1.14M, sv 32,875, nl 22,497, hu 21,823, no 15,441, fi 13,863, da 4,067 articles; de 19,133 works [V] | PD texts, transcriptions CC BY-SA | MediaWiki API (rate-limited; needs a proper User-Agent and backoff) [V] |
| **LibriVox** | de 878, nl 214, en 19,702, then 1–17 for the Nordics and Hungarian, 0 af [V-doc] | PD audio for read-along | API |
| **National PD collections that allow any use** | DBNL-PD (nl, 7,447) [V], Kalliope (da, 43,481 poems) [V], KB ADL dataset (da, 156) [V], DTA plain text (de) [V], Standard Ebooks (en, CC0) [V] | Clean, curated, often better OCR than Gutenberg | CSV / XML / bulk |
| **Open storybooks** | Book Dash (CC BY 4.0) [V], African Storybook [V-doc], Global Storybooks (en, de) [V-doc] | A1–A2 for en, af, de | Exports |
| **Pepper&Carrot** | de, nl, en 100%; da, fi 97%; no 90–100%; hu 87%; sv 59% [V-doc] | One comic card for 8 of 9 languages | Tier C, verbatim |
| **PD illustrators on Commons** | Busch, Hoffmann, Bauer, Beskow, Kittelsen, Pedersen [V dates] | Authentic visuals for Rhymes & tales and story cards, no AI | Commons API |
| **Easy Languages network** | Easy German 3.41M, Easy Dutch 101K, Easy Hungarian 6.54K [V] | Street interviews with same-language subtitles; one company | Embed now; one creator-programme deal |
| **Global Voices** | de, nl, en, sv, da, hu [V-doc] | CC BY news, shown and levelled | RSS |

### 10.2 Outreach list

| # | Partner | What to ask | Langs | Contact route | Priority |
|---|---|---|---|---|---|
| 1 | **Easy Languages** (Easy German, Easy Dutch, Easy Hungarian; Berlin) | Creator programme: captions via the official API, transcripts, podcast VTT, clip rights | de, nl, hu (+ others) | easygerman.org contact [I] | High |
| 2 | **Yle** | Selkouutiset text and audio; Pikku Kakkonen for Kids | fi (+ sv) | yle.fi corporate [I] | High |
| 3 | **MTM** (8 Sidor) and **Sveriges Radio** (Klartext) | Easy-Swedish text and audio in a paid app | sv | 8sidor@8sidor.se [V]; sverigesradio.se [I] | High |
| 4 | **Deutschlandfunk** (nachrichtenleicht) and **DW** (Learn German) | Easy news with audio and manuscripts | de | dw.com, deutschlandfunk.de contact [I] | High |
| 5 | **Stiftelsen Klar Tale** | Weekly easy news and its *Lydavis* audio | nb | klartale.no [V] | Medium |
| 6 | **NSL / Nasjonalbiblioteket** (Bokselskap) | Written agreement for 400+ edited PD e-books | nb | kontakt@bokselskap.no [V] | Medium |
| 7 | **OSZK / MEK** | Commercial terms for PD texts | hu | info@mek.oszk.hu [I: search result] | Medium |
| 8 | **Litteraturbanken**, **Projekt Runeberg** | Written reuse terms (PD texts, database right) | sv, da, no | site contacts [I] | Medium |
| 9 | **Nal'ibali** | Licence for Afrikaans stories and audio (current terms unclear, possibly ND) | af | info@nalibali.org [I: search result] | Medium |
| 10 | **DR** (Ultra Nyt, DR LYD), **NRK**, **SVT/UR**, **NOS**, **WDR** (Die Maus) | Easy-news text and Kids licensing beyond embeds; a joint approach via Nordvision for the Nordic broadcasters [I] | da, nb, sv, nl, de | corporate partnerships [I] | Medium |
| 11 | **Kecskemétfilm** | *Magyar népmesék* beyond embedding (clips, transcripts, Kids) | hu, en | kecskemetfilm.hu [I] | Low |
| 12 | **Book Dash** and **Saide / African Storybook** | Courtesy, Afrikaans export lists | af, en | team@bookdash.org [V]; africanstorybook@saide.org.za [V-doc] | Low |
| 13 | **KB Denmark** | Which ADL editions are free (Andersen critical edition) | da | kb.dk [I] | Low |

---

## 11. Method and sources read today

- **Gutenberg counts:** `https://gutendex.com/books/?languages=<code>` (field `count`), for de, nl,
  en, sv, no, da, fi, hu; Afrikaans from `https://www.gutenberg.org/browse/languages/af` (17 titles,
  confirmed by gutendex later). Kalevala: `?search=kalevala&languages=fi` (13).
- **Wikisource:** `https://<code>.wikisource.org/w/api.php?action=query&meta=siteinfo&siprop=statistics`
  (articles); German from `https://de.wikisource.org/wiki/Wikisource:Statistik` (undated "aktuell" row).
- **DBNL:** https://www.dbnl.org/letterkunde/pd/index.php (terms) and the CSV
  `https://www.dbnl.org/extern/titels_pd.php` (9,113 rows, 7,447 unique `ti_id`; genre counts by
  row; downloaded to the scratchpad, counted, deleted); copyright page
  https://www.dbnl.org/overdbnl/copyright.php.
- **Licences read:** Standard Ebooks https://standardebooks.org/about and /ebooks; DTA
  https://www.deutschestextarchiv.de/doku/nutzungsbedingungen; Kalliope
  https://kalliope.org/da/about/kalliope; KB ADL
  https://www.kb.dk/en/services/cultural-heritage-research-and-study/cultural-heritage-data-and-datasets/archive-danish-literature;
  MEK https://www.mek.oszk.hu/html/allando/copyright.htm; Bokselskap
  https://www.bokselskap.no/hjelp_om/om_bokselskap; Book Dash https://bookdash.org/books/?language=afrikaans;
  Projekt Runeberg https://runeberg.org/admin/ and /admin/copyright.html; 8 Sidor
  https://8sidor.se/om-8-sidor/; Klar Tale https://www.klartale.no/; Yle Selkouutiset
  https://yle.fi/selkouutiset; African Storybook https://www.africanstorybook.org/; Simple English
  Wikipedia main page; SDU H.C. Andersen index https://andersen.sdu.dk/vaerk/hersholt/index_e.html.
- **Not readable today:** Litteraturbanken (JavaScript only), Projekt Gutenberg-DE (bot check),
  Zeno.org (503), Deutschlandfunk/nachrichtenleicht (fetch refused), Finna API (bot wall),
  MEK search page (502).
- **Dates of death:** en.wikipedia summaries (Kittelsen, Busch, Lagerlöf, Bauer, Langenhoven,
  Topelius, Annie M.G. Schmidt, Arany, Beskow) and hu.wikipedia (Benedek Elek).
- **YouTube:** each `https://www.youtube.com/@<handle>` page fetched; name from `og:title`,
  subscriber and video counts from the page header's `"content":"… subscribers"` and `"… videos"`
  fields, channel ID from `externalId`. Handles that returned nothing are reported as not found,
  not as nonexistent.
