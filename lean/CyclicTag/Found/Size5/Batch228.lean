import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case228 : Certificate := .halt 3
noncomputable def certificates228 : Array Certificate := #[case228]
noncomputable def chunk228 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates228[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.separator,.separator] ++ suf))
theorem chunk228_ok : chunk228 = true := by decide +kernel
end CyclicTag.Found.Size5
