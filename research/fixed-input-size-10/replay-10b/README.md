# Fixed-input cyclic tag, size 10: 10.1-billion-step replay

This page records the earlier partial result. The [exact size-ten proof](../exact/README.md) resolves all nine exceptions.

Every one of the nine unresolved descriptions (six distinct trajectories)
reached **10,100,000,000** steps with a nonempty queue. This is a bounded
simulation result, not a proof of infinite runtime. Combining it with the
checked census of the other 19,674 descriptions, the exact busy-beaver
value is either **1,626,862** or at least **10,100,000,001**.

The fixed initial word is `1`. Production zero is initially active.
A step removes the leading bit, appends the active production on a 1
only, and advances the rule pointer, even for a 0. Underscores separate
productions. An empty queue halts. A size-ten code has nine characters: its production bits plus one
separator between neighboring productions. Model size instead counts the
production bits plus *all* productions, one more than the separator
count. The fixed starting word is not charged.

The packed simulator uses a 15-dequeued-bit lookup table and an append-only
bitstream. The independently written scalar simulator performs one
transition per dequeued bit in two separate packed pass buffers; it does not
share the lookup, queue indexing, or batching code. GCC 14.2.0 on x86-64.
The scalar simulator also independently reproduced the known halter
`1001_1_00` at 1,626,862 steps. The packed simulator samples queue maxima
at batch boundaries; compare final queue sizes, not fine-grained maxima.

From this directory (two processes at a time; reduce -P on low-memory hosts):
```bash
set -euo pipefail
c++ -O3 -std=c++17 replay_packed.cpp -o replay_packed
c++ -O3 -std=c++17 replay_scalar_pass.cpp -o replay_scalar_pass
(ulimit -v 3400000; xargs -P 2 -n 1 sh -c 'printf "%s\n" "$1" | ./replay_packed 10100000000' sh <nine10.txt) | tee replay-packed-nine.log
(ulimit -v 2500000; xargs -P 2 -n 1 sh -c 'printf "%s\n" "$1" | ./replay_scalar_pass 10100000000' sh <six10.txt) | tee replay-scalar-pass.log
(ulimit -v 2500000; tail -n 3 nine10.txt | xargs -P 2 -n 1 sh -c 'printf "%s\n" "$1" | ./replay_scalar_pass 10100000000' sh) | tee replay-scalar-pass-aliases.log
printf '1001_1_00\n' | ./replay_scalar_pass 2000000
python3 verify_replay.py --binary ./replay_scalar_pass
```

The Python checker compares the two long runs for every description and
independently tests the scalar engine against a literal deque on every
size-10 description for up to 512 steps.

## Recorded outputs

- [Packed replay log](replay-packed-nine.log): all nine descriptions.
- [Scalar replay log](replay-scalar-pass.log): the six representative starts.
- [Scalar replay, other starts](replay-scalar-pass-aliases.log): the other three descriptions.
- [Cross-check log](verify.log) and [input/source/output checksums](REPLAY_SHA256SUMS).

These results do not change the nine exceptions in the
[Lean census theorem](../LEAN_CENSUS.md). No nonhalting proof is claimed.
