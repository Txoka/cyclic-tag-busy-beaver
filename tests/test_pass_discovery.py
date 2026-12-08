"""Fresh discovery and transfer of whole-pass and protected-factor certificates."""

import unittest
from finder.proof_library import Library
from finder.reuse import Reuse
from finder.search import discover, validate


class PassDiscoveryTests(unittest.TestCase):
    def test_find_without_archive(self):
        for initial, code, method in (
            ("10", "011011_0_", "pass_dfa"),
            ("1", "11_111_1_0_", "pass_dfa"),
            ("01", "0_1011_10", "factor_set"),
        ):
            with self.subTest(initial=initial, code=code):
                program = tuple(code.split("_"))
                row = dict(discover(initial, program, 2000), W=initial, P=program)
                self.assertEqual(row.get("proof"), method)
                validate(row)

    def test_new_fixed_twelve_proof_transfers_to_variable_fourteen(self):
        # The leading zero consumes the extra rule phase before reaching the old queue.
        program = ("", "11", "111", "1", "0")
        library = Library(14, [program]).bundled()
        for candidate in Reuse(library, 1, 2000).candidates("01", program):
            origin = candidate.get("reuse", {})
            if origin.get("source") == "size-12" and origin["steps"] == 1:
                validate(dict(candidate, W="01", P=program))
                self.assertEqual(candidate["proof"], "pass_dfa")
                self.assertEqual(origin["source_steps"], 0)
                return
        self.fail("the archived fixed-size-12 certificate was not transferred")
