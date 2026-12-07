# Okiri speech worker

Speech for languages the commercial providers don't cover, starting with Lingala, on Meta MMS.
Covers captioning, live chunked recognition, forced alignment, code-switch spans, TTS and the
training-data store. Design, measured numbers, hosting, licences and owner decisions:
[`docs/speech-worker.md`](../docs/speech-worker.md).

> **Licence:** MMS weights are CC-BY-NC 4.0. Use them for development and testing only. See
> the commercial swap in the doc.

## Run

```bash
pip install --index-url https://download.pytorch.org/whl/cpu torch torchaudio
pip install -r requirements-dev.txt
pytest                                   # unit tests, no models needed
export OKIRI_SPEECH_TOKEN=change-me      # bearer token the Edge Functions send
uvicorn okiri_speech.api:app --port 8080 # models download on first use (~4 GB)
```

Docker: `docker build -t okiri-speech . && docker run -p 8080:8080 -e OKIRI_SPEECH_TOKEN=… -v models:/models -v data:/data okiri-speech`.

Configuration is in `config/worker.toml`. Override any value with
`OKIRI_SPEECH__SECTION__KEY=value` (the value is parsed as TOML), or point
`OKIRI_SPEECH_CONFIG` at another file.

## Endpoints

| Method and path | Body | Returns |
|---|---|---|
| `GET /health` | | `{ok}` |
| `GET /v1/languages` | | ASR adapters, TTS voices with licences |
| `POST /v1/captions/jobs` | JSON `{lang, audio_url, correct?, store?, source_kind?, licence?, consent_scope?}` | `{job_id}` (202) |
| `POST /v1/captions/jobs/upload` | multipart `file` + the same fields | `{job_id}` (202) |
| `GET /v1/captions/jobs/{id}` | | job with `result.segments` (words, times, confidences, sources) |
| `POST /v1/asr/stream/{session}?lang=ln[&final=true]` | raw PCM16 LE mono 16 kHz (or `&encoding=wav`) | `{final[], interim[], committed_until}` |
| `WS /v1/asr/ws?lang=ln&token=…` | binary PCM16 frames; text `"final"` | same, per frame |
| `POST /v1/align` | multipart `file`, `lang`, `text` | timed words for the given text |
| `POST /v1/codeswitch` | multipart `file`, `target_lang`, `native_lang` | `runs[]`: target / native / unsure |
| `POST /v1/tts` | JSON `{lang, text}` | `audio/wav`, licence headers |
| `POST /v1/corrections` | JSON correction | `{correction_id}` |
| `POST /v1/corrections/{id}/review` | `{status, reviewer_ref}` | |
| `GET`/`DELETE /v1/clips/{id}` | | clip, captions and corrections / deletion |

## Layout

- `okiri_speech/`: the service (see the doc's module map).
- `config/worker.toml`: every model, language and threshold.
- `data/lexicons/`: word lists for code-switch text evidence (FLEURS train, CC-BY 4.0).
- `sql/speech_data.supabase.sql`: the hosted store schema, **FOR REVIEW ONLY**.
- `training/`: `prepare_manifest.py`, `finetune_adapter.py` and `evaluate.py`.
- `scripts/`: `smoke_fleurs.py` (the CPU smoke run) and `build_lexicon.py`.
- `results/`: measured outputs.
