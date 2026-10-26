import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case238 : Certificate := .halt 2
noncomputable def certificates238 : Array Certificate := #[case238]
noncomputable def chunk238 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates238[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.separator,.separator] ++ suf))
theorem chunk238_ok : chunk238 = true := by decide +kernel
end CyclicTag.Found.Size5
