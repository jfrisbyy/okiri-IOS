-- Dedicated transaction in the disposable measurement database.
begin;
set local timezone = 'Pacific/Auckland';
with setup(i, days_ago, minutes, event_name, props) as (values
 (1, 9, 0, 'session_start', '{}'),
 (1, 9, 1, 'playback_first_frame', '{"ms":120}'),
 (1, 9, 2, 'playback_first_frame', '{"ms":90}'),
 (1, 9, 3, 'lookup_shown', '{}'),
 (1, 9, 4, 'learning_card_answer', '{"conceptId":"a","correct":false}'),
 (1, 8, 0, 'session_start', '{}'),
 (1, 8, 1, 'learning_card_answer', '{"conceptId":"a","evidenceKind":"recall","firstTry":true,"correct":true}'),
 (1, 8, 2, 'learning_card_answer', '{"conceptId":"a","evidenceKind":"recall","firstTry":true,"correct":true}'),
 (1, 2, 0, 'session_start', '{}'),
 (2, 9, 0, 'session_start', '{}'),
 (2, 9, 1, 'word_tap', '{}'),
 (2, 9, 2, 'playback_unavailable', '{}'),
 (2, 8, 3, 'session_start', '{"targetLanguage":"xx"}'),
 (3, 1, 0, 'session_start', '{}'),
 (3, 0, 0, 'session_start', '{}'),
 (4, 5, 0, 'session_start', '{}'),
 (4, 5, 1, 'learning_card_answer', '{"conceptId":"b"}'),
 (4, 5, 2, 'learning_card_answer', '{"conceptId":"late"}'),
 (4, 5, 1439, 'learning_card_answer', '{"conceptId":"late"}'),
 (4, 4, 4, 'learning_card_answer', '{"conceptId":"late","evidenceKind":"recall","firstTry":true,"correct":true}'),
 (4, 5, 3, 'learning_card_answer', '{"conceptId":"retry"}'),
 (4, 4, 5, 'learning_card_answer', '{"conceptId":"retry","evidenceKind":"recall","firstTry":true,"correct":false}'),
 (4, 4, 6, 'learning_card_answer', '{"conceptId":"retry","evidenceKind":"recall","firstTry":true,"correct":true}'),
 (4, 4, 1, 'learning_card_answer', '{"conceptId":"b","evidenceKind":"recognition","firstTry":true,"correct":true}'),
 (4, 4, 2, 'learning_card_answer', '{"conceptId":"b","evidenceKind":"recall","firstTry":false,"correct":true}'),
 (4, 4, 3, 'learning_card_answer', '{"conceptId":"c","evidenceKind":"production","firstTry":true,"correct":true}'),
 (5, 0, 0, 'session_start', '{}')
)
insert into public.events (install_id, session_id, platform, app_version, event_name, properties, client_ts)
select md5(i::text)::uuid, 'fixture-'||i, 'ios', 'phase1', event_name, '{"targetLanguage":"fr"}'::jsonb || props::jsonb,
       (date_trunc('day', now() at time zone 'UTC') - make_interval(days => days_ago, mins => minutes * -1)) at time zone 'UTC'
from setup;
create temp table launch as
