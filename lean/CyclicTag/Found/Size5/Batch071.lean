import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case71 : Certificate := .halt 0
noncomputable def certificates71 : Array Certificate := #[case71]
noncomputable def chunk71 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates71[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.separator,.zero] ++ suf))
theorem chunk71_ok : chunk71 = true := by decide +kernel
end CyclicTag.Found.Size5
