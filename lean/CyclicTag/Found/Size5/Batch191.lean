import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case191 : Certificate := .halt 0
noncomputable def certificates191 : Array Certificate := #[case191]
noncomputable def chunk191 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates191[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.one,.separator] ++ suf))
theorem chunk191_ok : chunk191 = true := by decide +kernel
end CyclicTag.Found.Size5
