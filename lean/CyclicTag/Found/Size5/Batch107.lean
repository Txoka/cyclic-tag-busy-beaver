import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case107 : Certificate := .halt 0
noncomputable def certificates107 : Array Certificate := #[case107]
noncomputable def chunk107 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates107[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.zero,.one] ++ suf))
theorem chunk107_ok : chunk107 = true := by decide +kernel
end CyclicTag.Found.Size5
