import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case87 : Certificate := .halt 1
noncomputable def certificates87 : Array Certificate := #[case87]
noncomputable def chunk87 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates87[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.zero,.one] ++ suf))
theorem chunk87_ok : chunk87 = true := by decide +kernel
end CyclicTag.Found.Size5
