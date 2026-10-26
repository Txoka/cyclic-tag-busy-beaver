import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case171 : Certificate := .halt 4
noncomputable def certificates171 : Array Certificate := #[case171]
noncomputable def chunk171 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates171[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.zero,.separator] ++ suf))
theorem chunk171_ok : chunk171 = true := by decide +kernel
end CyclicTag.Found.Size5
