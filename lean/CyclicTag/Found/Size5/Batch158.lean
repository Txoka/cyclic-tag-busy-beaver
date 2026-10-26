import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case158 : Certificate := .halt 0
noncomputable def certificates158 : Array Certificate := #[case158]
noncomputable def chunk158 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates158[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.separator,.one] ++ suf))
theorem chunk158_ok : chunk158 = true := by decide +kernel
end CyclicTag.Found.Size5
