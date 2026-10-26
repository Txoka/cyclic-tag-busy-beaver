import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case137 : Certificate := .halt 0
noncomputable def certificates137 : Array Certificate := #[case137]
noncomputable def chunk137 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates137[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.separator,.one] ++ suf))
theorem chunk137_ok : chunk137 = true := by decide +kernel
end CyclicTag.Found.Size5
