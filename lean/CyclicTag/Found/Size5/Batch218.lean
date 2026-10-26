import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case218 : Certificate := .halt 0
noncomputable def certificates218 : Array Certificate := #[case218]
noncomputable def chunk218 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates218[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk218_ok : chunk218 = true := by decide +kernel
end CyclicTag.Found.Size5
