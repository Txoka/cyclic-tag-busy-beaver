import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case154 : Certificate := .halt 2
noncomputable def certificates154 : Array Certificate := #[case154]
noncomputable def chunk154 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates154[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.separator,.one] ++ suf))
theorem chunk154_ok : chunk154 = true := by decide +kernel
end CyclicTag.Found.Size5
