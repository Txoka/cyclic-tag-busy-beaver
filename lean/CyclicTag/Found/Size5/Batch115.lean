import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data115 : InvariantData := ⟨[[false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant115 : VerifiedInvariant := { toInvariantData := data115, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case115 : Certificate := .direct invariant115 0
noncomputable def record115 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,true]] [true] 6 case115 (by decide +kernel)
noncomputable def records115 : Array (Option BoundRecord) := #[(some record115)]
noncomputable def chunk115 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records115.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.one,.one] ++ suf))
theorem chunk115_ok : chunk115 = true := by decide +kernel
end CyclicTag.Found.Size5
