import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case155 : Certificate := .halt 0
noncomputable def certificates155 : Array Certificate := #[case155]
noncomputable def chunk155 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates155[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.separator,.one] ++ suf))
theorem chunk155_ok : chunk155 = true := by decide +kernel
end CyclicTag.Found.Size5
