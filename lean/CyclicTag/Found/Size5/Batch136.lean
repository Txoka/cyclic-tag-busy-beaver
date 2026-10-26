import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data136 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant136 : VerifiedInvariant := { toInvariantData := data136, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case136 : Certificate := .direct invariant136 0
noncomputable def record136 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [true,false,false] 6 case136 (by decide +kernel)
noncomputable def records136 : Array (Option BoundRecord) := #[(some record136)]
noncomputable def chunk136 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records136.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.separator,.one] ++ suf))
theorem chunk136_ok : chunk136 = true := by decide +kernel
end CyclicTag.Found.Size5
