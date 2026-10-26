import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case200 : Certificate := .halt 0
noncomputable def certificates200 : Array Certificate := #[case200]
noncomputable def chunk200 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates200[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.one,.separator] ++ suf))
theorem chunk200_ok : chunk200 = true := by decide +kernel
end CyclicTag.Found.Size5
