import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data97 : InvariantData := ⟨[[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant97 : VerifiedInvariant := { toInvariantData := data97, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case97 : Certificate := .direct invariant97 0
noncomputable def record97 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,true]] [true] 6 case97 (by decide +kernel)
noncomputable def records97 : Array (Option BoundRecord) := #[(some record97)]
noncomputable def chunk97 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records97.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.zero,.one] ++ suf))
theorem chunk97_ok : chunk97 = true := by decide +kernel
end CyclicTag.Found.Size5
