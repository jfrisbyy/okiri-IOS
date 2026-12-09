import pytest

from okiri_speech.config import ConfigError, load_config


def test_default_config_loads():
    cfg = load_config(env={})
    assert cfg.asr.base_model == "facebook/mms-1b-all"
    assert cfg.asr_language("ln").adapter == "lin"
    assert cfg.tts_language("ln").dev_only is True
    assert cfg.service.allowed_url_schemes == ("https",)


def test_env_override_is_parsed_as_toml():
    cfg = load_config(env={"OKIRI_SPEECH__STREAMING__COMMIT_LAG_S": "0.5",
                           "OKIRI_SPEECH__ASR__DEVICE": "cpu"})
    assert cfg.streaming.commit_lag_s == 0.5
    assert cfg.asr.device == "cpu"


def test_new_language_is_config_only(tmp_path):
    cfg = load_config(env={}, overrides={"asr.languages.yo": {"adapter": "yor"}})
    assert cfg.asr_language("yo").adapter == "yor"


def test_unknown_language_raises():
    cfg = load_config(env={})
    with pytest.raises(ConfigError, match="no ASR adapter"):
        cfg.asr_language("xx")


@pytest.mark.parametrize("override", [
    {"asr.bogus": 1},
    {"correction.mode": "magic"},
    {"segmenting.silence_rel_threshold": 2.0},
    {"asr.languages.ln": {"adapter": "lingala"}},
    {"streaming.commit_lag_s": "fast"},
    {"service.allowed_url_schemes": ["file"]},
])
def test_bad_values_rejected(override):
    with pytest.raises(ConfigError):
        load_config(env={}, overrides=override)


def test_config_file_from_env(tmp_path):
    p = tmp_path / "w.toml"
    p.write_text('[asr]\nbase_model = "my/model"\n[asr.languages]\nln = { adapter = "lin" }\n')
    cfg = load_config(env={"OKIRI_SPEECH_CONFIG": str(p)})
    assert cfg.asr.base_model == "my/model"
    assert cfg.segmenting.max_window_s == 30.0  # defaults fill the rest


def test_job_retention_defaults_to_24h_and_cannot_exceed_it():
    cfg = load_config(env={})
    assert cfg.store.job_retention_hours == 24.0
    assert cfg.store.job_prune_interval_s > 0
    with pytest.raises(ConfigError, match="job_retention_hours"):
        load_config(env={"OKIRI_SPEECH__STORE__JOB_RETENTION_HOURS": "48"})
