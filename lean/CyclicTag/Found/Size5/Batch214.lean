import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case214 : Certificate := .halt 1
noncomputable def certificates214 : Array Certificate := #[case214]
noncomputable def chunk214 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates214[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.one,.separator] ++ suf))
theorem chunk214_ok : chunk214 = true := by decide +kernel
end CyclicTag.Found.Size5
