import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case169 : Certificate := .halt 3
noncomputable def certificates169 : Array Certificate := #[case169]
noncomputable def chunk169 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates169[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk169_ok : chunk169 = true := by decide +kernel
end CyclicTag.Found.Size5
