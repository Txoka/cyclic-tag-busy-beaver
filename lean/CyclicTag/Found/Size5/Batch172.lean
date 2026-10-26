import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case172 : Certificate := .halt 4
noncomputable def certificates172 : Array Certificate := #[case172]
noncomputable def chunk172 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates172[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.zero,.separator] ++ suf))
theorem chunk172_ok : chunk172 = true := by decide +kernel
end CyclicTag.Found.Size5
