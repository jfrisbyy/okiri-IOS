# Okiri speech worker. CPU image by default; for GPU build with
#   --build-arg TORCH_INDEX=https://download.pytorch.org/whl/cu124
# and run on a CUDA host (set OKIRI_SPEECH__ASR__DEVICE=cuda).
#
# Model weights are NOT baked in (MMS is CC-BY-NC; keep weights out of any
# distributed image). They download to /models on first use; mount a volume
# there to keep them between restarts.
FROM python:3.12-slim

ARG TORCH_INDEX=https://download.pytorch.org/whl/cpu
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg libsndfile1 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --uid 10001 worker
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --index-url ${TORCH_INDEX} torch torchaudio \
    && pip install --no-cache-dir -r requirements.txt

COPY okiri_speech ./okiri_speech
COPY config ./config
COPY data/lexicons ./data/lexicons

ENV HF_HOME=/models \
    OKIRI_SPEECH__STORE__SQLITE_PATH='"/data/speech.sqlite3"' \
    OKIRI_SPEECH__STORE__AUDIO_DIR='"/data/audio"' \
    PYTHONUNBUFFERED=1
RUN mkdir -p /models /data && chown worker /models /data
USER worker
EXPOSE 8080
HEALTHCHECK CMD python -c "import urllib.request;urllib.request.urlopen('http://127.0.0.1:8080/health')"
# One process: the model is ~4 GB in RAM; scale by replicas, not workers.
CMD ["uvicorn", "okiri_speech.api:app", "--host", "0.0.0.0", "--port", "8080", "--workers", "1"]
