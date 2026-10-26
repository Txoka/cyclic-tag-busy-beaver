import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case83 : Certificate := .halt 0
noncomputable def certificates83 : Array Certificate := #[case83]
noncomputable def chunk83 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates83[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.zero,.one] ++ suf))
theorem chunk83_ok : chunk83 = true := by decide +kernel
end CyclicTag.Found.Size5
