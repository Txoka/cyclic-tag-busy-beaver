import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case24 : Certificate := .halt 1
noncomputable def certificates24 : Array Certificate := #[case24]
noncomputable def chunk24 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates24[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk24_ok : chunk24 = true := by decide +kernel
end CyclicTag.Found.Size5
