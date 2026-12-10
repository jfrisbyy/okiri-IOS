"""Shared fixtures for the target-pack importer tests.

Every pack here is a deep copy of a checked-in synthetic fixture. Korean and
Russian cue text and analyses are copied verbatim from
backend/supabase/functions/tests/reviewed_script_lesson_test.ts; no new
target-language text is introduced.
"""

import copy
import json
import shutil
import sys
from pathlib import Path

import pytest

TOOL = Path(__file__).resolve().parents[1]
FIXTURES = TOOL / "fixtures"
sys.path.insert(0, str(TOOL))

import manifest as manifest_module  # noqa: E402

# Copied from reviewed_script_lesson_test.ts (`text.ko` and `text.ru`). The
# Russian text keeps its decomposed U+0435 U+0308 spelling.
KO_TEXT = "\U0001F642 한글을 봐요."
RU_TEXT = "ёлка стоит."
KO_ANALYZER = "ko-reviewed-fixture-v1"
RU_ANALYZER = "ru-reviewed-fixture-v1"


def ko_analysis(sense_id, probe_id):
    """The `ko` ReviewedCueAnalysis from the TS test, bound to the fixture sense and probe."""
    return {
        "version": 1,
        "analyzerId": KO_ANALYZER,
        "words": [
            {
                "start": 3, "end": 6, "surface": KO_TEXT[2:5], "lemma": KO_TEXT[2:4],
                "reading": "hangeureul",
                "morphemes": [
                    {"start": 3, "end": 5, "surface": KO_TEXT[2:4], "lemma": KO_TEXT[2:4]},
                    {"start": 5, "end": 6, "surface": KO_TEXT[4:5]},
                ],
                "senseId": sense_id,
                "exampleProbeIds": [probe_id],
            },
            {"start": 7, "end": 9, "surface": KO_TEXT[6:8], "lemma": "보다"},
        ],
        "answers": {"canonical": KO_TEXT[2:8], "accepted": ["한글을 봅니다"]},
    }


def ru_analysis():
    """The `ru` ReviewedCueAnalysis from the TS test."""
    return {
        "version": 1,
        "analyzerId": RU_ANALYZER,
        "words": [
            {"start": 0, "end": 5, "surface": RU_TEXT[0:5], "lemma": RU_TEXT[0:5], "reading": "yolka"},
            {"start": 6, "end": 11, "surface": RU_TEXT[6:11], "lemma": "стоять"},
        ],
        "reading": "yolka stoit",
        "answers": {"canonical": RU_TEXT[0:10], "accepted": ["Ёлка стоит"]},
    }


def load_fixture(name):
    return json.loads((FIXTURES / name / "manifest.json").read_text(encoding="utf-8"))


def attach_media(pack, language, text, annotations, analysis=None):
    """Add reviewed media evidence to the fixture's single item, mirroring verify-media.mjs."""
    item = pack["items"][0]
    source = pack["sources"][0]
    asset_row = pack["assets"][0]
    probe = pack["probes"][0]
    probe["example"] = "Fixture usage example"
    probe["exampleTranslation"] = "Fixture explanation"
    asset = {
        "id": asset_row["id"], "provider": "fixture", "providerId": "synthetic-audio",
        "canonicalUrl": "https://fixture.invalid/media/audio.wav", "sha256": asset_row["sha256"],
        "window": {"startMs": 0, "endMs": 300},
    }
    evidence = {
        "itemId": item["id"], "revision": item["revision"], "editionId": "fixture-edition-1",
        "targetLanguage": language, "sourceLanguage": language,
        "source": {"kind": "story", "id": source["id"], "canonicalUrl": "https://fixture.invalid/source",
                   "seriesId": source["seriesId"]},
        "creator": {"id": "fixture-creator", "role": "creator", "displayName": "Fixture Creator"},
        "publisher": {"id": "fixture-publisher", "role": "publisher", "displayName": "Fixture Publisher"},
        "attribution": "Synthetic media rights replay",
        "review": {"status": "approved", "evidence": "Synthetic cue and asset review"},
        "rights": {
            "status": "cleared", "licence": "CC0-1.0", "evidence": "Synthetic scoped grant",
            "uses": ["caption_overlay", "annotation"], "storefrontBlocks": [],
            "audiences": ["personal"], "audienceGrants": {"personal": None},
        },
        "asset": asset,
        "playback": {
            "status": "verified", "assetId": asset["id"], "providerId": asset["providerId"], "durationMs": 300,
            "evidence": "Synthetic fixture WAV duration", "region_allowed": None, "region_blocked": None,
        },
    }
    stored = pack["cues"][0]
    cue = {
        **stored, "itemRevision": item["revision"], "revision": 1, "editionId": evidence["editionId"],
        "language": language, "text": text, "evidence": "Synthetic cue revision and UTF-16 review",
        "annotations": annotations,
    }
    if analysis is not None:
        cue["scriptAnalysis"] = analysis
    item["media"] = {"evidence": evidence, "cues": [cue]}
    return pack


def retarget(pack, language, analyzer):
    target = pack["target"]
    target["code"] = language
    target["locale"] = language
    target["registration"]["relevanceLanguage"] = language
    target["registration"]["displayName"] = f"Fixture {language}"
    target["admission"] = {"capabilities": [], "surfaces": {}, "analyzerID": analyzer}
    return pack


@pytest.fixture
def eo_pack():
    return load_fixture("eo-v1")


@pytest.fixture
def media_pack(eo_pack):
    """Valid eo pack with reviewed media and a UTF-16 annotation on a supplementary-plane character."""
    sense, probe = eo_pack["senses"][0]["id"], eo_pack["probes"][0]["id"]
    # Text copied from verify-media.mjs.
    annotations = [{"start": 3, "end": 6, "senseId": sense, "exampleProbeIds": [probe]}]
    return attach_media(eo_pack, "eo", "\U00010400 cue", annotations)


@pytest.fixture
def ko_pack(eo_pack):
    sense, probe = eo_pack["senses"][0]["id"], eo_pack["probes"][0]["id"]
    retarget(eo_pack, "ko", KO_ANALYZER)
    annotations = [{"start": 3, "end": 6, "senseId": sense, "exampleProbeIds": [probe]}]
    return attach_media(eo_pack, "ko", KO_TEXT, annotations, ko_analysis(sense, probe))


@pytest.fixture
def ru_pack(eo_pack):
    retarget(eo_pack, "ru", RU_ANALYZER)
    return attach_media(eo_pack, "ru", RU_TEXT, [], ru_analysis())


@pytest.fixture
def write_pack(tmp_path):
    """Write a manifest (plus the eo-v1 tone asset) to a fresh directory and return it."""
    counter = {"n": 0}

    def write(pack, asset_source="eo-v1"):
        counter["n"] += 1
        directory = tmp_path / f"pack-{counter['n']}"
        directory.mkdir()
        (directory / "manifest.json").write_text(json.dumps(pack, ensure_ascii=False), encoding="utf-8")
        tone = FIXTURES / asset_source / "tone.wav"
        if tone.exists():
            shutil.copy(tone, directory / "tone.wav")
        return directory

    return write


@pytest.fixture
def load(write_pack):
    def run(pack, asset_source="eo-v1"):
        return manifest_module.load_pack(write_pack(copy.deepcopy(pack), asset_source))

    return run


@pytest.fixture
def rejects(load):
    """Assert that a pack fails with the given code (and path, when supplied)."""

    def check(pack, code, path=None):
        with pytest.raises(manifest_module.PackError) as caught:
            load(pack)
        details = caught.value.details
        assert details["code"] == code, details
        if path is not None:
            assert details["path"] == path, details
        return details

    return check
