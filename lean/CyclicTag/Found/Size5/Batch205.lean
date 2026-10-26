import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data205 : InvariantData := ⟨[[true,true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
noncomputable def invariant205 : VerifiedInvariant := { toInvariantData := data205, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case205 : Certificate := .direct invariant205 1
noncomputable def record205 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true],[]] [true] 6 case205 (by decide +kernel)
noncomputable def records205 : Array (Option BoundRecord) := #[(some record205)]
noncomputable def chunk205 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records205.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.one,.separator] ++ suf))
theorem chunk205_ok : chunk205 = true := by decide +kernel
end CyclicTag.Found.Size5
