import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case56 : Certificate := .halt 0
noncomputable def certificates56 : Array Certificate := #[case56]
noncomputable def chunk56 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates56[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk56_ok : chunk56 = true := by decide +kernel
end CyclicTag.Found.Size5
