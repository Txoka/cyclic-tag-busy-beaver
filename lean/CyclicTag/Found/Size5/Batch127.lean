import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data127 : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant127 : VerifiedInvariant := { toInvariantData := data127, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case127 : Certificate := .direct invariant127 0
noncomputable def certificates127 : Array Certificate := #[case127]
noncomputable def chunk127 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates127[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.one,.one] ++ suf))
theorem chunk127_ok : chunk127 = true := by decide +kernel
end CyclicTag.Found.Size5
