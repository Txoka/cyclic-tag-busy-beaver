"""Discover nonhalting certificates by following complete queue passes."""

from collections import defaultdict
from functools import lru_cache

from .inverse_pass import inverse_pass_language
from .reuse import binary_dfa


class PassAlphabet:
    """A token represents either one bit or the full output of an earlier pass."""

    def __init__(self, names, images, phases):
        self.names = names
        self.images = images
        self.k = phases

    def read(self, phase, seq, images=None):
        output = []
        table = self.images if images is None else images
        for x in seq:
            output.extend(table[phase, x])
            phase = (phase + len(self.names[x])) % self.k
        return phase, tuple(output)

    def decode(self, seq):
        return "".join(self.names[x] for x in seq)

    def lift(self, entry, queue):
        names, segments, letters = [], [], {}
        ids = {}
        for key, image in self.images.items():
            name = self.decode(image)
            if name and name not in ids:
                ids[name] = len(names)
                names.append(name)
                segments.append(image)
            letters[key] = (ids[name],) if name else ()
        images = {
            (p, x): self.read(p, seq, letters)[1]
            for p in range(self.k)
            for x, seq in enumerate(segments)
        }
        length = sum(len(self.names[x]) for x in queue)
        _, output = self.read(entry % self.k, queue, letters)
        return PassAlphabet(names, images, self.k), entry + length, output


def alphabets(w, p, depth, entry=0):
    alphabet = PassAlphabet(
        ("0", "1"),
        {
            (i, x): tuple(map(int, r)) if x else ()
            for i, r in enumerate(p)
            for x in (0, 1)
        },
        len(p),
    )
    queue = tuple(map(int, w))
    for level in range(depth + 1):
        if not queue:
            return
        yield alphabet, entry, queue
        if level < depth:
            alphabet, entry, queue = alphabet.lift(entry, queue)


def samples(a, entry, queue, limit, max_queue, generations):
    for _ in range(generations + 1):
        if not queue or entry > limit:
            return
        size = sum(len(a.names[x]) for x in queue)
        if size > max_queue:
            return
        yield entry, queue
        if entry + size > limit:
            return
        _, queue = a.read(entry % a.k, queue)
        entry += size


def pass_language(a, entry, queue, width, prefix, origin, cap):
    """Close the observed automaton under all whole-pass outputs, including new edges."""
    roots = [(p, (), (), p if origin else None) for p in range(a.k)]

    @lru_cache(maxsize=cap)
    def step(state, x):
        phase, head, tail, start = state
        return (
            (phase + len(a.names[x])) % a.k,
            (head + (x,))[:prefix],
            (tail + (x,))[-width:],
            start,
        )

    edges = defaultdict(set)
    state = roots[entry % a.k]
    for x in queue:
        edges[state].add(x)
        state = step(state, x)
    final = {state}
    root_set = set(roots)
    while final.isdisjoint(root_set):
        incoming = defaultdict(set)
        for q, letters in edges.items():
            for x in letters:
                incoming[step(q, x)].add(q)
        new_edges, new_final = set(), set()
        for finish in range(a.k):
            # Ignore paths that cannot finish at the claimed phase in an accepting state.
            live = {q for q in final if q[0] == finish}
            pending = list(live)
            for s in pending:
                for q in incoming.get(s, ()):
                    if q not in live:
                        live.add(q)
                        pending.append(q)
            pairs = [(r, roots[finish]) for r in roots if r in live]
            seen = set(pairs)
            for left, right in pairs:
                if left in final and left[0] == finish:
                    if right in root_set:
                        return
                    new_final.add(right)
                for x in edges.get(left, ()):
                    nxt = step(left, x)
                    if nxt not in live:
                        continue
                    dest = right
                    for y in a.images[left[0], x]:
                        if y not in edges.get(dest, ()):
                            new_edges.add((dest, y))
                        dest = step(dest, y)
                    if (nxt, dest) not in seen:
                        seen.add((nxt, dest))
                        pairs.append((nxt, dest))
                if len(seen) + len(new_edges) > cap:
                    return
        if not new_edges and new_final <= final:
            states = sorted(
                root_set
                | final
                | set(edges)
                | {step(q, x) for q, letters in edges.items() for x in letters}
            )
            ids = {q: i for i, q in enumerate(states)}
            dead = len(states)
            trans = [
                [
                    ids[step(q, x)] if x in edges.get(q, ()) else dead
                    for x in range(len(a.names))
                ]
                for q in states
            ]
            trans.append([dead] * len(a.names))
            dfa = dict(
                trans=trans,
                final=[q in final for q in states] + [False],
                starts=[ids[q] for q in roots],
            )
            if tuple(a.names) != ("0", "1"):
                try:
                    dfa = binary_dfa(a.names, dfa)
                except RuntimeError as err:
                    if str(err) != "Determinized DFA too large":
                        raise
                    return
            return dict(kind="nonhalt", proof="pass_dfa", entry=entry, certificate=dfa)
        for q, x in new_edges:
            edges[q].add(x)
        final.update(new_final)


def protected_factors(a, starts, width, horizon, cap):
    """Prune sampled factors and expand deferred matches into ordinary one-pass factors."""
    phases = range(a.k)
    full = (1 << a.k) - 1
    pool = {}
    for _, queue in starts:
        for i in range(len(queue) - width + 1):
            pool[queue[i : i + width]] = full
            if len(pool) > cap:
                return
    if not pool:
        return

    @lru_cache(maxsize=cap * 4)
    def image(seq, phase):
        return a.read(phase, seq)[1]

    def match(seq, phase):
        for j in range(len(seq) - width + 1):
            piece = seq[j : j + width]
            if pool.get(piece, 0) & (1 << phase):
                return piece, phase
            phase = (phase + len(a.names[seq[j]])) % a.k

    @lru_cache(maxsize=cap * 4)
    def survives(seq, remaining):
        return bool(seq) and all(
            match(seq, phase)
            or (remaining > 1 and survives(image(seq, phase), remaining - 1))
            for phase in phases
        )

    while True:
        removed = []
        for piece in pool:
            mask = pool[piece]
            for phase in phases:
                if mask & (1 << phase) and not survives(image(piece, phase), horizon):
                    removed.append((piece, phase))
        if not removed:
            break
        for piece, phase in removed:
            pool[piece] &= ~(1 << phase)
        survives.cache_clear()

    for entry, queue in starts:
        root = match(queue, entry % a.k)
        if root:
            break
    else:
        return
    pending = [(root, horizon)]
    seen = {root}
    patterns = defaultdict(int)
    for (piece, phase), left in pending:
        patterns[a.decode(piece)] |= 1 << phase
        output = image(piece, phase)
        for f in phases:
            hit = match(output, f)
            if hit:
                child, depth = hit, horizon
            elif output and left > 1:
                child, depth = (output, f), left - 1
            else:
                return
            if child not in seen:
                seen.add(child)
                pending.append((child, depth))
        if len(seen) > cap:
            return
    return dict(
        kind="nonhalt",
        proof="factor_set",
        entry=entry,
        certificate=sorted(patterns.items()),
    )


def search_passes(w, p, limit, max_queue, *, deep=False):
    layers = []
    for a, entry, queue in alphabets(w, p, 4):
        starts = list(samples(a, entry, queue, limit, max_queue, 18))
        if not starts:
            break
        layers.append((a, starts))
    if deep:
        # Retry the wider descendant factors used on the earlier fixed-input frontiers.
        for width, horizon in ((8, 3), (16, 5), (24, 8), (40, 9), (20, 11)):
            for a, starts in layers:
                cert = protected_factors(a, starts, width, horizon, 8000)
                if cert:
                    return cert
    # Try inexpensive bit and production-token contexts before deeper descendants.
    for width, prefix, origin, generation in (
        (1, 0, False, 5),
        (1, 0, True, 4),
        (2, 0, True, 4),
        (2, 1, True, 12),
        (3, 0, True, 10),
        (4, 2, True, 14),
        (6, 0, True, 12),
    ):
        for a, starts in layers:
            entry, queue = starts[min(generation, len(starts) - 1)]
            cert = pass_language(a, entry, queue, width, prefix, origin, 8000)
            if cert:
                return cert
            # A width in tokens also tests longer bit factors at the lifted levels.
            if width in (1, 2, 4) and (prefix or not origin):
                cert = protected_factors(a, starts, 4 * width, min(width + 1, 4), 500)
                if cert:
                    return cert
    # Try the backward extinction languages on holdouts left by forward search.
    for a, starts in layers:
        cert = inverse_pass_language(a, starts)
        if cert:
            return cert
