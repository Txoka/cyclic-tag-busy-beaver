import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case202 : Certificate := .halt 4
noncomputable def certificates202 : Array Certificate := #[case202]
noncomputable def chunk202 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates202[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.one,.separator] ++ suf))
theorem chunk202_ok : chunk202 = true := by decide +kernel
end CyclicTag.Found.Size5
