import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case160 : Certificate := .halt 1
noncomputable def certificates160 : Array Certificate := #[case160]
noncomputable def chunk160 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates160[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.separator,.one] ++ suf))
theorem chunk160_ok : chunk160 = true := by decide +kernel
end CyclicTag.Found.Size5
