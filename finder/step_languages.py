"""Check which other rule lists preserve a previously certified step language."""

from collections import defaultdict
from functools import lru_cache

from .export_fixed_census import reach, walk


class StepLanguages:
    def __init__(self):
        self.by_period = defaultdict(dict)

    def add(self, w, p, source, d):
        starts = tuple(d["starts"])
        period = next(
            k
            for k in range(1, len(starts) + 1)
            if len(starts) % k == 0 and starts[:k] * (len(starts) // k) == starts
        )
        starts = starts[:period]
        signature = (starts, tuple(map(tuple, d["trans"])), tuple(d["final"]))
        if signature not in self.by_period[period]:
            self.by_period[period][signature] = (w, p, source)
            self.closed.cache_clear()
            self.for_arity.cache_clear()

    @lru_cache(maxsize=256)
    def for_arity(self, k):
        return [
            (signature, origin)
            for period, items in self.by_period.items()
            if k % period == 0
            for signature, origin in items.items()
        ]

    @staticmethod
    @lru_cache(maxsize=2048)
    def requirements(signature, i):
        """Post-suffix states that must accept the production appended on a one."""
        starts, trans, final = signature
        if any(final[q] for q in starts):
            return None
        for bit in (0, 1):
            seed = (trans[starts[i]][bit], starts[(i + 1) % len(starts)])
            _, nodes = reach(
                [seed], lambda s: ((trans[s[0]][b], trans[s[1]][b]) for b in (0, 1))
            )
            required = frozenset(v for u, v, _, _ in nodes if final[u])
            if bit == 0 and any(not final[v] for v in required):
                return None
        return required

    @staticmethod
    @lru_cache(maxsize=65536)
    def allows(signature, i, production):
        required = StepLanguages.requirements(signature, i)
        _, trans, final = signature
        return required is not None and all(
            final[walk(trans, q, production)] for q in required
        )

    @lru_cache(maxsize=512)
    def closed(self, p):
        closed = []
        for signature, origin in self.for_arity(len(p)):
            starts, trans, final = signature
            for offset in range(len(starts)):
                if all(
                    self.allows(signature, (i + offset) % len(starts), rule)
                    for i, rule in enumerate(p)
                ):
                    phases = [starts[(i + offset) % len(starts)] for i in range(len(p))]
                    closed.append(
                        (dict(starts=phases, trans=trans, final=final), origin)
                    )
        return closed

    def candidates(self, p, trace):
        for d, (w, q, source) in self.closed(p):
            for t, s in trace:
                if d["final"][walk(d["trans"], d["starts"][t % len(p)], s)]:
                    yield dict(
                        kind="nonhalt",
                        proof="step_dfa",
                        entry=t,
                        certificate=d,
                        reuse=dict(
                            source=source, W=w, P=q, method="inductive_closure", steps=t
                        ),
                    )
                    break
