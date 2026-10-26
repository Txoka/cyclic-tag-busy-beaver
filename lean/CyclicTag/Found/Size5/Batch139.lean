import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data139 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant139 : VerifiedInvariant := { toInvariantData := data139, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case139 : Certificate := .direct invariant139 0
noncomputable def record139 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [true,true,false] 6 case139 (by decide +kernel)
noncomputable def records139 : Array (Option BoundRecord) := #[(some record139)]
noncomputable def chunk139 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records139.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.separator,.one] ++ suf))
theorem chunk139_ok : chunk139 = true := by decide +kernel
end CyclicTag.Found.Size5
