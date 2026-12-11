-- export_golden_tags.sql — the current `item_topics` rows of the golden set's videos, as the JSON that
-- score_golden.ts reads (engine v3 item 8). Read-only. Run it in the SQL editor (or psql -At), save the one
-- value it returns as a file, then:
--
--   deno run --allow-read backend/tools/topics/score_golden.ts \
--     backend/tools/topics/golden/topic_golden_fr_2026-12-10.json <the saved file>
--
-- `tagged_by` counts the videos per tagger version, so a score is only read once the tagger (version 2) has
-- reached all of them. A video that has left the pool since 10 December 2026 is missing from the result and
-- scores as untagged: compare `videos` with 100.
select jsonb_build_object(
  'about', 'item_topics of the golden set, exported ' || now()::date,
  'videos', (select count(*) from public.videos v where v.id = any (g.ids)),
  'tagged_by', (select jsonb_object_agg(coalesce(x.version::text, 'none'), x.n)
                  from (select v.topic_tagger_version as version, count(*) as n
                          from public.videos v where v.id = any (g.ids) group by 1) x),
  'tags', (select jsonb_object_agg(v.id, coalesce(
             (select jsonb_agg(jsonb_build_object('id', t.topic_id, 'w', t.weight, 'source', t.source) order by t.weight desc, t.topic_id)
                from public.item_topics t where t.item_id = v.id), '[]'::jsonb))
             from public.videos v where v.id = any (g.ids))
)
from (select array[
  'o8Nr75lgB8A', 'qBikCxE_UIc', 'jntrH3zYs8c', '2VgFJaHT-3A', 'bnp6l7lDipM', 'nJIpX1GqW-Y', 'jixJvI0Owuc',
  'cRJ1wWY1APE', '-RpruzhYViA', 'UBogep4OUVw', 'djHC0W1O6sw', 'KoUUdIbBNNc', '9r96GOTc0YU', 'RDMb5uds_Mg',
  'NqxVnvIPnZc', 'uDbEal3RKXs', 'k6CpWfz1nfs', 'mWdi1h6KdKc', 'TBTbe91e6x4', '9YJOgwVdrxE', '4Vss3FEDnMs',
  'XbnhtDu8mcg', 'Er62Ke21suI', '6vmOicR_U1c', 'V_fCqMXSOW8', 'ebPE_QHhSSY', 'upCp78VYUUE', 'dG4gB8UBfUg',
  '4QQRkS98ZDk', 'mK9i5wK1kqU', 'sc-JqwqocWU', 'BwNOPtrdQ9I', 'gQ8fdTxYozU', '5zIGfv-IjPI', 'w0obmAgX1kQ',
  'xK0lyeTkqhE', 'yFaiek5SoF0', 'OWdBczqwHVI', '2rAsNpbwNs4', '3Sm4Qd3TEMw', 'f2wUV4y-Cwk', 'UvjlROgxZSw',
  'TeEW5cEFtbg', '3Viyn_2IMT0', 'ZydV7ypXttk', 'KVZCBVkHPSU', 'a6BY18Osrn4', '3YLIpxu2rC8', 'NaKtTo2r61U',
  'Z2M3zvfjxs8', 'D4uTg1ZnFzc', 'nplDMc08HVM', '9cxd_nZuvaM', 'cZczBRoY06A', 'Q-v5UKICR7U', 'B8s133T_9io',
  'D7PKOvZB5C0', 'R-yjJKPMrmE', 'SBQ1f0_Jvps', 'uWECykGXI4U', '1zaPl03h9MI', '7iUTKlcpOJI', 'uCUjy0UKd8M',
  'wQkw2Of5DSY', 'dkY7yWDbDcc', 'zBEa8F_dmMQ', 'RmTxNSBQpBs', 'X6GCsf4SqE4', 'H7iGtYOaPAo', 'mhzaOcna4Ow',
  'WaiIjTlv0YM', 'BuAWT8mX--4', 'wEJnraT3qRA', 'FWFrOWC0PfY', '0JmEJjXRsBQ', 'lz5L652VL3g', 'HwMIpCgi80c',
  'JBWyq03dfeQ', 'G_jN7icWjk4', 'LBApUky-aKk', 'LIEP8-3qn3s', 'Iui_Uo6Wxrg', '6U9xdruyQlI', 'ON8fmz6sVGE',
  'k_IcU5CvBCU', 'k8sBX8WrI6k', '141ptCrm1eM', 'dDDYzLhPang', 'GBVo1bXhJtY', 'Si25eB-gQvw', 'Ug-laMa2_Ec',
  'El6anoHoBBU', 'VIYxKoEmQl4', 'SNxVRqTg3TM', '9CQJlu3fl8c', '3x0CG4rX2sU', 'WBvnth5Mbls', 'rlSIs4Us32g',
  'FLz61AjbWLg', 'zhJaW5h7SXE'
]::text[] as ids) g;
