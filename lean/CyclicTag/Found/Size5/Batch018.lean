import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case18 : Certificate := .halt 2
noncomputable def certificates18 : Array Certificate := #[case18]
noncomputable def chunk18 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates18[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk18_ok : chunk18 = true := by decide +kernel
end CyclicTag.Found.Size5
