import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case126 : Certificate := .halt 2
noncomputable def certificates126 : Array Certificate := #[case126]
noncomputable def chunk126 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates126[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.one,.one] ++ suf))
theorem chunk126_ok : chunk126 = true := by decide +kernel
end CyclicTag.Found.Size5
