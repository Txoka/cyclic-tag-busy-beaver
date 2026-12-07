#!/usr/bin/env python3
"""Rediscover the one-pass certificates by allowing up to nine passes between sampled factors."""
import argparse
import gzip
import json
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent


def sweep(word, rules, phase):
    return ''.join(rules[(phase + j) % len(rules)] for j, bit in enumerate(word) if bit == '1')


def sample_factors(rules, width, sample_length):
    word, phase = '1', 0
    factors = {}
    while word and len(word) < sample_length:
        word, phase = sweep(word, rules, phase), (phase + len(word)) % len(rules)
        for j in range(len(word) - width + 1):
            factors.setdefault(word[j:j + width], (1 << len(rules)) - 1)
    return factors


def find_closed_pool(rules, width, sample_length, horizon):
    pool = sample_factors(rules, width, sample_length)
    k = len(rules)
    all_phases = (1 << k) - 1

    # This cache contains only outputs of individual sweeps. Pool membership changes during pruning.
    @lru_cache(maxsize=16384)
    def image(word, phase):
        return sweep(word, rules, phase)

    def covered(output, remaining):
        if not output:
            return False
        found = 0
        for offset in range(len(output) - width + 1):
            phases = pool.get(output[offset:offset + width], 0)
            found |= ((phases | (phases << k)) >> (offset % k)) & all_phases
            if found == all_phases:
                return True
        return remaining > 0 and all(
            covered(image(output, f), remaining - 1) for f in range(k) if not found & (1 << f)
        )

    while True:
        changed = False
        for word, phases in pool.items():
            for phase in range(k):
                bit = 1 << phase
                if phases & bit and not covered(image(word, phase), horizon - 1):
                    pool[word] &= ~bit
                    changed = True
        if not changed:
            return {w: mask for w, mask in pool.items() if mask}


def certificate(rules, width, horizon, pool, codes):
    k = len(rules)
    order = {word: rank for rank, word in enumerate(pool)}

    def matches(word, phase):
        for offset in range(len(word) - width + 1):
            pattern = word[offset:offset + width]
            child_phase = (phase + offset) % k
            if pool.get(pattern, 0) & (1 << child_phase):
                yield (pattern, child_phase), offset

    entries = {}
    pending = []
    for code in codes:
        program = code.split('_')
        rotations = [r for r in range(k) if rules[r:] + rules[:r] == program]
        if not rotations:
            continue
        word, time = '1', 0
        while word and len(word) < 100000:
            match = next(matches(word, time + rotations[0]), None)
            if match:
                entries[code] = (time, match[0])
                pending.append((match[0], horizon))
                break
            word, time = sweep(word, program, time % k), time + len(word)
        else:
            raise ValueError(f'No entry found for {code}')

    selected = {factor for factor, _ in pending}
    edges = {}
    while pending:
        factor, left = pending.pop()
        word, phase = factor
        output = sweep(word, rules, phase)
        edges[factor] = []
        for f in range(k):
            hit = min(matches(output, f),
                      key=lambda item: (item[0] not in selected, order[item[0][0]]),
                      default=None)
            if hit:
                target, offset = hit
                budget = horizon
            else:
                if not output or left <= 1:
                    raise ValueError('The current pool fails the deferred closure check')
                target, offset, budget = (output, f), 0, left - 1
            edges[factor].append((target, offset))
            if target not in selected:
                selected.add(target)
                pending.append((target, budget))

    factors = sorted(selected)
    index = {factor: i for i, factor in enumerate(factors)}
    return {
        'program': rules,
        'entries': {code: [time, index[factor]] for code, (time, factor) in entries.items()},
        'rows': [[word, phase, [[index[target], offset] for target, offset in edges[word, phase]]]
                 for word, phase in factors],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--program', help='select one of the five rule orders')
    args = parser.parse_args()
    codes = (HERE.parent / 'replay-10b/nine10.txt').read_text().split()
    groups = []
    for code in codes:
        rules = code.split('_')
        if not any(any(rules[r:] + rules[:r] == p for r in range(len(rules))) for p in groups):
            groups.append(rules)
    # Use the 10_1011_0 start as the sample for this rotation class.
    groups = ['10_1011_0' if '_'.join(p) == '1011_0_10' else '_'.join(p) for p in groups]
    if args.program and args.program not in groups:
        parser.error('unknown program')
    args.output.mkdir(parents=True, exist_ok=True)
    for code in groups:
        if args.program and args.program != code:
            continue
        rules = code.split('_')
        pool = find_closed_pool(rules, width=40, sample_length=5000, horizon=9)
        result = certificate(rules, 40, 9, pool, codes)
        target = args.output / (code + '.json.gz')
        with target.open('wb') as f, gzip.GzipFile(fileobj=f, mode='wb', mtime=0, filename='') as zipped:
            zipped.write(json.dumps(result, separators=(',', ':')).encode())
        print(f'{code}  {len(result["rows"])} factors  {target}', flush=True)


if __name__ == '__main__':
    main()
