import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data139 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant139 : VerifiedInvariant := { toInvariantData := data139, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case139 : Certificate := .direct invariant139 0
noncomputable def certificates139 : Array Certificate := #[case139]
noncomputable def chunk139 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates139[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.separator,.one] ++ suf))
theorem chunk139_ok : chunk139 = true := by decide +kernel
end CyclicTag.Found.Size5
