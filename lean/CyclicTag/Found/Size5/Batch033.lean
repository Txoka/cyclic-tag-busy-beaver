import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case33 : Certificate := .halt 1
noncomputable def certificates33 : Array Certificate := #[case33]
noncomputable def chunk33 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates33[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.one,.zero] ++ suf))
theorem chunk33_ok : chunk33 = true := by decide +kernel
end CyclicTag.Found.Size5
