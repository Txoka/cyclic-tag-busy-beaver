import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data43 : InvariantData := ⟨[[true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant43 : VerifiedInvariant := { toInvariantData := data43, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case43 : Certificate := .direct invariant43 0
noncomputable def certificates43 : Array Certificate := #[case43]
noncomputable def chunk43 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates43[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.one,.zero] ++ suf))
theorem chunk43_ok : chunk43 = true := by decide +kernel
end CyclicTag.Found.Size5
