import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case206 : Certificate := .halt 0
noncomputable def certificates206 : Array Certificate := #[case206]
noncomputable def chunk206 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates206[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.one,.separator] ++ suf))
theorem chunk206_ok : chunk206 = true := by decide +kernel
end CyclicTag.Found.Size5
