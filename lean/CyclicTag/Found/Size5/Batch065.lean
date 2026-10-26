import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case65 : Certificate := .halt 0
noncomputable def certificates65 : Array Certificate := #[case65]
noncomputable def chunk65 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates65[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.separator,.zero] ++ suf))
theorem chunk65_ok : chunk65 = true := by decide +kernel
end CyclicTag.Found.Size5
