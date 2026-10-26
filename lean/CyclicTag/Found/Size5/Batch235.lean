import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case235 : Certificate := .halt 2
noncomputable def certificates235 : Array Certificate := #[case235]
noncomputable def chunk235 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates235[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk235_ok : chunk235 = true := by decide +kernel
end CyclicTag.Found.Size5
