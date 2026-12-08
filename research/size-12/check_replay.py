#!/usr/bin/env python3
"""Reproduce the finite replays and check the recorded trajectory meetings."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import csv
import json
from pathlib import Path
import subprocess
import tempfile

from check import HERE, check_meeting, require


def verify(mode, binary, jobs, summary):
    with (HERE / f'{mode}-frontier.tsv').open() as stream:
        rows = list(csv.DictReader(stream, delimiter='\t'))
    keys = [r['input'] + ':' + r['program'] for r in rows]
    require(keys == summary[mode]['open_descriptions'], 'frontier differs from the census')
    reps = {key for key, r in zip(keys, rows) if key == r['representative']}
    budget = 10**9 if mode == 'fixed' else 10**10

    def replay(row):
        w, c = row['input'], row['program']
        key = w + ':' + c
        require(row['representative'] in reps, 'missing trajectory representative')
        check_meeting(w, c.split('_'), dict(target=row['representative'], entry=int(row['join_step']),
                                             target_entry=int(row['representative_step'])))
        require(int(row['steps']) == budget and int(row['queue_length']) > 0, 'invalid cutoff')
        result = subprocess.check_output([binary, str(budget)], input=key + '\n', text=True).split()
        require(result in ([key, 'cutoff', str(budget), row['queue_length']],
                           [key, 'cutoff', str(budget), 'queue', row['queue_length']]),
                f'replay mismatch for {key}')

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        list(pool.map(replay, rows))
    print(f'{mode}: {len(rows)} replays at {budget:,} steps, {len(reps)} representatives', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode', choices=['fixed', 'variable', 'both'], default='both')
    parser.add_argument('--jobs', type=int, default=2)
    parser.add_argument('--scalar', action='store_true', help='use the independent one-bit pass simulator')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    source = (HERE.parent / 'fixed-input-size-10/replay-10b/replay_scalar_pass.cpp'
              if args.scalar else HERE / 'replay.cpp')
    summary = json.loads((HERE / 'summary.json').read_text())
    with tempfile.TemporaryDirectory() as tmp:
        binary = Path(tmp) / 'replay'
        subprocess.run(['c++', '-O3', '-std=c++17', source, '-o', binary], check=True)
        for mode in ('variable', 'fixed') if args.mode == 'both' else [args.mode]:
            verify(mode, binary, args.jobs, summary)
