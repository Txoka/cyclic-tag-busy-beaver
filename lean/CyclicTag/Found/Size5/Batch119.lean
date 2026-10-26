import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case119 : Certificate := .halt 0
noncomputable def certificates119 : Array Certificate := #[case119]
noncomputable def chunk119 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates119[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.one,.one] ++ suf))
theorem chunk119_ok : chunk119 = true := by decide +kernel
end CyclicTag.Found.Size5
