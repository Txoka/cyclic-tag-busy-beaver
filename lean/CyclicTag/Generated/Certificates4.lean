import CyclicTag.Registry
import CyclicTag.Enumeration
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated

noncomputable def certChunk4_0 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_1 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_2 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_3 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_4 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_5 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_6 : Array Certificate := #[
.halt 1,
.halt 1,
.halt 1
]
noncomputable def certChunk4_7 : Array Certificate := #[
.halt 3,
.direct invariant1 0,
.halt 2
]
noncomputable def certChunk4_8 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_9 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_10 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_11 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_12 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_13 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 3
]
noncomputable def certChunk4_14 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_15 : Array Certificate := #[
.halt 1,
.halt 1,
.halt 1
]
noncomputable def certChunk4_16 : Array Certificate := #[
.direct invariant2 0,
.direct invariant3 0,
.halt 2
]
noncomputable def certChunk4_17 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_18 : Array Certificate := #[
.halt 2,
.halt 2,
.halt 2
]
noncomputable def certChunk4_19 : Array Certificate := #[
.halt 3,
.direct invariant0 0,
.halt 2
]
noncomputable def certChunk4_20 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_21 : Array Certificate := #[
.halt 3,
.direct invariant0 0,
.halt 2
]
noncomputable def certChunk4_22 : Array Certificate := #[
.halt 4,
.direct invariant0 0,
.halt 2
]
noncomputable def certChunk4_23 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def certChunk4_24 : Array Certificate := #[
.halt 1,
.halt 1,
.halt 1
]
noncomputable def certChunk4_25 : Array Certificate := #[
.halt 1,
.halt 1,
.halt 1
]
noncomputable def certChunk4_26 : Array Certificate := #[
.halt 0,
.halt 0,
.halt 0
]
noncomputable def pick4 : List Symbol → Certificate
  | .zero :: .zero :: .zero :: s => (certChunk4_0[rank s]?).getD (.halt 0)
  | .one :: .zero :: .zero :: s => (certChunk4_1[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .zero :: s => (certChunk4_2[rank s]?).getD (.halt 0)
  | .zero :: .one :: .zero :: s => (certChunk4_3[rank s]?).getD (.halt 0)
  | .one :: .one :: .zero :: s => (certChunk4_4[rank s]?).getD (.halt 0)
  | .separator :: .one :: .zero :: s => (certChunk4_5[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .zero :: s => (certChunk4_6[rank s]?).getD (.halt 0)
  | .one :: .separator :: .zero :: s => (certChunk4_7[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .zero :: s => (certChunk4_8[rank s]?).getD (.halt 0)
  | .zero :: .zero :: .one :: s => (certChunk4_9[rank s]?).getD (.halt 0)
  | .one :: .zero :: .one :: s => (certChunk4_10[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .one :: s => (certChunk4_11[rank s]?).getD (.halt 0)
  | .zero :: .one :: .one :: s => (certChunk4_12[rank s]?).getD (.halt 0)
  | .one :: .one :: .one :: s => (certChunk4_13[rank s]?).getD (.halt 0)
  | .separator :: .one :: .one :: s => (certChunk4_14[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .one :: s => (certChunk4_15[rank s]?).getD (.halt 0)
  | .one :: .separator :: .one :: s => (certChunk4_16[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .one :: s => (certChunk4_17[rank s]?).getD (.halt 0)
  | .zero :: .zero :: .separator :: s => (certChunk4_18[rank s]?).getD (.halt 0)
  | .one :: .zero :: .separator :: s => (certChunk4_19[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .separator :: s => (certChunk4_20[rank s]?).getD (.halt 0)
  | .zero :: .one :: .separator :: s => (certChunk4_21[rank s]?).getD (.halt 0)
  | .one :: .one :: .separator :: s => (certChunk4_22[rank s]?).getD (.halt 0)
  | .separator :: .one :: .separator :: s => (certChunk4_23[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .separator :: s => (certChunk4_24[rank s]?).getD (.halt 0)
  | .one :: .separator :: .separator :: s => (certChunk4_25[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .separator :: s => (certChunk4_26[rank s]?).getD (.halt 0)
  | _ => .halt 0
end CyclicTag.Generated
