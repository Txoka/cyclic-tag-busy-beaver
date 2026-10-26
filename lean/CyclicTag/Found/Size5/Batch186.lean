import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case186 : Certificate := .halt 1
noncomputable def certificates186 : Array Certificate := #[case186]
noncomputable def chunk186 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates186[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk186_ok : chunk186 = true := by decide +kernel
end CyclicTag.Found.Size5
