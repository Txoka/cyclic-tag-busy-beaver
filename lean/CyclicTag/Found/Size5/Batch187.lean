import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case187 : Certificate := .halt 1
noncomputable def certificates187 : Array Certificate := #[case187]
noncomputable def chunk187 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates187[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk187_ok : chunk187 = true := by decide +kernel
end CyclicTag.Found.Size5
