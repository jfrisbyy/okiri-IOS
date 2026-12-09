import hashlib
import json
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from atoms import atomize, sha256
from catalogue_reader import COLLECTIONS, Source, read_catalogue, sources
from cli import build, read_records
from rights import PD_DECLARATIONS, apply_extension_evidence, assess, available_in
from takedown import plan
from works import edition_id, group


def row(collection="kalliope", local="1", **changes):
    data = dict(collection=collection, id=local, url="https://example.org/item", title="A Sample",
                language="en", first_published=1930, creators=[dict(name="Able, X", died=1955, role="author")],
                tier="A", kids_suitable="unknown", formats=["text"], licence=PD_DECLARATIONS.get(collection,"CC BY 4.0"),
                notes="", storefront_blocks=[], strict_pd_pass=True)
    data.update(changes)
    return data


def source(data):
    return Source(data["collection"],1,"a"*64,data)


def edition(**changes):
    data = row(**changes)
    return dict(id=edition_id(data), language=data["language"], rights=assess(data), formats=data["formats"],
                fingerprint="a"*64, tier="A", attribution={"source_url":data["url"]})


class Reader(unittest.TestCase):
    def test_read_keeps_identity_and_raw_hash(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"librivox_en.jsonl"
            raw=json.dumps(row("librivox")).encode()
            p.write_bytes(raw+b"\r\n")
            result, = read_catalogue(p)
            self.assertEqual(result.key,("librivox","1"))
            self.assertEqual(result.fingerprint,hashlib.sha256(raw).hexdigest())

    def test_file_line_errors(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"kalliope.jsonl"
            for bad in [{},row(first_published=True),row(collection="librivox"),row(url="file:///f"),
                        row(creators=[{"died":None,"name":"","role":"author"}]),row(formats=[True])]:
                with self.subTest(bad=bad):
                    p.write_text(json.dumps(row())+"\n"+json.dumps(bad)+"\n")
                    with self.assertRaisesRegex(ValueError,r"kalliope.jsonl:2:"):
                        list(read_catalogue(p))

    def test_duplicate_across_english_shards_and_missing_catalogue(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d)
            with self.assertRaisesRegex(ValueError,"set mismatch"):
                list(sources(root))
            for name in COLLECTIONS:
                (root/(name+".jsonl")).write_text("")
            for name in ("librivox","librivox_en"):
                (root/(name+".jsonl")).write_text(json.dumps(row("librivox")))
            with self.assertRaisesRegex(ValueError,"duplicate"):
                list(sources(root))


class Rights(unittest.TestCase):
    def test_dates_and_holdbacks(self):
        result=assess(row())
        self.assertEqual(result["state"],"PUBLIC_DOMAIN")
        self.assertEqual(result["storefront_blocks"],["ES","FR","MX","RU"])
        self.assertTrue(available_in(result,"US"))
        self.assertTrue(available_in(result,"se"))
        for zone in ["ES","MX","RU","FR",None,"ZZ"]:
            self.assertFalse(available_in(result,zone))
        self.assertEqual(assess(row(first_published=1931))["state"],"BLOCKED")
        self.assertEqual(assess(row(first_published=None))["state"],"UNKNOWN")
        self.assertEqual(assess(row(creators=[]))["state"],"UNKNOWN")
        self.assertEqual(assess(row(creators=[{"role":"translator","name":"X","died":None}]))["state"],"UNKNOWN")
        self.assertEqual(assess(row(creators=[{"role":"author","name":"X","died":1956}]))["state"],"BLOCKED")
        self.assertEqual(assess(row(first_published=1931),2027)["state"],"PUBLIC_DOMAIN")
        self.assertEqual(assess(row("kb_adl",first_published=1931))["state"],"UNKNOWN")

    def test_wartime_checks_are_item_scoped_and_cannot_clear_preexisting_block(self):
        candidate = source(row(storefront_blocks=["FR"]))
        check = {"decision":"clear","row_sha256":candidate.fingerprint,
                 "evidence_url":"https://example.org/fixture","checked_on":"2026-12-09"}
        decision = apply_extension_evidence(candidate,assess(candidate.data),{"FR":check,"RU":check})
        self.assertFalse(available_in(decision,"FR"))
        self.assertTrue(available_in(decision,"RU"))
        self.assertFalse(available_in(decision,None))
        with self.assertRaisesRegex(ValueError,"stale"):
            apply_extension_evidence(candidate,assess(candidate.data),{"RU":dict(check,row_sha256="b"*64)})

    def test_licences_are_exact_and_per_item(self):
        for label in ("CC BY-SA 4.0","CC BY 3.0","CC0 1.0"):
            decision=assess(row("global_storybooks",licence=label,storefront_blocks=["GB"]))
            self.assertEqual(decision["state"],"OPEN_LICENSED")
            self.assertFalse(available_in(decision,None))
        for label in ("CC BY","PD or CC BY 4.0","terms pending",""):
            self.assertEqual(assess(row("global_storybooks",licence=label))["state"],"UNKNOWN")
        for label in ("CC BY-NC 4.0","CC BY-ND 3.0"):
            self.assertEqual(assess(row("global_storybooks",licence=label))["state"],"BLOCKED")
        for coll in ("hindawi","wolne_lektury","librivox","unknown"):
            self.assertEqual(assess(row(coll))["state"],"UNKNOWN")
        self.assertEqual(assess(row(tier="X"))["state"],"BLOCKED")
        self.assertEqual(assess(row(licence="all rights reserved"))["state"],"UNKNOWN")
        self.assertFalse(available_in(assess(row(first_published=None)),"US"))


class Identity(unittest.TestCase):
    def test_case_article_compose_and_creator_order(self):
        a=row(title="The Café")
        b=row("standard_ebooks",title="Cafe\u0301",creators=[{"role":"author","died":1955,"name":"X Able"}])
        c=row("dbnl_pd",title="Café",language="nl")
        ids=group(list(map(source,(a,b,c))))
        self.assertEqual(ids[source(a).key],ids[source(b).key])
        self.assertEqual(ids[source(a).key],group([source(a)])[source(a).key])
        self.assertNotEqual(ids[source(a).key],ids[source(c).key])
        self.assertNotEqual(edition_id(a),edition_id(b))

    def test_explicit_source_links_cross_titles_and_languages(self):
        a=row("african_storybook","918",language="sw")
        b=row("global_storybooks","ht/0001",language="ht",title="B",
              notes="source https://africanstorybook.org/reader.php?id=918; no audio")
        c=row("project_gutenberg","24",title="Test")
        d=row("librivox","77",title="Alternate",notes="text https://www.gutenberg.org/etext/24")
        inp=list(map(source,(d,c,b,a)))
        ids=group(inp)
        self.assertEqual(ids,group(list(reversed(inp))))
        self.assertEqual(ids[source(a).key],ids[source(b).key])
        self.assertEqual(ids[source(c).key],ids[source(d).key])

    def test_ambiguous_same_source_and_missing_authors_remain_distinct(self):
        inp=[source(row()),source(row(local="2")),source(row("dbnl_pd"))]
        self.assertEqual(len(set(group(inp).values())),3)
        inp=[source(row(creators=[])),source(row("dbnl_pd",creators=[]))]
        self.assertEqual(len(set(group(inp).values())),2)


class AtomsAndWithdrawal(unittest.TestCase):
    def test_chapter_locator_parent_and_version(self):
        source_text="# Heading\r\nA cafe\u0301.\r\n\r\nMore."
        atoms=atomize(edition(),source_text)
        self.assertEqual([a["kind"] for a in atoms],["chapter","paragraph","paragraph"])
        self.assertEqual(atoms[1]["parent_atom_id"],atoms[0]["id"])
        self.assertEqual(atoms[1]["text"],"A café.")
        normalized="# Heading\nA café.\n\nMore."
        for a in atoms:
            loc=a["locator"]
            self.assertEqual(a["text"],normalized[loc["from"]:loc["to"]])
        self.assertEqual(atoms,atomize(edition(),normalized))
        self.assertNotEqual(atoms[1]["id"],atomize(edition(),normalized+"!")[1]["id"])
        self.assertEqual([a["text"] for a in atomize(edition(),"One\n\nTwo","rhyme")],["One","Two"])

    def test_no_unreviewed_tier_audio_or_oversized_text(self):
        with self.assertRaises(ValueError):
            atomize(edition(first_published=2000),"one")
        with self.assertRaises(ValueError):
            atomize(edition(formats=["audio"]),"one")
        with self.assertRaises(ValueError):
            atomize(edition(),"é"*4100)

    def test_withdrawal_transitive_walk_does_not_take_sibling(self):
        editions=[dict(id=i,source=c,source_item=n) for i,c,n in (("A","c","1"),("B","c","2"),("C","d","1"))]
        atoms=[dict(id=x,edition_id=k,content_hash=sha256(x)) for k,x in (("A","a"),("B","b"),("C","c"))]
        def derived(id_,kind,inputs):
            return {"id":id_,"kind":kind,"inputs":[dict(type=t,id=v) for t,v in inputs]}
        family=[derived("x","tts",[("atom","a"),("atom","b")]),derived("y","kids_cut",[("derivative","x")]),
                derived("z","copy",[("atom","b")])]
        result=plan("c",editions,atoms,family,"1")
        self.assertEqual(result["editions"],["A"])
        self.assertEqual(result["atoms"],["a"])
        self.assertEqual(result["derivatives"],["x","y"])
        self.assertEqual(plan("c",editions,atoms,family)["editions"],["A","B"])
        with self.assertRaises(ValueError):
            plan("missing",editions,atoms)

class CliReplay(unittest.TestCase):
    def test_atomic_replay_with_checked_local_text_and_prior_snapshot(self):
        with tempfile.TemporaryDirectory() as home:
            base = Path(home)
            catalogue = base/"catalogue"
            output = base/"result"
            catalogue.mkdir()
            for name in COLLECTIONS:
                (catalogue/f"{name}.jsonl").touch()
            a = row()
            (catalogue/"kalliope.jsonl").write_text(json.dumps(a))
            first, summary, _ = build(catalogue, output)
            self.assertEqual(summary["atoms"],0)
            self.assertEqual(next(read_records(output/first,"atom-manifests"))["atom_ids"],[])
            self.assertEqual(build(catalogue,output)[0],first)
            fixture = base/"tiny.txt"
            fixture.write_text("Alpha.\n\nBeta.")
            entry = {"collection":a["collection"],"id":a["id"],"path":"tiny.txt","form":"prose",
                     "evidence_url":a["url"],"sha256":hashlib.sha256(fixture.read_bytes()).hexdigest()}
            m = base/"text.json"
            m.write_text(json.dumps([entry]))
            second, summary, _ = build(catalogue,output,text_manifest=m)
            self.assertNotEqual(first,second)
            self.assertEqual(summary["atoms"],2)
            records = list(read_records(output/second,"atoms"))
            self.assertEqual(next(read_records(output/second,"atom-manifests"))["atom_ids"],[r["id"] for r in records])
            result = plan(a["collection"],read_records(output/second,"editions"),records,item=a["id"])
            self.assertIn(records[0]["edition_version"],result["block_hashes"])
            fixture.write_text("Edited without updating evidence.")
            with self.assertRaisesRegex(ValueError,"SHA-256"):
                build(catalogue,output,text_manifest=m)
            self.assertEqual((output/"CURRENT").read_text().strip(),second)
            self.assertTrue((output/first/"checksums.json").exists())

    def test_schema_is_draft_and_every_table_enables_rls(self):
        import re
        ddl=(Path(__file__).resolve().parents[1]/"sql-draft/schema.sql").read_text()
        self.assertTrue(ddl.startswith("-- DRAFT"))
        tables=set(re.findall(r"CREATE TABLE (lib_\w+)",ddl))
        enabled=set(re.findall(r"ALTER TABLE (lib_\w+) ENABLE ROW LEVEL SECURITY",ddl))
        self.assertEqual(tables,enabled)
        self.assertIn("lib_withdrawals",tables)
