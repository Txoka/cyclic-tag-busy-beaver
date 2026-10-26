import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case15 : Certificate := .halt 1
noncomputable def certificates15 : Array Certificate := #[case15]
noncomputable def chunk15 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates15[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.zero,.zero] ++ suf))
theorem chunk15_ok : chunk15 = true := by decide +kernel
end CyclicTag.Found.Size5
