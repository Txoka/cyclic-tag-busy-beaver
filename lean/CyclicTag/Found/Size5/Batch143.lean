import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case143 : Certificate := .halt 0
noncomputable def certificates143 : Array Certificate := #[case143]
noncomputable def chunk143 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates143[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.separator,.one] ++ suf))
theorem chunk143_ok : chunk143 = true := by decide +kernel
end CyclicTag.Found.Size5
