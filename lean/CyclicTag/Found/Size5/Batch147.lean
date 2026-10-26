import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data147 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant147 : VerifiedInvariant := { toInvariantData := data147, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case147 : Certificate := .direct invariant147 0
noncomputable def certificates147 : Array Certificate := #[case147]
noncomputable def chunk147 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates147[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.separator,.one] ++ suf))
theorem chunk147_ok : chunk147 = true := by decide +kernel
end CyclicTag.Found.Size5
