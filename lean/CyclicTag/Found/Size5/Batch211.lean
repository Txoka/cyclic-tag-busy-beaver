import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case211 : Certificate := .halt 4
noncomputable def certificates211 : Array Certificate := #[case211]
noncomputable def chunk211 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates211[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.one,.separator] ++ suf))
theorem chunk211_ok : chunk211 = true := by decide +kernel
end CyclicTag.Found.Size5
