"""Rejection paths of manifest.load_pack, each built by mutating a deep copy of a valid fixture."""

import copy
import json

import pytest

from conftest import FIXTURES, KO_ANALYZER, KO_TEXT, RU_TEXT, load_fixture
import manifest as manifest_module

CUE = "$.items[0].media.cues[0]"
ANALYSIS = f"{CUE}.scriptAnalysis"


def mutated(pack, change):
    pack = copy.deepcopy(pack)
    change(pack)
    return pack


# ---------------------------------------------------------------- valid packs


@pytest.mark.parametrize("name", ["eo-v1", "eo-v2-withdrawn", "fr-v1"])
def test_checked_in_fixtures_are_valid(name):
    manifest, assets = manifest_module.load_pack(FIXTURES / name)
    assert manifest["target"]["code"] in ("eo", "fr")
    assert all(len(sha) == 64 for sha in assets)
    assert len(assets) == len(manifest["assets"])


def test_media_pack_is_valid(load, media_pack):
    manifest, _ = load(media_pack)
    assert manifest["items"][0]["media"]["cues"][0]["annotations"][0]["start"] == 3


@pytest.mark.parametrize("fixture", ["ko_pack", "ru_pack"])
def test_reviewed_script_analysis_is_valid(load, request, fixture):
    pack = request.getfixturevalue(fixture)
    manifest, _ = load(pack)
    assert "scriptAnalysis" in manifest["items"][0]["media"]["cues"][0]


def test_script_text_copied_from_ts_fixture():
    source = (FIXTURES.parents[3] / "backend/supabase/functions/tests/reviewed_script_lesson_test.ts").read_text(
        encoding="utf-8")
    assert f'ko: "{KO_TEXT}"' in source
    assert f'ru: "{RU_TEXT}"' in source


# ------------------------------------------------------- structural rejections


def _drop_review(pack):
    del pack["items"][0]["review"]


def _unknown_top(pack):
    pack["extra"] = True


def _missing_target_field(pack):
    del pack["target"]["variety"]


def _bad_locale(pack):
    pack["target"]["locale"] = "fr-FR"


def _band_order(pack):
    pack["target"]["registration"]["bandEdges"] = [500, 400]


def _duplicate_id(pack):
    pack["concepts"].append(copy.deepcopy(pack["concepts"][0]))


def _broken_probe_concept(pack):
    pack["probes"][0]["conceptId"] = "unknown"


def _duplicate_ref(pack):
    pack["target"]["refs"]["conceptIds"].append("greetings")


def _duplicate_prereq(pack):
    concept = copy.deepcopy(pack["concepts"][0])
    concept["id"] = "other"
    pack["concepts"].append(concept)
    pack["concepts"][0]["prerequisiteIds"] = ["other", "other"]


def _checksum(pack):
    pack["assets"][0]["sha256"] = "0" * 64


def _asset_escape(pack):
    pack["assets"][0]["path"] = "../tone.wav"


def _asset_missing(pack):
    pack["assets"][0]["path"] = "absent.wav"


def _rights_withdrawn(pack):
    pack["sources"][0]["rights"]["status"] = "withdrawn"


def _non_media_asset(pack):
    pack["assets"][0]["mediaType"] = "text/plain"


def _duplicate_origin(pack):
    source = copy.deepcopy(pack["sources"][0])
    source["id"] = "other-source"
    pack["sources"].append(source)


def _review_status(pack):
    pack["items"][0]["review"]["status"] = "withdrawn"


def _withdrawn_with_assets(pack):
    item = pack["items"][0]
    item["readiness"] = "withdrawn"
    item["review"]["status"] = "withdrawn"


def _probe_options(pack):
    pack["probes"][0]["options"] = ["Good night", "Thanks"]


def _prompt_concept(pack):
    concept = copy.deepcopy(pack["concepts"][0])
    concept["id"] = "other"
    pack["concepts"].append(concept)
    pack["prompts"][0]["conceptId"] = "other"


def _sense_concept(pack):
    concept = copy.deepcopy(pack["concepts"][0])
    concept["id"] = "other"
    pack["concepts"].append(concept)
    pack["senses"][0]["conceptId"] = "other"


def _feed_without_cues(pack):
    pack["target"]["refs"]["cueIds"] = []
    pack["target"]["refs"]["senseIds"] = []


def _starter_ref_missing_source(pack):
    pack["target"]["refs"]["sourceIds"] = []
    pack["target"]["capabilities"]["feed"] = False


def _admission_ready_feed(pack):
    pack["target"]["capabilities"]["feed"] = False
    pack["target"]["admission"] = {
        "capabilities": [],
        "surfaces": {"feed": {"status": "ready", "reason": "synthetic", "evidence": "fixture:probe"}},
    }


def _admission_lexicon(pack):
    pack["target"]["admission"] = {"capabilities": ["lexicon"], "surfaces": {}}


def _admission_duplicate(pack):
    pack["target"]["admission"] = {"capabilities": ["packs", "packs"], "surfaces": {}}


def _admission_segmentation(pack):
    pack["target"]["admission"] = {
        "capabilities": [],
        "surfaces": {"segmentation": {"status": "ready", "reason": "synthetic", "evidence": "fixture:probe"}},
    }


STRUCTURAL = [
    ("missing-review", _drop_review, "MISSING_REVIEW", "$.items[0].review"),
    ("review-status", _review_status, "MISSING_REVIEW", "$.items[0].review.status"),
    ("unknown-field", _unknown_top, "INVALID_FIELD", '$["extra"]'),
    ("missing-field", _missing_target_field, "INVALID_FIELD", "$.target.variety"),
    ("locale", _bad_locale, "INVALID_FIELD", "$.target.locale"),
    ("band-edges", _band_order, "INVALID_FIELD", "$.target.registration.bandEdges[1]"),
    ("duplicate-id", _duplicate_id, "DUPLICATE_ID", "$.concepts[1].id"),
    ("broken-reference", _broken_probe_concept, "BROKEN_REFERENCE", "$.probes[0].conceptId"),
    ("duplicate-ref", _duplicate_ref, "DUPLICATE_REFERENCE", "$.target.refs.conceptIds[1]"),
    ("duplicate-prereq", _duplicate_prereq, "DUPLICATE_REFERENCE", "$.concepts[0].prerequisiteIds[1]"),
    ("checksum", _checksum, "CHECKSUM_MISMATCH", "$.assets[0].sha256"),
    ("asset-escape", _asset_escape, "INVALID_FIELD", "$.assets[0].path"),
    ("asset-missing", _asset_missing, "MISSING_ASSET", "$.assets[0].path"),
    ("rights", _rights_withdrawn, "RIGHTS_NOT_CLEARED", "$.items[0].sourceId"),
    ("playable-asset", _non_media_asset, "MISSING_PLAYABLE_ASSET", "$.items[0].assetIds"),
    ("duplicate-origin", _duplicate_origin, "DUPLICATE_ORIGIN", "$.sources[1].origin.id"),
    ("withdrawn-assets", _withdrawn_with_assets, "INVALID_FIELD", "$.items[0].assetIds"),
    ("probe-options", _probe_options, "INVALID_FIELD", "$.probes[0].options"),
    ("prompt-concept", _prompt_concept, "BROKEN_REFERENCE", "$.probes[0].promptId"),
    ("sense-concept", _sense_concept, "BROKEN_REFERENCE", "$.senses[0].conceptId"),
    ("feed-refs", _feed_without_cues, "UNSUPPORTED_CAPABILITY", "$.target.refs.cueIds"),
    ("ref-source", _starter_ref_missing_source, "BROKEN_REFERENCE", "$.target.refs.cueIds[0]"),
    ("admission-ready", _admission_ready_feed, "UNSUPPORTED_CAPABILITY", "$.target.admission.surfaces.feed.status"),
    ("admission-lexicon", _admission_lexicon, "UNSUPPORTED_CAPABILITY", "$.target.admission.capabilities[0]"),
    ("admission-dup", _admission_duplicate, "DUPLICATE_REFERENCE", "$.target.admission.capabilities[1]"),
    ("admission-segmentation", _admission_segmentation, "UNSUPPORTED_CAPABILITY",
     "$.target.admission.surfaces.segmentation.status"),
]


@pytest.mark.parametrize("change, code, path", [case[1:] for case in STRUCTURAL], ids=[c[0] for c in STRUCTURAL])
def test_structural_rejections(eo_pack, rejects, change, code, path):
    rejects(mutated(eo_pack, change), code, path)


def test_unsupported_schema(eo_pack, rejects):
    rejects(mutated(eo_pack, lambda p: p.update(schemaVersion=2)), "UNSUPPORTED_SCHEMA", "$.schemaVersion")


def test_boolean_schema_version_rejected(eo_pack, rejects):
    rejects(mutated(eo_pack, lambda p: p.update(schemaVersion=True)), "UNSUPPORTED_SCHEMA", "$.schemaVersion")


def test_duplicate_json_key_rejected(tmp_path):
    raw = (FIXTURES / "eo-v1/manifest.json").read_text(encoding="utf-8")
    (tmp_path / "manifest.json").write_text(raw.replace('"synthetic": true', '"synthetic": true, "synthetic": true'))
    with pytest.raises(manifest_module.PackError) as caught:
        manifest_module.load_pack(tmp_path)
    assert caught.value.details["code"] == "INVALID_JSON"


# ------------------------------------------------------- teaching readings


def _teaching(pack, reading_change=None):
    example = {
        "fr": "Saluton", "en": "Synthetic example",
        "reviewedReading": {"targetLanguageCode": "eo", "conceptId": "greetings",
                            "sourceText": "Saluton", "reading": "Synthetic reading"},
    }
    pack["concepts"][0]["teaching"] = {"rule": "Synthetic rule", "examples": [example]}
    if reading_change:
        reading_change(example["reviewedReading"])


READING = "$.concepts[0].teaching.examples[0].reviewedReading"


def test_teaching_reading_valid(eo_pack, load):
    load(mutated(eo_pack, _teaching))


@pytest.mark.parametrize("field, value, code", [
    ("targetLanguageCode", "fr", "BROKEN_REFERENCE"),
    ("conceptId", "another", "BROKEN_REFERENCE"),
    ("sourceText", "Saluton!", "INVALID_FIELD"),
    ("reading", " ", "INVALID_FIELD"),
])
def test_teaching_reading_rejections(eo_pack, rejects, field, value, code):
    pack = mutated(eo_pack, lambda p: _teaching(p, lambda r: r.update({field: value})))
    rejects(pack, code, f"{READING}.{field}")


# ------------------------------------------------------- media evidence


def test_media_annotation_inside_surrogate_pair(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["cues"][0]["annotations"][0]["start"] = 1
    rejects(mutated(media_pack, change), "INVALID_FIELD", f"{CUE}.annotations[0]")


def test_media_annotation_past_end(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["cues"][0]["annotations"][0]["end"] = 7
    rejects(mutated(media_pack, change), "INVALID_FIELD", f"{CUE}.annotations[0].end")


def test_media_cue_revision_mismatch(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["cues"][0]["itemRevision"] = 2
    rejects(mutated(media_pack, change), "BROKEN_REFERENCE", f"{CUE}.itemRevision")


def test_media_evidence_item_mismatch(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["evidence"]["revision"] = 2
    rejects(mutated(media_pack, change), "BROKEN_REFERENCE", "$.items[0].media.evidence.revision")


def test_media_duplicate_audience(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["evidence"]["rights"]["audiences"] = ["personal", "personal"]
    rejects(mutated(media_pack, change), "DUPLICATE_REFERENCE", "$.items[0].media.evidence.rights")


def test_media_cue_outside_window(media_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["evidence"]["asset"]["window"] = {"startMs": 10, "endMs": 300}
    rejects(mutated(media_pack, change), "INVALID_FIELD", CUE)


# ------------------------------------------------- reviewed script analysis


def _analysis(pack):
    return pack["items"][0]["media"]["cues"][0]["scriptAnalysis"]


def test_script_analysis_rejects_other_languages(media_pack, rejects):
    def change(pack):
        cue = pack["items"][0]["media"]["cues"][0]
        cue["scriptAnalysis"] = {"version": 1, "analyzerId": KO_ANALYZER,
                                 "words": [{"start": 2, "end": 5, "surface": "cue"}]}
    rejects(mutated(media_pack, change), "INVALID_FIELD", ANALYSIS)


def test_script_analysis_requires_source_language(ko_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["evidence"]["sourceLanguage"] = "en"
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", "$.items[0].media.evidence.sourceLanguage")


def test_script_analysis_split_surrogate_pair(ko_pack, rejects):
    # Offset 1 falls between the two UTF-16 code units of the leading emoji.
    def change(pack):
        _analysis(pack)["words"].insert(0, {"start": 1, "end": 2, "surface": " "})
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.words[0]")


def test_script_analysis_offset_beyond_text(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][1]["end"] = 11
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.words[1].end")


def test_script_analysis_counts_utf16_not_code_points(ko_pack, rejects):
    # Code-point offsets (2..5) instead of UTF-16 offsets (3..6) select the wrong slice.
    def change(pack):
        word = _analysis(pack)["words"][0]
        word.update(start=2, end=5)
        del word["morphemes"], word["senseId"], word["exampleProbeIds"]
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[0].surface")


def test_script_analysis_surface_must_match_slice(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][1]["surface"] = KO_TEXT[2:4]
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[1].surface")


def test_script_analysis_surface_keeps_unicode_form(ru_pack, rejects):
    import unicodedata

    def change(pack):
        word = _analysis(pack)["words"][0]
        word["surface"] = unicodedata.normalize("NFC", word["surface"])
    rejects(mutated(ru_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[0].surface")


def test_script_analysis_morpheme_surface(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][0]["morphemes"][1]["surface"] = KO_TEXT[3:4]
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[0].morphemes[1].surface")


def test_script_analysis_morpheme_outside_word(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][0]["morphemes"][1]["end"] = 7
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.words[0].morphemes[1].end")


def test_script_analysis_overlapping_words(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][1].update(start=5, end=9, surface=KO_TEXT[4:8])
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.words[1].start")


def test_script_analysis_requires_words(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"] = []
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.words")


def test_script_analysis_unknown_field(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["extra"] = "xyz"
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f'{ANALYSIS}["extra"]')


def test_script_analysis_version(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["version"] = 2
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.version")


def test_script_analysis_sense_without_annotation(ko_pack, rejects):
    def change(pack):
        pack["items"][0]["media"]["cues"][0]["annotations"] = []
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[0]")


def test_script_analysis_probe_ids_must_match_annotation(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][0]["exampleProbeIds"] = []
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[0]")


def test_script_analysis_sense_on_unannotated_range(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["words"][1]["senseId"] = pack["senses"][0]["id"]
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.words[1]")


def test_script_analysis_duplicate_answers(ko_pack, rejects):
    def change(pack):
        answers = _analysis(pack)["answers"]
        answers["accepted"] = [answers["canonical"]]
    rejects(mutated(ko_pack, change), "DUPLICATE_REFERENCE", f"{ANALYSIS}.answers")


@pytest.mark.parametrize("admission", [
    {"capabilities": [], "surfaces": {}, "analyzerID": "other-analyzer"},
    {"capabilities": [], "surfaces": {}},
    None,
])
def test_script_analysis_analyzer_must_match_admission(ko_pack, rejects, admission):
    def change(pack):
        if admission is None:
            del pack["target"]["admission"]
        else:
            pack["target"]["admission"] = admission
    rejects(mutated(ko_pack, change), "BROKEN_REFERENCE", f"{ANALYSIS}.analyzerId")


def test_script_analysis_analyzer_id_pattern(ko_pack, rejects):
    def change(pack):
        _analysis(pack)["analyzerId"] = "Not An Id"
    rejects(mutated(ko_pack, change), "INVALID_FIELD", f"{ANALYSIS}.analyzerId")


def test_load_fixture_is_isolated():
    first = load_fixture("eo-v1")
    first["target"]["code"] = "zz"
    assert load_fixture("eo-v1")["target"]["code"] == "eo"
    assert json.dumps(first)
