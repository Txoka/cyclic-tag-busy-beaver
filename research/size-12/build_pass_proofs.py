#!/usr/bin/env python3
"""Export the two long-input whole-pass certificates to Lean."""
import gzip
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from finder.export_fixed_census import dfa_literal, emit_range, pass_cover_literal, pass_covers
from finder.lean_literals import array, program, word


def export(initial, code, name):
    rules = code.split('_')
    with gzip.open(HERE / f'long-{initial[:2]}.jsonl.gz', 'rt') as stream:
        row = next(r for raw, r in map(json.loads, stream) if raw == initial + '_' + code)
    if row['kind'] != 'pass_dfa':
        raise ValueError(f'expected a whole-pass certificate for {initial}:{code}')
    dfa, entry = row['dfa'], row['entry']
    covers = pass_covers(rules, dfa)
    width = max(len(nodes) for _, nodes in covers)
    module = 'CyclicTag.SizeTwelve.' + name
    lines = [
        'import CyclicTag.PassAutomata', 'import CyclicTag.FastHalt',
        'set_option maxHeartbeats 0', 'set_option maxRecDepth 1000000', f'namespace {module}',
        f'def prog : Program := {program(rules)}', f'def w : Word := {word(initial)}',
        f'private def a : DFA := {dfa_literal(dfa)}',
        f'private def c : Array PassCover := {array(map(pass_cover_literal, covers))}',
    ]
    closed = emit_range(lines, 'closure', 'passRow prog a c', width * len(rules), 64)
    lines.extend([
        f'private theorem entry_eq : run prog {entry} (initial w) =',
        f'    FastHalt.toState (FastHalt.runQueue prog {entry} ⟨w, [], 0⟩) :=',
        f'  (FastHalt.run_correct prog {entry} ⟨w, [], 0⟩).symm',
        'theorem forever : Nonhalting prog (initial w) :=',
        f'  certified_pass_nonhalting prog w {entry} a c (passOK_of_checks _ _ _ {width} (by decide +kernel) {closed})',
        '    (by rw [entry_eq]; decide +kernel) (by rw [entry_eq]; unfold StateAccept; decide +kernel)',
        '#print axioms forever', f'end {module}',
    ])
    path = (ROOT / 'lean').joinpath(*module.split('.')).with_suffix('.lean')
    source = '\n'.join(lines) + '\n'
    if not path.exists() or path.read_text() != source:
        path.write_text(source)


if __name__ == '__main__':
    export('10', '011011_0_', 'Repeating011')
    export('11', '110110_0_', 'Repeating110')
