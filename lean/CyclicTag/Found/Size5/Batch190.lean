import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case190 : Certificate := .halt 4
noncomputable def certificates190 : Array Certificate := #[case190]
noncomputable def chunk190 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates190[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.one,.separator] ++ suf))
theorem chunk190_ok : chunk190 = true := by decide +kernel
end CyclicTag.Found.Size5
