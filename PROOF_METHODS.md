# Cyclic-tag computations and finite nonhalting certificates

## Claim and review status

For the standard cyclic-tag Busy Beaver function with initial queue 1,
initial rule index 0, halting on the empty queue, and size

    n = number of rules + total number of rule bits,

our computer-assisted argument gives

    BBCT(8) = 28, BBCT(9) = 717.

The runtimes and champion programs were already published. The candidate
contribution is proving the upper bounds, including resolving the public
repository's size-8 holdout and all 17 size-9 holdouts, not discovering new
halting champions. As checked on 2026-10-26, the public wiki still lists these
two values as lower bounds. This does not establish priority over private or
unindexed community discussions.

The discovery methods below compile to deterministic finite automaton invariants,
except finite cycles, which have a direct Lean proof. The trusted statements are
in lean/CyclicTag/{Semantics,Automata,Checker,Enumeration,Exact}.lean. Endpoint
build status is recorded separately in README.md and the audit log. These method
explanations are not a claim that the Python compiler itself is formally verified.

This work used AI assistance for code, proof development, and research.
An accountable human author must understand and approve the claims and
artifacts before submission. The existing definitions and published
champions should be credited to their original sources.

## Execution and enumeration

Given P=(P_0,...,P_(k-1)), k>=1, and a finite queue W, at phase i remove its
first bit; append P_i iff that bit is 1; increment i modulo k. A step is
performed only when the queue is nonempty; halt at its first empty queue.

The standard version fixes W=1 and counts n=k+sum|P_i|. It has 3^(n-1)
raw descriptions of exact size n. Rule rotations, equivalent machines and
unreachable rules are not identified.

Our variable-input version counts N=|W|+k+sum|P_i|. It has 3^N-2^N raw
descriptions. The certificate package covers all 86,526 descriptions through
N=10, including the standard version through n=9 as the subset W=1.

| Standard n | Descriptions | Halt | Nonhalt | BBCT(n) |
|---|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 1 |
| 2 | 3 | 2 | 1 | 2 |
| 3 | 9 | 6 | 3 | 3 |
| 4 | 27 | 17 | 10 | 4 |
| 5 | 81 | 55 | 26 | 7 |
| 6 | 243 | 161 | 82 | 8 |
| 7 | 729 | 511 | 218 | 13 |
| 8 | 2,187 | 1,537 | 650 | 28 |
| 9 | 6,561 | 4,718 | 1,843 | 717 |

The standard maximizing programs are (101,10,empty) at n=8, and
(1011,00,empty) at n=9. Both start on W=1.

For variable input, the exact values at N=1,...,10 are

    0, 1, 2, 4, 6, 9, 12, 16, 36, 717.

The final four maximizing examples are (W;P):
(111;000), (1111;000), (11;110,1,empty), (1;1011,00,empty).

Every finite halting runtime is re-executed by the checker using a deque.
Every nonhalting case has one of the finite certificates below. There are
no unresolved descriptions in these tag censuses.

## Certificate lemmas

### 1. Elementary cases and cycles

If every appendant contains a 1 and the queue contains a 1, the number of
ones never falls to zero. If only ones can be appended, first process the
original finite prefix. The resulting queue is unary and its length has
periodic increments |P_i|-1; a nonnegative full-cycle drift and positive
length through that cycle prove nonhalting. A repeated exact (queue,phase)
is a separate direct certificate.

### 2. Phase-aware productive rules

Let g=gcd(k,|P_0|,...,|P_(k-1)|). The quantity
E=(phase+queue_length) mod g is invariant. A queued one at offset j will be
processed by rule (phase+j) mod k: later appends cannot go in front of it.

A set G of rules is productive if, for every i in G and every d modulo k
compatible with E, P_i contains a one at an offset j with (d+j) mod k in G.
When a G-one is processed, it therefore appends another G-one, independently
of the actual end phase d. A present G-one cannot disappear without leaving
another one. Hence a state containing one is nonhalting.

The checker validates this finite condition and the presence of the initial
productive one; it does not trust the algorithm that found G.

### 3. Block morphisms

Choose b divisible by k. Processing an entire old queue, before processing
its newly appended output, maps each b-bit block by the same substitution
(at the current phase). A certificate supplies a finite alphabet of b-bit
blocks closed under this substitution, with each output decomposable into
whole alphabet blocks. If a directed cycle is reachable from an initial
block, successive complete passes can never empty the queue.

The checker reconstructs every block image from P and checks its graph for
a reachable cycle by repeated removal of sinks.

### 4. Pure-power queues

Suppose the queue is V^n. For each starting phase j, processing one V must
append exactly V^(a_j). Processing n old blocks produces
V^(sum_(i<n) a_(j+i|V| mod k)). If there is m>=1 such that n>=m and every
starting phase satisfies sum_(i<m) a_(j+i|V| mod k)>=m, each full pass leaves
at least m copies. This proves nonhalting. All a_j and the finite inequalities
are checked directly.

### 5. A backward-closed set inside a regular invariant

The language I=suffix(W(P_0|...|P_(k-1))*) contains the initial queue and is
invariant under prefix deletion and appending a production. Let B contain
(empty,i) for every phase i, and contain every concrete one-step predecessor
of each of its states that lies in I. If B is finite and excludes the initial
state, that state cannot halt: its entire hypothetical path would lie in I
and could be traced backwards into B.

The certificate is B. The independent checker builds an NFA for I, with all
states initial and the production hub accepting, and checks predecessor
closure. It uses this NFA rather than the discovery code's word-segmentation
membership implementation.

### 6. Ones-skeleton invariant

Assign each queued 1 the rule index that will process it. Ignore the zeros
between those ones. If all appendant lengths are congruent to c modulo k,
the end phase E advances by c at every processed one and stays unchanged at
zero deletions. Processing type i at end phase a appends the list
[(a+j) mod k : P_i[j]=1].

The certificate gives a productive set of (end_phase,token_type) pairs.
For every good pair (a,i), and every possible future end phase d in the
reachable gcd(k,c) coset, the appended list must contain a token v at index
j with ((d+c*j) mod k,v) good. This guarantees another good token before the
ones queue can empty. The checker verifies all these finite conditions and
an initial good token. It settles three otherwise growing size-10 cases.

### 7. A phase-dependent regular invariant for one zero appender

For three rules with one appendant 0 and the other two beginning/ending in
1 and excluding 00, rotate phase names so that the zero appender is phase 2.
Include empty in every language. Nonempty queues must exclude 00 and obey:

- phase 0: ending in 1 implies starting in 1;
- phase 1: ending in 0 implies starting in 1;
- phase 2: ending in 1.

These languages are forward invariant. At phase 0, a leading-zero deletion
leaves head 1 whenever the end remains 0, since 00 is excluded; a leading-one
transition appends a string ending in 1. At phase 1, a leading-zero deletion
can only leave a queue ending in 1; a leading-one transition appends a string
ending in 1. At phase 2, a leading-zero deletion leaves head 1 and end 1;
a leading-one transition appends 0 after a suffix ending in 1 or to the empty
suffix. Every new boundary also excludes 00. These observations prove each
successor condition, including the singleton/empty cases.

A finite backward-closed set within these languages then excludes the initial
state, by the same argument as lemma 5. Five size-10 cases use this lemma.

## Existing holdout lists

The public files retrieved on 2026-10-26 were:

- https://github.com/AzertyWasTaken/Busy-Beaver/blob/main/Cyclic%20Tag%20System/Holdouts/BBCT(8).txt
- https://github.com/AzertyWasTaken/Busy-Beaver/blob/main/Cyclic%20Tag%20System/Holdouts/BBCT(9).txt

Their copied contents are included. `community_audit.py` maps all 18 entries
to checked nonhalting certificates; see community_holdout_resolutions.csv.
The community runner was inspected to confirm initial W=1 and empty-queue
halting, despite an inconsistent sentence in its spec.md.

Prior definitions/results:

- https://wiki.bbchallenge.org/wiki/Cyclic_Tag
- https://github.com/AzertyWasTaken/Busy-Beaver/tree/main/Cyclic%20Tag%20System
- https://wiki.bbchallenge.org/wiki/User:Azerty/Busy_Beaver_Functions#Cyclic_tag

No claim of priority is made from those public pages alone.

## Reproduction

See README.md for the self-contained Lean build. All generated Lean sources
and JSON discovery inputs are included. Python regeneration uses the scripts
in tools/ and only the Python standard library. The earlier exploratory
Python search is not needed to reproduce the formal proof and is outside
its trusted boundary.

## Composable execution checkpoints

`RunRecord` stores start/end configurations, a step count, and a proved
execution equality. `RunRecord.append` composes adjacent records using
`run_add`; a balanced tree avoids a deep sequential proof. The exporter
checks short closed runs in Lean and composes the resulting records.

For a halter, the record reaches the nonempty penultimate configuration and
checks its next step is empty. Because the CT empty state is absorbing, this
excludes every earlier empty state. Cycles and delayed invariant entry use
the same checkpoint records. `BoundRecord` then carries a checked upper-bound
proof, and a separate proved checker matches these records to the exhaustive
encoding. The typed final audit verifies `ExactValue N B` explicitly.

The absorbing-state shortcut is specific to cyclic tags. Rule 110 halt-word
occurrence is not absorbing, and its checker must exclude earlier occurrences
separately.
