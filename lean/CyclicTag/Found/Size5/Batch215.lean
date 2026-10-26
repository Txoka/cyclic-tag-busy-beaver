import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case215 : Certificate := .halt 0
noncomputable def certificates215 : Array Certificate := #[case215]
noncomputable def chunk215 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates215[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.separator,.one,.separator] ++ suf))
theorem chunk215_ok : chunk215 = true := by decide +kernel
end CyclicTag.Found.Size5
