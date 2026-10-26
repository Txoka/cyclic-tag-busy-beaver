import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case75 : Certificate := .halt 3
noncomputable def certificates75 : Array Certificate := #[case75]
noncomputable def chunk75 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates75[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.separator,.zero] ++ suf))
theorem chunk75_ok : chunk75 = true := by decide +kernel
end CyclicTag.Found.Size5
