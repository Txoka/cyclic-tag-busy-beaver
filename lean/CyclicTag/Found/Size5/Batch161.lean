import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case161 : Certificate := .halt 0
noncomputable def certificates161 : Array Certificate := #[case161]
noncomputable def chunk161 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates161[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.separator,.one] ++ suf))
theorem chunk161_ok : chunk161 = true := by decide +kernel
end CyclicTag.Found.Size5
