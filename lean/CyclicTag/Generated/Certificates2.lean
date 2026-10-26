import CyclicTag.Registry
import CyclicTag.Enumeration
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated

noncomputable def certChunk2_0 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_1 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_2 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_3 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_4 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_5 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk2_6 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk2_7 : Array Certificate := #[
.halt 1
]
noncomputable def certChunk2_8 : Array Certificate := #[
.halt 0
]
noncomputable def pick2 : List Symbol → Certificate
  | .zero :: .zero :: s => (certChunk2_0[rank s]?).getD (.halt 0)
  | .one :: .zero :: s => (certChunk2_1[rank s]?).getD (.halt 0)
  | .separator :: .zero :: s => (certChunk2_2[rank s]?).getD (.halt 0)
  | .zero :: .one :: s => (certChunk2_3[rank s]?).getD (.halt 0)
  | .one :: .one :: s => (certChunk2_4[rank s]?).getD (.halt 0)
  | .separator :: .one :: s => (certChunk2_5[rank s]?).getD (.halt 0)
  | .zero :: .separator :: s => (certChunk2_6[rank s]?).getD (.halt 0)
  | .one :: .separator :: s => (certChunk2_7[rank s]?).getD (.halt 0)
  | .separator :: .separator :: s => (certChunk2_8[rank s]?).getD (.halt 0)
  | _ => .halt 0
end CyclicTag.Generated
