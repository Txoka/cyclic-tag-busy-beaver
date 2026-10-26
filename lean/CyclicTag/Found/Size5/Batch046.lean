import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data46 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant46 : VerifiedInvariant := { toInvariantData := data46, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case46 : Certificate := .direct invariant46 0
noncomputable def record46 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false]] [true,false] 6 case46 (by decide +kernel)
noncomputable def records46 : Array (Option BoundRecord) := #[(some record46)]
noncomputable def chunk46 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records46.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.one,.zero] ++ suf))
theorem chunk46_ok : chunk46 = true := by decide +kernel
end CyclicTag.Found.Size5
