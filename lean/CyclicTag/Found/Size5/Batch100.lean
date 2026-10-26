import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data100 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant100 : VerifiedInvariant := { toInvariantData := data100, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case100 : Certificate := .direct invariant100 0
noncomputable def certificates100 : Array Certificate := #[case100]
noncomputable def chunk100 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates100[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.zero,.one] ++ suf))
theorem chunk100_ok : chunk100 = true := by decide +kernel
end CyclicTag.Found.Size5
