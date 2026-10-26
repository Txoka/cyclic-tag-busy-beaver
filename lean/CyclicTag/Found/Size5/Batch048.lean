import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data48 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant48 : VerifiedInvariant := { toInvariantData := data48, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case48 : Certificate := .direct invariant48 0
noncomputable def record48 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false]] [false,true] 6 case48 (by decide +kernel)
noncomputable def records48 : Array (Option BoundRecord) := #[(some record48)]
noncomputable def chunk48 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records48.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.one,.zero] ++ suf))
theorem chunk48_ok : chunk48 = true := by decide +kernel
end CyclicTag.Found.Size5
