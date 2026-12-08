"""Apply earlier traces and inductive invariants to a new start before discovery."""

from collections import defaultdict, deque
from functools import lru_cache
from math import gcd, lcm

from .proof_library import family
from .export_fixed_census import walk
from .factor_sets import Matcher
from .search import compile_invariant
from automata import NFA


def states(w, p, steps, max_queue):
    for t in range(steps + 1):
        if not w or len(w) > max_queue:
            return
        yield t, w
        w = w[1:] + (p[t % len(p)] if w[0] == "1" else "")


def at(w, p, t):
    if type(t) is not int or t < 0:
        raise ValueError("invalid entry time")
    q = deque(w)
    for i in range(t):
        if not q:
            raise ValueError("premature halt")
        if q.popleft() == "1":
            q.extend(p[i % len(p)])
    return "".join(q)


def binary_dfa(p, d):
    """Project a pass invariant on rule labels to the binary words they encode."""
    if not all(p):
        raise ValueError("empty label word")
    n = NFA()
    for _ in d["trans"]:
        n.new()
    # A rejecting sink contributes no binary word to the projected language.
    dead = {
        q for q, row in enumerate(d["trans"])
        if not d["final"][q] and all(dest == q for dest in row)
    }
    for i, row in enumerate(d["trans"]):
        for label, target in enumerate(row):
            if target in dead:
                continue
            node = i
            for j, b in enumerate(p[label]):
                dest = target if j + 1 == len(p[label]) else n.new()
                n.edges[node][int(b)].add(dest)
                node = dest
    a = n.determinize(
        [{q} for q in d["starts"]], {q for q, v in enumerate(d["final"]) if v}
    )
    return dict(trans=a.trans, starts=a.starts, final=a.final)


@lru_cache(maxsize=32)
def language(fact):
    w, p, r = fact.w, fact.p, fact.read()
    kind = r["kind"]
    entry = r.get("entry", 0)
    if kind == "nonhalt" and r.get("proof") in ("step_dfa", "pass_dfa", "factor_set"):
        return r["proof"], entry, r["certificate"]
    if kind in ("step_dfa", "pass_dfa"):
        return kind, entry, r["dfa"]
    if kind == "label_dfa":
        for _ in range(r["entry_passes"]):
            w, entry = (
                "".join(p[(entry + j) % len(p)] for j, b in enumerate(w) if b == "1"),
                entry + len(w),
            )
        return "pass_dfa", entry, binary_dfa(p, r["dfa"])
    if kind in ("protected_factors", "factor_set", "factors"):
        if kind == "factor_set":
            return kind, entry, r["patterns"]
        masks = defaultdict(int)
        if kind == "factors":
            for phase, pattern in r["sets"]:
                masks[pattern] |= 1 << int(phase)
        else:
            c = r["certificate"]
            q = tuple(c["program"])
            k = len(p)
            offset = next(i for i in range(k) if q[i:] + q[:i] == p)
            entry = c["entries"]["_".join(p)][0]
            for pat, i, _ in c["rows"]:
                masks[pat] |= 1 << ((i - offset) % k)
        return "factor_set", entry, list(masks.items())
    if kind == "nonhalt" and r["proof"] != "cycle":
        a, entry = compile_invariant(dict(r, W=w, P=p))
        return "step_dfa", entry, dict(trans=a.trans, final=a.final, starts=a.starts)
    return None


@lru_cache(maxsize=48)
def adapted(fact, p, shift):
    info = language(fact)
    if info is None:
        return None
    kind, entry, data = info
    k = len(p)
    h = len(fact.p)
    g = gcd(k, h)
    phases = [range((i + shift) % g, h, g) for i in range(k)]
    if kind == "factor_set":
        masks = {
            s: sum(1 << i for i in range(k) if any(mask & 1 << j for j in phases[i]))
            for s, mask in data
        }
        masks = {s: v for s, v in masks.items() if v}
        matcher = Matcher(k, masks)
        return (
            kind,
            entry,
            list(masks.items()),
            lambda s, i: matcher.matches(s) & (1 << i),
        )
    starts = data["starts"]
    trans = data["trans"]
    final = data["final"]
    if k % h == 0:
        target = dict(
            trans=trans, final=final, starts=[starts[(i + shift) % h] for i in range(k)]
        )
    else:
        n = NFA()
        for _ in trans:
            n.new()
        for q, (z, o) in enumerate(trans):
            n.edges[q][0].add(z)
            n.edges[q][1].add(o)
        a = n.determinize(
            [{starts[j] for j in js} for js in phases],
            {q for q, v in enumerate(final) if v},
        )
        target = dict(trans=a.trans, final=a.final, starts=a.starts)
    return (
        kind,
        entry,
        target,
        lambda s, i: target["final"][walk(target["trans"], target["starts"][i], s)],
    )


class Reuse:
    def __init__(self, library, steps=64, max_queue=20000):
        self.library = library
        self.steps = steps
        self.max_queue = max_queue

    @lru_cache(maxsize=32)
    def landmarks(self, key):
        known = {}
        facts = self.library.groups[key]
        for f in facts.values():
            shift = family(f.p)[1]
            seen = set()
            for u, word in states(f.w, f.p, self.steps, self.max_queue):
                state = ((shift + u) % len(key), word)
                if state in seen:
                    break
                seen.add(state)
                known.setdefault(state, (f, u))
        return known

    def terminal(self, f, t, u):
        seen = set()
        while f not in seen:
            seen.add(f)
            r = f.read()
            kind = r["kind"]
            if kind not in ("join", "joins_nonhalter", "fixed_ten_join"):
                return f, r, t, u
            if kind == "joins_nonhalter":
                w, c = "1", r["target"]
                a, b = r["steps"], r["target_steps"]
            else:
                w, c = r["target"].split(":")
                a, b = r["entry"], r["target_entry"]
            q = tuple(c.split("_"))
            nxt = self.library.groups[family(q)[0]].get((w, q))
            if nxt is None:
                nxt = self.library.current.get((w, q))
            if nxt is None:
                return None
            t, u = t + max(0, a - u), b + max(0, u - a)
            f = nxt
        return None

    def matched(self, w, p, f, t, u):
        try:
            return self._matched(w, p, f, t, u)
        except (ValueError, KeyError, IndexError, AssertionError, StopIteration):
            return None

    def _matched(self, w, p, f, t, u):
        end = self.terminal(f, t, u)
        if end is None:
            return None
        f, r, t, u = end
        if r["kind"] == "halt":
            if u >= r["t"]:
                return None
            row = dict(kind="halt", t=t + r["t"] - u)
        elif r.get("proof") == "cycle":
            row = dict(
                kind="nonhalt",
                proof="cycle",
                entry=t + max(0, r["entry"] - u),
                period=lcm(r["period"], len(p)),
            )
        elif (
            f.p == p
            and f.w == w
            and r["kind"] == "nonhalt"
            and r.get("proof") not in ("step_dfa", "pass_dfa", "factor_set")
        ):
            row = dict(r)
        else:
            result = adapted(f, p, (u - t) % len(f.p))
            if not result:
                return None
            kind, entry, cert, accept = result
            # A whole-pass language is guaranteed at pass boundaries only.
            if kind != "step_dfa" and entry < u:
                s = at(f.w, f.p, entry)
                while entry < u and s:
                    s, entry = (
                        "".join(
                            f.p[(entry + j) % len(f.p)]
                            for j, b in enumerate(s)
                            if b == "1"
                        ),
                        entry + len(s),
                    )
                if not s:
                    return None
            entry = t + max(0, entry - u)
            if not accept(at(w, p, entry), entry % len(p)):
                return None
            row = dict(kind="nonhalt", proof=kind, entry=entry, certificate=cert)
        row["reuse"] = dict(
            source=f.source, W=f.w, P=f.p, steps=t, source_steps=u, method="meeting"
        )
        if r["kind"] == "halt":
            row["reuse"]["source_time"] = r["t"]
        return row

    def candidates(self, w, p):
        if not w:
            return
        trace = list(states(w, p, self.steps, self.max_queue))
        yield from self.earlier(w, p, trace)
        current = self.library.current.get((w, p))
        if current:
            row = self.matched(w, p, current, 0, 0)
            if row:
                yield row

    def earlier(self, w, p, trace):
        key, start = family(p)
        facts = self.library.groups.get(key)
        if not facts:
            yield from self.library.step_languages.candidates(p, trace)
            return
        direct = facts.get((w, p))
        if direct:
            r = self.matched(w, p, direct, 0, 0)
            if r:
                yield r
        known = self.landmarks(key)
        for t, s in trace:
            hit = known.get(((start + t) % len(key), s))
            if hit:
                f, u = hit
                if t == u == 0 and f is direct:
                    continue
                row = self.matched(w, p, f, t, u)
                if row:
                    yield row
        for f in facts.values():
            shift = (start - family(f.p)[1]) % len(key)
            for d in range(shift, len(f.p), len(key)):
                try:
                    result = adapted(f, p, d)
                except (
                    ValueError,
                    KeyError,
                    IndexError,
                    AssertionError,
                    StopIteration,
                ):
                    continue
                if not result:
                    continue
                kind, _, cert, accept = result
                for t, s in trace:
                    if accept(s, t % len(p)):
                        yield dict(
                            kind="nonhalt",
                            proof=kind,
                            entry=t,
                            certificate=cert,
                            reuse=dict(
                                source=f.source,
                                W=f.w,
                                P=f.p,
                                method="invariant",
                                steps=t,
                            ),
                        )
                        break
        yield from self.library.step_languages.candidates(p, trace)
