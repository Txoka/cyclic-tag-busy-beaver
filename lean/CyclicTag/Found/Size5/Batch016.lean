import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data16 : InvariantData := ⟨[[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant16 : VerifiedInvariant := { toInvariantData := data16, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case16 : Certificate := .direct invariant16 0
noncomputable def record16 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,false]] [true] 6 case16 (by decide +kernel)
noncomputable def records16 : Array (Option BoundRecord) := #[(some record16)]
noncomputable def chunk16 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records16.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.zero,.zero] ++ suf))
theorem chunk16_ok : chunk16 = true := by decide +kernel
end CyclicTag.Found.Size5
