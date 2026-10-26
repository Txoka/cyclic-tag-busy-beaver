import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case131 : Certificate := .halt 0
noncomputable def certificates131 : Array Certificate := #[case131]
noncomputable def chunk131 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates131[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.one,.one] ++ suf))
theorem chunk131_ok : chunk131 = true := by decide +kernel
end CyclicTag.Found.Size5
