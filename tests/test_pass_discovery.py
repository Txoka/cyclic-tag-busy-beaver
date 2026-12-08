"""Fresh discovery and transfer of whole-pass and protected-factor certificates."""

import unittest
from itertools import product

from finder.inverse_pass import preimage
from finder.pass_discovery import alphabets
from tools.automata import DFA
from finder.proof_library import Library
from finder.reuse import Reuse
from finder.search import discover, halt_within_two_passes, validate


class PassDiscoveryTests(unittest.TestCase):
    def test_find_without_archive(self):
        for initial, code, method in (
            ("10", "011011_0_", "pass_dfa"),
            ("1", "11_111_1_0_", "pass_dfa"),
            ("01", "0_1011_10", "factor_set"),
            ("1", "110_111_0_0", "pass_dfa"),
        ):
            with self.subTest(initial=initial, code=code):
                program = tuple(code.split("_"))
                row = dict(discover(initial, program, 2000), W=initial, P=program)
                self.assertEqual(row.get("proof"), method)
                validate(row)

    def test_two_pass_halt_uses_the_actual_phase(self):
        for code in ("11011_1__0", "110_111_0_", "10__11101"):
            rules = tuple(code.split("_"))
            for phase in range(len(rules)):
                for length in range(6):
                    for raw in product("01", repeat=length):
                        word = "".join(raw)
                        state, pos, time = word, phase, 0
                        for _ in range(2):
                            for _ in range(len(state)):
                                state = state[1:] + (rules[pos] if state[0] == "1" else "")
                                pos = (pos + 1) % len(rules)
                                time += 1
                        self.assertEqual(halt_within_two_passes(word, rules, phase),
                                         time if not state else None)
        for code in ("11011_1__0", "110_111_0_"):
            rules = tuple(code.split("_"))
            row = discover("0011" * 100, rules, 1, backward_cap=0)
            self.assertEqual(row, {"kind": "halt", "t": 500})
            validate(dict(row, W="0011" * 100, P=rules))

    def test_inverse_pass_language_matches_explicit_sweeps(self):
        for a, _, _ in alphabets("1", ("110", "111", "0", ""), 1):
            width = len(a.names)
            observer = DFA([[1] * width, [1] * width], [True, False], [0] * a.k)
            self.assertIsNone(preimage(a, observer, 1))
            for depth in (1, 2, 3):
                observer = preimage(a, observer, 4000)
                for i in range(a.k):
                    for length in range(5):
                        for seq in product(range(width), repeat=length):
                            phase, queue = i, seq
                            for _ in range(depth):
                                phase, queue = a.read(phase, queue)
                            self.assertEqual(observer.accept(seq, i), not queue)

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
