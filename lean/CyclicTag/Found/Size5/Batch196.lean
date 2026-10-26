import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data196 : InvariantData := ⟨[[false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
noncomputable def invariant196 : VerifiedInvariant := { toInvariantData := data196, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case196 : Certificate := .direct invariant196 0
noncomputable def certificates196 : Array Certificate := #[case196]
noncomputable def chunk196 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates196[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.zero,.one,.separator] ++ suf))
theorem chunk196_ok : chunk196 = true := by decide +kernel
end CyclicTag.Found.Size5
