"""The data flywheel: audio, captions, corrections and provenance.

This is Okiri's own training set, and the lasting asset (owner decision,
8 December 2026): the MMS weights can be swapped for a commercially usable
model, but only if every clip's audio, captions and corrections are kept with
where they came from, under what licence, and with what consent.

Local backend: SQLite plus a content-addressed audio folder. The hosted shape
is sql/speech_data.supabase.sql (FOR REVIEW ONLY), with the same tables.

Rules the store enforces:
- every clip has a source kind, a licence and a consent scope;
- only clips with consent_scope = 'training' are ever exported for training;
- captions are versioned, never overwritten; corrections are append-only and
  reference the caption version they correct;
- a clip's split (train / heldout) is fixed by a hash of its id, so held-out
  clips never leak into training as data grows;
- the training text prefers human captions, then accepted human corrections,
  and never uses LLM-corrected words unless a person accepted them.
"""
from __future__ import annotations

import hashlib
import json
import sqlite3
import threading
import time
import uuid
from pathlib import Path
from typing import Any, Iterable, Optional

SOURCE_KINDS = ("learner_speech", "feed_clip", "recorded_prompt", "public_dataset", "synthetic")
CONSENT_SCOPES = ("training", "service_only", "none")
CAPTION_KINDS = ("asr", "asr+llm", "human", "imported")
CORRECTOR_KINDS = ("llm", "learner", "native_reviewer", "owner")
CORRECTION_STATUS = ("proposed", "accepted", "rejected")

SCHEMA = """
create table if not exists clips (
  id             text primary key,
  lang           text not null,
  audio_sha256   text not null,
  audio_format   text not null default 'wav',
  duration_s     real not null check (duration_s >= 0),
  sample_rate    integer not null,
  source_kind    text not null check (source_kind in ('learner_speech','feed_clip','recorded_prompt','public_dataset','synthetic')),
  source_ref     text,               -- URL, video id or dataset id; never a learner's name
  licence        text not null,      -- e.g. 'okiri-consent-v1', 'CC-BY-4.0', 'youtube-standard'
  consent_scope  text not null check (consent_scope in ('training','service_only','none')),
  speaker_ref    text,               -- pseudonymous id (hash), for speaker-disjoint splits
  split          text not null check (split in ('train','heldout')),
  meta           text not null default '{}',
  created_at     real not null,
  deleted_at     real
);
create index if not exists clips_lang_split on clips (lang, split) where deleted_at is null;

create table if not exists captions (
  id             text primary key,
  clip_id        text not null references clips(id),
  version        integer not null,
  kind           text not null check (kind in ('asr','asr+llm','human','imported')),
  model          text,               -- e.g. 'facebook/mms-1b-all:lin'
  model_licence  text,               -- e.g. 'CC-BY-NC-4.0'
  text           text not null,      -- what the caption shows
  heard_text     text not null,      -- the recogniser's own words (= text for human captions)
  segments       text not null,      -- JSON: segments with words, sources, corrections
  created_at     real not null,
  unique (clip_id, version)
);

create table if not exists corrections (
  id              text primary key,
  clip_id         text not null references clips(id),
  caption_id      text not null references captions(id),
  start_s         real not null,
  end_s           real not null,
  heard_text      text not null,
  corrected_text  text not null,
  corrector_kind  text not null check (corrector_kind in ('llm','learner','native_reviewer','owner')),
  corrector_ref   text,              -- model id or pseudonymous reviewer id
  status          text not null default 'proposed' check (status in ('proposed','accepted','rejected')),
  created_at      real not null,
  reviewed_at     real,
  check (end_s >= start_s)
);
create index if not exists corrections_clip on corrections (clip_id);

create table if not exists provenance_events (
  id        integer primary key autoincrement,
  clip_id   text not null,
  event     text not null,           -- created, captioned, corrected, consent_changed, exported, deleted
  detail    text not null default '{}',
  at        real not null
);

create table if not exists jobs (
  id          text primary key,
  kind        text not null,
  status      text not null check (status in ('queued','running','done','failed')),
  lang        text,
  input       text not null default '{}',
  result      text,
  error       text,
  created_at  real not null,
  updated_at  real not null,
  delivered_at real           -- set when the finished result was handed to the caller (then result is null)
);
create index if not exists jobs_created on jobs (created_at);
"""


class StoreError(ValueError):
    pass


def split_for(clip_id: str, heldout_fraction: float, speaker_ref: str | None = None) -> str:
    """Deterministic split. With a speaker, all of a speaker's clips share a split."""
    key = speaker_ref or clip_id
    h = int(hashlib.sha256(key.encode()).hexdigest()[:8], 16) / 0xFFFFFFFF
    return "heldout" if h < heldout_fraction else "train"


class Store:
    def __init__(self, sqlite_path: str | Path, audio_dir: str | Path, heldout_fraction: float = 0.1):
        self.path = Path(sqlite_path)
        self.audio_dir = Path(audio_dir)
        self.heldout_fraction = heldout_fraction
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.audio_dir.mkdir(parents=True, exist_ok=True)
        self._lock = threading.RLock()
        self._db = sqlite3.connect(self.path, check_same_thread=False, isolation_level=None)
        self._db.row_factory = sqlite3.Row
        self._db.execute("pragma foreign_keys = on")
        self._db.execute("pragma journal_mode = wal")
        self._db.executescript(SCHEMA)
        # Additive upgrade of a database made before delivered_at existed.
        cols = {r[1] for r in self._db.execute("pragma table_info(jobs)")}
        if "delivered_at" not in cols:
            self._db.execute("alter table jobs add column delivered_at real")

    @classmethod
    def from_config(cls, cfg) -> "Store":
        return cls(cfg.store.sqlite_path, cfg.store.audio_dir, cfg.store.heldout_fraction)

    def close(self) -> None:
        self._db.close()

    # ---------------------------------------------------------------- helpers
    def _exec(self, sql: str, args: Iterable[Any] = ()) -> sqlite3.Cursor:
        with self._lock:
            return self._db.execute(sql, tuple(args))

    def _event(self, clip_id: str, event: str, **detail) -> None:
        self._exec("insert into provenance_events (clip_id, event, detail, at) values (?,?,?,?)",
                   (clip_id, event, json.dumps(detail, ensure_ascii=False), time.time()))

    # ------------------------------------------------------------------ audio
    def put_audio(self, data: bytes, fmt: str = "wav") -> str:
        sha = hashlib.sha256(data).hexdigest()
        p = self.audio_path(sha, fmt)
        if not p.exists():
            p.parent.mkdir(parents=True, exist_ok=True)
            tmp = p.with_suffix(".tmp")
            tmp.write_bytes(data)
            tmp.replace(p)
        return sha

    def audio_path(self, sha: str, fmt: str = "wav") -> Path:
        if len(sha) != 64 or any(c not in "0123456789abcdef" for c in sha):
            raise StoreError("bad audio hash")
        if not fmt.isalnum():
            raise StoreError("bad audio format")
        return self.audio_dir / sha[:2] / f"{sha}.{fmt}"

    # ------------------------------------------------------------------ clips
    def add_clip(self, *, lang: str, audio: bytes, duration_s: float, sample_rate: int,
                 source_kind: str, licence: str, consent_scope: str,
                 source_ref: str | None = None, speaker_ref: str | None = None,
                 audio_format: str = "wav", meta: dict | None = None,
                 clip_id: str | None = None) -> str:
        if source_kind not in SOURCE_KINDS:
            raise StoreError(f"source_kind must be one of {SOURCE_KINDS}")
        if consent_scope not in CONSENT_SCOPES:
            raise StoreError(f"consent_scope must be one of {CONSENT_SCOPES}")
        if not licence:
            raise StoreError("every clip needs a licence")
        clip_id = clip_id or str(uuid.uuid4())
        sha = self.put_audio(audio, audio_format)
        split = split_for(clip_id, self.heldout_fraction, speaker_ref)
        self._exec(
            "insert into clips (id, lang, audio_sha256, audio_format, duration_s, sample_rate, "
            "source_kind, source_ref, licence, consent_scope, speaker_ref, split, meta, created_at) "
            "values (?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
            (clip_id, lang, sha, audio_format, duration_s, sample_rate, source_kind, source_ref,
             licence, consent_scope, speaker_ref, split, json.dumps(meta or {}), time.time()))
        self._event(clip_id, "created", source_kind=source_kind, licence=licence,
                    consent_scope=consent_scope)
        return clip_id

    def get_clip(self, clip_id: str) -> Optional[dict]:
        row = self._exec("select * from clips where id = ? and deleted_at is null", (clip_id,)).fetchone()
        return dict(row) if row else None

    def set_consent(self, clip_id: str, consent_scope: str) -> None:
        if consent_scope not in CONSENT_SCOPES:
            raise StoreError(f"consent_scope must be one of {CONSENT_SCOPES}")
        self._exec("update clips set consent_scope = ? where id = ?", (consent_scope, clip_id))
        self._event(clip_id, "consent_changed", consent_scope=consent_scope)

    def delete_clip(self, clip_id: str) -> None:
        """Soft-delete the row and remove the audio (a learner's deletion request)."""
        clip = self.get_clip(clip_id)
        if not clip:
            return
        self._exec("update clips set deleted_at = ?, consent_scope = 'none' where id = ?",
                   (time.time(), clip_id))
        others = self._exec("select count(*) from clips where audio_sha256 = ? and deleted_at is null",
                            (clip["audio_sha256"],)).fetchone()[0]
        if others == 0:
            self.audio_path(clip["audio_sha256"], clip["audio_format"]).unlink(missing_ok=True)
        self._event(clip_id, "deleted")

    # --------------------------------------------------------------- captions
    def add_caption(self, clip_id: str, *, kind: str, text: str, heard_text: str,
                    segments: list[dict], model: str | None = None,
                    model_licence: str | None = None) -> str:
        if kind not in CAPTION_KINDS:
            raise StoreError(f"kind must be one of {CAPTION_KINDS}")
        if not self.get_clip(clip_id):
            raise StoreError("unknown clip")
        with self._lock:
            v = self._exec("select coalesce(max(version), 0) + 1 from captions where clip_id = ?",
                           (clip_id,)).fetchone()[0]
            cid = str(uuid.uuid4())
            self._exec(
                "insert into captions (id, clip_id, version, kind, model, model_licence, text, "
                "heard_text, segments, created_at) values (?,?,?,?,?,?,?,?,?,?)",
                (cid, clip_id, v, kind, model, model_licence, text, heard_text,
                 json.dumps(segments, ensure_ascii=False), time.time()))
        self._event(clip_id, "captioned", caption_id=cid, version=v, kind=kind, model=model)
        return cid

    def captions(self, clip_id: str) -> list[dict]:
        rows = self._exec("select * from captions where clip_id = ? order by version", (clip_id,))
        out = []
        for r in rows:
            d = dict(r)
            d["segments"] = json.loads(d["segments"])
            out.append(d)
        return out

    # ------------------------------------------------------------ corrections
    def add_correction(self, clip_id: str, caption_id: str, *, start_s: float, end_s: float,
                       heard_text: str, corrected_text: str, corrector_kind: str,
                       corrector_ref: str | None = None, status: str = "proposed") -> str:
        if corrector_kind not in CORRECTOR_KINDS:
            raise StoreError(f"corrector_kind must be one of {CORRECTOR_KINDS}")
        if status not in CORRECTION_STATUS:
            raise StoreError(f"status must be one of {CORRECTION_STATUS}")
        if corrector_kind == "llm" and status == "accepted":
            raise StoreError("an LLM correction is accepted only by a person (review_correction)")
        row = self._exec("select clip_id from captions where id = ?", (caption_id,)).fetchone()
        if not row or row[0] != clip_id:
            raise StoreError("caption does not belong to clip")
        cid = str(uuid.uuid4())
        self._exec(
            "insert into corrections (id, clip_id, caption_id, start_s, end_s, heard_text, "
            "corrected_text, corrector_kind, corrector_ref, status, created_at) "
            "values (?,?,?,?,?,?,?,?,?,?,?)",
            (cid, clip_id, caption_id, start_s, end_s, heard_text, corrected_text,
             corrector_kind, corrector_ref, status, time.time()))
        self._event(clip_id, "corrected", correction_id=cid, by=corrector_kind, status=status)
        return cid

    def review_correction(self, correction_id: str, status: str, reviewer_ref: str) -> None:
        if status not in ("accepted", "rejected"):
            raise StoreError("status must be accepted or rejected")
        row = self._exec("select clip_id from corrections where id = ?", (correction_id,)).fetchone()
        if not row:
            raise StoreError("unknown correction")
        self._exec("update corrections set status = ?, reviewed_at = ? where id = ?",
                   (status, time.time(), correction_id))
        self._event(row[0], "correction_reviewed", correction_id=correction_id, status=status,
                    reviewer=reviewer_ref)

    def corrections(self, clip_id: str) -> list[dict]:
        return [dict(r) for r in self._exec(
            "select * from corrections where clip_id = ? order by created_at", (clip_id,))]

    # --------------------------------------------------------------- training
    def training_text(self, clip_id: str) -> tuple[Optional[str], str]:
        """Best transcript for training, and its quality label.

        human caption > ASR caption with accepted person-made (or person-
        accepted) corrections applied > none. Raw ASR text is returned with
        quality 'asr' (pseudo-label; the exporter excludes it unless asked).
        """
        caps = self.captions(clip_id)
        if not caps:
            return None, "none"
        humans = [c for c in caps if c["kind"] in ("human", "imported")]
        if humans:
            return humans[-1]["text"], "human"
        latest = caps[-1]
        accepted = [c for c in self.corrections(clip_id)
                    if c["status"] == "accepted" and c["caption_id"] == latest["id"]]
        if accepted:
            return _apply_time_corrections(latest, accepted), "corrected"
        return latest["heard_text"], "asr"

    def export_manifest(self, lang: str, split: str, qualities: tuple[str, ...] = ("human", "corrected"),
                        include_audio_path: bool = True) -> list[dict]:
        rows = self._exec(
            "select * from clips where lang = ? and split = ? and consent_scope = 'training' "
            "and deleted_at is null order by created_at", (lang, split)).fetchall()
        out = []
        for r in rows:
            text, quality = self.training_text(r["id"])
            if text is None or quality not in qualities:
                continue
            item = {"clip_id": r["id"], "lang": lang, "text": text, "quality": quality,
                    "duration_s": r["duration_s"], "licence": r["licence"],
                    "source_kind": r["source_kind"], "speaker_ref": r["speaker_ref"]}
            if include_audio_path:
                item["audio_path"] = str(self.audio_path(r["audio_sha256"], r["audio_format"]))
            out.append(item)
        for item in out:
            self._event(item["clip_id"], "exported", split=split, quality=item["quality"])
        return out

    # ------------------------------------------------------------------- jobs
    def create_job(self, kind: str, lang: str | None, inp: dict) -> str:
        jid = str(uuid.uuid4())
        now = time.time()
        self._exec("insert into jobs (id, kind, status, lang, input, created_at, updated_at) "
                   "values (?,?,?,?,?,?,?)", (jid, kind, "queued", lang, json.dumps(inp), now, now))
        return jid

    def put_caption_upload(self, jid: str, lang: str, inp: dict, request_digest: str) -> tuple[bool, str]:
        """Claim one caption job across worker processes sharing this database."""
        now = time.time()
        cursor = self._exec(
            "insert into jobs (id, kind, status, lang, input, created_at, updated_at) "
            "values (?, 'caption', 'queued', ?, ?, ?, ?) on conflict(id) do nothing",
            (jid, lang, json.dumps({**inp, "request_digest": request_digest}), now, now),
        )
        if cursor.rowcount:
            return True, "queued"
        existing = self._exec("select kind, status, input from jobs where id = ?", (jid,)).fetchone()
        if (existing is None or existing["kind"] != "caption"
                or json.loads(existing["input"]).get("request_digest") != request_digest):
            raise StoreError("idempotency key already has another caption request")
        return False, existing["status"]

    def start_job(self, jid: str) -> bool:
        return self._exec("update jobs set status = 'running', updated_at = ? where id = ? and status = 'queued'",
                          (time.time(), jid)).rowcount == 1

    def update_job(self, jid: str, status: str, result: dict | None = None, error: str | None = None) -> None:
        self._exec("update jobs set status = ?, result = coalesce(?, result), error = ?, updated_at = ? "
                   "where id = ?", (status, json.dumps(result, ensure_ascii=False) if result is not None else None,
                                    error, time.time(), jid))

    def deliver_job(self, jid: str) -> Optional[dict]:
        """The job for its caller; a finished job's result is handed over ONCE.

        Privacy promise: a transcript is kept only until it is delivered. When the
        job is done or failed, the returned copy carries the result and the row's
        result and input (audio URL, file name; only the retry fingerprint stays) are nulled in the same step, with
        delivered_at set. A later read sees the status with result None and
        delivered True. A clip kept with consent is untouched (it lives in clips
        and captions, not in jobs).
        """
        with self._lock:
            job = self.get_job(jid)
            if job and job["status"] in ("done", "failed") and job["delivered_at"] is None:
                # Only the upload retry fingerprint survives (a hash, no audio, URL or name), so a retried
                # upload with the same Idempotency-Key still matches its job until the row is pruned.
                kept = {k: v for k, v in job["input"].items() if k == "request_digest"}
                self._exec("update jobs set result = null, input = ?, delivered_at = ? where id = ?",
                           (json.dumps(kept), time.time(), jid))
        if job:
            job["delivered"] = job["delivered_at"] is not None or job["status"] in ("done", "failed")
        return job

    def prune_jobs(self, max_age_s: float, now: float | None = None) -> int:
        """Delete every job row created more than max_age_s ago, whatever its state. Returns the count."""
        cutoff = (time.time() if now is None else now) - max_age_s
        return self._exec("delete from jobs where created_at < ?", (cutoff,)).rowcount

    def get_job(self, jid: str) -> Optional[dict]:
        r = self._exec("select * from jobs where id = ?", (jid,)).fetchone()
        if not r:
            return None
        d = dict(r)
        d["input"] = json.loads(d["input"])
        d["result"] = json.loads(d["result"]) if d["result"] else None
        return d


def _apply_time_corrections(caption: dict, corrections: list[dict]) -> str:
    """Rebuild caption text with accepted corrections replacing heard words
    whose midpoints fall in each correction's time span."""
    words = [w for seg in caption["segments"] for w in seg.get("words", [])
             if w.get("source", "heard") == "heard"]
    out: list[str] = []
    used: set[str] = set()
    for w in words:
        mid = (w["start"] + w["end"]) / 2
        hit = next((c for c in corrections if c["start_s"] <= mid <= c["end_s"]), None)
        if hit is None:
            out.append(w["text"])
        elif hit["id"] not in used:
            used.add(hit["id"])
            if hit["corrected_text"]:
                out.append(hit["corrected_text"])
    # insertions with no heard word under them
    for c in corrections:
        if c["id"] not in used and c["corrected_text"]:
            pos = sum(1 for w in words if (w["start"] + w["end"]) / 2 < c["start_s"])
            out.insert(min(pos, len(out)), c["corrected_text"])
    return " ".join(out)
