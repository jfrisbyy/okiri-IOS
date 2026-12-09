import hashlib
import json
from pathlib import Path
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
import build_lexicon as b
import formats

class LexiconTest(unittest.TestCase):
    def test_bands(self):
        self.assertEqual([b.band(n,b.EDGES) for n in (1,500,501,12000,12001)], [1,1,2,7,8])

    def test_nfc_and_locale(self):
        self.assertEqual(b.normalize("Cafe\u0301","es"),"café")
        self.assertEqual(b.normalize("Iİ","tr"),"ıi")
        with self.assertRaises(ValueError):
            b.normalize("one\ttwo","es")

    def test_build_readings_and_denominator_and_hash(self):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp)
            langs,cache=root/'langs',root/'cache'
            code=langs/'xx'
            code.mkdir(parents=True);cache.mkdir()
            resources=[]
            def add(name,text,kind):
                data=text.encode()
                sha=hashlib.sha256(data).hexdigest()
                (cache/sha).write_bytes(data)
                resources.append(dict(id=name,url='https://fixture.invalid/'+name,sha256=sha,kind=kind))
            add('morph0','1\tCafe\u0301\tA\tNOUN\t_\t_\t0\troot\t_\t_\n2\tCAFÉ\tB\tADJ\t_\t_\t1\tamod\t_\t_\n3\tÁ\tA\tNOUN\t_\t_\t1\tnmod\t_\t_\n','data')
            add('frequencies','CAFÉ 10\ná 4\nunseen 6\n','data')
            add('terms','Synthetic public-domain dedication','terms')
            grant=dict(license='public-domain',quote='dedication',attribution='Synthetic author',url='https://fixture.invalid/rights',terms_resource='terms',covers=['morph0','frequencies'])
            manifest=dict(language='xx',status='ready',method='fixture',version='1',resources=resources,grants=[grant])
            (code/'manifest.json').write_text(json.dumps(manifest))
            (code/'adapter.py').write_text('from formats import observed as parse\n')
            out=root/'result'
            measures=b.build('xx',out,cache,langs)
            self.assertEqual(measures['coverage']['1000'], .7)
            self.assertEqual(measures['counts']['lemmas'],2)
            self.assertEqual((out/'lemmas.tsv').read_text().splitlines()[0]+'\n',b.LEMMA_HEADER)
            rows=(out/'forms.tsv').read_text().splitlines()
            self.assertEqual(rows[0]+'\n',b.FORM_HEADER)
            self.assertIn('café\ta\t0.5\tNOUN\t',rows)
            self.assertEqual(json.loads((out/'PROVENANCE.json').read_text())['language'],'xx')
            self.assertIn('Synthetic author',(out/'LICENSE.txt').read_text())
            with self.assertRaises(ValueError):
                b.build('xx',out,cache,langs)
            (cache/resources[0]['sha256']).write_text('corruption')
            with self.assertRaisesRegex(ValueError,'SHA-256 mismatch'):
                b.build('xx',root/'fail',cache,langs)
            self.assertFalse((root/'fail').exists())

    def test_no_unlicensed_data(self):
        with self.assertRaisesRegex(ValueError,'no edition-specific grant'):
            b.validate({'language':'es','status':'ready','resources':[],'grants':[]},'es')
        with self.assertRaisesRegex(ValueError,'blocked'):
            b.validate({'language':'es','status':'blocked','reason':'licence unknown'},'es')
