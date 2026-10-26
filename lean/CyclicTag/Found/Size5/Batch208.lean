import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case208 : Certificate := .halt 4
noncomputable def certificates208 : Array Certificate := #[case208]
noncomputable def chunk208 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates208[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.one,.separator] ++ suf))
theorem chunk208_ok : chunk208 = true := by decide +kernel
end CyclicTag.Found.Size5
