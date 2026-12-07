import gzip
import importlib.util
import json
import tempfile
import unittest
from collections import Counter
from pathlib import Path

EXACT = Path(__file__).resolve().parents[1] / 'research/fixed-input-size-10/exact'
spec = importlib.util.spec_from_file_location('exact_verifier', EXACT / 'verify.py')
verifier = importlib.util.module_from_spec(spec)
spec.loader.exec_module(verifier)


class ExactTenTest(unittest.TestCase):
    def test_covers_each_archived_exception(self):
        covered = Counter()
        for path in sorted((EXACT / 'certificates').glob('*.json.gz')):
            entries, _ = verifier.verify_certificate(path)
            covered.update(entries)
        expected = json.loads((EXACT.parent / 'proof-status.json').read_text())['unresolved']
        self.assertEqual(covered, Counter(expected))

    def test_rejects_incorrect_output_phase(self):
        # Each correct edge carries the output's initial phase through a one-bit word.
        rows = [['1', i, [[0, 0], [1, 0], [2, 0]]] for i in range(3)]
        cert = dict(program=['1', '1', '1'], entries={'1_1_1': [0, 0]}, rows=rows)
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / 'cert.json.gz'
            path.write_bytes(gzip.compress(json.dumps(cert).encode()))
            verifier.verify_certificate(path)
            rows[0][2][2] = [1, 0]
            path.write_bytes(gzip.compress(json.dumps(cert).encode()))
            with self.assertRaisesRegex(ValueError, 'output phase 2'):
                verifier.verify_certificate(path)
