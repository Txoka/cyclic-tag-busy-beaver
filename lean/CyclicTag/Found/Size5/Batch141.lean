import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case141 : Certificate := .halt 1
noncomputable def certificates141 : Array Certificate := #[case141]
noncomputable def chunk141 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates141[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.separator,.one] ++ suf))
theorem chunk141_ok : chunk141 = true := by decide +kernel
end CyclicTag.Found.Size5
