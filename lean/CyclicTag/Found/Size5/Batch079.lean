import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case79 : Certificate := .halt 1
noncomputable def certificates79 : Array Certificate := #[case79]
noncomputable def chunk79 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates79[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk79_ok : chunk79 = true := by decide +kernel
end CyclicTag.Found.Size5
