"""Make JSONL training/eval manifests: {"audio_path", "text", "clip_id", "licence", ...}.

Two sources:

  # FLEURS (CC-BY 4.0): a split's TSV and its extracted audio folder
  python -I training/prepare_manifest.py fleurs --tsv DL/ln_cd/test.tsv \
      --audio-dir DL/ln_cd/test --out manifests/fleurs_ln_test.jsonl

  # Okiri's own store (consented clips only; human or reviewed captions)
  python -I training/prepare_manifest.py store --lang ln --split train \
      --out manifests/okiri_ln_train.jsonl [--with-asr]

The store export is the flywheel's product: it never includes clips without
consent_scope='training', and by default only human or reviewed transcripts.
"""
from __future__ import annotations

import argparse
import csv
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))


def fleurs(a) -> list[dict]:
    rows = []
    with open(a.tsv, encoding="utf-8") as fh:
        for r in csv.reader(fh, delimiter="\t", quoting=csv.QUOTE_NONE):
            if len(r) < 3:
                continue
            p = Path(a.audio_dir) / r[1]
            if not p.exists():
                continue
            rows.append({"clip_id": f"fleurs-{r[1]}", "sentence_id": r[0], "audio_path": str(p),
                         "text": r[2], "licence": "CC-BY-4.0", "source_kind": "public_dataset",
                         "speaker_ref": None, "quality": "human"})
    if a.one_per_sentence:
        seen, out = set(), []
        for r in rows:
            if r["sentence_id"] not in seen:
                seen.add(r["sentence_id"])
                out.append(r)
        rows = out
    return rows


def store(a) -> list[dict]:
    from okiri_speech.config import load_config
    from okiri_speech.store import Store
    cfg = load_config(a.config)
    st = Store.from_config(cfg) if not a.db else Store(a.db, a.audio_dir_store or cfg.store.audio_dir)
    q = ("human", "corrected", "asr") if a.with_asr else ("human", "corrected")
    return st.export_manifest(a.lang, a.split, qualities=q)


def main() -> None:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="src", required=True)
    f = sub.add_parser("fleurs")
    f.add_argument("--tsv", required=True)
    f.add_argument("--audio-dir", required=True)
    f.add_argument("--one-per-sentence", action="store_true")
    s = sub.add_parser("store")
    s.add_argument("--lang", required=True)
    s.add_argument("--split", choices=["train", "heldout"], required=True)
    s.add_argument("--with-asr", action="store_true",
                   help="also export raw ASR pseudo-labels (MMS output: CC-BY-NC lineage)")
    s.add_argument("--config")
    s.add_argument("--db")
    s.add_argument("--audio-dir-store")
    for p in (f, s):
        p.add_argument("--out", required=True)
    a = ap.parse_args()
    rows = fleurs(a) if a.src == "fleurs" else store(a)
    Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    with open(a.out, "w", encoding="utf-8") as fh:
        for r in rows:
            fh.write(json.dumps(r, ensure_ascii=False) + "\n")
    print(f"{a.out}: {len(rows)} rows")


if __name__ == "__main__":
    main()
