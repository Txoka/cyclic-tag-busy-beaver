import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case58 : Certificate := .halt 5
noncomputable def certificates58 : Array Certificate := #[case58]
noncomputable def chunk58 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates58[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.separator,.zero] ++ suf))
theorem chunk58_ok : chunk58 = true := by decide +kernel
end CyclicTag.Found.Size5
