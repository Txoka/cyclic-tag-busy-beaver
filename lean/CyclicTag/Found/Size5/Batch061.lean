import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case61 : Certificate := .halt 2
noncomputable def certificates61 : Array Certificate := #[case61]
noncomputable def chunk61 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates61[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk61_ok : chunk61 = true := by decide +kernel
end CyclicTag.Found.Size5
