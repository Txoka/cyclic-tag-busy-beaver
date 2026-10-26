import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case53 : Certificate := .halt 0
noncomputable def certificates53 : Array Certificate := #[case53]
noncomputable def chunk53 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates53[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.one,.zero] ++ suf))
theorem chunk53_ok : chunk53 = true := by decide +kernel
end CyclicTag.Found.Size5
