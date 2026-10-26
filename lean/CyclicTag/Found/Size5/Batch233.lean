import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case233 : Certificate := .halt 0
noncomputable def certificates233 : Array Certificate := #[case233]
noncomputable def chunk233 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates233[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.separator,.separator] ++ suf))
theorem chunk233_ok : chunk233 = true := by decide +kernel
end CyclicTag.Found.Size5
