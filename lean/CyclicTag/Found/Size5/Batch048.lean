import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data48 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant48 : VerifiedInvariant := { toInvariantData := data48, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case48 : Certificate := .direct invariant48 0
noncomputable def certificates48 : Array Certificate := #[case48]
noncomputable def chunk48 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates48[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.one,.zero] ++ suf))
theorem chunk48_ok : chunk48 = true := by decide +kernel
end CyclicTag.Found.Size5
