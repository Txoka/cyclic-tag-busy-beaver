import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case241 : Certificate := .halt 1
noncomputable def certificates241 : Array Certificate := #[case241]
noncomputable def chunk241 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates241[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk241_ok : chunk241 = true := by decide +kernel
end CyclicTag.Found.Size5
