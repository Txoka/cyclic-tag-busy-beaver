import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case62 : Certificate := .halt 0
noncomputable def certificates62 : Array Certificate := #[case62]
noncomputable def chunk62 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates62[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk62_ok : chunk62 = true := by decide +kernel
end CyclicTag.Found.Size5
