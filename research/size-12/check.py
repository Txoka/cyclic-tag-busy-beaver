#!/usr/bin/env python3
"""Independently verify size twelve using the standard library and archived evidence."""
from collections import Counter
from functools import lru_cache
import gzip
import importlib.util
from itertools import product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
TEN = HERE.parent / 'fixed-input-size-10'


def load(name, file):
    spec = importlib.util.spec_from_file_location(name, file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


previous = load('fixed_eleven', HERE.parent / 'size-11/check_fixed.py')
small, automata, factors = previous.small, previous.census, previous.factors

factor_sets = load('factor_sets', HERE.parents[1] / 'finder/factor_sets.py')


def require(condition, message):
    if not condition:
        raise ValueError(message)


@lru_cache(maxsize=1)
def ten_tables():
    direct = json.loads(gzip.decompress((TEN / 'certificates.json.gz').read_bytes()))
    indexed = {}
    for path in (TEN / 'exact/certificates').glob('*.json.gz'):
        data = json.loads(gzip.decompress(path.read_bytes()))
        for code in data['entries']:
            indexed[code] = data
    return direct, indexed


@lru_cache(maxsize=None)
def check_ten(target):
    w, code = target.split(':')
    require(w == '1' and len(code) == 9, f'invalid size-ten target {target}')
    direct, indexed = ten_tables()
    if code in direct and direct[code]['kind'] == 'factors':
        automata.audit_factors(code.split('_'), direct[code])
    else:
        entries, _ = factors.verify_factor_data(indexed[code], code)
        require(code in entries, f'missing size-ten proof for {code}')


def check_meeting(w, p, row):
    u, code = row['target'].split(':')
    q = code.split('_')
    t, s = row['entry'], row['target_entry']
    require(all(type(v) is int and v >= 0 for v in (t, s)), 'invalid meeting time')
    a, i = small.simulate(w, p, t)
    b, j = small.simulate(u, q, s)
    require(a and a == b and p[i:] + p[:i] == q[j:] + q[:j], 'invalid trajectory meeting')


def shard_codes(prefix, fixed):
    for suffix in product('01_', repeat=9 if fixed else 10):
        raw = prefix + ''.join(suffix)
        if fixed or '_' in raw:
            yield raw


def check_population(fixed):
    mode = 'fixed' if fixed else 'long'
    counts = Counter()
    open_cases, winners = [], []
    certified, references = set(), {}
    best = -1
    for a, b in product('01_' if fixed else '01', repeat=2):
        prefix = a + b
        with gzip.open(HERE / f'{mode}-{prefix}.jsonl.gz', 'rt') as stream:
            for raw in shard_codes(prefix, fixed):
                stored, row = json.loads(next(stream))
                require(raw == stored, f'missing or misplaced record for {raw}')
                w, code = ('1', raw) if fixed else raw.split('_', 1)
                key, p, kind = w + ':' + code, code.split('_'), row['kind']
                if kind == 'halt':
                    t = row['t']
                    require(type(t) is int and t >= 0, 'invalid halting time')
                    small.check(w, p, row)
                    if t > best:
                        best, winners = t, []
                    if t == best:
                        winners.append(key)
                elif kind == 'open':
                    open_cases.append(key)
                elif kind == 'join':
                    check_meeting(w, p, row)
                    references[key] = row['target']
                else:
                    if kind == 'nonhalt':
                        small.check(w, p, row)
                    elif kind in {'step_dfa', 'pass_dfa'}:
                        entry = row['entry']
                        require(type(entry) is int and entry >= 0, 'invalid DFA entry')
                        automata.audit_dfa(p, row['dfa'], entry, kind == 'pass_dfa', w)
                    elif kind == 'factor_set':
                        factor_sets.audit(p, w, row, automata.queue_at)
                    elif kind == 'fixed_ten_join':
                        check_meeting(w, p, row)
                        check_ten(row['target'])
                    else:
                        raise ValueError(f'unknown certificate kind {kind} for {key}')
                    certified.add(key)
                counts[kind] += 1
            require(next(stream, None) is None, f'extra entries in {mode}-{prefix}')
    while references:
        ready = {key for key, target in references.items() if target in certified}
        require(ready, 'open or circular trajectory references')
        certified.update(ready)
        for key in ready:
            del references[key]
    return dict(descriptions=counts.total(), halting=counts['halt'], nonhalting=len(certified),
                unresolved=len(open_cases), largest_verified_first_halt=best, witnesses=winners,
                open_descriptions=open_cases)


def check():
    require(__debug__, 'run with Python assertions enabled')
    fixed = check_population(True)
    long = check_population(False)
    eleven = previous.check(HERE.parent / 'size-11/fixed-census.jsonl.gz')
    # The empty input always halts at 0. The singleton zero always halts at 1.
    halts = 3**11 + 3**10 + eleven['halting'] + long['halting']
    nonhalts = eleven['nonhalting'] + long['nonhalting']
    frontier = ['1:' + c for c in eleven['open_programs']] + long['open_descriptions']
    require(fixed['descriptions'] == 3**11 and long['descriptions'] == 4*(3**10-2**10),
            'invalid size-twelve population')
    total = 3**12 - 2**12
    require(halts + nonhalts + len(frontier) == total, 'incomplete variable census')
    best = max(eleven['largest_verified_first_halt'], long['largest_verified_first_halt'])
    winners = []
    if best == eleven['largest_verified_first_halt']:
        winners += ['1:' + c for c in eleven['witnesses']]
    if best == long['largest_verified_first_halt']:
        winners += long['witnesses']
    variable = dict(descriptions=total, halting=halts, nonhalting=nonhalts, unresolved=len(frontier),
                    largest_verified_first_halt=best, witnesses=winners, open_descriptions=frontier)
    return dict(fixed=fixed, variable=variable, variable_input_length_at_least_two=long)


if __name__ == '__main__':
    print(json.dumps(check(), indent=2))
