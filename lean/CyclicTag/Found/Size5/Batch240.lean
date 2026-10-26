import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case240 : Certificate := .halt 1
noncomputable def certificates240 : Array Certificate := #[case240]
noncomputable def chunk240 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates240[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk240_ok : chunk240 = true := by decide +kernel
end CyclicTag.Found.Size5
