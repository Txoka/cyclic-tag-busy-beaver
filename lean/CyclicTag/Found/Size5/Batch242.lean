import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case242 : Certificate := .halt 0
noncomputable def certificates242 : Array Certificate := #[case242]
noncomputable def chunk242 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates242[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk242_ok : chunk242 = true := by decide +kernel
end CyclicTag.Found.Size5
