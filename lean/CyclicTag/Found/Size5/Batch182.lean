import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case182 : Certificate := .halt 0
noncomputable def certificates182 : Array Certificate := #[case182]
noncomputable def chunk182 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates182[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk182_ok : chunk182 = true := by decide +kernel
end CyclicTag.Found.Size5
