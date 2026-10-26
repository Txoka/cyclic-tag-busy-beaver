import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case178 : Certificate := .halt 3
noncomputable def certificates178 : Array Certificate := #[case178]
noncomputable def chunk178 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates178[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.zero,.separator] ++ suf))
theorem chunk178_ok : chunk178 = true := by decide +kernel
end CyclicTag.Found.Size5
