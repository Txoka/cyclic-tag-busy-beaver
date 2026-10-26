import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data46 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant46 : VerifiedInvariant := { toInvariantData := data46, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case46 : Certificate := .direct invariant46 0
noncomputable def certificates46 : Array Certificate := #[case46]
noncomputable def chunk46 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates46[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.one,.zero] ++ suf))
theorem chunk46_ok : chunk46 = true := by decide +kernel
end CyclicTag.Found.Size5
