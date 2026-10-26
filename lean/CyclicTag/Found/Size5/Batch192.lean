import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case192 : Certificate := .halt 4
noncomputable def certificates192 : Array Certificate := #[case192]
noncomputable def chunk192 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates192[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.one,.separator] ++ suf))
theorem chunk192_ok : chunk192 = true := by decide +kernel
end CyclicTag.Found.Size5
