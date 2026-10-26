import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case199 : Certificate := .halt 4
noncomputable def certificates199 : Array Certificate := #[case199]
noncomputable def chunk199 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates199[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.one,.separator] ++ suf))
theorem chunk199_ok : chunk199 = true := by decide +kernel
end CyclicTag.Found.Size5
