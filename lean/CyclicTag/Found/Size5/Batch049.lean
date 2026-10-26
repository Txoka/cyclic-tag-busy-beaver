import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data49 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant49 : VerifiedInvariant := { toInvariantData := data49, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case49 : Certificate := .direct invariant49 0
noncomputable def certificates49 : Array Certificate := #[case49]
noncomputable def chunk49 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates49[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.one,.zero] ++ suf))
theorem chunk49_ok : chunk49 = true := by decide +kernel
end CyclicTag.Found.Size5
