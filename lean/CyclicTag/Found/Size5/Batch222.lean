import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case222 : Certificate := .halt 1
noncomputable def certificates222 : Array Certificate := #[case222]
noncomputable def chunk222 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates222[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk222_ok : chunk222 = true := by decide +kernel
end CyclicTag.Found.Size5
