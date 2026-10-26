import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case157 : Certificate := .halt 3
noncomputable def certificates157 : Array Certificate := #[case157]
noncomputable def chunk157 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates157[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.separator,.one] ++ suf))
theorem chunk157_ok : chunk157 = true := by decide +kernel
end CyclicTag.Found.Size5
