import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case51 : Certificate := .halt 1
noncomputable def certificates51 : Array Certificate := #[case51]
noncomputable def chunk51 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates51[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.one,.zero] ++ suf))
theorem chunk51_ok : chunk51 = true := by decide +kernel
end CyclicTag.Found.Size5
