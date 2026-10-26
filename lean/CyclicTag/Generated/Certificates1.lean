import CyclicTag.Registry
import CyclicTag.Enumeration
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated

noncomputable def certChunk1_0 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk1_1 : Array Certificate := #[
.halt 0
]
noncomputable def certChunk1_2 : Array Certificate := #[
.halt 0
]
noncomputable def pick1 : List Symbol → Certificate
  | .zero :: s => (certChunk1_0[rank s]?).getD (.halt 0)
  | .one :: s => (certChunk1_1[rank s]?).getD (.halt 0)
  | .separator :: s => (certChunk1_2[rank s]?).getD (.halt 0)
  | _ => .halt 0
end CyclicTag.Generated
