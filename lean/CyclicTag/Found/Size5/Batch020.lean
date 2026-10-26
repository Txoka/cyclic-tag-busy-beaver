import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case20 : Certificate := .halt 0
noncomputable def certificates20 : Array Certificate := #[case20]
noncomputable def chunk20 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates20[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk20_ok : chunk20 = true := by decide +kernel
end CyclicTag.Found.Size5
