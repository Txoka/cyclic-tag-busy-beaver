"""Generate a Lean proof that a nonempty checkpoint rules out all earlier halts."""

import argparse
import re
from pathlib import Path
from tempfile import NamedTemporaryFile

from .lean_literals import word as lean_word, program as lean_program


def bits(word):
    return int(word[::-1], 2) if word else 0


def packed_literal(word):
    # A balanced tree keeps individual numerals and parser depth small.
    if len(word) <= 1024:
        return hex(bits(word))
    cut = 1024 * ((len(word) + 1023) // 1024 // 2)
    return f"({packed_literal(word[:cut])} + ({packed_literal(word[cut:])} <<< {cut}))"


def sweep(rules, phase, word):
    return "".join(
        rules[(phase + j) % len(rules)] for j, b in enumerate(word) if b == "1"
    )


def emit(root, namespace, rules, initial, passes):
    if not rules or any(set(w) - set("01") for w in [*rules, initial]):
        raise ValueError("expected a nonempty rule list and binary words")
    if passes < 0:
        raise ValueError("the pass count must be nonnegative")
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)*", namespace):
        raise ValueError("invalid module name")
    lines = [
        "import CyclicTag.PackedPass",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 100000",
        f"namespace {namespace}",
        "open CyclicTag CyclicTag.PackedPass",
        f"def prog : Program := {lean_program(rules)}",
        f"def start : State := initial {lean_word(initial)}",
    ]
    width = max(len(sweep(rules, i, "11111111")) for i in range(len(rules)))
    length_bits = max(1, width.bit_length())
    field_bits = length_bits + width
    for phase in range(len(rules)):
        data = 0
        for byte in range(256):
            output = sweep(rules, phase, f"{byte:08b}"[::-1])
            entry = (bits(output) << length_bits) + len(output)
            data |= entry << (field_bits * byte)
        lines.append(f"private def t{phase} : Nat := {hex(data)}")
    lines.extend(
        ["private def table (i x : Nat) : Bits :=", "  let data := match i with"]
    )
    lines += [f"    | {i} => t{i}" for i in range(len(rules) - 1)]
    lines += [
        f"    | _ => t{len(rules) - 1}",
        f"  let field := (data >>> ({field_bits} * x)) % {hex(1 << field_bits)}",
        f"  ⟨field % {hex(1 << length_bits)}, field / {hex(1 << length_bits)}⟩",
        "private theorem table_ok : ValidTable prog table := by",
        "  unfold ValidTable",
        "  decide +kernel",
    ]

    def frame(index, queue, time):
        if not queue:
            raise ValueError(
                f"queue emptied at step {time} at or before the requested checkpoint"
            )
        return (
            f"private def f{index} : Frame := ⟨⟨{len(queue)}, {packed_literal(queue)}⟩, "
            f"{time % len(rules)}, {time}⟩"
        )

    time, queue = 0, initial
    lines += [
        frame(0, queue, time),
        "private theorem v0 : Represents prog start f0 := ⟨rfl, rfl⟩",
    ]
    for index in range(1, passes + 1):
        height = max(0, (len(queue) - 1).bit_length() - 3)
        phase = time % len(rules)
        time += len(queue)
        queue = sweep(rules, phase, queue)
        lines += [
            frame(index, queue, time),
            f"private theorem c{index} : advance prog table {height} f{index - 1} = f{index} := by decide +kernel",
            f"private theorem v{index} : Represents prog start f{index} :=",
            f"  c{index} ▸ advance_correct prog table table_ok _ _ start v{index - 1} (by decide +kernel) (by decide +kernel)",
        ]
    lines += [
        f"theorem checkpoint_length : (run prog {time} start).word.length = {len(queue)} :=",
        f"  PackedPass.checkpoint_length prog start f{passes} v{passes}",
        f"theorem survives : ∀ n, HaltsAt prog start n → {time} < n :=",
        f"  survives_through prog start f{passes} v{passes} (by decide +kernel)",
        "#print axioms survives",
        f"end {namespace}",
    ]
    path = root.joinpath(*namespace.split(".")).with_suffix(".lean")
    source = "\n".join(lines) + "\n"
    if not path.exists() or path.read_text() != source:
        path.parent.mkdir(parents=True, exist_ok=True)
        with NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as tmp:
            tmp.write(source)
        Path(tmp.name).replace(path)
    return path


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("program", help="use underscores between binary productions")
    parser.add_argument("--initial", default="1")
    parser.add_argument("--passes", type=int, required=True)
    parser.add_argument("--root", type=Path, default=Path("lean"))
    parser.add_argument("--module", default="CyclicTag.GeneratedSurvival")
    args = parser.parse_args()
    print(
        emit(args.root, args.module, args.program.split("_"), args.initial, args.passes)
    )
