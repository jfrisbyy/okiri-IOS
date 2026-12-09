import gzip
import hashlib
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch
from zipfile import ZipFile

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(HERE))
import build_lexicon as b
import formats
from voa import paragraphs
import waxal

class EditionReaders(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)

    def data(self,name,text):
        p=self.root/name
        p.write_text(text,encoding="utf-8")
        return p

    def archive(self,member,text):
        p=self.root/"data.zip"
        with ZipFile(p,"w") as z:z.writestr(member,text)
        return p

    def test_czech_uses_absolute_frequency_and_keeps_unassigned_mass(self):
        path=self.archive("syn2015_lemma_utf8.tsv","1\ttesta\t7\t10\t2\t4\t4\n\t.\t1\t2\t1\t0\t1\n")
        s={}
        self.assertEqual(list(formats.czech({"statistics":path},{},s)),[("testa","testa","X",7)])
        self.assertEqual(s["source_token_mass"],8)

    def test_swedish_detailed_pos_and_compound_reading(self):
        header="token\tPOS\tlemma\tSALDO sense\tlemgram\tcompound\tcount\n"
        rows="ordas\tVB.PRS.AKT\torda\t\torda..vb.1\t\t11\nordy\tNN.UTR\t\t\t\t\t3\n.\tMAD\t\t\t\t\t17\n"
        s={}
        self.assertEqual(list(formats.swedish({"statistics":self.archive("stats_twitter.csv",header+rows)}, {},s)),[("ordas","orda","VERB",11)])
        self.assertEqual(s["source_token_mass"],14)

    def test_fleurs_folds_duplicate_recordings(self):
        row="1\ta.wav\tTesá.\ttesá\tx\t11\tF\n"
        inp={k:self.data(k,row) for k in ["fleurs_train","fleurs_dev","fleurs_test"]}
        s={};self.assertEqual(list(formats.fleurs_words(inp,{"language":"xx"},s)),[("tesá",1)])
        self.assertEqual(s['unique_sentences'],1)

    def test_cbpack_units_and_header(self):
        testdata=b'\x93\x82\xa6format\xa2cB\xa7version\x01\x90\x91\xa1x'
        import io
        self.assertEqual(list(formats.CBPack(io.BytesIO(testdata)).frequencies()),[("x",10**-.01)])
        with self.assertRaises(ValueError):
            list(formats.CBPack(io.BytesIO(testdata[:-2])).frequencies())

    def test_dictionary_omits_ambiguous_romanized_and_wrong_target(self):
        entries=[dict(lang_code="xx",word="luma",pos="noun",senses=[{}],forms=[{"form":"lumax"},{"form":"host","tags":["romanization"]}]),
                 dict(lang_code="xx",word="lumet",pos="noun",senses=[{}],forms=[{"form":"lumax"}]),
                 dict(lang_code="xy",word="host",pos="noun",senses=[{}])]
        inp={"dictionary":self.data("dict","\n".join(json.dumps(x) for x in entries))}
        s={}
        self.assertEqual(list(formats.apply_dictionary(inp,{"language":"xx"},s,[("luma",5),("lumax",4),("host",3)])),[("luma","luma","NOUN",5)])
        self.assertEqual(s["source_token_mass"],12)

    def test_wiki_skips_markup_and_non_article(self):
        import bz2
        xml='<mediawiki xmlns="urn:test"><page><ns>0</ns><revision><text>Luma [[b|tesa]] {{hidden}}.</text></revision></page><page><ns>1</ns><revision><text>no</text></revision></page></mediawiki>'
        path=self.root/"dump";path.write_bytes(bz2.compress(xml.encode()))
        self.assertEqual(dict(formats.wiki_words(path)),{"luma":1,"tesa":1})

    def test_voa_requires_byline_and_exclusive_reporting_credit(self):
        text='<meta name="Author" content="Fixture"><div class="wsw"><p>One original fixture from our correspondent.</p><p>“Leave direct quotation material out.”</p></div>'
        self.assertEqual(paragraphs(text,["Fixture"],"our correspondent"),["One original fixture from our correspondent."])
        with self.assertRaises(ValueError):paragraphs(text.replace("One","Reuters: One"),["Fixture"],"our correspondent")
        with self.assertRaises(ValueError):paragraphs(text,["Someone else"],"our correspondent")

    def test_masc_binds_text_and_approved_dialect(self):
        src=self.data("source","video_id,start,end,text\nv,1,2,test\n")
        digest=hashlib.sha256(b"test").hexdigest()
        accepted=self.data("decisions","video_id\tstart\tend\ttranscript_sha256\ttrack\tform\tlemma\tpos\tcount\n"
                           +f"v\t1\t2\t{digest}\tegyptian\ttesta\ttes\tNOUN\t1\n")
        self.assertEqual(list(formats.masc({"transcript_dev":src,"egyptian_readings":accepted},{},{})),[("testa","tes","NOUN",1)])
        with self.assertRaises(ValueError):list(formats.masc({"transcript_dev":src},{},{}))
        src.write_text("video_id,start,end,text\nv,1,2,changed\n")
        with self.assertRaises(ValueError):list(formats.masc({"transcript_dev":src,"egyptian_readings":accepted},{},{}))

    def test_waxal_projection_checks_revision_and_excludes_nontext(self):
        import io
        class Reply(io.BytesIO):
            headers = {"x-revision":"edition"}
        row = {"row_idx":0,"row":{"transcription":"sample","speaker_id":"private","audio":"unused"},"truncated_cells":[]}
        packet = {"num_rows_total":10,"partial":False,"rows":[row]}
        config = {"revision":"edition","config":"lin_asr","split":"train","limit":1}
        output = io.BytesIO()
        with patch.object(waxal,"urlopen",return_value=Reply(json.dumps(packet).encode())):
            self.assertEqual(waxal.copy_split(config,output),1)
        self.assertEqual(output.getvalue(),b'[0,"sample"]\n')
        with patch.object(waxal,"urlopen",return_value=Reply(json.dumps(packet).encode())):
            with self.assertRaises(ValueError):waxal.copy_split(dict(config,revision="other"),io.BytesIO())

    def test_target_script_admission(self):
        self.assertTrue(b.in_target_script("лю́ди","ru"))
        self.assertFalse(b.in_target_script("люdi","ru"))
        self.assertTrue(b.in_target_script("カレー","ja"))

    def test_each_non_french_adapter_parses_authored_source_rows(self):
        # Exercising the registered entry point catches an accidentally paired
        # manifest and reader even if both reader families pass their own tests.
        import bz2
        for manifest_path in sorted(b.LANGUAGES.glob("*/manifest.json")):
            m = json.loads(manifest_path.read_text())
            code = m["language"]
            if code == "ceb":
                m = json.loads(manifest_path.with_name("companion.json").read_text())
            if code in {"fr", "it", "pl"}:
                # French delegates to the existing tool. test_lexicon_paradigms
                # exercises the real Italian and Polish archive entry points.
                continue
            with self.subTest(language=code):
                read = b.read_adapter(manifest_path.with_name("adapter.py")).parse
                if code == "ar":
                    with self.assertRaisesRegex(ValueError, "Egyptian dialect"):
                        list(read({}, m, {}))
                    continue
                word = {"ja":"あ", "zh":"天", "am":"ሃ", "hi":"वन", "ru":"дом", "ko":"문", "el":"το"}.get(code, "luma")
                conllu = f"1\t{word}\t{word}\tNOUN\t_\t_\t0\troot\t_\t_\n"
                row = f"0\tfile.wav\t{word}\t{word}\tz\t3\tM\n"
                inputs = {"morph0":self.data("corpus", conllu), "frequencies":self.data("freq", f"{word} 11\n")}
                for split in ("train","dev","test"):
                    inputs[f"fleurs_{split}"] = self.data(split, row)
                fmt = m["format"]
                if fmt == "czech":
                    inputs["statistics"] = self.archive("syn2015_lemma_utf8.tsv",f"1\t{word}\t4\t8\t2\t2\t4\n")
                if fmt == "swedish":
                    inputs["statistics"] = self.archive("stats_twitter.csv",
                        "token\tPOS\tlemma\tSALDO sense\tlemgram\tcompound\tcount\n"
                        + f"{word}\tNN.UTR\t{word}\t\t{word}..nn.1\t\t14\n")
                if fmt == "wordfreq" or m.get("primary_format") == "wordfreq":
                    encoded = word.encode("utf-8")
                    header = bytes.fromhex("9282a6666f726d6174a26342a776657273696f6e0191")
                    path = self.root / "cbpack.gz"
                    path.write_bytes(gzip.compress(header + bytes((0xa0+len(encoded),)) + encoded))
                    inputs["wordfreq"] = path
                if fmt == "dictionary":
                    entries = dict(word=word,lang_code=m.get("dictionary_codes",[code])[0],pos="noun",senses=[{}])
                    inputs["dictionary"] = self.data("dict",json.dumps(entries)+"\n")
                    primary=m["primary_format"]
                    if primary == "wiki":
                        xml=f'<mediawiki xmlns="urn:fixture"><page><ns>0</ns><revision><text>{word}</text></revision></page></mediawiki>'
                        inp=self.root/"wiki.bz2"; inp.write_bytes(bz2.compress(xml.encode())); inputs["dump"]=inp
                    elif primary == "transcripts":
                        inputs["transcript_train"]=self.data("sentences",json.dumps([1,word])+"\n")
                    elif primary == "voa":
                        source='<meta name="Author" content="Fixture"><div class="wsw"><p>Our correspondent reports '+word+' in the original fixture today.</p></div>'
                        inputs["example"] = self.data("article",source)
                        m=dict(m,articles=[{"id":"example","authors":["Fixture"],"credit":"Our correspondent"}])
                result=list(read(inputs,m,{}))
                self.assertTrue(any(r[0]==word and r[1]==word for r in result), result)

    def test_registered_adapters_and_provenance(self):
        codes="fr es pt-BR it ca gl ro de nl en sv nb da fi af hu pl cs sk hr ru el tr ja ko zh hi ar id ms vi tl ceb sw ln ht jam pcm so tw kea ha am zu".split()
        self.assertEqual(set(codes),{p.parent.name for p in b.LANGUAGES.glob("*/manifest.json")})
        for code in codes:
            with self.subTest(code=code):
                path=b.LANGUAGES/code
                m=json.loads((path/"manifest.json").read_text())
                if m["status"]=="ready":b.validate(m,code)
                else:
                    with self.assertRaises(ValueError):b.validate(m,code)
                if code=="ceb":
                    with self.assertRaisesRegex(ValueError,"ODC-By"):
                        b.build(code, self.root/"forbidden")
                    m = json.loads((path/"companion.json").read_text())
                    self.assertEqual(m["edition_role"], "companion")
                    b.validate(m,code)
                if code in {"it", "pl"}:
                    self.assertEqual(m["format"], {"it":"morphit", "pl":"nkjp"}[code])
                    self.assertTrue(callable(b.read_adapter(path/"adapter.py").parse))
                elif code!="fr":
                    self.assertIs(b.read_adapter(path/"adapter.py").parse,getattr(formats,m['format']))
