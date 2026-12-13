#!/usr/bin/env bash
# Local only. The temporary PostgreSQL has no exposed ports, secrets or network.
set -euo pipefail
cd "$(dirname "$0")"
name="okiri-fr-audit-$$"
docker run --network none -d --rm --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done

pg() { docker exec -i -e PGOPTIONS="-c client_min_messages=warning" "$name" psql -XqAt -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }
audit() { deno run --no-config --cached-only --allow-read audit.ts "$@"; }
{
  cat ../pg-check/{supabase_stubs,account_deletion_stubs}.sql
  echo "create table cron.job_run_details (runid bigint, jobid bigint, status text, return_message text, start_time timestamptz);"
  for n in 0002 0003 0004 0007 0008 0009 0010 0011 0013 0014 0016 0017 0018 0019 0020 0023 0025 0026 0029 0030 0032 0034 0037 0070; do
    cat ../../migrations/"$n"_*.sql
    if [[ "$n" == 0009 ]]; then cat ../../seed/topics_v1.sql; fi
  done
} | pg >/dev/null

snapshot() {
  pg -v params="$(audit --params "$1")" < snapshot.sql | audit --snapshot
}
snapshot US | python3 -c '
import json,sys
r=json.load(sys.stdin)
s=r["snapshot"]
assert s["Q1"]["percent"] is None and s["Q6"]["readyCandidates"]["missing"] == 150
assert len(s["Q6"]["globalSmokeOnly"]["missing"]) == 48
assert len(r["Q2"]["missingLibraryMicro"]) == r["Q2"]["a1a2Concepts"]
'
pg < fixture.sql
# Q3 samples the whole eligible pool, even rows lacking a passing verdict.
# A private or retired lesson cannot be drawn. A small pool is a hold.
pg < q3.sql | python3 -c '
import json,sys,uuid
s=json.load(sys.stdin)
assert uuid.UUID(s["seed"]) and s["at"]
assert s["count"] == len(s["rows"]) == 6
assert sum(row["judge_model"] is None for row in s["rows"]) == 1
assert all(row["item"]["personal"] is False for row in s["rows"])
'
snapshot US | python3 -c '
import json,sys
r=json.load(sys.stdin)
s=r["snapshot"]
g=s["G04"]
assert g["allLanguagesMadeForKids"] == 2 and g["madeForKidsInGuestRPC"] == 1, g
assert sum(x["due"] for x in g["inventory"]) == 2
assert sum(x["expired"] for x in g["inventory"]) == 1
q=s["Q6"]
assert q["rawReadyTargetVideos"] == 12 and q["confirmedPublicTargetAudio"] == 4, q
assert q["withRecentCompletionAnyCountry"] == 1 and q["lastWeekA1CompletionsAnyCountry"][-1]["topics"] == {"music":1}
assert [x["upTo45s"]["count"] for x in q["starters"]] == [1,1,0]
assert q["distinctTextCandidates"]["count"] == 2 and q["validVersions"] == 3
assert q["readyCandidates"]["missing"] == 144 and q["textsWithRecentWordTapAnyCountry"] == 1
assert len(q["globalSmokeOnly"]["missing"]) == 46 and len(q["globalSmokeOnly"]["failed"]) == 1
assert s["Q1"]["profiledVideos"] == 1 and s["Q1"]["credited"] == 0
t=r["Q2"]
assert "definite-articles" not in t["missingLibraryMicro"]
assert "noun-gender" in t["missingLibraryMicro"]
plan=t["offline"]
assert plan["accepted"] + sum(len(b["missing"]) for b in plan["packs"]) + len(plan["missingMicro"]) == plan["planned"]
assert t["bundledAllLevels"]["usableProbes"] >= t["bundledAllLevels"]["skills"] * 3
assert t["bundledAllLevels"]["testableItems"] > 0
assert "fixture" not in json.dumps(r)
'
# The eligibility fix excludes legacy rows without deleting them.
pg < ../../migrations/0073_public_video_eligibility.sql
pg -c "update public.remote_config set value = 'false' where key in ('store_mode','news')"
snapshot FR | python3 -c '
import json,sys
s=json.load(sys.stdin)["snapshot"]
assert s["G04"]["madeForKidsInGuestRPC"] == 0 and s["G04"]["unconfirmedPublicInGuestRPC"] == 0
assert s["G04"]["allLanguagesMadeForKids"] == 2
assert s["Q1"]["credited"] == 1
assert s["Q6"]["confirmedPublicTargetAudio"] == 6 and s["Q6"]["distinctTextCandidates"]["count"] == 1
'
# Exercise the exact floors. Add 114 eligible videos and 29 rewrites to the
# French fixture. Distribute 108 tags evenly across bands and topics.
pg <<'SQL'
update public.videos set starter_band = null;
insert into public.videos(id,title,audio_match,duration_seconds,is_short,kind,topic,source,
                          pool_status,starter_band,privacy_status,made_for_kids)
select 'fixture' || lpad(i::text,4,'0'), 'fixture', 'target', 45,true,'short',
       (array['music','education','gaming','sports','travel','lifestyle',
              'entertainment','comedy','film','culture','science','technology'])[1 + i % 12],
       'channel','ready',(array['A1','A2','B1'])[1 + i / 36],'public',false
from generate_series(0,113) i;
update public.videos set lemma_ids = '{1}', lemma_counts = '{1}', lemma_bands = '{1}', lexicon_version = 1;
with stories as (
  insert into public.originals(kind,language,headline,provenance)
    select 'discover','en','fixture','{"url":"https://example.org"}' from generate_series(1,29) returning id
)
insert into public.original_level_versions(original_id,language,level,status,headline,paragraphs)
  select id,'fr','A1','ready','fixture','["fixture"]' from stories;
SQL
snapshot FR | python3 -c '
import json,sys
s=json.load(sys.stdin)["snapshot"]
assert s["Q1"]["percent"] == 80 and s["Q1"]["neededFor80Percent"] == 0
q=s["Q6"]
assert q["readyCandidates"]["count"] == 150 and q["distinctTextCandidates"]["count"] == 30
assert all(b["upTo45s"]["count"] == 36 and b["topicsWithThree"]["count"] == 12 for b in q["starters"])
'
echo "French audit checks passed"
