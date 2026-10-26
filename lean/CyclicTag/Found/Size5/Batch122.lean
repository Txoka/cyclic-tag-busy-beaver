import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case122 : Certificate := .halt 0
noncomputable def certificates122 : Array Certificate := #[case122]
noncomputable def chunk122 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates122[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.one,.one] ++ suf))
theorem chunk122_ok : chunk122 = true := by decide +kernel
end CyclicTag.Found.Size5
