import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case181 : Certificate := .halt 3
noncomputable def certificates181 : Array Certificate := #[case181]
noncomputable def chunk181 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates181[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk181_ok : chunk181 = true := by decide +kernel
end CyclicTag.Found.Size5
