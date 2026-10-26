import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case213 : Certificate := .halt 1
noncomputable def certificates213 : Array Certificate := #[case213]
noncomputable def chunk213 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates213[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.one,.separator] ++ suf))
theorem chunk213_ok : chunk213 = true := by decide +kernel
end CyclicTag.Found.Size5
