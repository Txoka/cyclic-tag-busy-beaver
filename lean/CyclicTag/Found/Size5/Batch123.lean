import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case123 : Certificate := .halt 1
noncomputable def certificates123 : Array Certificate := #[case123]
noncomputable def chunk123 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates123[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.one,.one] ++ suf))
theorem chunk123_ok : chunk123 = true := by decide +kernel
end CyclicTag.Found.Size5
