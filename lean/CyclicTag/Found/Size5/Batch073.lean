import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case73 : Certificate := .halt 2
noncomputable def certificates73 : Array Certificate := #[case73]
noncomputable def chunk73 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates73[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.separator,.zero] ++ suf))
theorem chunk73_ok : chunk73 = true := by decide +kernel
end CyclicTag.Found.Size5
