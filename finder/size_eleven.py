"""Prepare the bundled size-eleven Lean inputs."""
import re
import subprocess
import sys
import tarfile

from .export_fast_halt import emit
from .export_fixed_census import ROOT, CENSUS


def variable(lean_root):
    subprocess.run([sys.executable, '-m', 'finder.prove', '--root', lean_root.parent,
                    '--size', '10', '--inputs', CENSUS / 'exact/proof-inputs.json'],
                   cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
    folder = lean_root / 'CyclicTag/VariableEleven'
    folder.mkdir(parents=True, exist_ok=True)
    with tarfile.open(ROOT / 'research/size-11/variable-lean.tar.gz') as archive:
        for member in archive:
            if not member.isfile() or not re.fullmatch(r'(Block[01]{2}_[0-9]{2}|Cover[01]{2}|Inv[0-9]{3}|Pass[0-9]+)\.lean', member.name):
                raise ValueError(f'unexpected size-eleven source file {member.name}')
            source = archive.extractfile(member).read()
            path = folder / member.name
            if not path.exists() or path.read_bytes() != source:
                path.write_bytes(source)
    return ('CyclicTag.VariableEleven.Exact', 'CyclicTag.VariableEleven.exact_value',
            'CyclicTag.ExactValue 11 1626862')


FIXED_WITNESS = ('CyclicTag.FixedEleven.Witness', ['10', '10010', '0'], '1', 1859166)


def fixed_witness(lean_root):
    emit(lean_root, *FIXED_WITNESS, 4096, 8)
    return ('CyclicTag.FixedEleven.Lower', 'CyclicTag.FixedEleven.lower_bound',
            '∀ {v : Nat}, CyclicTag.ExactFixedValue 11 v → 1859166 ≤ v')


def fixed_holdouts(lean_root):
    from .export_survival import emit as emit_survival

    prefix = "CyclicTag.FixedEleven"
    for module, code in (("First", "11011_1__0"), ("Second", "110_111_0_")):
        emit_survival(lean_root, f"{prefix}.Replay.{module}", code.split("_"), "1", 52)
    subject = f"{prefix}.HandAnalysis"
    start = "(CyclicTag.initial [true])"
    prop = (f"(∀ n, CyclicTag.HaltsAt {subject}.first {start} n → 1921630 < n) ∧ "
            f"(∀ n, CyclicTag.HaltsAt {subject}.second {start} n → 2065120 < n)")
    return prefix + ".HoldoutBounds", prefix + ".holdout_cutoffs", prop
