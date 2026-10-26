import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case133 : Certificate := .halt 1
noncomputable def certificates133 : Array Certificate := #[case133]
noncomputable def chunk133 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates133[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.one,.one] ++ suf))
theorem chunk133_ok : chunk133 = true := by decide +kernel
end CyclicTag.Found.Size5
