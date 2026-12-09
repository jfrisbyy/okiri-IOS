import io
import sqlite3
import time
from concurrent.futures import ThreadPoolExecutor
from threading import Barrier, Event

import numpy as np
import pytest
import soundfile as sf
from fastapi.testclient import TestClient

from okiri_speech import api as speech_api
from okiri_speech.api import create_app
from okiri_speech.asr.base import RecognitionResult
from okiri_speech.config import load_config
from okiri_speech.engine import Engine
from okiri_speech.store import Store
from okiri_speech.types import Word

SR = 16000


class FakeRec:
    name = "fake"

    def languages(self):
        return ["ln", "fr", "en"]

    def recognize(self, audio, lang, offset_s=0.0, keep_log_probs=False):
        dur = len(audio) / SR
        words = []
        t = 0.1
        while t + 0.3 <= dur:
            words.append(Word(f"{lang}{int(offset_s + t)}", offset_s + t, offset_s + t + 0.3, 0.9, lang))
            t += 0.5
        return RecognitionResult(words, lang, model=f"fake:{lang}")

    def align(self, audio, lang, text, offset_s=0.0, source="heard"):
        n = len(text.split())
        d = len(audio) / SR
        return [Word(t, offset_s + i * d / n, offset_s + (i + 1) * d / n, 0.8, lang, source=source,
                     timing="aligned") for i, t in enumerate(text.split())]


class FakeTts:
    def languages(self):
        return {"ln": {"model": "fake", "licence": "x", "dev_only": True}}

    def synthesize(self, text, lang):
        return np.zeros(1600, dtype=np.float32), SR


def wav(sec=2.0):
    buf = io.BytesIO()
    t = np.arange(int(sec * SR)) / SR
    sf.write(buf, 0.3 * np.sin(2 * np.pi * 200 * t), SR, format="WAV", subtype="PCM_16")
    return buf.getvalue()


@pytest.fixture
def client(tmp_path, monkeypatch):
    monkeypatch.setenv("OKIRI_SPEECH_TOKEN", "secret-token")
    cfg = load_config(env={})
    store = Store(tmp_path / "db", tmp_path / "audio")
    eng = Engine(cfg, recognizer=FakeRec(), tts=FakeTts())
    app = create_app(cfg, eng, store)
    c = TestClient(app)
    c.headers["Authorization"] = "Bearer secret-token"
    return c


def wait_job(client, jid):
    for _ in range(100):
        job = client.get(f"/v1/captions/jobs/{jid}").json()
        if job["status"] in ("done", "failed"):
            return job
        time.sleep(0.05)
    raise AssertionError("job did not finish")


def test_auth_required(client):
    assert client.get("/health").status_code == 200
    r = client.get("/v1/languages", headers={"Authorization": "Bearer nope"})
    assert r.status_code == 401


def test_languages(client):
    d = client.get("/v1/languages").json()
    assert d["asr"]["ln"]["adapter"] == "lin" and "CC-BY-NC" in d["asr_licence"]


def test_caption_upload_job_and_store(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("a.wav", wav(), "audio/wav")},
                    data={"lang": "ln", "store": "true", "licence": "okiri-consent-v1",
                          "consent_scope": "training", "source_kind": "learner_speech"})
    assert r.status_code == 202
    job = wait_job(client, r.json()["job_id"])
    assert job["status"] == "done", job
    res = job["result"]
    assert res["segments"] and res["segments"][0]["words"][0]["source"] == "heard"
    assert res["real_time_factor"] >= 0
    clip = client.get(f"/v1/clips/{res['clip_id']}").json()
    assert clip["captions"][0]["kind"] == "asr"
    assert clip["captions"][0]["model_licence"] == "CC-BY-NC-4.0"


def test_caption_result_is_delivered_once_then_nulled(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("chunk.m4a", wav(), "audio/wav")},
                    data={"lang": "ln", "source_kind": "learner_speech", "consent_scope": "none"})
    jid = r.json()["job_id"]
    job = wait_job(client, jid)
    assert job["status"] == "done" and job["result"]["segments"] and job["delivered"] is True
    again = client.get(f"/v1/captions/jobs/{jid}").json()
    assert again["status"] == "done" and again["result"] is None and again["input"] == {}
    assert again["delivered"] is True


def test_old_job_rows_are_pruned(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("a.wav", wav(), "audio/wav")},
                    data={"lang": "ln"})
    jid = r.json()["job_id"]
    wait_job(client, jid)
    st = client.app.state
    hours = st.cfg.store.job_retention_hours
    # Not yet old: the forced sweep keeps it.
    assert st.prune_jobs(force=True) == 0
    assert client.get(f"/v1/captions/jobs/{jid}").status_code == 200
    # Older than the retention: gone, whatever its state.
    import okiri_speech.api as api_mod
    real = api_mod.time.time
    try:
        api_mod.time.time = lambda: real() + hours * 3600 + 60
        assert st.prune_jobs(force=True) == 1
    finally:
        api_mod.time.time = real
    assert client.get(f"/v1/captions/jobs/{jid}").status_code == 404


def test_concurrent_caption_upload_reuses_one_job(client):
    key = "a" * 64
    original = wav()
    barrier = Barrier(2)

    def send(audio, *, filename="a.wav", lang="ln"):
        return client.post("/v1/captions/jobs/upload",
                           headers={"Idempotency-Key": key},
                           files={"file": (filename, audio, "audio/wav")},
                           data={"lang": lang, "store": "true", "licence": "okiri-consent-v1",
                                 "consent_scope": "training", "source_kind": "learner_speech"})

    def send_together(filename):
        barrier.wait(timeout=5)
        return send(original, filename=filename)

    with ThreadPoolExecutor(max_workers=2) as threads:
        replies = list(threads.map(send_together, ("original.wav", "retry.wav")))
    assert sorted(r.status_code for r in replies) == [200, 202]
    assert {r.json()["job_id"] for r in replies} == {key}
    assert send(wav(sec=1)).status_code == 409
    assert send(original, lang="fr").status_code == 409

    job = wait_job(client, key)
    assert job["status"] == "done"
    assert "request_digest" not in job["input"]
    retry = send(original)
    assert retry.status_code == 200 and retry.json() == {"job_id": key, "status": "done"}

def test_upload_retry_recovers_queued_job_after_submission_is_lost(tmp_path, monkeypatch):
    monkeypatch.setenv("OKIRI_SPEECH_TOKEN", "secret-token")
    cfg = load_config(env={})
    engine = Engine(cfg, recognizer=FakeRec(), tts=FakeTts())
    store = Store(tmp_path / "db", tmp_path / "audio")
    class UnavailablePool(ThreadPoolExecutor):
        def submit(self, *_args, **_kwargs):
            raise RuntimeError("synthetic worker shutdown before submit")

    with monkeypatch.context() as failing:
        failing.setattr(speech_api, "ThreadPoolExecutor", UnavailablePool)
        failed_client = TestClient(create_app(cfg, engine, store), raise_server_exceptions=False)

    key = "b" * 64
    audio = wav()

    def send(c):
        return c.post("/v1/captions/jobs/upload",
                      headers={"Authorization": "Bearer secret-token", "Idempotency-Key": key},
                      files={"file": ("synthetic.wav", audio, "audio/wav")},
                      data={"lang": "ln", "store": "true", "licence": "okiri-consent-v1",
                            "consent_scope": "training", "source_kind": "learner_speech"})

    assert send(failed_client).status_code == 503
    assert store.get_job(key)["status"] == "queued"

    # Two app instances share the queued row and both try to run it.
    restarted = [TestClient(create_app(cfg, engine, Store(tmp_path / "db", tmp_path / "audio"))) for _ in range(2)]
    for c in restarted:
        c.headers["Authorization"] = "Bearer secret-token"
    barrier = Barrier(2)
    start_job = Store.start_job

    def start_together(st, jid):
        barrier.wait(timeout=5)
        return start_job(st, jid)

    with monkeypatch.context() as concurrent:
        concurrent.setattr(Store, "start_job", start_together)
        with ThreadPoolExecutor(max_workers=2) as threads:
            replies = list(threads.map(send, restarted))
        assert [r.status_code for r in replies] == [200, 200]
        assert {r.json()["job_id"] for r in replies} == {key}
        assert wait_job(restarted[0], key)["status"] == "done"

    assert send(restarted[0]).status_code == 200
    with sqlite3.connect(tmp_path / "db") as db:
        assert db.execute("select count(*) from clips").fetchone() == (1,)

def test_concurrent_retry_waits_until_submission_succeeds(tmp_path, monkeypatch):
    monkeypatch.setenv("OKIRI_SPEECH_TOKEN", "secret-token")
    first_submit = Event()
    found_retry = Event()
    put_upload = Store.put_caption_upload

    class FailFirstSubmit(ThreadPoolExecutor):
        def submit(self, *args, **kwargs):
            if not first_submit.is_set():
                first_submit.set()
                assert found_retry.wait(timeout=5)
                raise RuntimeError("synthetic worker shutdown before submit")
            return super().submit(*args, **kwargs)

    def observe_retry(st, *args, **kwargs):
        created, status = put_upload(st, *args, **kwargs)
        if not created:
            found_retry.set()
        return created, status

    monkeypatch.setattr(speech_api, "ThreadPoolExecutor", FailFirstSubmit)
    monkeypatch.setattr(Store, "put_caption_upload", observe_retry)
    cfg = load_config(env={})
    engine = Engine(cfg, recognizer=FakeRec(), tts=FakeTts())
    store = Store(tmp_path / "db", tmp_path / "audio")
    client = TestClient(create_app(cfg, engine, store))
    client.headers["Authorization"] = "Bearer secret-token"
    key = "c" * 64
    audio = wav()

    def send():
        return client.post("/v1/captions/jobs/upload", headers={"Idempotency-Key": key},
                           files={"file": ("synthetic.wav", audio, "audio/wav")}, data={"lang": "ln"})

    with ThreadPoolExecutor(max_workers=2) as threads:
        first = threads.submit(send)
        assert first_submit.wait(timeout=5)
        retry = threads.submit(send)
        assert first.result(timeout=5).status_code == 503
        assert retry.result(timeout=5).status_code == 200
    assert wait_job(client, key)["status"] == "done"

def test_store_needs_licence(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("a.wav", wav(), "audio/wav")},
                    data={"lang": "ln", "store": "true"})
    assert r.status_code == 400


def test_caption_url_rejects_private_and_http(client):
    for url in ["http://example.com/a.wav", "https://127.0.0.1/a.wav", "file:///etc/passwd"]:
        r = client.post("/v1/captions/jobs", json={"lang": "ln", "audio_url": url})
        assert r.status_code == 400, url


def test_unknown_language(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("a.wav", wav(), "audio/wav")},
                    data={"lang": "xx"})
    assert r.status_code == 400


def test_stream_chunks(client):
    pcm = (np.zeros(SR, dtype=np.int16)).tobytes()
    sid = "sess-12345"
    r1 = client.post(f"/v1/asr/stream/{sid}?lang=ln", content=pcm).json()
    assert "final" in r1 and "interim" in r1
    r2 = client.post(f"/v1/asr/stream/{sid}?lang=ln", content=pcm).json()
    r3 = client.post(f"/v1/asr/stream/{sid}?lang=ln&final=true", content=pcm).json()
    total = len(r1["final"]) + len(r2["final"]) + len(r3["final"])
    assert total == 6 and r3["interim"] == []
    assert client.post("/v1/asr/stream/bad?lang=ln", content=pcm).status_code == 400


def test_websocket_stream(client):
    pcm = (np.zeros(SR, dtype=np.int16)).tobytes()
    with client.websocket_connect("/v1/asr/ws?lang=ln&token=secret-token") as ws:
        ws.send_bytes(pcm)
        a = ws.receive_json()
        ws.send_text("final")
        b = ws.receive_json()
    assert b["done"] is True and len(a["final"]) + len(b["final"]) == 2


def test_codeswitch_endpoint(client):
    r = client.post("/v1/codeswitch", files={"file": ("a.wav", wav(1.0), "audio/wav")},
                    data={"target_lang": "ln", "native_lang": "fr"})
    assert r.status_code == 200
    d = r.json()
    assert d["runs"] and d["models"]["native"] == "fake:fr"


def test_align_endpoint(client):
    r = client.post("/v1/align", files={"file": ("a.wav", wav(1.0), "audio/wav")},
                    data={"lang": "ln", "text": "mbote na yo"})
    assert [w["text"] for w in r.json()["words"]] == ["mbote", "na", "yo"]


def test_tts_endpoint(client):
    r = client.post("/v1/tts", json={"lang": "ln", "text": "mbote"})
    assert r.status_code == 200 and r.headers["content-type"] == "audio/wav"
    assert r.headers["X-Okiri-TTS-Dev-Only"] == "true"
    assert client.post("/v1/tts", json={"lang": "xx", "text": "a"}).status_code == 400


def test_corrections_flow(client):
    r = client.post("/v1/captions/jobs/upload", files={"file": ("a.wav", wav(), "audio/wav")},
                    data={"lang": "ln", "store": "true", "licence": "l", "consent_scope": "training",
                          "source_kind": "learner_speech"})
    res = wait_job(client, r.json()["job_id"])["result"]
    body = {"clip_id": res["clip_id"], "caption_id": res["caption_id"], "start_s": 0.1, "end_s": 0.4,
            "heard_text": "ln0", "corrected_text": "mbote", "corrector_kind": "native_reviewer",
            "corrector_ref": "rev-1"}
    r = client.post("/v1/corrections", json=body)
    assert r.status_code == 201
    cid = r.json()["correction_id"]
    assert client.post(f"/v1/corrections/{cid}/review",
                       json={"status": "accepted", "reviewer_ref": "rev-2"}).status_code == 200
    bad = dict(body, corrector_kind="robot")
    assert client.post("/v1/corrections", json=bad).status_code == 400
