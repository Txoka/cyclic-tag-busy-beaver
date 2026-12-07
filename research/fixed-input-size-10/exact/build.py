#!/usr/bin/env python3
"""Prepare the full size-ten proof and optionally run a bounded, audited Lake build."""
import argparse
import concurrent.futures
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tarfile

from export import HERE, export

PROJECT = HERE.parents[2]
TARGET = 'CyclicTag.FixedTen'
TYPE = 'CyclicTag.ExactFixedValue 10 1626862'
THEOREM = 'CyclicTag.Results.fixed_10'


def prepare(lean_root):
    receipt = json.loads((HERE.parent / 'LEAN_RECEIPT.json').read_text())
    for name, digest in receipt['verified_source_archives_sha256'].items():
        path = HERE.parent / 'lean-source' / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f'{name} differs from the recorded Lean source')
        with tarfile.open(path) as archive:
            for member in archive:
                relative = Path(member.name)
                if relative.parts[:2] != ('CyclicTag', 'FixedCensus') or '..' in relative.parts:
                    raise ValueError(f'unexpected archive member {member.name}')
                if member.isdir():
                    continue
                if not member.isfile():
                    raise ValueError(f'unexpected archive member {member.name}')
                target = lean_root / relative
                data = archive.extractfile(member).read()
                if not target.exists() or target.read_bytes() != data:
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(data)
    for certificate in sorted((HERE / 'certificates').glob('*.json.gz')):
        export(certificate, lean_root)


def imports(lean_root):
    dependencies = {}
    pending = [TARGET]
    while pending:
        module = pending.pop()
        if module in dependencies:
            continue
        path = lean_root.joinpath(*module.split('.')).with_suffix('.lean')
        children = {line.split()[1] for line in path.read_text().splitlines()
                    if line.startswith('import CyclicTag.')}
        dependencies[module] = children
        pending.extend(children)
    return dependencies


def build_modules(lean_root, jobs):
    # Lake owns all build traces. Scheduling the modules limits simultaneous kernel reductions.
    pending = imports(lean_root)
    total = len(pending)
    complete = set()
    running = {}
    env = dict(os.environ, LEAN_NUM_THREADS='1')

    def compile_module(module):
        return subprocess.run(['lake', 'build', module], cwd=lean_root, env=env,
                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)

    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        while pending or running:
            ready = sorted(m for m, deps in pending.items() if deps <= complete)
            for module in ready[:jobs - len(running)]:
                del pending[module]
                running[pool.submit(compile_module, module)] = module
            if not running:
                raise ValueError('cyclic Lean imports')
            finished, _ = concurrent.futures.wait(running, return_when=concurrent.futures.FIRST_COMPLETED)
            for future in finished:
                module = running.pop(future)
                result = future.result()
                if result.returncode:
                    raise RuntimeError(f'{module} failed\n{result.stdout}')
                complete.add(module)
                print(f'[{len(complete)}/{total}] {module}', flush=True)

def build(lean_root, jobs):
    current = subprocess.run(['lake', '--no-build', 'build', TARGET], cwd=lean_root,
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    if current.returncode:
        build_modules(lean_root, jobs)
    audit = (f'import {TARGET}\nexample : {TYPE} := {THEOREM}\n#print axioms {THEOREM}\n')
    result = subprocess.run(['lake', 'env', 'lean', '--stdin'], cwd=lean_root, input=audit,
                            text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, check=True)
    print(result.stdout, end='')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build', action='store_true', help='kernel-check the exact numerical theorem')
    parser.add_argument('--jobs', type=int, default=4, help='maximum simultaneous Lean modules')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    lean_root = PROJECT / 'lean'
    prepare(lean_root)
    if args.build:
        build(lean_root, args.jobs)
    print(json.dumps(dict(size=10, mode='fixed', proof_scope='exact', theorem=THEOREM,
                          build_targets=[TARGET], lean_built_this_run=args.build)))


if __name__ == '__main__':
    main()
