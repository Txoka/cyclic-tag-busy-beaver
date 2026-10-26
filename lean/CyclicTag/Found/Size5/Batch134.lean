import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case134 : Certificate := .halt 0
noncomputable def certificates134 : Array Certificate := #[case134]
noncomputable def chunk134 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates134[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.one,.one] ++ suf))
theorem chunk134_ok : chunk134 = true := by decide +kernel
end CyclicTag.Found.Size5
