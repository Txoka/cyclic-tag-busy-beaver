import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case203 : Certificate := .halt 0
noncomputable def certificates203 : Array Certificate := #[case203]
noncomputable def chunk203 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates203[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.one,.separator] ++ suf))
theorem chunk203_ok : chunk203 = true := by decide +kernel
end CyclicTag.Found.Size5
