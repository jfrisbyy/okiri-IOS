#!/bin/bash
cd /tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch
P=/tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad
$P/venv_mms/bin/python -I scripts/run_mms2.py /tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch/scripts sw results/sample_sw.json data/fleurs_sw/audio models/mms results/mms_sw.json
$P/venv_mms/bin/python -I scripts/run_mms2.py /tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch/scripts ht results/sample_ht.json data/cmu_ht/wav models/mms results/mms_ht.json
$P/venv/bin/python -I scripts/run_whisper2.py /tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch/scripts ht results/sample_ht.json data/cmu_ht/wav $P/models/large-v3 results/whisper_large-v3_ht.json
$P/venv/bin/python -I scripts/run_whisper2.py /tmp/claude-0/-home-user-okiri-IOS/8aae1715-e437-564e-8035-eab9af92861a/scratchpad/launch/scripts sw results/sample_sw.json data/fleurs_sw/audio $P/models/large-v3 results/whisper_large-v3_sw.json
echo DONE
