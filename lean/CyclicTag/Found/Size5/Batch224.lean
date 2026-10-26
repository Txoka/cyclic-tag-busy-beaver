import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case224 : Certificate := .halt 0
noncomputable def certificates224 : Array Certificate := #[case224]
noncomputable def chunk224 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates224[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk224_ok : chunk224 = true := by decide +kernel
end CyclicTag.Found.Size5
