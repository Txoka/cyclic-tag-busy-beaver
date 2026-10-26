import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case60 : Certificate := .halt 1
noncomputable def certificates60 : Array Certificate := #[case60]
noncomputable def chunk60 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates60[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk60_ok : chunk60 = true := by decide +kernel
end CyclicTag.Found.Size5
