import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case142 : Certificate := .halt 2
noncomputable def certificates142 : Array Certificate := #[case142]
noncomputable def chunk142 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates142[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.separator,.one] ++ suf))
theorem chunk142_ok : chunk142 = true := by decide +kernel
end CyclicTag.Found.Size5
