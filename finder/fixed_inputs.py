"""Combine a fixed-input census, its exceptions, and a maximizing witness in Lean."""
import re
from pathlib import Path

from .export_fast_halt import emit as emit_halt
from .lean_literals import program


def fields(obj, required, optional, label):
    if not isinstance(obj, dict):
        raise ValueError(f'{label} must be an object')
    missing = set(required) - obj.keys()
    extra = obj.keys() - set(required) - set(optional)
    if missing or extra:
        raise ValueError(f'{label}: missing fields {sorted(missing)}, unexpected fields {sorted(extra)}')


def name(value):
    if not isinstance(value, str) or not re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)*', value):
        raise ValueError(f'expected a Lean declaration or module name, got {value!r}')
    return value


def natural(value, label):
    if type(value) is not int or value < 0:
        raise ValueError(f'{label} must be a nonnegative integer')
    return value


def literal(code, size):
    if not isinstance(code, str) or not re.fullmatch('[01_]*', code) or len(code) + 1 != size:
        raise ValueError(f'expected a size-{size} program, got {code!r}')
    return program(code.split('_'))


def generate(lean_root: Path, size: int, inputs: dict):
    fields(inputs, ('size', 'census', 'holdouts', 'witness'), (), 'inputs')
    if natural(inputs['size'], 'size') != size or size < 1:
        raise ValueError('proof input size must match the positive --size')
    census, witness = inputs['census'], inputs['witness']
    fields(census, ('module', 'theorem', 'bound'), ('exceptions',), 'census')
    fields(witness, ('program', 'time'), ('module', 'theorem'), 'witness')
    base = natural(census['bound'], 'census.bound')
    value = natural(witness['time'], 'witness.time')
    if base > value:
        raise ValueError('the census bound exceeds the witness time')
    witness_literal = literal(witness['program'], size)
    census_theorem = name(census['theorem'])
    exceptions = name(census['exceptions']) if 'exceptions' in census else '([] : List Program)'
    imports = {'CyclicTag.FixedAssembly', name(census['module'])}
    namespace = f'CyclicTag.FixedFound.Size{size}'
    target = f'{namespace}.Exact'
    rows = []
    seen = set()
    if not isinstance(inputs['holdouts'], list):
        raise ValueError('holdouts must be a list')
    for row in inputs['holdouts']:
        fields(row, ('program', 'module', 'theorem'), ('time',), 'holdout')
        prog = literal(row['program'], size)
        if row['program'] in seen:
            raise ValueError(f'duplicate holdout {row["program"]!r}')
        seen.add(row['program'])
        proof = name(row['theorem'])
        imports.add(name(row['module']))
        if 'time' in row:
            time = natural(row['time'], 'holdout.time')
            if time > value:
                raise ValueError(f'holdout {row["program"]!r} exceeds the witness time')
            classified = f'Or.inl ⟨{time}, by decide, {proof}⟩'
        else:
            classified = f'Or.inr {proof}'
        rows.append(f'⟨{prog}, by decide, {classified}⟩')
    if rows and 'exceptions' not in census:
        raise ValueError('holdout proofs require census.exceptions')
    if ('theorem' in witness) != ('module' in witness):
        raise ValueError('witness.module and witness.theorem must be supplied together')
    if 'theorem' in witness:
        imports.add(name(witness['module']))
        halt_proof = name(witness['theorem'])
    else:
        module = f'{namespace}.Witness'
        emit_halt(lean_root, module, witness['program'].split('_'), '1', value, 4096, 8)
        imports.add(f'{module}.Proof')
        halt_proof = f'{module}.halts'

    census_proof = census_theorem if 'exceptions' in census else f'(fun p hp hs _ => {census_theorem} p hp hs)'
    rows_literal = '[\n    ' + ',\n    '.join(rows) + ']' if rows else '[]'
    theorem = f'{namespace}.exact_value'
    proposition = f'CyclicTag.ExactFixedValue {size} {value}'
    source = '\n'.join(f'import {module}' for module in sorted(imports)) + f'''

namespace {namespace}
open CyclicTag.FixedCensusCheck
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

private def holdouts : List {{p : Program // p ∈ {exceptions} ∧ Classified p {value}}} :=
  {rows_literal}

theorem exact_value : {proposition} :=
  exact_of_holdouts (exceptions := {exceptions}) (bound := {base})
    {census_proof} (by decide)
    {witness_literal} (by decide) (by decide) {halt_proof}
    holdouts (by decide +kernel)

end {namespace}
'''
    path = lean_root.joinpath(*target.split('.')).with_suffix('.lean')
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_suffix('.lean.tmp')
    temp.write_text(source)
    temp.replace(path)
    return target, theorem, proposition
