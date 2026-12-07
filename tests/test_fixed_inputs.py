import copy
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

from finder.fixed_inputs import generate
from finder.lean_build import imports

ROOT = Path(__file__).resolve().parents[1]
MODULE = 'CyclicTag.TestInputs'
ONE = {
    'size': 1, 'census': {'module': MODULE, 'theorem': MODULE + '.oneBound', 'bound': 1},
    'holdouts': [], 'witness': {'program': '', 'time': 1},
}
TWO = {
    'size': 2,
    'census': {'module': MODULE, 'theorem': MODULE + '.twoExcept',
               'bound': 0, 'exceptions': MODULE + '.holes'},
    'holdouts': [
        {'program': '_', 'time': 1, 'module': MODULE, 'theorem': MODULE + '.haltEmptyPair'},
        {'program': '1', 'module': MODULE, 'theorem': MODULE + '.loopOne'},
    ],
    'witness': {'program': '0', 'time': 2},
}


class FixedManifestTests(unittest.TestCase):
    def test_replay_checks_time_and_size(self):
        with tempfile.TemporaryDirectory() as directory:
            bad = copy.deepcopy(TWO)
            bad['witness']['time'] = 3
            with self.assertRaisesRegex(ValueError, 'halts before'):
                generate(Path(directory), 2, bad)
            with self.assertRaisesRegex(ValueError, 'size must match'):
                generate(Path(directory), 3, TWO)

    def test_ten_uses_individual_proofs(self):
        data = json.loads((ROOT / 'research/fixed-input-size-10/exact/proof-inputs.json').read_text())
        with tempfile.TemporaryDirectory() as directory:
            target, _, _ = generate(Path(directory), 10, data)
            source = Path(directory).joinpath(*target.split('.')).with_suffix('.lean').read_text()
        self.assertEqual(len(data['holdouts']), 9)
        self.assertNotIn('CyclicTag.FixedTen', source)
        self.assertNotIn('fixed_10', source)
        for row in data['holdouts']:
            self.assertIn(row['theorem'], source)


@unittest.skipUnless(shutil.which('lake'), 'requires the pinned Lean toolchain on PATH')
class FixedAssemblyKernelTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(cls.temp.cleanup)
        cls.root = Path(cls.temp.name)
        local = cls.root / 'lean'
        source = ROOT / 'lean'
        local.mkdir()
        for name in ['lakefile.toml', 'lean-toolchain']:
            shutil.copy(source / name, local)
        needed = set(imports(source, 'CyclicTag.FixedAssembly')) | set(imports(source, 'CyclicTag.FastHalt'))
        for module in needed:
            path = Path(*module.split('.')).with_suffix('.lean')
            (local / path).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(source / path, local / path)
        shutil.copy(ROOT / 'tests/fixtures/FixedInputs.lean', local / 'CyclicTag/TestInputs.lean')

    def assemble(self, data):
        path = self.root / 'inputs.json'
        path.write_text(json.dumps(data))
        return subprocess.run([sys.executable, 'tools/reproduce.py', 'census', '--root', self.root,
                               '--size', str(data['size']), '--inputs', path, '--build'],
                              cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)

    def test_complete_and_partial_with_new_winner(self):
        for data in (ONE, TWO):
            with self.subTest(size=data['size']):
                result = self.assemble(data)
                self.assertEqual(result.returncode, 0, result.stdout)
                self.assertIn('depends on axioms', result.stdout)
                self.assertIn(f'CyclicTag.ExactFixedValue {data["size"]} {data["witness"]["time"]}',
                              result.stdout)

    def test_missing_or_mismatched_holdout_is_rejected(self):
        for row in (None, {'program': '1', 'module': MODULE, 'theorem': MODULE + '.haltEmptyPair'}):
            with self.subTest(row=row):
                data = copy.deepcopy(TWO)
                data['holdouts'].pop()
                if row:
                    data['holdouts'].append(row)
                result = self.assemble(data)
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertIn('Exact.lean:', result.stdout)
                self.assertNotIn('"lean_built_this_run": true', result.stdout)

    def test_audit_rejects_assumed_witness(self):
        path = self.root / 'lean/CyclicTag/Assumed.lean'
        path.write_text('import CyclicTag.Semantics\nnamespace CyclicTag.TestInputs\n'
                        'axiom assumed : HaltsAt [[]] (initial [true]) 1\nend CyclicTag.TestInputs\n')
        data = copy.deepcopy(ONE)
        data['witness'].update(module='CyclicTag.Assumed', theorem=MODULE + '.assumed')
        result = self.assemble(data)
        self.assertNotEqual(result.returncode, 0, result.stdout)
        self.assertIn('unapproved axiom dependencies: ' + MODULE + '.assumed', result.stdout)
