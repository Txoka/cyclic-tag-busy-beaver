import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case198 : Certificate := .halt 4
noncomputable def certificates198 : Array Certificate := #[case198]
noncomputable def chunk198 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates198[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.one,.separator] ++ suf))
theorem chunk198_ok : chunk198 = true := by decide +kernel
end CyclicTag.Found.Size5
