import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case63 : Certificate := .halt 4
noncomputable def certificates63 : Array Certificate := #[case63]
noncomputable def chunk63 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates63[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.separator,.zero] ++ suf))
theorem chunk63_ok : chunk63 = true := by decide +kernel
end CyclicTag.Found.Size5
