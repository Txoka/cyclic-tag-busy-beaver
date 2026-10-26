import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case212 : Certificate := .halt 0
noncomputable def certificates212 : Array Certificate := #[case212]
noncomputable def chunk212 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates212[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.one,.separator] ++ suf))
theorem chunk212_ok : chunk212 = true := by decide +kernel
end CyclicTag.Found.Size5
