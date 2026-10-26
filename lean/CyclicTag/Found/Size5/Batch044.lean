import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case44 : Certificate := .halt 0
noncomputable def certificates44 : Array Certificate := #[case44]
noncomputable def chunk44 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates44[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.one,.zero] ++ suf))
theorem chunk44_ok : chunk44 = true := by decide +kernel
end CyclicTag.Found.Size5
