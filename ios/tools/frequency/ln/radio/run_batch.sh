#!/bin/bash
# Driver: for each CSRC shard, download -> transcribe a strided sample -> delete the shard.
# Usage: run_batch.sh WORKDIR MMS_DIR "37 41 45 ..." STRIDE
set -u
W=$1; M=$2; SHARDS=$3; STRIDE=${4:-6}
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$W/csrc" "$W/out"
for i in $SHARDS; do
  f=$(printf "data/train-%05d-of-00110.parquet" "$i")
  python3 -I - "$f" "$W/csrc" <<'PY' || continue
import sys
from huggingface_hub import hf_hub_download
hf_hub_download("BantuLanguagesInitiative/CSRC", sys.argv[1], repo_type="dataset", local_dir=sys.argv[2])
PY
  python3 -I "$HERE/transcribe_csrc.py" --shard "$W/csrc/$f" --model "$M" --out "$W/out/shard$i.jsonl" --stride "$STRIDE" --offset $((i % STRIDE))
  rm -f "$W/csrc/$f"
done
echo ALLDONE
