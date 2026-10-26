import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data148 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant148 : VerifiedInvariant := { toInvariantData := data148, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case148 : Certificate := .direct invariant148 0
noncomputable def certificates148 : Array Certificate := #[case148]
noncomputable def chunk148 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates148[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.separator,.one] ++ suf))
theorem chunk148_ok : chunk148 = true := by decide +kernel
end CyclicTag.Found.Size5
