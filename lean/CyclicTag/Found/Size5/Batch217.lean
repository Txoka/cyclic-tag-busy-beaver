import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case217 : Certificate := .halt 3
noncomputable def certificates217 : Array Certificate := #[case217]
noncomputable def chunk217 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates217[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk217_ok : chunk217 = true := by decide +kernel
end CyclicTag.Found.Size5
