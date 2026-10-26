import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case78 : Certificate := .halt 1
noncomputable def certificates78 : Array Certificate := #[case78]
noncomputable def chunk78 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates78[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk78_ok : chunk78 = true := by decide +kernel
end CyclicTag.Found.Size5
