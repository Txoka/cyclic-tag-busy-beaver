import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case8 : Certificate := .halt 0
noncomputable def certificates8 : Array Certificate := #[case8]
noncomputable def chunk8 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates8[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.zero,.zero] ++ suf))
theorem chunk8_ok : chunk8 = true := by decide +kernel
end CyclicTag.Found.Size5
