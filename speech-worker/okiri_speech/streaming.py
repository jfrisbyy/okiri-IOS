"""Near-real-time chunked recognition for the speaking engine.

The phone (or the Edge Function relaying it) sends short PCM chunks. Each
session keeps the audio not yet committed; on every chunk the buffer is
re-recognised and:

- words ending more than `commit_lag_s` before the buffer's end are
  **final**: they will not change, and the buffer is trimmed past them;
- the rest are **interim** and may still change with the next chunk;
- a word is final only if the previous decode agreed on it (same text, start
  within `agreement_tolerance_s`): "local agreement", which stops one noisy
  decode of a short buffer from being committed;
- a buffer longer than `max_buffer_s` is force-committed except its last word,
  so latency and compute stay bounded.

MMS hallucinates on very short inputs, so every decode also sees the last
`left_context_s` of already-committed audio; words lying in that context are
dropped from the result. Trimming happens at word boundaries (midway into the
gap after the last final word).
"""
from __future__ import annotations

import threading
import time
from dataclasses import dataclass, field
from typing import Callable

import numpy as np

from .config import StreamingConfig
from .types import Word

# recognise(audio, offset_s) -> words in session time
RecognizeFn = Callable[[np.ndarray, float], list[Word]]


@dataclass
class ChunkResult:
    final: list[Word]
    interim: list[Word]
    committed_until: float
    buffer_s: float
    compute_s: float

    def to_dict(self) -> dict:
        return {
            "final": [w.to_dict() for w in self.final],
            "interim": [w.to_dict() for w in self.interim],
            "committed_until": round(self.committed_until, 3),
            "buffer_s": round(self.buffer_s, 3),
            "compute_s": round(self.compute_s, 3),
        }


@dataclass
class StreamSession:
    lang: str
    recognize: RecognizeFn
    cfg: StreamingConfig
    sample_rate: int = 16000
    buffer: np.ndarray = field(default_factory=lambda: np.zeros(0, dtype=np.float32))
    buffer_start: float = 0.0           # session time of buffer[0]
    context: np.ndarray = field(default_factory=lambda: np.zeros(0, dtype=np.float32))
    prev: list[Word] = field(default_factory=list)  # last decode's uncommitted words
    finals: list[Word] = field(default_factory=list)
    last_used: float = field(default_factory=time.monotonic)
    lock: threading.Lock = field(default_factory=threading.Lock)

    def _commit(self, words: list[Word], n_final: int, buf_end: float) -> list[Word]:
        final = words[:n_final]
        if final:
            nxt = words[n_final].start if n_final < len(words) else buf_end
            cut = (final[-1].end + nxt) / 2 if nxt > final[-1].end else final[-1].end
            cut_samples = int(round((cut - self.buffer_start) * self.sample_rate))
            cut_samples = max(0, min(cut_samples, len(self.buffer)))
            self._push_context(self.buffer[:cut_samples])
            self.buffer = self.buffer[cut_samples:]
            self.buffer_start += cut_samples / self.sample_rate
            self.finals.extend(final)
        return final

    def _push_context(self, audio: np.ndarray) -> None:
        keep = int(self.cfg.left_context_s * self.sample_rate)
        if keep <= 0:
            self.context = np.zeros(0, dtype=np.float32)
            return
        self.context = np.concatenate([self.context, audio])[-keep:]

    def _decode(self) -> list[Word]:
        if not len(self.buffer):
            return []
        audio = np.concatenate([self.context, self.buffer])
        offset = self.buffer_start - len(self.context) / self.sample_rate
        words = self.recognize(audio, offset)
        return [w for w in words if (w.start + w.end) / 2 >= self.buffer_start - 1e-6]

    def _agreed(self, words: list[Word]) -> int:
        n = 0
        tol = self.cfg.agreement_tolerance_s
        for a, b in zip(words, self.prev):
            if a.text != b.text or abs(a.start - b.start) > tol:
                break
            n += 1
        return n

    def add(self, chunk: np.ndarray, final: bool = False) -> ChunkResult:
        with self.lock:
            self.last_used = time.monotonic()
            if len(chunk):
                self.buffer = np.concatenate([self.buffer, chunk.astype(np.float32)])
            buf_s = len(self.buffer) / self.sample_rate
            buf_end = self.buffer_start + buf_s
            t0 = time.perf_counter()
            words = self._decode()
            compute = time.perf_counter() - t0
            if final:
                n_final = len(words)
            else:
                horizon = buf_end - self.cfg.commit_lag_s
                n_final = 0
                while n_final < len(words) and words[n_final].end <= horizon:
                    n_final += 1
                if self.cfg.require_agreement:
                    n_final = min(n_final, self._agreed(words))
                if buf_s > self.cfg.max_buffer_s and len(words) > 1:
                    n_final = max(n_final, len(words) - 1)
            committed = self._commit(words, n_final, buf_end)
            self.prev = words[n_final:]
            if final:
                self._push_context(self.buffer)
                self.buffer = np.zeros(0, dtype=np.float32)
                self.buffer_start = buf_end
                self.prev = []
            elif buf_s > self.cfg.max_buffer_s and not words:
                # silence or noise only: drop all but the last commit_lag_s
                keep = int(self.cfg.commit_lag_s * self.sample_rate)
                drop = len(self.buffer) - keep
                if drop > 0:
                    self._push_context(self.buffer[:drop])
                    self.buffer = self.buffer[drop:]
                    self.buffer_start += drop / self.sample_rate
            return ChunkResult(committed, words[n_final:], self.buffer_start,
                               len(self.buffer) / self.sample_rate, compute)


class SessionManager:
    def __init__(self, cfg: StreamingConfig):
        self.cfg = cfg
        self._sessions: dict[str, StreamSession] = {}
        self._lock = threading.Lock()

    def get_or_create(self, sid: str, factory: Callable[[], StreamSession]) -> StreamSession:
        with self._lock:
            self._expire()
            s = self._sessions.get(sid)
            if s is None:
                if len(self._sessions) >= self.cfg.max_sessions:
                    raise RuntimeError("too many open streaming sessions")
                s = factory()
                self._sessions[sid] = s
            return s

    def close(self, sid: str) -> StreamSession | None:
        with self._lock:
            return self._sessions.pop(sid, None)

    def _expire(self) -> None:
        now = time.monotonic()
        for sid in [k for k, s in self._sessions.items() if now - s.last_used > self.cfg.session_ttl_s]:
            del self._sessions[sid]

    def __len__(self) -> int:
        return len(self._sessions)
