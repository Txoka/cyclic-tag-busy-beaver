import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case166 : Certificate := .halt 4
noncomputable def certificates166 : Array Certificate := #[case166]
noncomputable def chunk166 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates166[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.zero,.separator] ++ suf))
theorem chunk166_ok : chunk166 = true := by decide +kernel
end CyclicTag.Found.Size5
