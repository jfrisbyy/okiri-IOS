# Story 7292 edition review

Both editions link to African Storybook story **7292**, by Nina Orange and illustrated by Wiehan de Jager. The source URL was the African Storybook reader for *What are you doing?*. The workspace proxy returned a CONNECT 403 and curl reported HTTP `000` for the reader and both live edition pages. These observations cover this workspace on December 9, 2026. Origin status remained unknown for these requests. The edition publishers' pinned GitHub HTML came back HTTP 200 and matched the corresponding Git blobs byte for byte. [African Storybook reader](https://africanstorybook.org/reader.php?id=7292) · [Publisher's pinned English source credits and text](https://github.com/global-asp/asp-source/blob/b5c3d5b2266ad936e5f20fa878e839b32b02b4ba/en/0008_what-are-you-doing.md#L28-L31)

| Edition | Read page 2 | Published edition credits | Audio |
| --- | --- | --- | --- |
| [French `fr/0008`](fr-0008.json) | [Live edition](https://global-asp.github.io/storybooks-french/stories/fr/0008/#text02) · [Pinned page source](https://github.com/global-asp/storybooks-french/blob/82fa3996b32b57aeca92499dbe63f8a2a9b876ef/stories/fr/0008/index.html#L112-L128) | Hélène translated, Monique Bournot-Trites is credited as narrator. [Cover and full MP3 URL](https://github.com/global-asp/storybooks-french/blob/82fa3996b32b57aeca92499dbe63f8a2a9b876ef/stories/fr/0008/index.html#L99-L104) · [Edition colophon](https://github.com/global-asp/storybooks-french/blob/82fa3996b32b57aeca92499dbe63f8a2a9b876ef/stories/fr/0008/index.html#L313-L323) | Exact full and page-02 MP3s were unavailable through the workspace proxy. An inspectable French recording with a different narrator is linked below. |
| [Amharic `am/0008`](am-0008.json) | [Live edition](https://storybooksafricanlanguages.net/stories/am/0008/#text02) · [Pinned page source](https://github.com/global-asp/storybooks-african-languages/blob/11be00e351ba7085a238185d25c9aab5be2c9832/stories/am/0008/index.html#L98-L116) | Mezemir Girma translated, Abenezer Chane is credited as narrator. [Cover and full MP3 URL](https://github.com/global-asp/storybooks-african-languages/blob/11be00e351ba7085a238185d25c9aab5be2c9832/stories/am/0008/index.html#L84-L90) · [Edition colophon](https://github.com/global-asp/storybooks-african-languages/blob/11be00e351ba7085a238185d25c9aab5be2c9832/stories/am/0008/index.html#L323-L333) | Exact full and page-02 MP3s were unavailable through the workspace proxy. The audio archive documents Abenezer Chane but the pinned Amharic story path returned 404. [Pinned archive README](https://gitlab.com/global-asp/gsn-audio/-/blob/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/README.md#L15-26) · [Pinned tree request](https://gitlab.com/api/v4/projects/6909116/repository/tree?path=am%2F0008&ref=a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656) |

Both colophons list publisher Level 1 and give CC BY 3.0 terms for the translated story. Level 1 is on the publisher's scale. CEFR, learner suitability, audience approval and Okiri regional approval remain pending. The image bank separately licenses the modified illustration set for story 0008 under CC BY 3.0 and names Wiehan de Jager. The shared illustration manifest enumerates nine filenames and verified digests. Each edition links to nine page MP3s and one full MP3. The page-02 and full MP3s were the requested playback probes. Other page URLs were recorded from the edition HTML. [Illustration evidence](0008-illustrations.json) · [Publisher's illustration licence row](https://github.com/global-asp/gsn-imagebank/blob/0df409752c86adc92685816e19e6085c4e4496f1/README.md#L7-L18)

The pinned Global Storybooks audio archive explicitly licenses its recordings for story 0008 as CC BY 3.0 and describes the numbered MP3s as tracks split from the full recording. Its French full MP3 embeds the artist **Alexandra Danahy**, the album **Storybooks Canada**, and the credit for translator **Hélène**. The archive's full MP3 and page-02 MP3 returned HTTP 200 and decoded with FFmpeg, at 25.896 and 2.688 seconds respectively. Listen to the standalone page clip from 0 to 2,688 ms as a separate reference edition. The exact Contes en français recording, its attribution, duration and page timing remain unresolved because the page credits Monique Bournot-Trites and the production CDN supplied no bytes in this environment. [Audio licence row](https://gitlab.com/global-asp/gsn-audio/-/blob/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/README.md#L63-72) · [Recording attribution](https://gitlab.com/global-asp/gsn-audio/-/blob/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/README.md#L108-116) · [Full recording](https://gitlab.com/global-asp/gsn-audio/-/raw/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/fr/0008/fr-0008_what.mp3) · [Page-02 recording](https://gitlab.com/global-asp/gsn-audio/-/raw/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/fr/0008/mp3/02.mp3)

## Editorial decisions

1. **French.** Ask Contes en français which recording is served at the published full-story and page-02 URLs. Obtain a publisher-hosted immutable copy or exact bytes, the applicable licence and credit for those bytes, and clarification of the narrator attribution. With that recording, listen to page 02 and check the exact text and speech boundaries, including any lead-in and trailing silence. Choose a context-specific French sense and approve examples for the exact span the interface would highlight. Decide whether it fits a French beginner session.
2. **Amharic.** Ask Storybooks African Languages for the Abenezer Chane recording at the published URLs, or an immutable publisher copy plus the recording-specific licence and credits. Have an Amharic editor read the pinned page 02, compare the exact Ethiopic text and punctuation with the recording, and verify cue timing and word-selection boundaries on that text. Record suitability and any contextual sense/examples as Amharic evidence. Record a dedicated Ethiopic script check separately from the Korean and Russian checks.
3. **Each candidate.** Record reviewer and decision references. Decide independent product permissions for ordinary play, excerpt, caption overlay, contextual annotation and exact return. Record the audience grant and expiry and the approved storefront and playback regions. Check readability separately before proposing text-only delivery. Exact return also needs the same media hash, time window, asset and cue revisions to reopen in the player.

## Pack status

The two JSON records preserve the existing `items[].media.evidence` and `items[].media.cues` field names for the facts available. Their pending statuses and null values identify review gaps. Use each record's edition locator as the review reference.

| Capability | First missing candidate field after active item lookup | Dependency after review |
| --- | --- | --- |
| Ordinary play/read | Approved item review for ordinary media projection | Exact recording hash, recording-specific licence, applicable use and audience/region decisions for play. A reviewed reader row and audience/region decision for read. |
| Caption display | `items[].media.evidence.asset.window` and `.sha256` are missing at starter projection | Exact asset playback and aligned cue, `excerpt` and `caption_overlay` grants for starter display. |
| Contextual annotation | `items[].media.evidence.asset.window` and `.sha256` are missing at starter projection | Exact aligned cue, `excerpt` and `annotation` grants, reviewed sense, exact grapheme-aligned span and linked approved examples. |
| Exact return | `items[].media.evidence.asset.window` and `.sha256` are missing at starter projection | `excerpt` and `return` grants and a verified exact asset, cue and revision locator. |

The pinned checked-in registry has no active target packs. The active starter reader also requires the referenced playable item and a cleared source before it checks the asset window and digest. These two candidate rows contribute **zero** eligible entries in each capability before and after documenting the source evidence. The public review references supply two readable edition locators and one separate playable French reference. **Importer dry-runs for these candidates totaled zero.** Both records lack approved item review, licensed and verified local asset bytes, complete cue timing and the applicable grants. The existing importer requires playable items to have reviewed approval, cleared source rights and local audio or video bytes. [Existing importer requirements](../../target-pack/README.md) · [Checked-in registry](../../../supabase/functions/_shared/active_target_packs.json)

## Replay the observations

From this directory, Python 3 can re-fetch each pinned page and image and check the recorded SHA-256. This uses temporary memory and prints just the checked row count.

```sh
python3 -B - <<'PY'
import hashlib
import json
from pathlib import Path
from urllib.request import urlopen

def check(url, expected):
    with urlopen(url, timeout=20) as reply:
        digest = hashlib.sha256(reply.read()).hexdigest()
    if digest != expected:
        raise SystemExit(f"Checksum mismatch for {url}")

for path in ("fr-0008.json", "am-0008.json"):
    row = json.loads(Path(path).read_text())
    check(row["edition"]["immutableUrl"], row["assets"]["text"]["sha256"])
images = json.loads(Path("0008-illustrations.json").read_text())["assets"]
for image in images:
    check(image["immutableUrl"], image["sha256"])
print(f"Verified 2 edition pages and {len(images)} illustrations")
PY
```

Inspect the publisher-hosted French reference without retaining a copy in the checkout. The full asset's metadata supplies the decisive recording credit.

```sh
review_audio=$(mktemp)
trap 'rm -f "$review_audio"' EXIT
audio_base=https://gitlab.com/global-asp/gsn-audio/-/raw/a2f9f1d20b3225d8bfa654e5b37fb68cc6b19656/fr/0008
for clip in fr-0008_what.mp3 mp3/02.mp3; do
  curl -fsSL "$audio_base/$clip" -o "$review_audio"
  sha256sum "$review_audio"
  ffprobe -v error -show_entries format=duration:format_tags=artist,album -of json "$review_audio"
  ffmpeg -nostdin -v error -i "$review_audio" -f null -
done
```
