import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case236 : Certificate := .halt 0
noncomputable def certificates236 : Array Certificate := #[case236]
noncomputable def chunk236 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates236[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk236_ok : chunk236 = true := by decide +kernel
end CyclicTag.Found.Size5
