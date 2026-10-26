import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data130 : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant130 : VerifiedInvariant := { toInvariantData := data130, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case130 : Certificate := .direct invariant130 0
noncomputable def record130 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true]] [true,true] 6 case130 (by decide +kernel)
noncomputable def records130 : Array (Option BoundRecord) := #[(some record130)]
noncomputable def chunk130 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records130.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.one,.one] ++ suf))
theorem chunk130_ok : chunk130 = true := by decide +kernel
end CyclicTag.Found.Size5
