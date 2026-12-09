"""Local transport fixture for the reviewed French voice qualification.

It accepts only synthetic fixture credentials on IPv4 loopback and never logs
request content. Results are scripted. No model, proxy deployment or sound
device runs here.
"""

import argparse
import base64
import hashlib
import json
import math
from pathlib import Path
import socket
import struct
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import threading
import time
from urllib.parse import parse_qs, urlsplit


SYNTHETIC_CREDENTIAL = "qualification-fixture"
REPLY = "Voici votre café."
WORDS = [("Hier", "fr"), ("je", "fr"), ("vais", "fr"), ("au", "fr"),
         ("hardware", "en"), ("store", "en"), ("pour", "fr"), ("réparer.", "fr")]
PCM = struct.pack("<6400h", *(round(math.sin(i * 2 * math.pi * 320 / 16000) * 4096)
                              for i in range(6400)))
SCENARIOS = {"talk", "talk-recovery", "speak", "disconnect", "late", "timeout"}


class FixtureFailure(Exception):
    pass


class FixtureServer(ThreadingHTTPServer):
    daemon_threads = True

    def __init__(self, address, audio):
        super().__init__(address, Handler)
        self.audio = audio
        self.samples = {}
        self.stats_lock = threading.Lock()
        self.late_arrived = threading.Event()
        self.late_release = threading.Event()

    def measure(self, event, began):
        elapsed_ms = (time.monotonic_ns() - began) / 1e6
        with self.stats_lock:
            self.samples.setdefault(event, []).append(elapsed_ms)

    def stats(self):
        with self.stats_lock:
            return {key: summarize(samples) for key, samples in sorted(self.samples.items())}


def summarize(samples):
    ordered = sorted(samples)
    return {
        "n": len(ordered),
        "p50_ms": round(ordered[math.ceil(0.50 * len(ordered)) - 1], 3),
        "p95_ms": round(ordered[math.ceil(0.95 * len(ordered)) - 1], 3),
    }


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, *_args):
        pass

    def do_GET(self):
        path = urlsplit(self.path)
        if path.path == "/stats":
            return self.reply_json(self.server.stats())
        if path.path == "/audio":
            return self.reply(200, PCM, "application/octet-stream")
        if path.path == "/reply-audio":
            return self.reply(200, self.server.audio, "audio/mpeg")
        if path.path == "/late-status":
            return self.reply(200 if self.server.late_arrived.is_set() else 202)
        if path.path == "/late-release":
            self.server.late_release.set()
            return self.reply(200)
        if path.path != "/v1/listen" or self.headers.get("Upgrade", "").lower() != "websocket":
            return self.reply(404)
        query = {key: values[-1] for key, values in parse_qs(path.query).items()}
        scenario = query.get("fixture")
        required = {"model": "nova-3", "language": "multi", "encoding": "linear16",
                    "sample_rate": "16000", "channels": "1", "mip_opt_out": "true"}
        if (scenario not in SCENARIOS or self.headers.get("Authorization") != f"Bearer {SYNTHETIC_CREDENTIAL}"
                or any(query.get(key) != value for key, value in required.items())
                or set(query) - (set(required) | {"fixture", "punctuate", "interim_results",
                                                  "vad_events", "smart_format", "endpointing"})):
            return self.reply(400)
        key = self.headers.get("Sec-WebSocket-Key")
        if not key or self.headers.get("Sec-WebSocket-Version") != "13":
            return self.reply(400)
        accept = base64.b64encode(hashlib.sha1((key + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").encode()).digest())
        self.send_response(101)
        self.send_header("Upgrade", "websocket")
        self.send_header("Connection", "Upgrade")
        self.send_header("Sec-WebSocket-Accept", accept.decode())
        self.end_headers()
        self.close_connection = True
        self.connection.settimeout(4)
        try:
            self.listen(scenario)
        except (OSError, EOFError, FixtureFailure, ValueError):
            return

    def listen(self, scenario):
        audio_frames = 0
        while True:
            code, data = self.read_ws()
            if code == 8:
                break
            if code == 2:
                if len(data) != len(PCM) or any(abs(left - right) > 1 for left, right in zip(
                    struct.unpack("<6400h", data), struct.unpack("<6400h", PCM)
                )):
                    raise FixtureFailure()
                audio_frames += 1
                if scenario == "speak" and audio_frames <= 2:
                    began = time.monotonic_ns()
                    self.results(WORDS if audio_frames == 1 else [("Ensuite", "fr"), ("je", "fr"), ("rentre.", "fr")],
                                 start=0.4 * (audio_frames - 1))
                    self.server.measure("speak_results_send", began)
                if scenario == "disconnect":
                    self.connection.shutdown(socket.SHUT_RDWR)
                    break
            elif code == 1:
                message = json.loads(data)
                if message == {"type": "KeepAlive"}:
                    continue
                if audio_frames == 0 or message != {"type": "CloseStream"}:
                    raise FixtureFailure()
                if scenario == "timeout":
                    self.read_ws()
                    return
                began = time.monotonic_ns()
                if scenario == "late":
                    time.sleep(0.12)
                if scenario in {"talk", "talk-recovery", "late"}:
                    self.results([("Je", "fr"), ("voudrais", "fr"), ("un", "fr"), ("café.", "fr")])
                self.write_ws({"type": "Metadata"})
                if scenario == "talk":
                    self.server.measure("talk_finalize_send", began)
                return
            else:
                raise FixtureFailure()

    def results(self, words, start=0):
        step = 0.35 / len(words)
        self.write_ws({
            "type": "Results", "start": start, "duration": 0.4,
            "is_final": True, "speech_final": True,
            "channel": {"alternatives": [{
                "transcript": " ".join(word for word, _ in words),
                "words": [{"word": word.rstrip("."), "punctuated_word": word,
                           "start": start + i * step, "end": start + (i + 1) * step,
                           "confidence": 0.98, "language": language}
                          for i, (word, language) in enumerate(words)],
            }]},
        })

    def read_exact(self, count):
        data = self.rfile.read(count)
        if len(data) != count:
            raise EOFError()
        return data

    def read_ws(self):
        flags, mask_length = self.read_exact(2)
        if not flags & 0x80 or not mask_length & 0x80:
            raise FixtureFailure()
        length = mask_length & 0x7F
        if length == 126:
            length = struct.unpack("!H", self.read_exact(2))[0]
        if length > 32768:
            raise FixtureFailure()
        mask = self.read_exact(4)
        return flags & 0xF, bytes(byte ^ mask[i % 4] for i, byte in enumerate(self.read_exact(length)))

    def write_ws(self, body):
        data = json.dumps(body).encode()
        header = bytes((0x81, len(data))) if len(data) < 126 else bytes((0x81, 126)) + struct.pack("!H", len(data))
        self.wfile.write(header + data)
        self.wfile.flush()

    def do_POST(self):
        auth = self.headers.get("Authorization", "")
        if auth != self.server.auth or self.headers.get("X-Okiri-Learner-Content") != "1":
            return self.reply(401)
        try:
            length = int(self.headers.get("Content-Length", "0"))
            if not 0 < length <= 32768:
                return self.reply(400)
            request = json.loads(self.read_exact(length))
        except (OSError, EOFError, ValueError):
            return self.reply(400)
        began = time.monotonic_ns()
        if not isinstance(request, dict):
            return self.reply(400)
        if self.path == "/llm-proxy" and request.get("guard") == "inCharacter":
            messages = request.get("messages")
            if not isinstance(messages, list) or not messages or not isinstance(messages[-1], dict):
                return self.reply(400)
            content = messages[-1].get("content")
            if content == "fixture-disconnect":
                self.close_connection = True
                self.connection.shutdown(socket.SHUT_RDWR)
                return
            self.reply_json({"choices": [{"message": {"content": json.dumps({
                "french": REPLY, "english": "Here is your coffee.", "correction": "",
            })}}], "safety": {"v": 1, "action": "allow", "side": "none", "category": "none",
                        "checked": content != "fixture-unchecked"}})
            if content != "fixture-unchecked":
                self.server.measure("talk_dialogue_reply", began)
        elif self.path == "/tts-proxy" and request.get("text") == REPLY and request.get("voice_id") == "fixture-voice":
            self.reply(200, self.server.audio, "audio/mpeg")
            self.server.measure("talk_audio_reply", began)
        elif self.path == "/speak-assist":
            self.assist(request, began)
        else:
            self.reply(400)

    def assist(self, request, began):
        if request.get("language") != "fr" or request.get("nativeLanguage") != "en":
            return self.reply(400)
        if request.get("mode") == "segment":
            scope = {key: request[key] for key in ["v", "sessionId", "generation", "revision", "range"]}
            self.reply_json({**scope, "spans": []})
        elif request.get("mode") == "bridge" and request.get("span") == "hardware store":
            if request.get("before") != "Hier je vais au" or request.get("after") != "pour réparer.":
                return self.reply(400)
            late = request.get("sessionId") == "fixture-late"
            if late:
                self.server.late_arrived.set()
                if not self.server.late_release.wait(timeout=4):
                    return self.reply(503)
            else:
                # Allow a second audio chunk while this request is in flight.
                time.sleep(0.035)
            self.reply_json({"v": request["v"], "aside": False, "isTargetWord": False,
                             "candidates": [{"replaceBefore": 1, "fragment": "à la quincaillerie"}]})
            if not late:
                self.server.measure("speak_bridge_reply", began)
        else:
            self.reply(400)

    def reply_json(self, body):
        self.reply(200, json.dumps(body).encode(), "application/json")

    def reply(self, status, data=b"", media="text/plain"):
        self.send_response(status)
        self.send_header("Content-Type", media)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(data)
        self.wfile.flush()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reply-audio", type=Path, required=True)
    parser.add_argument("--address-file", type=Path, required=True)
    args = parser.parse_args()
    audio = args.reply_audio.read_bytes()
    with FixtureServer(("127.0.0.1", 0), audio) as server:
        # This is a deliberately invalid signature for the local fixture only.
        payload = base64.urlsafe_b64encode(b'{"sub":"00000000-0000-4000-8000-000000000001"}').decode().rstrip("=")
        server.auth = f"Bearer eyJhbGciOiJub25lIn0.{payload}.fixture"
        args.address_file.write_text(f"http://127.0.0.1:{server.server_address[1]}\n")
        server.serve_forever()


if __name__ == "__main__":
    main()
