import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case80 : Certificate := .halt 0
noncomputable def certificates80 : Array Certificate := #[case80]
noncomputable def chunk80 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates80[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk80_ok : chunk80 = true := by decide +kernel
end CyclicTag.Found.Size5
