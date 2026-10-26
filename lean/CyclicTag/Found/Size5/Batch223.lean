import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case223 : Certificate := .halt 2
noncomputable def certificates223 : Array Certificate := #[case223]
noncomputable def chunk223 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates223[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk223_ok : chunk223 = true := by decide +kernel
end CyclicTag.Found.Size5
