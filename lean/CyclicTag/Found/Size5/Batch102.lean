import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data102 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant102 : VerifiedInvariant := { toInvariantData := data102, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case102 : Certificate := .direct invariant102 0
noncomputable def record102 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true]] [false,true] 6 case102 (by decide +kernel)
noncomputable def records102 : Array (Option BoundRecord) := #[(some record102)]
noncomputable def chunk102 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records102.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.zero,.one] ++ suf))
theorem chunk102_ok : chunk102 = true := by decide +kernel
end CyclicTag.Found.Size5
