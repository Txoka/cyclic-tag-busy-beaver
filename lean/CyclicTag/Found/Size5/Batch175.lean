import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case175 : Certificate := .halt 4
noncomputable def certificates175 : Array Certificate := #[case175]
noncomputable def chunk175 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates175[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.zero,.separator] ++ suf))
theorem chunk175_ok : chunk175 = true := by decide +kernel
end CyclicTag.Found.Size5
