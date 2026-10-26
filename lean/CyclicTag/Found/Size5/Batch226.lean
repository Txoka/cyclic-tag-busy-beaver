import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case226 : Certificate := .halt 3
noncomputable def certificates226 : Array Certificate := #[case226]
noncomputable def chunk226 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates226[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.separator,.separator] ++ suf))
theorem chunk226_ok : chunk226 = true := by decide +kernel
end CyclicTag.Found.Size5
