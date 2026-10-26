import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case180 : Certificate := .halt 2
noncomputable def certificates180 : Array Certificate := #[case180]
noncomputable def chunk180 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates180[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk180_ok : chunk180 = true := by decide +kernel
end CyclicTag.Found.Size5
