"""Finite pass checkpoints must preserve phases and stop at an empty queue."""

from collections import deque
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from finder.export_survival import emit
from finder.lean_build import imports
from finder.lean_literals import program, word

ROOT = Path(__file__).resolve().parents[1]


class SurvivalTests(unittest.TestCase):
    def test_halting_run_cannot_replace_a_survival_proof(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = emit(root, "Example", ["1"], "1", 0)
            original = path.read_bytes()
            with self.assertRaisesRegex(ValueError, "emptied at step 1"):
                emit(root, "Example", [""], "1", 1)
            self.assertEqual(original, path.read_bytes())

    @unittest.skipUnless(shutil.which("lake"), "requires the pinned Lean toolchain")
    def test_odd_period_and_partial_bytes(self):
        rules = ("111", "", "01", "0", "11")
        initial = "1110011110101100011"
        queue, time = deque(initial), 0
        for _ in range(4):
            for _ in range(len(queue)):
                if queue.popleft() == "1":
                    queue.extend(rules[time % len(rules)])
                time += 1
        self.assertTrue(queue)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in ("lakefile.toml", "lean-toolchain"):
                shutil.copy(ROOT / "lean" / name, root / name)
            for module in imports(ROOT / "lean", "CyclicTag.PackedPass"):
                path = Path(*module.split(".")).with_suffix(".lean")
                (root / path.parent).mkdir(parents=True, exist_ok=True)
                shutil.copy(ROOT / "lean" / path, root / path)
            module = "CyclicTag.TestSurvival"
            emit(root, module, rules, initial, 4)
            subprocess.run(
                ["lake", "build", module], cwd=root, check=True, capture_output=True
            )
            audit = (
                f"import {module}\nopen CyclicTag\n"
                f"example : ∀ n, HaltsAt {program(rules)} (initial {word(initial)}) n → "
                f"{time} < n := {module}.survives\n"
            )
            subprocess.run(
                ["lake", "env", "lean", "--stdin"],
                cwd=root,
                input=audit,
                check=True,
                capture_output=True,
                text=True,
            )
