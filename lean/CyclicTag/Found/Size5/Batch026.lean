import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case26 : Certificate := .halt 0
noncomputable def certificates26 : Array Certificate := #[case26]
noncomputable def chunk26 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates26[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk26_ok : chunk26 = true := by decide +kernel
end CyclicTag.Found.Size5
