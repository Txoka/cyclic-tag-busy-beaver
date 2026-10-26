import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case229 : Certificate := .halt 3
noncomputable def certificates229 : Array Certificate := #[case229]
noncomputable def chunk229 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates229[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.separator,.separator] ++ suf))
theorem chunk229_ok : chunk229 = true := by decide +kernel
end CyclicTag.Found.Size5
