import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data144 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant144 : VerifiedInvariant := { toInvariantData := data144, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case144 : Certificate := .direct invariant144 0
noncomputable def certificates144 : Array Certificate := #[case144]
noncomputable def chunk144 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates144[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.separator,.one] ++ suf))
theorem chunk144_ok : chunk144 = true := by decide +kernel
end CyclicTag.Found.Size5
