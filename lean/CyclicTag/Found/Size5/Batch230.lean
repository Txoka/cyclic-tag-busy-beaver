import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case230 : Certificate := .halt 0
noncomputable def certificates230 : Array Certificate := #[case230]
noncomputable def chunk230 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates230[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.separator,.separator] ++ suf))
theorem chunk230_ok : chunk230 = true := by decide +kernel
end CyclicTag.Found.Size5
