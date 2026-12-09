"""Configuration: one TOML file, overridable per value from the environment.

Every model name, language and threshold the worker uses comes from here, so a
new language or a swapped model is a config change, not a code change.

    OKIRI_SPEECH_CONFIG=/etc/okiri/worker.toml        # replaces the default file
    OKIRI_SPEECH__ASR__DEVICE=cuda                    # overrides [asr] device
    OKIRI_SPEECH__STREAMING__COMMIT_LAG_S=0.6         # values are parsed as TOML
"""
from __future__ import annotations

import copy
import os
import tomllib
from dataclasses import MISSING, dataclass, field, fields, is_dataclass
from pathlib import Path
from typing import Any, Mapping

DEFAULT_PATH = Path(__file__).resolve().parent.parent / "config" / "worker.toml"
ENV_FILE = "OKIRI_SPEECH_CONFIG"
ENV_PREFIX = "OKIRI_SPEECH__"


class ConfigError(ValueError):
    pass


@dataclass(frozen=True)
class ServiceConfig:
    auth_token_env: str = "OKIRI_SPEECH_TOKEN"
    max_audio_mb: int = 200
    max_audio_seconds: int = 10800
    allowed_url_schemes: tuple[str, ...] = ("https",)
    allowed_url_hosts: tuple[str, ...] = ()
    download_timeout_s: int = 120
    job_workers: int = 1


@dataclass(frozen=True)
class AsrLanguage:
    adapter: str
    adapter_path: str = ""


@dataclass(frozen=True)
class AsrConfig:
    base_model: str = "facebook/mms-1b-all"
    device: str = "auto"
    dtype_cpu: str = "float32"
    dtype_gpu: str = "float16"
    torch_threads: int = 4
    adapter_cache_size: int = 8
    sample_rate: int = 16000
    languages: Mapping[str, AsrLanguage] = field(default_factory=dict)


@dataclass(frozen=True)
class SegmentingConfig:
    max_window_s: float = 30.0
    min_window_s: float = 2.0
    silence_rel_threshold: float = 0.08
    silence_frame_ms: int = 20
    min_silence_ms: int = 300
    caption_max_s: float = 6.0
    caption_max_chars: int = 84
    caption_pause_split_s: float = 0.6


@dataclass(frozen=True)
class AlignmentConfig:
    frame_s: float = 0.02
    low_confidence: float = 0.55


@dataclass(frozen=True)
class StreamingConfig:
    commit_lag_s: float = 0.8
    max_buffer_s: float = 12.0
    left_context_s: float = 2.0
    require_agreement: bool = True
    agreement_tolerance_s: float = 0.2
    session_ttl_s: int = 120
    max_sessions: int = 64


@dataclass(frozen=True)
class CorrectionConfig:
    mode: str = "none"
    llm_model: str = ""
    llm_api_key_env: str = "OKIRI_SPEECH_LLM_KEY"
    max_confidence_to_correct: float = 0.85
    max_edit_ratio: float = 0.35


@dataclass(frozen=True)
class TtsLanguage:
    model: str
    licence: str = ""
    dev_only: bool = True


@dataclass(frozen=True)
class TtsConfig:
    sample_rate_out: int = 16000
    languages: Mapping[str, TtsLanguage] = field(default_factory=dict)


@dataclass(frozen=True)
class CodeSwitchConfig:
    native_recognizer: str = "mms"
    whisper_model: str = "small"
    whisper_compute_type: str = "int8"
    lid: str = "scores"
    lid_model: str = "facebook/mms-lid-126"
    native_margin: float = 0.12
    island_min_neighbours: int = 2
    min_native_span_s: float = 0.25
    lexicon_dir: str = ""
    lexicon_weight: float = 0.15
    text_weight: float = 1.0
    max_window_s: float = 8.0
    unsure_join_gap_s: float = 0.5
    text_lexicon_bonus: float = 0.5


@dataclass(frozen=True)
class StoreConfig:
    backend: str = "sqlite"
    sqlite_path: str = "data/speech.sqlite3"
    audio_dir: str = "data/audio"
    heldout_fraction: float = 0.1
    # Caption job rows (and anything left in them) are deleted this long after they
    # were created. The privacy policy promises at most 24 hours.
    job_retention_hours: float = 24.0
    # How often the worker sweeps old job rows, seconds (also swept on job traffic).
    job_prune_interval_s: float = 600.0


@dataclass(frozen=True)
class Config:
    service: ServiceConfig = field(default_factory=ServiceConfig)
    asr: AsrConfig = field(default_factory=AsrConfig)
    segmenting: SegmentingConfig = field(default_factory=SegmentingConfig)
    alignment: AlignmentConfig = field(default_factory=AlignmentConfig)
    streaming: StreamingConfig = field(default_factory=StreamingConfig)
    correction: CorrectionConfig = field(default_factory=CorrectionConfig)
    tts: TtsConfig = field(default_factory=TtsConfig)
    codeswitch: CodeSwitchConfig = field(default_factory=CodeSwitchConfig)
    store: StoreConfig = field(default_factory=StoreConfig)

    # Convenience lookups -------------------------------------------------
    def asr_language(self, lang: str) -> AsrLanguage:
        try:
            return self.asr.languages[lang]
        except KeyError:
            raise ConfigError(
                f"language {lang!r} has no ASR adapter in config [asr.languages]; "
                f"configured: {sorted(self.asr.languages)}"
            ) from None

    def tts_language(self, lang: str) -> TtsLanguage:
        try:
            return self.tts.languages[lang]
        except KeyError:
            raise ConfigError(
                f"language {lang!r} has no TTS model in config [tts.languages]; "
                f"configured: {sorted(self.tts.languages)}"
            ) from None


_NESTED = {
    ("asr", "languages"): AsrLanguage,
    ("tts", "languages"): TtsLanguage,
}


def _build(cls, data: Mapping[str, Any], path: tuple[str, ...] = ()):
    known = {f.name: f for f in fields(cls)}
    unknown = set(data) - set(known)
    if unknown:
        where = ".".join(path) or "top level"
        raise ConfigError(f"unknown config key(s) in {where}: {sorted(unknown)}")
    kwargs = {}
    for name, f in known.items():
        if name not in data:
            continue
        value = data[name]
        sub_path = path + (name,)
        if sub_path in _NESTED:
            item_cls = _NESTED[sub_path]
            if not isinstance(value, Mapping):
                raise ConfigError(f"{'.'.join(sub_path)} must be a table")
            kwargs[name] = {k: _build(item_cls, v, sub_path + (k,)) for k, v in value.items()}
        elif isinstance(f.default_factory, type) and is_dataclass(f.default_factory):  # type: ignore[arg-type]
            if not isinstance(value, Mapping):
                raise ConfigError(f"[{'.'.join(sub_path)}] must be a table")
            kwargs[name] = _build(f.default_factory, value, sub_path)
        else:
            if isinstance(value, list):
                value = tuple(value)
            kwargs[name] = value
    try:
        obj = cls(**kwargs)
    except TypeError as e:  # a required key is missing
        raise ConfigError(f"{'.'.join(path)}: {e}") from None
    _check_types(obj, path)
    return obj


def _check_types(obj, path):
    for f in fields(obj):
        v = getattr(obj, f.name)
        default = f.default
        if default is not MISSING and default is not None:
            if isinstance(default, bool) and not isinstance(v, bool):
                raise ConfigError(f"{'.'.join(path + (f.name,))} must be true/false")
            if isinstance(default, (int, float)) and not isinstance(default, bool):
                if isinstance(v, bool) or not isinstance(v, (int, float)):
                    raise ConfigError(f"{'.'.join(path + (f.name,))} must be a number")
            if isinstance(default, str) and not isinstance(v, str):
                raise ConfigError(f"{'.'.join(path + (f.name,))} must be a string")


def _validate(cfg: Config) -> None:
    def rng(name, v, lo, hi):
        if not (lo <= v <= hi):
            raise ConfigError(f"{name}={v} is outside [{lo}, {hi}]")

    rng("segmenting.max_window_s", cfg.segmenting.max_window_s, 1, 60)
    rng("segmenting.min_window_s", cfg.segmenting.min_window_s, 0, cfg.segmenting.max_window_s)
    rng("segmenting.silence_rel_threshold", cfg.segmenting.silence_rel_threshold, 0, 1)
    rng("alignment.low_confidence", cfg.alignment.low_confidence, 0, 1)
    rng("streaming.commit_lag_s", cfg.streaming.commit_lag_s, 0, cfg.streaming.max_buffer_s)
    rng("store.heldout_fraction", cfg.store.heldout_fraction, 0, 0.5)
    rng("store.job_retention_hours", cfg.store.job_retention_hours, 0.01, 24)
    rng("store.job_prune_interval_s", cfg.store.job_prune_interval_s, 1, 3600)
    rng("codeswitch.native_margin", cfg.codeswitch.native_margin, -1, 1)
    if cfg.correction.mode not in ("none", "llm"):
        raise ConfigError("correction.mode must be 'none' or 'llm'")
    if cfg.codeswitch.native_recognizer not in ("mms", "whisper", "provider"):
        raise ConfigError("codeswitch.native_recognizer must be mms, whisper or provider")
    if cfg.codeswitch.lid not in ("scores", "mms-lid"):
        raise ConfigError("codeswitch.lid must be 'scores' or 'mms-lid'")
    if cfg.store.backend not in ("sqlite",):
        raise ConfigError("store.backend must be 'sqlite' (Supabase SQL is in sql/, for review)")
    if cfg.asr.device not in ("auto", "cpu", "cuda", "mps"):
        raise ConfigError("asr.device must be auto, cpu, cuda or mps")
    for code, lang in cfg.asr.languages.items():
        if not lang.adapter.isalpha() or len(lang.adapter) != 3:
            raise ConfigError(f"asr.languages.{code}.adapter must be an ISO 639-3 code")
    bad_schemes = set(cfg.service.allowed_url_schemes) - {"https", "http"}
    if bad_schemes:
        raise ConfigError(f"service.allowed_url_schemes: unsupported {sorted(bad_schemes)}")


def _deep_set(d: dict, keys: list[str], raw: str) -> None:
    try:
        value = tomllib.loads(f"v = {raw}")["v"]
    except tomllib.TOMLDecodeError:
        value = raw  # bare strings
    for k in keys[:-1]:
        d = d.setdefault(k, {})
    d[keys[-1]] = value


def load_config(path: str | os.PathLike | None = None,
                env: Mapping[str, str] | None = None,
                overrides: Mapping[str, Any] | None = None) -> Config:
    env = os.environ if env is None else env
    path = Path(path or env.get(ENV_FILE) or DEFAULT_PATH)
    with open(path, "rb") as fh:
        data = tomllib.load(fh)
    data = copy.deepcopy(data)
    for key, raw in env.items():
        if key.startswith(ENV_PREFIX):
            parts = [p.lower() for p in key[len(ENV_PREFIX):].split("__") if p]
            if parts:
                _deep_set(data, parts, raw)
    if overrides:
        for dotted, value in overrides.items():
            keys = dotted.split(".")
            d = data
            for k in keys[:-1]:
                d = d.setdefault(k, {})
            d[keys[-1]] = value
    cfg = _build(Config, data)
    _validate(cfg)
    return cfg
