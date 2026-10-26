import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data102 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant102 : VerifiedInvariant := { toInvariantData := data102, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case102 : Certificate := .direct invariant102 0
noncomputable def certificates102 : Array Certificate := #[case102]
noncomputable def chunk102 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates102[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.zero,.one] ++ suf))
theorem chunk102_ok : chunk102 = true := by decide +kernel
end CyclicTag.Found.Size5
