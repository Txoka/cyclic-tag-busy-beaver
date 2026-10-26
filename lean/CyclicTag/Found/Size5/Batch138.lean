import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data138 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant138 : VerifiedInvariant := { toInvariantData := data138, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case138 : Certificate := .direct invariant138 0
noncomputable def certificates138 : Array Certificate := #[case138]
noncomputable def chunk138 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates138[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.separator,.one] ++ suf))
theorem chunk138_ok : chunk138 = true := by decide +kernel
end CyclicTag.Found.Size5
