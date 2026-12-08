"""Regression cases for automatic transfers, portable checkpoints and Lean export."""

import copy
import gzip
import json
from pathlib import Path
import shutil
import runpy
import subprocess
import sys
import tempfile
import unittest

from finder.journal import Journal, summary_rows
from finder.proof_library import Library, family
from finder.reuse import Reuse
from finder.search import ROOT, validate


class TransferTests(unittest.TestCase):
    def test_halt_meeting_with_two_prefixes_and_repeated_rules(self):
        library = Library(8)
        library.add("101", ("", ""), "lower", dict(kind="halt", t=3))
        p = ("",) * 4
        row = dict(next(Reuse(library).candidates("11", p)), W="11", P=p)
        self.assertEqual(
            (row["reuse"]["steps"], row["reuse"]["source_steps"], row["t"]), (1, 2, 2)
        )
        validate(row)
        for key in ("source_steps", "steps", "source_time"):
            forged = copy.deepcopy(row)
            forged["reuse"][key] += 1
            with self.assertRaises((ValueError, AssertionError)):
                validate(forged)

    def test_phase_mismatch_cannot_transfer(self):
        source = ("", "1")
        target = ("1", "")
        self.assertEqual(family(source)[0], family(target)[0])
        library = Library(5)
        library.add("1", source, "lower", dict(kind="halt", t=1))
        self.assertEqual(list(Reuse(library, steps=0).candidates("1", target)), [])
        row = dict(
            W="1",
            P=target,
            kind="halt",
            t=1,
            reuse=dict(
                method="meeting",
                W="1",
                P=source,
                source_time=1,
                steps=0,
                source_steps=0,
            ),
        )
        with self.assertRaisesRegex(ValueError, "transfer"):
            validate(row)

    def test_invariant_applies_without_trajectory_meeting(self):
        dfa = dict(starts=[0], trans=[[0, 1], [1, 1]], final=[False, True])
        for kind in ("step_dfa", "pass_dfa", "factor_set"):
            with self.subTest(kind=kind):
                library = Library(8)
                raw = (
                    dict(kind=kind, entry=0, dfa=dfa)
                    if kind != "factor_set"
                    else dict(kind=kind, entry=0, patterns=[("1", 1)])
                )
                library.add("1", ("1",), "lower", raw)
                target = ("1", "1")
                row = dict(
                    next(Reuse(library, steps=0).candidates("101", target)),
                    W="101",
                    P=target,
                )
                self.assertEqual(row["reuse"]["method"], "invariant")
                validate(row)

    def test_earlier_language_is_rechecked_for_different_rules(self):
        library = Library(8)
        dfa = dict(starts=[0], trans=[[0, 1], [1, 1]], final=[False, True])
        library.add_checkpoint(
            dict(
                W="1",
                P=["1"],
                kind="nonhalt",
                proof="step_dfa",
                entry=0,
                certificate=dfa,
            ),
            "earlier.jsonl",
        )
        reuse = Reuse(library, steps=0)
        target = ("01", "11", "101")
        candidate = next(reuse.candidates("001", target))
        self.assertEqual(candidate["reuse"]["method"], "inductive_closure")
        validate(dict(candidate, W="001", P=target))
        self.assertFalse(list(reuse.candidates("1", ("0", ""))))

    def test_missing_proof_leaves_no_candidate(self):
        library = Library(4)
        library.add("1", ("11",), "lower", dict(kind="unresolved", t=2000))
        self.assertEqual(list(Reuse(library).candidates("11", ("11",))), [])

    def test_portable_size_eleven_archive_is_complete_and_valid(self):
        checks = runpy.run_path(str(ROOT / "research/size-11/check_fixed.py"))
        seen = set()
        halting = 0
        with gzip.open(ROOT / "research/size-11/long-census.jsonl.gz", "rt") as stream:
            for raw, row in map(json.loads, stream):
                w, code = raw.split("_", 1)
                self.assertEqual(len(raw), 11)
                self.assertGreaterEqual(len(w), 2)
                self.assertFalse(set(w) - set("01") or set(code) - set("01_"))
                self.assertNotIn(raw, seen)
                seen.add(raw)
                kind = row["kind"]
                if kind in ("halt", "nonhalt"):
                    checks["small"].check(w, code.split("_"), row)
                    halting += kind == "halt"
                else:
                    self.assertIn(kind, ("step_dfa", "pass_dfa"))
                    checks["census"].audit_dfa(
                        code.split("_"), row["dfa"], row["entry"], kind == "pass_dfa", w
                    )
        self.assertEqual((len(seen), halting), (4 * (3**9 - 2**9), 52879))

    def test_single_machine_without_sqlite(self):
        result = subprocess.run(
            [
                sys.executable,
                "-c",
                "import runpy,sys; sys.modules['sqlite3']=None; runpy.run_module('finder.search',run_name='__main__')",
                "--program",
                "1_00_1001",
                "--initial",
                "10",
                "--steps",
                "0",
            ],
            cwd=ROOT,
            check=True,
            text=True,
            capture_output=True,
        )
        row = json.loads(result.stdout)
        self.assertEqual((row["t"], row["reuse"]["source_time"]), (1626864, 1626862))


class JournalTests(unittest.TestCase):
    def test_resume_and_reuse_at_higher_size(self):
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            path = directory / "earlier.jsonl"
            row = dict(rank=0, W="1", P=[""], kind="halt", t=1)
            journal = Journal(path, 1, "fixed")
            journal.save(row)
            self.assertIn(0, summary_rows(path, 1, "fixed"))
            journal.close()
            with path.open("a") as stream:
                stream.write('{"rank":')
            journal = Journal(path, 1, "fixed")
            self.assertEqual(journal.rows, {0: ("halt", 1, False)})
            journal.close()
            with self.assertRaisesRegex(ValueError, "different size"):
                Journal(path, 1, "variable")
            self.assertFalse(Library(1).checkpoints([directory]).groups)
            library = Library(2).checkpoints([directory])
            row = next(Reuse(library).candidates("1", ("",)))
            self.assertEqual(row["reuse"]["source"], path.name)


@unittest.skipUnless(shutil.which("lake"), "requires the pinned Lean toolchain")
class JournalKernelTests(unittest.TestCase):
    def test_exact_and_partial_journals(self):
        from finder.lean_build import imports

        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            lean = root / "lean"
            lean.mkdir()
            for item in ("lakefile.toml", "lean-toolchain"):
                shutil.copy(ROOT / "lean" / item, lean / item)
            for module in imports(ROOT / "lean", "CyclicTag.Reuse"):
                name = Path(*module.split(".")).with_suffix(".lean")
                (lean / name).parent.mkdir(parents=True, exist_ok=True)
                shutil.copy(ROOT / "lean" / name, lean / name)
            for mode, size, limit, expected in [
                ("variable", 1, 0, "CyclicTag.ExactValue 1 0"),
                ("fixed", 3, 0, "CyclicTag.ExactFixedValue 3 3"),
                ("fixed", 4, 1, '"proof_scope": "partial"'),
            ]:
                with self.subTest(mode=mode, size=size):
                    journal = root / f"{mode}-{size}.jsonl"
                    subprocess.run(
                        [
                            sys.executable,
                            "-m",
                            "finder.search",
                            "--size",
                            str(size),
                            "--mode",
                            mode,
                            "--journal",
                            str(journal),
                            "--cases",
                            str(limit),
                        ],
                        cwd=ROOT,
                        capture_output=True,
                        check=True,
                    )
                    result = subprocess.run(
                        [
                            sys.executable,
                            "tools/reproduce.py",
                            "census",
                            "--root",
                            root,
                            "--size",
                            str(size),
                            "--mode",
                            mode,
                            "--journal",
                            str(journal),
                            "--build",
                        ],
                        cwd=ROOT,
                        stdout=subprocess.PIPE,
                        stderr=subprocess.STDOUT,
                        text=True,
                    )
                    self.assertEqual(result.returncode, 0, result.stdout)
                    self.assertIn(expected, result.stdout)


if __name__ == "__main__":
    unittest.main()
