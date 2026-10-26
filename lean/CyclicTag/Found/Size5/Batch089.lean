import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case89 : Certificate := .halt 0
noncomputable def certificates89 : Array Certificate := #[case89]
noncomputable def chunk89 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates89[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.zero,.one] ++ suf))
theorem chunk89_ok : chunk89 = true := by decide +kernel
end CyclicTag.Found.Size5
