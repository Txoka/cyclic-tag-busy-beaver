import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case21 : Certificate := .halt 4
noncomputable def certificates21 : Array Certificate := #[case21]
noncomputable def chunk21 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates21[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.zero,.zero] ++ suf))
theorem chunk21_ok : chunk21 = true := by decide +kernel
end CyclicTag.Found.Size5
