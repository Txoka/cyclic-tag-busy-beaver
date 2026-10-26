import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case64 : Certificate := .halt 5
noncomputable def certificates64 : Array Certificate := #[case64]
noncomputable def chunk64 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates64[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.separator,.zero] ++ suf))
theorem chunk64_ok : chunk64 = true := by decide +kernel
end CyclicTag.Found.Size5
