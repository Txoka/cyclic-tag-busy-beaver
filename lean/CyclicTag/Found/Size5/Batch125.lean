import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case125 : Certificate := .halt 0
noncomputable def certificates125 : Array Certificate := #[case125]
noncomputable def chunk125 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates125[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.one,.one] ++ suf))
theorem chunk125_ok : chunk125 = true := by decide +kernel
end CyclicTag.Found.Size5
