import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case163 : Certificate := .halt 4
noncomputable def certificates163 : Array Certificate := #[case163]
noncomputable def chunk163 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates163[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk163_ok : chunk163 = true := by decide +kernel
end CyclicTag.Found.Size5
