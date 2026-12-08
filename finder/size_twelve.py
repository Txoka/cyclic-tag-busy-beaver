"""Regenerate the witnesses used in the two size-twelve lower bounds."""
from .export_fast_halt import emit
from .size_eleven import fixed_witness


WITNESSES = (
    ('CyclicTag.SizeTwelve.FixedWitness', ['0111', '', '010', '0'], '1', 6328),
    ('CyclicTag.SizeTwelve.LongWitness', ['1', '00', '1001'], '10', 1626864),
)


def lower_bound(lean_root, mode):
    fixed_witness(lean_root)
    prefix = 'CyclicTag.SizeTwelve'
    for witness in WITNESSES:
        emit(lean_root, *witness, 4096, 8)
    predicate, bound = ('ExactFixedValue', 6328) if mode == 'fixed' else ('ExactValue', 1859166)
    return (prefix + '.Lower', f'{prefix}.{mode}_lower_bound',
            f'∀ {{v : Nat}}, CyclicTag.{predicate} 12 v → {bound} ≤ v')
