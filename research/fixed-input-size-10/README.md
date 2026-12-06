# Fixed-input cyclic tag, size 10

**Status: 1,626,862 is a verified lower bound, not an exact value.**
This census checks 19,674 out of 19,683 raw descriptions.
There are 9 unresolved descriptions, reducing to 6 representative trajectories.

The initial queue is `1` and the rule pointer starts at the first rule.
On each step remove one bit; append the current production only if that bit
was `1`, then always advance the pointer. An empty queue halts. Size is the
number of rules plus all production lengths. Underscores separate rules
(which may be empty), so each size-10 description is uniquely encoded by nine
characters from `01_`.

## Replay

From the repository root, using only the Python standard library:

```sh
python3 research/fixed-input-size-10/verify.py
```

The checker independently enumerates the description domain and verifies
every claimed first halting time, recurrence, residue trap, automata
invariant, protected-factor certificate and state merger. It reproduces
[proof-status.json](proof-status.json). The reported maximum belongs to the
published champion `1001_1_00`. Open entries are never counted as nonhalting,
and the existing Lean results are unchanged.

For full-queue invariants, one pass consumes exactly the input queue and
leaves the concatenation of the appended productions. A pass always uses a
positive number of steps if its input is nonempty. The checker verifies
automata inclusion by following both the input recognizer and output
recognizer for every possible terminal phase. For protected factors it
checks that the image of each phase-marked factor contains another marked
factor under every possible output alignment. This proves nonhalting by
induction on passes, not by a finite simulation cutoff.

## Remaining representatives

- `01011_0_1`
- `01_0_1101`
- `1011_00_1`
- `1011_0_10`
- `10_1011_0`
- `11010_1_0`

## Attribution and scope

The published champion is listed by [BusyBeaverWiki](https://wiki.bbchallenge.org/wiki/Cyclic_Tag).
See also [Azerty's earlier cyclic-tag census](https://github.com/AzertyWasTaken/Busy-Beaver/tree/a52973e6de3d60252d1774305cc9909b8937014e/Cyclic%20Tag%20System).
This snapshot independently enumerates the full raw fixed-input size-10
domain; it is not just a reclassification of the earlier holdout file.
No variable-input size-11 upper bound, new Lean endpoint, or priority claim
is made.
