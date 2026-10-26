import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case189 : Certificate := .halt 4
noncomputable def certificates189 : Array Certificate := #[case189]
noncomputable def chunk189 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates189[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.one,.separator] ++ suf))
theorem chunk189_ok : chunk189 = true := by decide +kernel
end CyclicTag.Found.Size5
