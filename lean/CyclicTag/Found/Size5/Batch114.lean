import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case114 : Certificate := .halt 1
noncomputable def certificates114 : Array Certificate := #[case114]
noncomputable def chunk114 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates114[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.one,.one] ++ suf))
theorem chunk114_ok : chunk114 = true := by decide +kernel
end CyclicTag.Found.Size5
