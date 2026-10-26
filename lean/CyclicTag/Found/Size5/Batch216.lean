import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case216 : Certificate := .halt 3
noncomputable def certificates216 : Array Certificate := #[case216]
noncomputable def chunk216 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates216[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk216_ok : chunk216 = true := by decide +kernel
end CyclicTag.Found.Size5
