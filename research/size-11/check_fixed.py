#!/usr/bin/env python3
"""Check the fixed-input size-eleven census and report the remaining descriptions."""
from collections import Counter
import gzip
import importlib.util
from itertools import product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


small = load_module('tag_checks', ROOT / 'discovery/verify_tag.py')
census = load_module('census_checks', HERE.parent / 'fixed-input-size-10/verify.py')
factors = load_module('factor_checks', HERE.parent / 'fixed-input-size-10/exact/verify.py')


def check(path):
    if not __debug__:
        raise ValueError('the discovery certificate verifier requires Python assertions')
    counts = Counter()
    open_programs = []
    joins = {}
    certified = set()
    winners = []
    best = 0
    with gzip.open(path, 'rt') as stream:
        lines = iter(stream)
        for symbols in product('01_', repeat=10):
            code = ''.join(symbols)
            stored, row = json.loads(next(lines))
            if stored != code:
                raise ValueError(f'expected {code}, found {stored}')
            p = code.split('_')
            kind = row['kind']
            if kind == 'open':
                open_programs.append(code)
            elif kind in {'halt', 'nonhalt'}:
                if kind == 'halt' and (type(row['t']) is not int or row['t'] < 0):
                    raise ValueError(f'invalid halting time for {code}')
                small.check('1', p, row)
                if kind == 'halt' and row['t'] >= best:
                    if row['t'] > best:
                        best, winners = row['t'], []
                    winners.append(code)
            elif kind == 'joins_nonhalter':
                target = row['target']
                steps, target_steps = row['steps'], row['target_steps']
                if min(steps, target_steps) < 0:
                    raise ValueError(f'invalid entry times for {code}')
                q = target.split('_')
                word, i = small.simulate('1', p, steps)
                other, j = small.simulate('1', q, target_steps)
                if not word or word != other or p[i:]+p[:i] != q[j:]+q[:j]:
                    raise ValueError(f'trajectories do not meet for {code}')
                joins[code] = target
            elif kind == 'protected_factors':
                entries, _ = factors.verify_factor_data(row['certificate'], code)
                if code not in entries:
                    raise ValueError(f'missing protected-factor entry for {code}')
            elif kind in {'step_dfa', 'pass_dfa'}:
                census.audit_dfa(p, row['dfa'], row['entry'], kind == 'pass_dfa')
            elif kind == 'label_dfa':
                census.audit_labels(p, row)
            else:
                raise ValueError(f'unrecognized proof for {code}: {kind}')
            if kind not in {'open', 'halt', 'joins_nonhalter'}:
                certified.add(code)
            counts[kind] += 1
        if next(lines, None) is not None:
            raise ValueError('unexpected trailing census rows')
    while joins:
        ready = {code for code, target in joins.items() if target in certified}
        if not ready:
            raise ValueError(f'unproved trajectory references: {sorted(joins)}')
        certified.update(ready)
        for code in ready:
            del joins[code]
    return dict(descriptions=sum(counts.values()), halting=counts['halt'],
                nonhalting=sum(counts.values()) - counts['halt'] - counts['open'],
                unresolved=len(open_programs), open_programs=open_programs,
                largest_verified_first_halt=best, witnesses=winners)


if __name__ == '__main__':
    print(json.dumps(check(HERE / 'fixed-census.jsonl.gz'), indent=2))
