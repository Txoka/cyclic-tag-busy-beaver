#!/usr/bin/env python3
"""Generate kernel-reduced checks for the protected-factor tables."""
import argparse
import gzip
import json
from collections import deque
from pathlib import Path

HERE = Path(__file__).resolve().parent
PAGE = 32
PAGES_PER_BLOCK = 32
ROWS_PER_MODULE = 128
ROWS_PER_CHECK = 16


def word_literal(word):
    return '[' + ','.join('true' if bit == '1' else 'false' for bit in word) + ']'


def program_literal(program):
    return '[' + ','.join(map(word_literal, program)) + ']'


def lookup_tree(lo, hi, stride, leaf):
    if hi == lo + 1:
        return leaf(lo)
    middle = (lo + hi) // 2
    left = lookup_tree(lo, middle, stride, leaf)
    right = lookup_tree(middle, hi, stride, leaf)
    return f'(if b < {middle * stride} then {left} else {right})'


def packed_field(name, items):
    # Extracting one field touches a logarithmic number of branches and one integer literal.
    bits = max(1, max(items).bit_length())
    pages = [str(sum(v << (bits * j) for j, v in enumerate(items[i:i + PAGE])))
             for i in range(0, len(items), PAGE)]
    lines = []
    for i in range(0, len(pages), PAGES_PER_BLOCK):
        tree = lookup_tree(i, min(i + PAGES_PER_BLOCK, len(pages)), 1, pages.__getitem__)
        lines.append(f'def {name}Block{i // PAGES_PER_BLOCK} (b : Nat) : Nat := {tree}')
    blocks = (len(pages) + PAGES_PER_BLOCK - 1) // PAGES_PER_BLOCK
    tree = lookup_tree(0, blocks, PAGES_PER_BLOCK, lambda i: f'{name}Block{i} b')
    lines.append(f'def {name} (i : Nat) : Nat :=\n  let b := i / {PAGE}\n  let word := {tree}'
                 f'\n  (word >>> ((i % {PAGE}) * {bits})) % {1 << bits}')
    return lines


def table_source(rules, rows):
    lines = ['def prog : Program := ' + program_literal(rules)]
    widths = [len(row[0]) for row in rows]
    if min(widths) == max(widths):
        width_expr = str(widths[0])
    else:
        lines.extend(packed_field('widths', widths))
        width_expr = '(widths i)'
    lines.extend(packed_field('values', [int(w[::-1], 2) for w, _, _ in rows]))
    lines.extend(packed_field('phases', [phase for _, phase, _ in rows]))
    max_offset = max(offset for _, _, edges in rows for _, offset in edges)
    offset_bits = max(1, max_offset.bit_length())
    successors = [(target << offset_bits) + offset for _, _, edges in rows for target, offset in edges]
    lines.extend(packed_field('successors', successors))
    lines.extend([
        'def table : Table where',
        f'  size := {len(rows)}',
        f'  factor := fun i => (phases i, unpack {width_expr} (values i))',
        f'  successor := fun i f => let x := successors (i*{len(rules)}+f); '
        f'⟨x / {1 << offset_bits}, x % {1 << offset_bits}⟩',
        'def check (i : Nat) : Bool := decide (Row prog table i)',
    ])
    return lines


def joined_checks(intervals):
    lines = []
    while len(intervals) > 1:
        joined = []
        for j in range(0, len(intervals), 2):
            lo, mid = intervals[j]
            if j + 1 == len(intervals):
                joined.append((lo, mid))
                continue
            start, hi = intervals[j + 1]
            if start != mid:
                raise ValueError('nonadjacent check ranges')
            lines.append(f'theorem range{lo}_{hi} : checkRange check {lo} {hi-lo} = true := '
                         f'checkRange_append (n := {mid-lo}) (m := {hi-mid}) '
                         f'range{lo}_{mid} range{mid}_{hi}')
            joined.append((lo, hi))
        intervals = joined
    return lines


def entry_theorem(code, steps, index, rules, rows):
    program = code.split('_')
    k = len(rules)
    rotation = next(i for i in range(k) if program == rules[i:] + rules[:i])
    queue = deque('1')
    for t in range(steps):
        if queue.popleft() == '1':
            queue.extend(program[t % k])
    word = ''.join(queue)
    pattern, phase, _ = rows[index]
    offset = next(j for j in range(len(word))
                  if (steps + j + rotation) % k == phase and word.startswith(pattern, j))
    name = 'nonhalting_' + code
    return [
        f'theorem {name} : Nonhalting {program_literal(program)} (initial [true]) := by',
        f'  apply rotate_nonhalting _ prog {rotation} (by decide) (by decide) (by decide +kernel)',
        f'  exact from_entry (time := {steps}) (m := ⟨{index},{offset}⟩) closed '
        '(by decide +kernel) (by decide +kernel)',
        f'#print axioms {name}',
    ]


def export(path, lean_root):
    with gzip.open(path, 'rt') as stream:
        certificate = json.load(stream)
    rules, rows = certificate['program'], certificate['rows']
    count = len(rows)
    module = 'CyclicTag.Frontier.P' + '_'.join(rules)
    out = lean_root.joinpath(*module.split('.'))
    out.mkdir(parents=True, exist_ok=True)

    def emit(name, imports, lines):
        source = ['import ' + dep for dep in imports]
        source += ['', 'set_option maxRecDepth 100000', 'set_option maxHeartbeats 0',
                   'namespace ' + module, 'open CyclicTag.IndexedFactors']
        target = out / (name + '.lean')
        text = '\n'.join(source + lines + ['end ' + module, ''])
        if not target.exists() or target.read_text() != text:
            target.write_text(text)

    emit('Data', ['CyclicTag.IndexedFactors'], table_source(rules, rows))
    imports = []
    intervals = []
    for lo in range(0, count, ROWS_PER_MODULE):
        hi = min(count, lo + ROWS_PER_MODULE)
        parts = [(j, min(j + ROWS_PER_CHECK, hi)) for j in range(lo, hi, ROWS_PER_CHECK)]
        lines = [f'theorem range{a}_{b} : checkRange check {a} {b-a} = true := by decide +kernel'
                 for a, b in parts]
        name = f'Check{lo // ROWS_PER_MODULE:04d}'
        emit(name, [module + '.Data'], lines + joined_checks(parts))
        intervals.append((lo, hi))
        imports.append(module + '.' + name)
    lines = joined_checks(intervals) + [
        'theorem closed : FactorOK prog (factors table) (edges table prog.length) := by',
        '  apply valid (by decide)', '  intro i hi',
        f'  have hh := checkRange_sound range0_{count} hi',
        '  simpa only [Nat.zero_add, check, decide_eq_true_eq] using hh',
    ]
    for code, (steps, index) in certificate['entries'].items():
        lines.extend(entry_theorem(code, steps, index, rules, rows))
    emit('Proof', imports, lines)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean-root', type=Path, required=True)
    args = parser.parse_args()
    for path in sorted((HERE / 'certificates').glob('*.json.gz')):
        export(path, args.lean_root)
