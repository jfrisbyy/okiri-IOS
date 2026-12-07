"""Audio loading: bytes or URL in, mono float32 at the model rate out.

URLs are untrusted: only allowed schemes, optional host allow-list, private and
loopback addresses refused (no SSRF into the worker's network), a size cap and
a timeout. Decoding tries soundfile first (wav/flac/ogg) and falls back to an
ffmpeg subprocess for compressed formats (mp3/m4a/mp4/webm), which the Docker
image includes.
"""
from __future__ import annotations

import io
import ipaddress
import shutil
import socket
import subprocess
import urllib.parse
import urllib.request

import numpy as np

from .config import ServiceConfig


class AudioError(ValueError):
    pass


def resample(audio: np.ndarray, sr_in: int, sr_out: int) -> np.ndarray:
    if sr_in == sr_out:
        return audio.astype(np.float32, copy=False)
    try:
        import torch
        import torchaudio.functional as F
        return F.resample(torch.from_numpy(np.ascontiguousarray(audio, dtype=np.float32)),
                          sr_in, sr_out).numpy()
    except Exception:  # torchaudio missing: linear interpolation (tests only)
        n_out = int(round(len(audio) * sr_out / sr_in))
        x = np.linspace(0, len(audio) - 1, n_out)
        return np.interp(x, np.arange(len(audio)), audio).astype(np.float32)


def to_mono(audio: np.ndarray) -> np.ndarray:
    return audio.mean(axis=1) if audio.ndim == 2 else audio


def decode(data: bytes, sr_out: int = 16000) -> np.ndarray:
    if not data:
        raise AudioError("empty audio")
    try:
        import soundfile as sf
        audio, sr = sf.read(io.BytesIO(data), dtype="float32", always_2d=False)
        return resample(to_mono(audio), sr, sr_out)
    except Exception:
        pass
    ffmpeg = shutil.which("ffmpeg")
    if not ffmpeg:
        raise AudioError("could not decode audio (install ffmpeg for compressed formats)")
    proc = subprocess.run(
        [ffmpeg, "-nostdin", "-hide_banner", "-loglevel", "error", "-i", "pipe:0",
         "-vn", "-ac", "1", "-ar", str(sr_out), "-f", "s16le", "pipe:1"],
        input=data, capture_output=True, timeout=600, check=False,
    )
    if proc.returncode != 0 or not proc.stdout:
        raise AudioError("ffmpeg could not decode audio")
    return np.frombuffer(proc.stdout, dtype="<i2").astype(np.float32) / 32768.0


def pcm16_to_float(data: bytes) -> np.ndarray:
    if len(data) % 2:
        raise AudioError("PCM16 data has an odd number of bytes")
    return np.frombuffer(data, dtype="<i2").astype(np.float32) / 32768.0


def to_wav_bytes(audio: np.ndarray, sr: int) -> bytes:
    import soundfile as sf
    buf = io.BytesIO()
    sf.write(buf, np.clip(audio, -1, 1), sr, format="WAV", subtype="PCM_16")
    return buf.getvalue()


def _check_host(host: str) -> None:
    try:
        infos = socket.getaddrinfo(host, None)
    except socket.gaierror as e:
        raise AudioError(f"cannot resolve host {host!r}") from e
    for info in infos:
        ip = ipaddress.ip_address(info[4][0])
        if (ip.is_private or ip.is_loopback or ip.is_link_local or ip.is_multicast
                or ip.is_reserved or ip.is_unspecified):
            raise AudioError("audio URL resolves to a non-public address")


def validate_url(url: str, cfg: ServiceConfig, resolve: bool = True) -> str:
    parsed = urllib.parse.urlsplit(url)
    if parsed.scheme not in cfg.allowed_url_schemes:
        raise AudioError(f"URL scheme {parsed.scheme!r} not allowed")
    host = parsed.hostname or ""
    if not host:
        raise AudioError("URL has no host")
    if cfg.allowed_url_hosts and host not in cfg.allowed_url_hosts:
        raise AudioError(f"host {host!r} is not in service.allowed_url_hosts")
    if resolve:
        _check_host(host)
    return url


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *a, **k):  # redirects could point at private hosts
        return None


def fetch(url: str, cfg: ServiceConfig) -> bytes:
    validate_url(url, cfg)
    limit = cfg.max_audio_mb * 1024 * 1024
    opener = urllib.request.build_opener(_NoRedirect)
    req = urllib.request.Request(url, headers={"User-Agent": "okiri-speech-worker/0.1"})
    with opener.open(req, timeout=cfg.download_timeout_s) as resp:
        if resp.status != 200:
            raise AudioError(f"download failed with HTTP {resp.status}")
        length = resp.headers.get("Content-Length")
        if length and int(length) > limit:
            raise AudioError("audio file is larger than service.max_audio_mb")
        chunks, total = [], 0
        while True:
            chunk = resp.read(1 << 20)
            if not chunk:
                break
            total += len(chunk)
            if total > limit:
                raise AudioError("audio file is larger than service.max_audio_mb")
            chunks.append(chunk)
    return b"".join(chunks)
