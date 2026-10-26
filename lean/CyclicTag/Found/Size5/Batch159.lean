import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case159 : Certificate := .halt 1
noncomputable def certificates159 : Array Certificate := #[case159]
noncomputable def chunk159 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates159[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.separator,.one] ++ suf))
theorem chunk159_ok : chunk159 = true := by decide +kernel
end CyclicTag.Found.Size5
