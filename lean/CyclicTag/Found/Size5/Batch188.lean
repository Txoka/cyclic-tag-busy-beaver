import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case188 : Certificate := .halt 0
noncomputable def certificates188 : Array Certificate := #[case188]
noncomputable def chunk188 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates188[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk188_ok : chunk188 = true := by decide +kernel
end CyclicTag.Found.Size5
