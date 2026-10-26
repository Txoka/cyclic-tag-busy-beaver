import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case76 : Certificate := .halt 3
noncomputable def certificates76 : Array Certificate := #[case76]
noncomputable def chunk76 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates76[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.separator,.zero] ++ suf))
theorem chunk76_ok : chunk76 = true := by decide +kernel
end CyclicTag.Found.Size5
