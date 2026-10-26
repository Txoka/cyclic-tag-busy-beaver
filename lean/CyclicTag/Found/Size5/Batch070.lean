import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case70 : Certificate := .halt 3
noncomputable def certificates70 : Array Certificate := #[case70]
noncomputable def chunk70 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates70[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.separator,.zero] ++ suf))
theorem chunk70_ok : chunk70 = true := by decide +kernel
end CyclicTag.Found.Size5
