import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case68 : Certificate := .halt 0
noncomputable def certificates68 : Array Certificate := #[case68]
noncomputable def chunk68 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates68[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.separator,.zero] ++ suf))
theorem chunk68_ok : chunk68 = true := by decide +kernel
end CyclicTag.Found.Size5
