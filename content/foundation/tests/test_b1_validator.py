import json
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile
import unittest

from test_validator import fixture

ROOT = Path(__file__).resolve().parents[3]
TOOL = ROOT / 'ios/tools/validate_language_content.py'
V = runpy.run_path(str(TOOL))
Concept = V['Concept']


class B1Validation(unittest.TestCase):
    def setUp(self):
        self.tax = {
            'prior': Concept('grammar', 'A2', False),
            'earlier': Concept('grammar', 'B1', False, ('prior',)),
            'sample': Concept('grammar', 'B1', False, ('earlier',)),
        }

    def test_internal_chain_resolves_to_authored_prior_level(self):
        pack = fixture()
        pack['skills'][0]['prerequisites'] = ['prior']
        check = V['validate']
        self.assertEqual(check(pack, 'es', self.tax, 'B1', sibling={'prior'}), [])
        self.assertIn('sample: missing sibling prerequisites: prior', check(pack, 'es', self.tax, 'B1', sibling=set()))
        self.assertIn('missing concepts: earlier', check(pack, 'es', self.tax, 'B1', True, {'prior'}))
        # Q4: a direct B1 prerequisite is accepted when it resolves to the same A1/A2 foundations.
        pack['skills'][0]['prerequisites'] = ['earlier']
        self.assertEqual(check(pack, 'es', self.tax, 'B1', sibling={'prior'}), [])
        self.tax['other'] = Concept('grammar', 'A2', False)
        for wrong in (['other'], ['earlier', 'other'], ['sample'], ['unknown'], ['earlier', 'earlier'], []):
            pack['skills'][0]['prerequisites'] = wrong
            problems = check(pack, 'es', self.tax, 'B1', sibling={'prior', 'other'})
            self.assertTrue(any('sample: ' in m and m != [] for m in problems), wrong)

    def test_wrong_level_bad_edge_and_cycle(self):
        self.assertIn('sample: wrong level/category', V['validate'](fixture(), 'es', self.tax, 'A1'))
        for parents in [('unknown',), ('sample',)]:
            self.tax['earlier'] = Concept('grammar', 'B1', False, parents)
            with self.assertRaises(ValueError):
                V['prior_requirements']('sample', self.tax)

    def test_cli_resolves_qualified_filename_and_region(self):
        for lang in ('es', 'pt-BR'):
            real = V['read_map'](ROOT / 'content/foundation/_maps' / f'{lang}.md', lang)
            sid = next(k for k, c in real.items() if c.level == 'B1' and not c.recognition)
            with self.subTest(lang=lang), tempfile.TemporaryDirectory() as t:
                d = Path(t)
                (d / f'{lang}.json').write_bytes((ROOT / 'content/foundation' / f'{lang}.json').read_bytes())
                pack = json.loads(json.dumps(fixture()).replace('sample', sid))
                pack['language'] = lang
                pack['skills'][0]['category'] = real[sid].category
                path = d / f'{lang}-b1.json'
                path.write_text(json.dumps(pack))
                result = subprocess.run([sys.executable, str(TOOL), str(path)], capture_output=True, text=True)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn(f'{lang} B1: 1/', result.stdout)
                wrong = subprocess.run([sys.executable, str(TOOL), str(path), '--level', 'A1'], capture_output=True)
                self.assertNotEqual(wrong.returncode, 0)
                (d / f'{lang}.json').write_text(json.dumps({'version': 2, 'language': 'fr', 'skills': []}))
                bad = subprocess.run([sys.executable, str(TOOL), str(path)], capture_output=True, text=True)
                self.assertIn('expected matching v2 A1/A2 sibling', bad.stderr)
