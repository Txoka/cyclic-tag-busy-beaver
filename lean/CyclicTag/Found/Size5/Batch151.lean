import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data151 : InvariantData := ⟨[[true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant151 : VerifiedInvariant := { toInvariantData := data151, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case151 : Certificate := .direct invariant151 0
noncomputable def certificates151 : Array Certificate := #[case151]
noncomputable def chunk151 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates151[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.one,.separator,.one] ++ suf))
theorem chunk151_ok : chunk151 = true := by decide +kernel
end CyclicTag.Found.Size5
