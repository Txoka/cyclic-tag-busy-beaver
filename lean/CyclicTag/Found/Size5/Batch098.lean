import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case98 : Certificate := .halt 0
noncomputable def certificates98 : Array Certificate := #[case98]
noncomputable def chunk98 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates98[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.zero,.one] ++ suf))
theorem chunk98_ok : chunk98 = true := by decide +kernel
end CyclicTag.Found.Size5
