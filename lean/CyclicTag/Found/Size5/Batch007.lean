import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case7 : Certificate := .halt 4
noncomputable def certificates7 : Array Certificate := #[case7]
noncomputable def chunk7 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates7[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.zero,.zero] ++ suf))
theorem chunk7_ok : chunk7 = true := by decide +kernel
end CyclicTag.Found.Size5
