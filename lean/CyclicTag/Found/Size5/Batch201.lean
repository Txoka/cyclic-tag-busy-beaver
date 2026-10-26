import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case201 : Certificate := .halt 4
noncomputable def certificates201 : Array Certificate := #[case201]
noncomputable def chunk201 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates201[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.one,.separator] ++ suf))
theorem chunk201_ok : chunk201 = true := by decide +kernel
end CyclicTag.Found.Size5
