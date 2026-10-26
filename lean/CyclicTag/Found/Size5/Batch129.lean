import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data129 : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant129 : VerifiedInvariant := { toInvariantData := data129, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case129 : Certificate := .direct invariant129 0
noncomputable def certificates129 : Array Certificate := #[case129]
noncomputable def chunk129 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates129[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.one,.one] ++ suf))
theorem chunk129_ok : chunk129 = true := by decide +kernel
end CyclicTag.Found.Size5
