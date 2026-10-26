import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data97 : InvariantData := ⟨[[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant97 : VerifiedInvariant := { toInvariantData := data97, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case97 : Certificate := .direct invariant97 0
noncomputable def certificates97 : Array Certificate := #[case97]
noncomputable def chunk97 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates97[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.zero,.one] ++ suf))
theorem chunk97_ok : chunk97 = true := by decide +kernel
end CyclicTag.Found.Size5
