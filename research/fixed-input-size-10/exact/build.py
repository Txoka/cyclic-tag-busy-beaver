#!/usr/bin/env python3
"""Prepare the full size-ten proof and optionally run a bounded, audited Lake build."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import tarfile

from export import HERE, export

PROJECT = HERE.parents[2]
sys.path.insert(0, str(PROJECT))
from finder.lean_build import build_exact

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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build', action='store_true', help='kernel-check the exact numerical theorem')
    parser.add_argument('--jobs', type=int, default=4, help='maximum simultaneous Lean modules')
    parser.add_argument('--lean-root', type=Path, default=PROJECT / 'lean')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    lean_root = args.lean_root.resolve()
    prepare(lean_root)
    if args.build:
        build_exact(lean_root, TARGET, THEOREM, TYPE, args.jobs)
    print(json.dumps(dict(size=10, mode='fixed', proof_scope='exact', theorem=THEOREM,
                          build_targets=[TARGET], lean_built_this_run=args.build)))


if __name__ == '__main__':
    main()
