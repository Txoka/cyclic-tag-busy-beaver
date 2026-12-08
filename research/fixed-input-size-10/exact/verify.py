#!/usr/bin/env python3
"""Check every size-ten description using the archived census and the new factor certificates."""
import gzip
import json
import subprocess
import sys
from collections import Counter, deque
from pathlib import Path

HERE = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def verify_certificate(path):
    with gzip.open(path, 'rt') as stream:
        return verify_factor_data(json.load(stream), path.name)


def verify_factor_data(certificate, name, initial="1"):
    rules = certificate['program']
    rows = certificate['rows']
    k = len(rules)
    require(k and all(set(w) <= {'0', '1'} for w in rules), f'{name} has invalid rules')
    for index, (word, phase, children) in enumerate(rows):
        require(word and set(word) <= {'0', '1'} and 0 <= phase < k, f'invalid factor {index}')
        output = ''.join(rules[(phase + j) % k] for j, bit in enumerate(word) if bit == '1')
        require(len(children) == k, f'factor {index} has missing phases')
        for start_phase, (target, offset) in enumerate(children):
            require(0 <= target < len(rows) and offset >= 0, f'invalid edge from {index}')
            child, child_phase, _ = rows[target]
            require(child_phase == (start_phase + offset) % k and output.startswith(child, offset),
                    f'factor {index} fails at output phase {start_phase}')

    for code, (steps, index) in certificate['entries'].items():
        program = code.split('_')
        rotations = [i for i in range(k) if program == rules[i:] + rules[:i]]
        require(rotations and steps >= 0 and 0 <= index < len(rows), f'invalid entry for {code}')
        queue = deque(initial)
        for step in range(steps):
            require(queue, f'{code} halted before its claimed entry')
            if queue.popleft() == '1':
                queue.extend(program[step % k])
        word, phase, _ = rows[index]
        current = ''.join(queue)
        require(any((steps + rotations[0] + j) % k == phase and current.startswith(word, j)
                    for j in range(len(current))), f'{code} did not reach its claimed factor')
    return certificate['entries'].keys(), len(rows)


def main():
    archived = subprocess.run([sys.executable, HERE.parent / 'verify.py'],
                              check=True, capture_output=True, text=True)
    census = json.loads(archived.stdout)
    covered = Counter()
    factor_count = 0
    for path in sorted((HERE / 'certificates').glob('*.json.gz')):
        entries, count = verify_certificate(path)
        covered.update(entries)
        factor_count += count
    require(covered == Counter(census['unresolved']), 'certificate coverage differs from the census')
    halters = census['counts']['halt']
    result = dict(descriptions=census['total'], halters=halters, nonhalters=census['total'] - halters,
                  covered_exceptions=len(covered), protected_factors=factor_count,
                  maximum_first_halt=census['maximum_halt'], witnesses=census['witnesses'])
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
