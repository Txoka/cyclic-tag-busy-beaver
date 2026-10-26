# Related work and attribution

Sources inspected on 2026-10-26:

- https://wiki.bbchallenge.org/wiki/Cyclic_Tag — fixed-input convention, published champions and lower bounds. The page listed the size-eight and size-nine entries as lower bounds when inspected.
- https://wiki.bbchallenge.org/wiki/User:Azerty/Busy_Beaver_Functions — the variable-input size convention already appears here. Do not claim the definition as new.
- https://github.com/AzertyWasTaken/Busy-Beaver/tree/main/Cyclic%20Tag%20System — programs and public holdouts. `data/community_holdout_resolutions.csv` preserves the exact eighteen program strings reviewed.
- https://doi.org/10.1007/10722167_31 — Bouajjani, Jonsson, Nilsson and Touili, Regular Model Checking, CAV 2000, pp. 403–418. Regular-language invariants are established prior work.
- https://bbchallenge.org/contribute — community contribution and verification guidance.

The source repository's executable runner uses the empty queue as the halting
condition; a conflicting prose specification mentioning length below two should
not be silently substituted. This artifact explicitly defines empty-queue
halting and counts deletion steps, with initial phase zero.

Published witnesses `(101,10,empty)` and `(1011,00,empty)` attain 28 and 717.
The proposed contribution is proving matching upper bounds and supplying a
reusable Lean checker and certificate artifact. This source inspection cannot
establish priority over private, recent, or unindexed work. Seek community
review before stating that these are new records.
