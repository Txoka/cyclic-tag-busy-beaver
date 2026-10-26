import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case225 : Certificate := .halt 3
noncomputable def certificates225 : Array Certificate := #[case225]
noncomputable def chunk225 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates225[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.separator,.separator] ++ suf))
theorem chunk225_ok : chunk225 = true := by decide +kernel
end CyclicTag.Found.Size5
