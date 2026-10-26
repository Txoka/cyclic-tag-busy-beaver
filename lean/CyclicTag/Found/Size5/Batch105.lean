import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case105 : Certificate := .halt 1
noncomputable def certificates105 : Array Certificate := #[case105]
noncomputable def chunk105 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates105[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.zero,.one] ++ suf))
theorem chunk105_ok : chunk105 = true := by decide +kernel
end CyclicTag.Found.Size5
