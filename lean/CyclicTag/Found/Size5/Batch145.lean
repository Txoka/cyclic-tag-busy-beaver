import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data145 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant145 : VerifiedInvariant := { toInvariantData := data145, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case145 : Certificate := .direct invariant145 0
noncomputable def certificates145 : Array Certificate := #[case145]
noncomputable def chunk145 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates145[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.separator,.one] ++ suf))
theorem chunk145_ok : chunk145 = true := by decide +kernel
end CyclicTag.Found.Size5
