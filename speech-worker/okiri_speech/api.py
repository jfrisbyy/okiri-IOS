"""HTTP API (FastAPI). Run: uvicorn okiri_speech.api:app --host 0.0.0.0 --port 8080

All /v1 routes need `Authorization: Bearer <token>` where the token is in the
environment variable named by [service] auth_token_env. The caller is Okiri's
Edge Functions (service to service), never the phone directly; the phone's
own audio for live speaking reaches the worker through `speak-token`-style
short-lived grants if that is ever needed (see docs/speech-worker.md).
"""
from __future__ import annotations

import hashlib
import json
import os
import secrets
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from typing import Optional

from fastapi import (Body, Depends, FastAPI, File, Form, Header, HTTPException, Query, Request,
                     UploadFile, WebSocket, WebSocketDisconnect)
from fastapi.responses import Response
from pydantic import BaseModel, Field

from . import __version__
from .audio import AudioError, decode, fetch, pcm16_to_float, to_wav_bytes, validate_url
from .config import Config, ConfigError, load_config
from .engine import Engine
from .store import SOURCE_KINDS, Store, StoreError

LANG_RE = r"^[a-z]{2,3}$"


class CaptionJobIn(BaseModel):
    lang: str = Field(pattern=LANG_RE)
    audio_url: str
    correct: bool = False
    store: bool = False
    source_kind: str = "feed_clip"
    source_ref: Optional[str] = Field(default=None, max_length=512)
    licence: Optional[str] = Field(default=None, max_length=128)
    consent_scope: str = "service_only"


class TtsIn(BaseModel):
    lang: str = Field(pattern=LANG_RE)
    text: str = Field(min_length=1, max_length=1000)


class CorrectionIn(BaseModel):
    clip_id: str
    caption_id: str
    start_s: float = Field(ge=0)
    end_s: float = Field(ge=0)
    heard_text: str = Field(max_length=2000)
    corrected_text: str = Field(max_length=2000)
    corrector_kind: str
    corrector_ref: Optional[str] = Field(default=None, max_length=128)


def create_app(cfg: Config | None = None, engine: Engine | None = None,
               store: Store | None = None) -> FastAPI:
    cfg = cfg or load_config()
    engine = engine or Engine(cfg)
    app = FastAPI(title="Okiri speech worker", version=__version__)
    pool = ThreadPoolExecutor(max_workers=cfg.service.job_workers, thread_name_prefix="caption")
    store_lock = threading.Lock()
    pending_lock = threading.Lock()
    pending_captions: set[str] = set()
    state: dict = {"store": store, "pruned_at": 0.0}

    def get_store() -> Store:
        with store_lock:
            if state["store"] is None:
                state["store"] = Store.from_config(cfg)
            return state["store"]

    def prune_jobs(force: bool = False) -> int:
        """Deletes job rows past store.job_retention_hours; at most once per interval unless forced."""
        now = time.time()
        with store_lock:
            if not force and now - state["pruned_at"] < cfg.store.job_prune_interval_s:
                return 0
            state["pruned_at"] = now
        try:
            return get_store().prune_jobs(cfg.store.job_retention_hours * 3600, now=now)
        except Exception:  # never fail a request over the sweep; the timer retries
            return 0

    stop = threading.Event()

    def prune_loop() -> None:
        while not stop.wait(cfg.store.job_prune_interval_s):
            prune_jobs()

    threading.Thread(target=prune_loop, name="job-prune", daemon=True).start()

    def auth(authorization: str = Header(default="")) -> None:
        token = os.environ.get(cfg.service.auth_token_env, "")
        if not token:
            if os.environ.get("OKIRI_SPEECH_ALLOW_NO_AUTH") == "1":
                return
            raise HTTPException(503, "worker has no auth token configured")
        given = authorization.removeprefix("Bearer ").strip()
        if not secrets.compare_digest(given.encode(), token.encode()):
            raise HTTPException(401, "bad token")

    def check_lang(lang: str) -> None:
        try:
            cfg.asr_language(lang)
        except ConfigError as e:
            raise HTTPException(400, str(e)) from None

    max_bytes = cfg.service.max_audio_mb * 1024 * 1024

    async def read_upload(f: UploadFile) -> bytes:
        data = await f.read(max_bytes + 1)
        if len(data) > max_bytes:
            raise HTTPException(413, "audio too large")
        return data

    def decode_or_400(data: bytes):
        try:
            return decode(data, cfg.asr.sample_rate)
        except AudioError as e:
            raise HTTPException(400, str(e)) from None

    # ------------------------------------------------------------------ meta
    @app.get("/health")
    def health():
        return {"ok": True, "version": __version__}

    @app.get("/v1/languages", dependencies=[Depends(auth)])
    def languages():
        return {
            "asr": {k: {"adapter": v.adapter, "custom_adapter": bool(v.adapter_path)}
                    for k, v in cfg.asr.languages.items()},
            "asr_model": cfg.asr.base_model,
            "asr_licence": "CC-BY-NC-4.0 (MMS): development only",
            "tts": engine.tts.languages(),
        }

    # ------------------------------------------------------------ captioning
    def run_caption_job(jid: str, data: bytes | None, req: dict) -> None:
        st = get_store()
        if not st.start_job(jid):
            return
        try:
            if data is None:
                data = fetch(req["audio_url"], cfg.service)
            audio = decode(data, cfg.asr.sample_rate)
            res = engine.caption(audio, req["lang"], correct=req.get("correct", False)).to_dict()
            if req.get("store"):
                clip_id = st.add_clip(
                    lang=req["lang"], audio=to_wav_bytes(audio, cfg.asr.sample_rate),
                    duration_s=res["duration_s"], sample_rate=cfg.asr.sample_rate,
                    source_kind=req["source_kind"], source_ref=req.get("source_ref"),
                    licence=req["licence"], consent_scope=req["consent_scope"])
                cap_id = st.add_caption(
                    clip_id, kind="asr+llm" if res["corrected_by"] else "asr", text=res["text"],
                    heard_text=res["heard_text"], segments=res["segments"], model=res["model"],
                    model_licence="CC-BY-NC-4.0")
                for seg in res["segments"]:
                    for c in seg["corrections"]:
                        st.add_correction(clip_id, cap_id, start_s=c["start"], end_s=c["end"],
                                          heard_text=c["heard"], corrected_text=c["corrected"],
                                          corrector_kind="llm", corrector_ref=c["by"])
                res["clip_id"], res["caption_id"] = clip_id, cap_id
            st.update_job(jid, "done", result=res)
        except Exception as e:  # recorded on the job; the API stays up
            st.update_job(jid, "failed", error=f"{type(e).__name__}: {e}"[:500])

    def queue_caption_job(jid: str, data: bytes | None, req: dict) -> None:
        with pending_lock:
            if jid in pending_captions:
                return
            try:
                future = pool.submit(run_caption_job, jid, data, req)
            except RuntimeError:
                raise HTTPException(503, "caption worker unavailable") from None
            pending_captions.add(jid)

        def release(_future) -> None:
            with pending_lock:
                pending_captions.discard(jid)

        future.add_done_callback(release)

    def _validate_job(req: dict) -> None:
        check_lang(req["lang"])
        if req.get("store"):
            if req.get("source_kind") not in SOURCE_KINDS:
                raise HTTPException(400, f"source_kind must be one of {SOURCE_KINDS}")
            if not req.get("licence"):
                raise HTTPException(400, "storing a clip needs its licence")

    @app.post("/v1/captions/jobs", status_code=202, dependencies=[Depends(auth)])
    def caption_job_url(body: CaptionJobIn):
        req = body.model_dump()
        _validate_job(req)
        try:
            validate_url(body.audio_url, cfg.service)
        except AudioError as e:
            raise HTTPException(400, str(e)) from None
        prune_jobs()
        jid = get_store().create_job("caption", body.lang, {k: v for k, v in req.items()})
        queue_caption_job(jid, None, req)
        return {"job_id": jid, "status": "queued"}

    @app.post("/v1/captions/jobs/upload", status_code=202, dependencies=[Depends(auth)])
    async def caption_job_upload(response: Response, lang: str = Form(..., pattern=LANG_RE),
                                 file: UploadFile = File(...),
                                 correct: bool = Form(False), store: bool = Form(False),
                                 source_kind: str = Form("feed_clip"),
                                 source_ref: Optional[str] = Form(None),
                                 licence: Optional[str] = Form(None),
                                 consent_scope: str = Form("service_only"),
                                 idempotency_key: str | None = Header(default=None, pattern=r"^[a-f0-9]{64}$")):
        req = dict(lang=lang, correct=correct, store=store, source_kind=source_kind,
                   source_ref=source_ref, licence=licence, consent_scope=consent_scope)
        _validate_job(req)
        data = await read_upload(file)
        prune_jobs()
        st = get_store()
        job_input = {**req, "filename": file.filename}
        if idempotency_key is None:
            jid = st.create_job("caption", lang, job_input)
        else:
            jid = idempotency_key
            fingerprint = {**req, "audio_sha256": hashlib.sha256(data).hexdigest()}
            request_digest = hashlib.sha256(json.dumps(fingerprint, sort_keys=True).encode()).hexdigest()
            try:
                created, status = st.put_caption_upload(jid, lang, job_input, request_digest)
            except StoreError as e:
                raise HTTPException(409, str(e)) from None
            if not created:
                # A preceding worker may have stopped after inserting the queued row.
                # The upload retry supplies the audio again. SQLite gates execution.
                if status == "queued":
                    queue_caption_job(jid, data, req)
                response.status_code = 200
                return {"job_id": jid, "status": status}
        queue_caption_job(jid, data, req)
        return {"job_id": jid, "status": "queued"}

    @app.get("/v1/captions/jobs/{job_id}", dependencies=[Depends(auth)])
    def caption_job_status(job_id: str):
        # A finished job's result is handed over once, then nulled (Store.deliver_job).
        prune_jobs()
        job = get_store().deliver_job(job_id)
        if not job:
            raise HTTPException(404, "no such job")
        job["input"].pop("request_digest", None)
        return job

    # -------------------------------------------------------- live (chunked)
    @app.post("/v1/asr/stream/{session_id}", dependencies=[Depends(auth)])
    async def stream_chunk(session_id: str, request: Request,
                           lang: str = Query(..., pattern=LANG_RE),
                           final: bool = Query(False),
                           encoding: str = Query("pcm16", pattern="^(pcm16|wav)$")):
        """Body: raw little-endian PCM16 mono at the model rate, or a WAV file."""
        check_lang(lang)
        if not (8 <= len(session_id) <= 64 and session_id.replace("-", "").replace("_", "").isalnum()):
            raise HTTPException(400, "bad session id")
        body = await request.body()
        if len(body) > 4 * 1024 * 1024:
            raise HTTPException(413, "chunk too large")
        try:
            chunk = pcm16_to_float(body) if encoding == "pcm16" else decode(body, cfg.asr.sample_rate)
            return engine.stream_chunk(session_id, lang, chunk, final=final).to_dict()
        except (AudioError, ValueError) as e:
            raise HTTPException(400, str(e)) from None
        except RuntimeError as e:
            raise HTTPException(429, str(e)) from None

    @app.delete("/v1/asr/stream/{session_id}", dependencies=[Depends(auth)])
    def stream_close(session_id: str):
        return {"closed": engine.sessions.close(session_id) is not None}

    @app.websocket("/v1/asr/ws")
    async def stream_ws(ws: WebSocket, lang: str, token: str = ""):
        """Binary frames: PCM16 audio. Text frame "final" ends the utterance."""
        expected = os.environ.get(cfg.service.auth_token_env, "")
        ok = (expected and secrets.compare_digest(token.encode(), expected.encode())) or \
             (not expected and os.environ.get("OKIRI_SPEECH_ALLOW_NO_AUTH") == "1")
        if not ok:
            await ws.close(code=4401)
            return
        try:
            cfg.asr_language(lang)
        except ConfigError:
            await ws.close(code=4400)
            return
        await ws.accept()
        sid = "ws-" + secrets.token_hex(8)
        try:
            while True:
                msg = await ws.receive()
                if msg.get("type") == "websocket.disconnect":
                    break
                if msg.get("bytes") is not None:
                    res = engine.stream_chunk(sid, lang, pcm16_to_float(msg["bytes"]))
                    await ws.send_json(res.to_dict())
                elif msg.get("text") == "final":
                    res = engine.stream_chunk(sid, lang, pcm16_to_float(b""), final=True)
                    await ws.send_json({**res.to_dict(), "done": True})
                    sid = "ws-" + secrets.token_hex(8)
        except WebSocketDisconnect:
            pass
        finally:
            engine.sessions.close(sid)

    # ------------------------------------------------------ alignment, codeswitch
    @app.post("/v1/align", dependencies=[Depends(auth)])
    async def align(lang: str = Form(..., pattern=LANG_RE), text: str = Form(..., max_length=5000),
                    file: UploadFile = File(...)):
        check_lang(lang)
        audio = decode_or_400(await read_upload(file))
        try:
            words = engine.align(audio, lang, text)
        except ValueError as e:
            raise HTTPException(422, str(e)) from None
        return {"lang": lang, "words": [w.to_dict() for w in words]}

    @app.post("/v1/codeswitch", dependencies=[Depends(auth)])
    async def codeswitch(target_lang: str = Form(..., pattern=LANG_RE),
                         native_lang: str = Form(..., pattern=LANG_RE),
                         file: UploadFile = File(...)):
        check_lang(target_lang)
        if cfg.codeswitch.native_recognizer == "mms":
            check_lang(native_lang)
        audio = decode_or_400(await read_upload(file))
        if len(audio) / cfg.asr.sample_rate > 120:
            raise HTTPException(400, "code-switch detection takes at most 120 s per call")
        return engine.codeswitch(audio, target_lang, native_lang)

    # ------------------------------------------------------------------- TTS
    @app.post("/v1/tts", dependencies=[Depends(auth)])
    def tts(body: TtsIn):
        try:
            spec = cfg.tts_language(body.lang)
            audio, sr = engine.tts.synthesize(body.text, body.lang)
        except (ConfigError, ValueError) as e:
            raise HTTPException(400, str(e)) from None
        return Response(to_wav_bytes(audio, sr), media_type="audio/wav", headers={
            "X-Okiri-TTS-Model": spec.model,
            "X-Okiri-TTS-Licence": spec.licence.encode("ascii", "replace").decode(),
            "X-Okiri-TTS-Dev-Only": "true" if spec.dev_only else "false",
        })

    # ------------------------------------------------------------ flywheel
    @app.post("/v1/corrections", status_code=201, dependencies=[Depends(auth)])
    def add_correction(body: CorrectionIn):
        if body.end_s < body.start_s:
            raise HTTPException(400, "end_s before start_s")
        try:
            cid = get_store().add_correction(
                body.clip_id, body.caption_id, start_s=body.start_s, end_s=body.end_s,
                heard_text=body.heard_text, corrected_text=body.corrected_text,
                corrector_kind=body.corrector_kind, corrector_ref=body.corrector_ref)
        except StoreError as e:
            raise HTTPException(400, str(e)) from None
        return {"correction_id": cid}

    @app.post("/v1/corrections/{correction_id}/review", dependencies=[Depends(auth)])
    def review_correction(correction_id: str, status: str = Body(..., embed=True),
                          reviewer_ref: str = Body(..., embed=True, max_length=128)):
        try:
            get_store().review_correction(correction_id, status, reviewer_ref)
        except StoreError as e:
            raise HTTPException(400, str(e)) from None
        return {"ok": True}

    @app.get("/v1/clips/{clip_id}", dependencies=[Depends(auth)])
    def clip(clip_id: str):
        st = get_store()
        c = st.get_clip(clip_id)
        if not c:
            raise HTTPException(404, "no such clip")
        return {"clip": c, "captions": st.captions(clip_id), "corrections": st.corrections(clip_id)}

    @app.delete("/v1/clips/{clip_id}", dependencies=[Depends(auth)])
    def delete_clip(clip_id: str):
        get_store().delete_clip(clip_id)
        return {"deleted": True}

    app.state.engine = engine
    app.state.prune_jobs = prune_jobs
    app.state.stop_prune = stop
    app.state.cfg = cfg
    return app


# `uvicorn okiri_speech.api:app` builds the app from the configured file.
# Tests set OKIRI_SPEECH_NO_APP=1 and call create_app() with fakes.
app = create_app() if os.environ.get("OKIRI_SPEECH_NO_APP") != "1" else None
