import json
from pathlib import Path
import runpy
import unittest

ROOT = Path(__file__).resolve().parents[3]
V = runpy.run_path(str(ROOT / 'ios/tools/validate_language_content.py'))
CONCEPT = V['Concept']
TAX = {'sample': CONCEPT('grammar', 'A1', False), 'later': CONCEPT('grammar', 'A2', False)}


def fixture():
    example = {'fr': 'form', 'en': 'meaning', 'note': 'Synthetic field used to test schema.'}
    skill = {
        'id': 'sample', 'category': 'grammar',
        'teaching': {'rule': 'A synthetic rule for exercising the validator against its minimum teaching requirements.',
                     'examples': [example, example], 'contrast': [example], 'commonMistake': 'Synthetic note.'},
        'items': [dict(example, id=f'sample.{i}', fr=f'form {i}', en=f'meaning {i}',
                       ex=f'form {i}.', exEn=f'meaning {i}.', blank=f'form {i}') for i in range(1,11)],
        'probes': [dict(example, id=f'sample.p{i}', ex='form', exEn='meaning', options=['a','b','c']) for i in range(1,4)],
    }
    return {'version': 2, 'language': 'es', 'skills': [skill]}


class Tests(unittest.TestCase):
    def test_real_pinned_maps(self):
        for code in V['LANGUAGES']:
            with self.subTest(code=code):
                path = ROOT / 'content/foundation/_maps' / (code+'.md')
                taxonomy = V['read_map'](path, code)
                self.assertEqual({c.level for c in taxonomy.values()}, {'A1','A2','B1','B2','C1','C2'})

    def test_whole_concept_and_subform_recognition_markers(self):
        def mapped(code):
            return V['read_map'](ROOT / 'content/foundation/_maps' / f'{code}.md', code)

        indonesian = mapped('id')
        self.assertFalse(indonesian['zero-copula'].recognition)
        self.assertFalse(indonesian['yes-no-questions'].recognition)
        self.assertTrue(mapped('es')['vosotros-recognition'].recognition)
        self.assertTrue(mapped('de')['dach-variety-recognition'].recognition)
        self.assertTrue(mapped('it')['s-and-z-voicing'].recognition)
        self.assertTrue(mapped('nl')['flemish-everyday-recognition'].recognition)
        self.assertTrue(mapped('pt-BR')['tu-regional-variety'].recognition)

    def test_batch_and_coverage(self):
        pack = fixture()
        self.assertEqual(V['validate'](pack,'es',TAX,'A1',True), [])
        self.assertTrue(V['validate'](pack,'es',TAX,'A2',True))
        self.assertTrue(V['validate'](pack,'fr',TAX))
        self.assertTrue(V['validate']([], 'es', TAX))

    def test_nfc_ids_distractors_blank(self):
        pack = fixture()
        s = pack['skills'][0]
        s['probes'][0]['options'][0] = s['probes'][0]['en']
        s['probes'][1]['id'] = s['probes'][0]['id']
        s['items'][0]['fr'] = 'e\u0301'
        s['items'][2]['ex'] = 'deformed'
        errors = '\n'.join(V['validate'](pack,'es',TAX))
        for text in ('NFC','answer is a distractor','repeated stable ID','blank absent'):
            self.assertIn(text, errors)

    def test_custom_prompt_must_display_its_cloze(self):
        pack = fixture()
        probe = pack['skills'][0]['probes'][0]
        probe.update(fr='Ana ___ aquí.', ask='Choose the present.')
        self.assertIn('displayed custom question omits its cloze',
                      '\n'.join(V['validate'](pack, 'es', TAX)))
        probe['ask'] += ' Ana ___ aquí.'
        self.assertEqual(V['validate'](pack, 'es', TAX), [])
        probe['ask'] = 1
        self.assertIn('ask must be non-empty text', '\n'.join(V['validate'](pack, 'es', TAX)))

    def test_recognition(self):
        tax = {'sample': CONCEPT('grammar','A1',True)}
        pack = fixture()
        self.assertTrue(V['validate'](pack,'es',tax))
        for row in pack['skills'][0]['items']:
            row['testable'] = False
        for row in pack['skills'][0]['probes']:
            row['mode'] = 'recognition'
        self.assertEqual(V['validate'](pack,'es',tax),[])
        pack['skills'][0]['probes'][0]['fr'] = '___'
        self.assertTrue(V['validate'](pack,'es',tax))

    def test_malformed_and_duplicate_keys(self):
        with self.assertRaises(ValueError):
            json.loads('{"skills": [], "skills": []}',object_pairs_hook=V['distinct_fields'])
        for invalid in (None, 3, [], 'oops'):
            pack = fixture()
            pack['skills'][0]['items'] = invalid
            self.assertTrue(V['validate'](pack,'es',TAX))


if __name__ == '__main__':
    unittest.main()
