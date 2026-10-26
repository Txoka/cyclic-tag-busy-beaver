import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data16 : InvariantData := ⟨[[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant16 : VerifiedInvariant := { toInvariantData := data16, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case16 : Certificate := .direct invariant16 0
noncomputable def certificates16 : Array Certificate := #[case16]
noncomputable def chunk16 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates16[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.zero,.zero] ++ suf))
theorem chunk16_ok : chunk16 = true := by decide +kernel
end CyclicTag.Found.Size5
