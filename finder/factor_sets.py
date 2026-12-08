"""Check phase-dependent substring invariants at complete queue passes."""
from collections import deque


class Matcher:
    """Binary Aho–Corasick with a bit mask of possible end phases at each state."""

    def __init__(self, k, patterns):
        self.k = k
        self.full = (1 << k) - 1
        self.edges = [[-1, -1]]
        self.ends = [0]
        self.depth = [0]
        for word, mask in patterns.items():
            if not word or set(word) - {'0', '1'} or type(mask) is not int or not 0 < mask <= self.full:
                raise ValueError('invalid protected factor')
            node = 0
            for bit in word:
                b = int(bit)
                child = self.edges[node][b]
                if child == -1:
                    child = len(self.edges)
                    self.edges[node][b] = child
                    self.edges.append([-1, -1])
                    self.ends.append(0)
                    self.depth.append(self.depth[node] + 1)
                node = child
            self.ends[node] |= self.rotate_right(mask, -len(word))
        self.fail = [0] * len(self.edges)
        pending = deque()
        for b, child in enumerate(self.edges[0]):
            if child == -1:
                self.edges[0][b] = 0
            else:
                pending.append(child)
        while pending:
            node = pending.popleft()
            fallback = self.fail[node]
            self.ends[node] |= self.ends[fallback]
            for b, child in enumerate(self.edges[node]):
                if child == -1:
                    self.edges[node][b] = self.edges[fallback][b]
                else:
                    self.fail[child] = self.edges[fallback][b]
                    pending.append(child)

    def rotate_right(self, mask, shift):
        shift %= self.k
        return ((mask >> shift) | (mask << (self.k - shift))) & self.full

    def matches(self, word, proper=False):
        """Return the starting phases for which the word contains a protected factor."""
        node, found = 0, 0
        for i, bit in enumerate(word, start=1):
            node = self.edges[node][bit == '1']
            terminal = self.fail[node] if proper and i == len(word) == self.depth[node] else node
            found |= self.rotate_right(self.ends[terminal], i)
            if found == self.full:
                break
        return found


def audit(p, w, row, queue_at):
    k = len(p)
    table = dict(row['patterns'])
    entry = row['entry']
    if not table or len(table) != len(row['patterns']) or type(entry) is not int or entry < 0:
        raise ValueError('invalid protected-factor certificate')
    matcher = Matcher(k, table)
    actual = ''.join(queue_at(p, entry, w))
    if not matcher.matches(actual) & (1 << (entry % k)):
        raise ValueError('initial queue did not reach a protected factor')
    for word, mask in table.items():
        for phase in range(k):
            if mask & (1 << phase):
                out = ''.join(p[(phase + i) % k] for i, bit in enumerate(word) if bit == '1')
                if matcher.matches(out) != matcher.full:
                    raise ValueError('a factor output lacks a successor for some phase')
