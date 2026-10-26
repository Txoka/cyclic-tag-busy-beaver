import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case99 : Certificate := .halt 2
noncomputable def certificates99 : Array Certificate := #[case99]
noncomputable def chunk99 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates99[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.zero,.one] ++ suf))
theorem chunk99_ok : chunk99 = true := by decide +kernel
end CyclicTag.Found.Size5
