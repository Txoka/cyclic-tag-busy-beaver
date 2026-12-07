# Numerical theorem index

All phases start at zero; halting means an empty queue. Values below are the theorem specifications. See BUILD_LOG.txt for completed verification status.

## Variable initial word

Size includes the initial word.

| N | Value | W | Program | Lean theorem |
|---:|---:|---|---|---|
| 1 | 0 | ε | (ε) | `CyclicTag.Results.variable_1` |
| 2 | 1 | 0 | (ε) | `CyclicTag.Results.variable_2` |
| 3 | 2 | 1 | (0) | `CyclicTag.Results.variable_3` |
| 4 | 4 | 11 | (0) | `CyclicTag.Results.variable_4` |
| 5 | 6 | 11 | (00) | `CyclicTag.Results.variable_5` |
| 6 | 9 | 111 | (00) | `CyclicTag.Results.variable_6` |
| 7 | 12 | 111 | (000) | `CyclicTag.Results.variable_7` |
| 8 | 16 | 1111 | (000) | `CyclicTag.Results.variable_8` |
| 9 | 36 | 11 | (110, 1, ε) | `CyclicTag.Results.variable_9` |
| 10 | 717 | 1 | (1011, 00, ε) | `CyclicTag.Results.variable_10` |
| 11 | 1,626,862 | 1 | (1001, 1, 00) | `CyclicTag.VariableEleven.exact_value` |

## Fixed initial word 1

Size excludes the initial word.

| n | Value | Program | Lean theorem |
|---:|---:|---|---|
| 1 | 1 | (ε) | `CyclicTag.Results.fixed_1` |
| 2 | 2 | (0) | `CyclicTag.Results.fixed_2` |
| 3 | 3 | (00) | `CyclicTag.Results.fixed_3` |
| 4 | 4 | (000) | `CyclicTag.Results.fixed_4` |
| 5 | 7 | (010, ε) | `CyclicTag.Results.fixed_5` |
| 6 | 8 | (010, 0) | `CyclicTag.Results.fixed_6` |
| 7 | 13 | (0110, ε, ε) | `CyclicTag.Results.fixed_7` |
| 8 | 28 | (101, 10, ε) | `CyclicTag.Results.fixed_8` |
| 9 | 717 | (1011, 00, ε) | `CyclicTag.Results.fixed_9` |
| 10 | 1,626,862 | (1001, 1, 00) | `CyclicTag.Results.fixed_10` |
| 11 | ≥ 1,859,166 | (10, 10010, 0) | `CyclicTag.FixedEleven.lower_bound` |

The size-ten theorem is built separately using the [exact census instructions](../research/fixed-input-size-10/exact/README.md).

The eighteen explicit holdout theorems are `CyclicTag.Holdouts.holdout_01` through `holdout_18`, in the CSV order.
