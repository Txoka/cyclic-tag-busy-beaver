"""Find a whole-pass invariant by working backward from the empty queue."""

from collections import defaultdict
from functools import lru_cache

from tools.automata import DFA

from .reuse import binary_dfa


def preimage(alphabet, observer, cap):
    """Recognize the words whose next complete pass the observer accepts."""
    roots = tuple(observer.starts)
    states = [(phase, roots) for phase in range(alphabet.k)]
    if len(states) > cap:
        return None
    ids = {state: index for index, state in enumerate(states)}
    rows, final = [], []

    @lru_cache(maxsize=cap)
    def advance(q, image):
        return observer.run(image, q)

    for phase, observed in states:
        # The successor starts in the phase reached at the end of the input.
        final.append(observer.final[observed[phase]])
        row = []
        for x, word in enumerate(alphabet.names):
            image = alphabet.images[phase, x]
            target = ((phase + len(word)) % alphabet.k,
                      tuple(advance(q, image) for q in observed))
            if target not in ids:
                if len(states) >= cap:
                    return None
                ids[target] = len(states)
                states.append(target)
            row.append(ids[target])
        rows.append(row)
    return DFA(rows, final, list(range(alphabet.k))).minimize()


def backward_invariant(alphabet, observer, samples, cap):
    """Overapproximate all mortal words using (start phase, end phase, DFA state)."""
    roots = [(p, p, q) for p, q in enumerate(observer.starts)]

    @lru_cache(maxsize=cap)
    def step(state, token):
        start, phase, q = state
        return (start, (phase + len(alphabet.names[token])) % alphabet.k,
                observer.trans[q][token])

    @lru_cache(maxsize=cap)
    def read(q, image):
        for x in image:
            q = step(q, x)
        return q

    # For every possible end phase, follow both the input and its actual output.
    predecessors = defaultdict(set)
    size = 0
    for end in range(alphabet.k):
        pairs = [(r, roots[end]) for r in roots]
        seen = set(pairs)
        if size + len(pairs) > cap:
            return None
        for left, right in pairs:
            if left[1] == end:
                predecessors[right].add(left)
            for x in range(len(alphabet.names)):
                dest = step(left, x), read(right, alphabet.images[left[1], x])
                if dest not in seen:
                    if size + len(seen) >= cap:
                        return None
                    seen.add(dest)
                    pairs.append(dest)
        size += len(seen)

    mortal = set(roots)
    pending = list(roots)
    for state in pending:
        for parent in predecessors.get(state, ()):
            if parent not in mortal:
                mortal.add(parent)
                pending.append(parent)

    for entry, queue in samples:
        if read(roots[entry % alphabet.k], queue) not in mortal:
            break
    else:
        return None

    # The complement excludes every empty queue and is closed under every pass.
    states = roots.copy()
    ids = {state: i for i, state in enumerate(states)}
    rows = []
    for state in states:
        row = []
        for x in range(len(alphabet.names)):
            target = step(state, x)
            if target not in ids:
                ids[target] = len(states)
                states.append(target)
            row.append(ids[target])
        rows.append(row)
    dfa = DFA(rows, [q not in mortal for q in states], list(range(len(roots)))).minimize()
    certificate = dict(trans=dfa.trans, starts=dfa.starts, final=dfa.final)
    if tuple(alphabet.names) != ("0", "1"):
        try:
            certificate = binary_dfa(alphabet.names, certificate)
        except RuntimeError as err:
            if str(err) != "Determinized DFA too large":
                raise
            return None
    return dict(kind="nonhalt", proof="pass_dfa", entry=entry, certificate=certificate)


def inverse_pass_language(alphabet, samples, depth=3, cap=3000):
    """Refine the observer with exact preimages of extinction in one more pass."""
    width = len(alphabet.names)
    observer = DFA([[1] * width, [1] * width], [True, False], [0] * alphabet.k)
    for level in range(depth + 1):
        result = backward_invariant(alphabet, observer, samples, cap)
        if result is not None:
            return result
        if level == depth:
            break
        next_observer = preimage(alphabet, observer, cap)
        if next_observer is None or next_observer.signature() == observer.signature():
            break
        observer = next_observer
