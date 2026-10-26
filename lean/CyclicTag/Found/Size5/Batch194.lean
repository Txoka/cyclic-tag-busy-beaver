import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case194 : Certificate := .halt 0
noncomputable def certificates194 : Array Certificate := #[case194]
noncomputable def chunk194 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates194[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.one,.separator] ++ suf))
theorem chunk194_ok : chunk194 = true := by decide +kernel
end CyclicTag.Found.Size5
