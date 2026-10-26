import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data103 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant103 : VerifiedInvariant := { toInvariantData := data103, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case103 : Certificate := .direct invariant103 0
noncomputable def certificates103 : Array Certificate := #[case103]
noncomputable def chunk103 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates103[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.zero,.one] ++ suf))
theorem chunk103_ok : chunk103 = true := by decide +kernel
end CyclicTag.Found.Size5
