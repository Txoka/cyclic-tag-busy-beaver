import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case232 : Certificate := .halt 2
noncomputable def certificates232 : Array Certificate := #[case232]
noncomputable def chunk232 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates232[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.separator,.separator] ++ suf))
theorem chunk232_ok : chunk232 = true := by decide +kernel
end CyclicTag.Found.Size5
