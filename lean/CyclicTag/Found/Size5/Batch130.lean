import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data130 : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant130 : VerifiedInvariant := { toInvariantData := data130, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case130 : Certificate := .direct invariant130 0
noncomputable def certificates130 : Array Certificate := #[case130]
noncomputable def chunk130 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates130[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.one,.one] ++ suf))
theorem chunk130_ok : chunk130 = true := by decide +kernel
end CyclicTag.Found.Size5
