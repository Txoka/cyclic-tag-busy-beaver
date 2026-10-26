import CyclicTag.Registry
import CyclicTag.Enumeration
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated

noncomputable def certChunk3_0 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_1 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_2 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_3 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_4 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_5 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_6 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk3_7 : Array Certificate := #[
.halt 2
]
noncomputable def certChunk3_8 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_9 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_10 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_11 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_12 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_13 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_14 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_15 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk3_16 : Array Certificate := #[
.direct invariant0 0
]
noncomputable def certChunk3_17 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_18 : Array Certificate := #[
.halt 2
]
noncomputable def certChunk3_19 : Array Certificate := #[
.halt 2
]
noncomputable def certChunk3_20 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_21 : Array Certificate := #[
.halt 2
]
noncomputable def certChunk3_22 : Array Certificate := #[
.halt 2
]
noncomputable def certChunk3_23 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk3_24 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk3_25 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk3_26 : Array Certificate := #[
.halt 0
]
noncomputable def pick3 : List Symbol → Certificate
  | .zero :: .zero :: .zero :: s => (certChunk3_0[rank s]?).getD (.halt 0)
  | .one :: .zero :: .zero :: s => (certChunk3_1[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .zero :: s => (certChunk3_2[rank s]?).getD (.halt 0)
  | .zero :: .one :: .zero :: s => (certChunk3_3[rank s]?).getD (.halt 0)
  | .one :: .one :: .zero :: s => (certChunk3_4[rank s]?).getD (.halt 0)
  | .separator :: .one :: .zero :: s => (certChunk3_5[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .zero :: s => (certChunk3_6[rank s]?).getD (.halt 0)
  | .one :: .separator :: .zero :: s => (certChunk3_7[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .zero :: s => (certChunk3_8[rank s]?).getD (.halt 0)
  | .zero :: .zero :: .one :: s => (certChunk3_9[rank s]?).getD (.halt 0)
  | .one :: .zero :: .one :: s => (certChunk3_10[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .one :: s => (certChunk3_11[rank s]?).getD (.halt 0)
  | .zero :: .one :: .one :: s => (certChunk3_12[rank s]?).getD (.halt 0)
  | .one :: .one :: .one :: s => (certChunk3_13[rank s]?).getD (.halt 0)
  | .separator :: .one :: .one :: s => (certChunk3_14[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .one :: s => (certChunk3_15[rank s]?).getD (.halt 0)
  | .one :: .separator :: .one :: s => (certChunk3_16[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .one :: s => (certChunk3_17[rank s]?).getD (.halt 0)
  | .zero :: .zero :: .separator :: s => (certChunk3_18[rank s]?).getD (.halt 0)
  | .one :: .zero :: .separator :: s => (certChunk3_19[rank s]?).getD (.halt 0)
  | .separator :: .zero :: .separator :: s => (certChunk3_20[rank s]?).getD (.halt 0)
  | .zero :: .one :: .separator :: s => (certChunk3_21[rank s]?).getD (.halt 0)
  | .one :: .one :: .separator :: s => (certChunk3_22[rank s]?).getD (.halt 0)
  | .separator :: .one :: .separator :: s => (certChunk3_23[rank s]?).getD (.halt 0)
  | .zero :: .separator :: .separator :: s => (certChunk3_24[rank s]?).getD (.halt 0)
  | .one :: .separator :: .separator :: s => (certChunk3_25[rank s]?).getD (.halt 0)
  | .separator :: .separator :: .separator :: s => (certChunk3_26[rank s]?).getD (.halt 0)
  | _ => .halt 0
end CyclicTag.Generated
