"""Turn scores into honest learner feedback.

Rule: never say more than the measurement supports. Every message is chosen from a confidence
level, and the confidence level comes from (a) audio quality, (b) whether the scorer is
calibrated for this language and contrast, and (c) how far the score sits from the threshold.
Numbers are never shown until a contrast is calibrated (owner decision D8: no percentages).
"""
from __future__ import annotations

from dataclasses import dataclass
from enum import Enum


class Confidence(str, Enum):
    NO_JUDGEMENT = "no_judgement"   # bad audio, wrong text, too short: say nothing about sounds
    PRACTICE = "practice"           # uncalibrated: show what we heard, no verdict
    INDICATIVE = "indicative"       # calibrated on simulated + native data only: soft verdicts
    CALIBRATED = "calibrated"       # passed the learner-audio calibration bar: firm verdicts


@dataclass(frozen=True)
class Thresholds:
    """Per-language, per-contrast cut points on GOP-SF (log probability, <= 0)."""
    good: float = -0.7      # above: the expected sound clearly wins
    poor: float = -3.0      # below: a competitor clearly wins
    min_snr_db: float = 12.0
    min_speech_sec: float = 0.4
    max_utterance_cer: float = 0.6   # free decode vs expected text; above = probably another sentence


DEFAULT = Thresholds()


@dataclass
class SoundFeedback:
    band: str            # "clear" | "close" | "unclear" | "none"
    message: str
    heard_as: str | None = None


def audio_gate(snr_db: float | None, speech_sec: float, cer: float | None,
               th: Thresholds = DEFAULT) -> str | None:
    """Return a notice if nothing should be judged, else None."""
    if speech_sec < th.min_speech_sec:
        return "I didn't catch enough speech. Try again, a little closer to the phone."
    if snr_db is not None and snr_db < th.min_snr_db:
        return "Too noisy to judge — try again somewhere quieter."
    if cer is not None and cer > th.max_utterance_cer:
        return "That sounded like a different line. Listen once more, then try again."
    return None


def band_for(sf: float, th: Thresholds = DEFAULT) -> str:
    if sf >= th.good:
        return "clear"
    if sf <= th.poor:
        return "unclear"
    return "close"


def sound_message(sound: str, sf: float, heard_as: str | None, confidence: Confidence,
                  th: Thresholds = DEFAULT, tip: str | None = None) -> SoundFeedback:
    """Wording for one target sound, by confidence level.

    heard_as is shown only when the scorer is at least INDICATIVE and a competitor actually
    beat the expected sound; a deletion ("") is phrased as "sounded dropped".
    """
    if confidence == Confidence.NO_JUDGEMENT:
        return SoundFeedback("none", "")
    band = band_for(sf, th)
    if confidence == Confidence.PRACTICE:
        # describe, don't judge
        if band == "clear":
            return SoundFeedback(band, f"We heard “{sound}”.")
        return SoundFeedback(band, f"Listen to “{sound}” in the native line, then try it again."
                             + (f" {tip}" if tip else ""))
    soft = confidence == Confidence.INDICATIVE
    if band == "clear":
        return SoundFeedback(band, f"“{sound}” sounded right." if not soft else f"“{sound}” sounded good.")
    if heard_as is not None:
        heard = "dropped" if heard_as == "" else f"closer to “{heard_as}”"
        lead = "It may have sounded" if soft else "It sounded"
        msg = f"{lead} {heard} than “{sound}”."
    else:
        msg = f"“{sound}” wasn't quite clear." if soft else f"“{sound}” needs work."
    return SoundFeedback(band, msg + (f" {tip}" if tip else ""), heard_as)


def tone_message(agree_fraction: float, pairs: int, confidence: Confidence,
                 pitch_sd: float | None = None) -> str:
    """Wording for the reference-free tone check (tonal languages).

    "Level" is said only when the pitch range really was small (pitch_sd < 0.8 semitones);
    otherwise low agreement means tones moved the wrong way, which is a different tip.
    """
    if confidence == Confidence.NO_JUDGEMENT or pairs < 3:
        return "Compare your pitch line with the native one."
    if confidence == Confidence.PRACTICE:
        return "Your pitch line is shown against the native one — do the rises and falls match?"
    if agree_fraction >= 0.8:
        return "Your tones moved the right way." if confidence == Confidence.CALIBRATED else \
            "Your tones seemed to move the right way."
    if agree_fraction >= 0.6:
        return "Most of your tones moved the right way; the marked syllables are worth another try."
    if pitch_sd is not None and pitch_sd < 0.8:
        return "Your pitch stayed quite level. Exaggerate the highs and lows, like the native line."
    return "Some tones moved the other way. Listen to the marked syllables and try again."


def contour_message(corr: float, range_ratio: float, confidence: Confidence) -> str:
    """Wording for the shadowing pitch-line overlay (any language)."""
    if confidence in (Confidence.NO_JUDGEMENT,) or corr != corr:
        return "Here is your pitch line against the native one."
    if range_ratio < 0.5:
        return "Your voice was flatter than the native speaker's. Let it rise and fall more."
    if confidence == Confidence.PRACTICE:
        return "Here is your pitch line against the native one."
    if corr >= 0.6:
        return "Your melody followed the native speaker closely."
    if corr >= 0.3:
        return "Your melody followed the native speaker in places."
    return "Your melody went its own way. Shadow the native line once more."
