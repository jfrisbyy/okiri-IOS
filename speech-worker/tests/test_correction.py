import json

from okiri_speech.config import CorrectionConfig
from okiri_speech.correction import (LlmCorrector, NullCorrector, apply_correction,
                                     correct_segments)
from okiri_speech.types import Segment, Word


def seg():
    ws = [Word("basalelaka", 0.0, 0.6, 0.95, "ln"), Word("mosala", 0.7, 1.1, 0.9, "ln"),
          Word("bisango", 1.2, 1.7, 0.4, "ln", low_confidence=True),
          Word("oyo", 1.8, 2.0, 0.9, "ln")]
    return Segment(0.0, 2.0, ws, "ln")


def test_replacement_is_marked_and_heard_text_kept():
    s = apply_correction(seg(), "basalelaka mosala bisengo oyo", by="llm:test")
    assert s.text == "basalelaka mosala bisengo oyo"
    assert s.heard_text == "basalelaka mosala bisango oyo"
    w = s.words[2]
    assert w.source == "corrected" and w.heard == "bisango" and w.confidence is None
    assert (w.start, w.end) == (1.2, 1.7) and w.timing == "interpolated"
    assert [x.source for x in s.words] == ["heard", "heard", "corrected", "heard"]
    assert len(s.corrections) == 1
    c = s.corrections[0]
    assert (c.heard, c.corrected, c.by, c.word_start, c.word_end) == ("bisango", "bisengo", "llm:test", 2, 3)
    # confidence is computed from heard words only
    assert abs(s.confidence - (0.95 + 0.9 + 0.9) / 3) < 1e-9


def test_insertion_and_deletion():
    s = apply_correction(seg(), "basalelaka mosala na bisango", by="x")
    assert s.text == "basalelaka mosala na bisango"
    assert s.heard_text == "basalelaka mosala bisango oyo"
    kinds = [(c.heard, c.corrected) for c in s.corrections]
    assert ("", "na") in kinds and ("oyo", "") in kinds
    ins = next(w for w in s.words if w.text == "na")
    assert ins.source == "corrected" and 1.1 <= ins.start <= ins.end <= 1.2


def test_large_rewrites_are_rejected():
    s0 = seg()
    s = apply_correction(s0, "a completely different sentence here", by="x", max_edit_ratio=0.35)
    assert s is s0


def test_unchanged_text_is_noop():
    s0 = seg()
    assert apply_correction(s0, "Basalelaka mosala bisango oyo", by="x") is s0


def test_aligner_timing_used_when_given():
    def aligner(start, end, text):
        return [Word(t, start + 0.05, end - 0.05, 0.8, "ln") for t in text.split()]
    s = apply_correction(seg(), "basalelaka mosala bisengo oyo", by="x", aligner=aligner)
    w = s.words[2]
    assert w.timing == "aligned" and w.source == "corrected" and w.confidence is None
    assert abs(w.start - 1.25) < 1e-9


def test_llm_stub_without_client_does_nothing():
    c = LlmCorrector(CorrectionConfig(mode="llm"))
    assert c.propose(seg(), "ln") is None


def test_llm_corrector_prompt_and_reply():
    seen = {}

    def complete(prompt):
        seen["p"] = prompt
        return json.dumps({"text": "basalelaka mosala bisengo oyo"})
    c = LlmCorrector(CorrectionConfig(mode="llm", llm_model="m"), complete)
    out = correct_segments([seg()], c, CorrectionConfig(max_edit_ratio=0.5), "ln")
    assert "Lingala" in seen["p"] and "bisango*" in seen["p"]
    assert out[0].corrections[0].by == "llm:m"


def test_llm_skips_confident_segments_and_bad_json():
    s = seg()
    for w in s.words:
        w.confidence = 0.99
    c = LlmCorrector(CorrectionConfig(mode="llm"), lambda p: "not json")
    assert c.propose(s, "ln") is None
    c2 = LlmCorrector(CorrectionConfig(mode="llm"), lambda p: "not json")
    assert c2.propose(seg(), "ln") is None
    assert correct_segments([seg()], NullCorrector(), CorrectionConfig(), "ln")[0].corrections == []


def test_to_dict_marks_sources():
    d = apply_correction(seg(), "basalelaka mosala bisengo oyo", by="x").to_dict()
    assert d["words"][2]["source"] == "corrected" and d["words"][2]["heard"] == "bisango"
    assert "heard" not in d["words"][0]
    assert d["heard_text"] != d["text"]
