import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case239 : Certificate := .halt 0
noncomputable def certificates239 : Array Certificate := #[case239]
noncomputable def chunk239 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates239[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.separator,.separator] ++ suf))
theorem chunk239_ok : chunk239 = true := by decide +kernel
end CyclicTag.Found.Size5
