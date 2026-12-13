#!/usr/bin/env bash
# No host database, mounted data or network. Synthetic rows only.
set -euo pipefail
cd "$(dirname "$0")"
name="okiri-video-rights-$$"
docker run --network none --pull=never -d --rm --name "$name" \
  -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
pg() {
  docker exec -i -e PGOPTIONS="-c client_min_messages=warning" "$name" \
    psql -XqAt -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"
}
{
  cat ../pg-check/{supabase_stubs,account_deletion_stubs}.sql
  for n in 0002 0003 0004 0007 0008 0009 0010 0011 0013 0014 0016 0017 0018 0019 0020 0023 0025 0026 0027 0029 0030 0031 0032 0034; do
    cat ../../migrations/"$n"_*.sql
    if [[ "$n" == 0009 ]]; then cat ../../seed/topics_v1.sql; fi
  done
} | pg >/dev/null

id="test_Vid-01"
now=$(pg -c "select to_char(now() at time zone 'UTC', 'YYYY-MM-DD\"T\"HH24:MI:SS\"Z\"')")
trace() { pg -v video_id="$1" -v reported_at="$2" < trace.sql; }
reject() {
  if trace "$@" >/dev/null 2>&1; then echo "Unexpectedly accepted invalid input" >&2; exit 1; fi
}

trace "$id" "$now" | python3 -c '
import json, sys
r = json.load(sys.stdin)
assert r["readOnly"] and not r["pastDeadline"] and r["catalogue"]["poolRows"] == 0
assert r["copies"]["priors"] is None and r["copies"]["featureSnapshots"] is None
assert r["references"]["feedResponses"] is None and r["references"]["trainingDecisions"] is None
'
reject 'test_Vid-0' "$now"
reject "id' or true --" "$now"
reject "$id" "2999-01-01T00:00:00Z"
reject "$id" "yesterday"
reject "$id" "2025-01-01T24:00:00Z"
reject "$id" "2025-01-01T00:00:00"

# Independent copies must still be found when the pool has no row.
pg <<'SQL'
insert into public.transcript_cache(endpoint,video_id,lang,status,body,fetched_at)
  values ('transcript/translate','test_Vid-01','fr',200,'private fixture',now() - interval '30 days'),
         ('transcript','test_Vid-01','en',404,'',now()),
         ('transcript','testXVid-01','en',404,'',now());
insert into public.search_cache(cache_key,query,video_ids,expires_at)
  values ('private fixture','private fixture','{test_Vid-01}',now() - interval '1 day');
insert into public.source_pages(kind,source_id,uploads,profile)
  values ('video','UC0123456789012345678901','[{"id":"test_Vid-01"},{"id":"testXVid-01"}]',
          '{"staleUploadIds":["test_Vid-01"]}');
insert into public.web_search_cache(cache_key, language, payload, expires_at)
  values (repeat('a',64),'fr','{"url":"https://youtu.be/test_Vid-01"}',now());
insert into public.official_items(language,marketing_item_id,account,marketing_type,video_id,duration_seconds,
                                  is_short,title,rights_tier,in_app,status,published_at,withdrawn_at)
  values ('fr','test1','okiri','phrase','test_Vid-01',30,true,'private fixture','original',true,'live',now(),null),
         ('en','test2','okiri','phrase','test_Vid-01',30,true,'private fixture','original',false,'withdrawn',now(),now());
insert into public.lesson_library(id,type,language,level,source_ref,status,item,prompt_version,judge_score)
  select gen_random_uuid(),'comprehension_check','fr','A1',ref,status,'{}',1,1
  from (values ('clip:test_Vid-01:0-15','active'),('clip:test_Vid-01:15-30','retired'),
              ('clip:testXVid-01:0-15','active')) t(ref,status);
insert into public.originals(kind,language,headline,provenance)
  values ('news','fr','private fixture','{"url":"https://youtube.com/watch?v=test_Vid-01&t=1"}'),
         ('news','fr','private fixture','{"url":"https://example.org/test_Vid-01x"}');
insert into public.original_level_versions(original_id,language,level) select id,'fr','A1' from public.originals;
insert into public.judge_verdicts(task,original_id,supported) select 'level_version',id,true from public.originals;
insert into public.original_lines(original_id,kind,language,text) select id,'target_line','fr','private fixture' from public.originals;
insert into public.rewrite_cache(cache_key,payload,expires_at)
  select id::text, jsonb_build_object('originalId',id), now() + interval '1 day' from public.originals;
insert into public.lesson_library(id,type,language,level,source_ref,item,prompt_version,judge_score)
  select gen_random_uuid(),'comprehension_check','fr','A1','article:' || id,'{}',1,1 from public.originals;
insert into public.events(install_id,session_id,event_name,properties,client_ts)
  values (gen_random_uuid(),'privatefixture','feed_card_view','{"itemId":"yt:test_Vid-01"}',now());
SQL
trace "$id" '2020-01-01T00:00:00Z' | python3 -c '
import hashlib, json, sys
raw = sys.stdin.read()
assert "private" not in raw and "test_Vid" not in raw
r = json.loads(raw)
assert r["videoIdSha256"] == hashlib.sha256(b"test_Vid-01").hexdigest()
assert r["pastDeadline"] and r["deadline"] == "2020-01-03T00:00:00+00:00"
c = r["catalogue"]
assert c["poolRows"] == 0 and c["officialRows"] == 2 and c["officialMarkedLiveInApp"] == c["officialWithdrawn"] == 1
d = r["copies"]
assert d["transcriptCache"] == 2 and d["transcriptTranslations"] == d["transcriptCacheAtLeast30d"] == 1
assert d["clipLessons"] == 2 and d["clipLessonsUnretired"] == 1
assert d["sourcePagesWithUpload"] == d["sourcePagesWithStaleId"] == d["searchCache"] == 1
p = r["possibleLinks"]
assert all(value == 1 for value in p.values()), p
assert r["references"]["events"] == 1
'
cat ../../migrations/{0071,0072,0073}_*.sql | pg >/dev/null
pg <<'SQL'
insert into public.videos(id,title,language,audio_match,duration_seconds,is_short,kind,topic,source,
                          pool_role,pool_status,metadata_refreshed_at)
  values ('test_Vid-01','private fixture','en','target',30,true,'short','music','channel','reverse','ready',now() - interval '28 days');
insert into public.video_captions(video_id,lang,segments,source,fetched_at)
  values ('test_Vid-01','en','[{"text":"private fixture"}]','native',now() - interval '30 days');
insert into public.video_ai_subtitles(video_id,lang,variant,native_lang,status,segments,updated_at)
  values ('test_Vid-01','fr','simple','en','ready','[{"text":"private fixture"}]',now() - interval '30 days'),
         ('test_Vid-01','fr','natural','en','failed','[]',now());
insert into public.videos(id,title,language,audio_match,duration_seconds,is_short,kind,topic,source,metadata_refreshed_at,made_for_kids)
  values ('testXVid-01','private fixture','fr','target',30,true,'short','music','channel',now() - interval '30 days',false);
-- Only the optional 0006 join key is needed here. Do not install pgvector.
create table public.video_embeddings(video_id text primary key references public.videos(id));
insert into public.video_embeddings values ('testXVid-01');
insert into public.item_prior(item_id,language,kind,prior_complete,version) values ('yt:test_Vid-01','en','short',0.5,1);
insert into public.item_feature_snapshot(item_id,feature_version,language,kind)
  values ('yt:test_Vid-01',1,'en','short'),('yt:test_Vid-01',2,'en','short');
insert into public.feed_serve_log(request_id,language,level,hints,source_counts,items,config_version)
  values (gen_random_uuid(),'fr','A1','{}','{}','[{"id":"yt:test_Vid-01"}]',1);
insert into public.feed_training_rows(day,pseudonym,language,session_seq,card_seq,hour_utc,item_id,kind,slot_type,propensity,decision)
  values (current_date,gen_random_uuid(),'fr',1,1,0,'yt:test_Vid-01','short','test',1,'{}');
SQL

# A client unable to inspect the whole catalogue must not get an empty inventory.
if { echo "set role anon;"; cat trace.sql; } | pg -v video_id="$id" -v reported_at="$now" >/dev/null 2>&1; then
  echo "Unexpected RLS-filtered inventory" >&2
  exit 1
fi
trace "$id" "$now" | python3 -c '
import json, sys
r = json.load(sys.stdin)
c = r["catalogue"]
assert c["poolRole"] == "reverse" and c["madeForKids"] is None
assert c["metadataDue27d"] and not c["metadataExpired30d"]
d = r["copies"]
assert d["nativeTracks"] == d["nativeTracksAtLeast30d"] == 1
assert d["reverseTracks"] == 2 and d["reverseTracksAtLeast30d"] == d["reverseMarkedReady"] == 1
assert d["embeddings"] == 0 and d["priors"] == 1 and d["featureSnapshots"] == 2
assert r["references"]["feedResponses"] == r["references"]["trainingDecisions"] == 1
'
trace "testXVid-01" "$now" | python3 -c '
import json, sys
r = json.load(sys.stdin)
assert r["catalogue"]["metadataExpired30d"] and r["catalogue"]["madeForKids"] is False
assert r["copies"]["embeddings"] == 1 and r["copies"]["nativeTracks"] == 0
assert r["copies"]["clipLessons"] == 1 and r["copies"]["transcriptCache"] == 1
assert all(value == 0 for value in r["possibleLinks"].values())
assert r["references"]["events"] == 0 and r["references"]["trainingDecisions"] == 0
'
echo "Withdrawal trace checks passed"
