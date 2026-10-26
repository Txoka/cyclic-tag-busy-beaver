import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data88 : InvariantData := ⟨[[false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant88 : VerifiedInvariant := { toInvariantData := data88, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case88 : Certificate := .direct invariant88 0
noncomputable def record88 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,true]] [true] 6 case88 (by decide +kernel)
noncomputable def records88 : Array (Option BoundRecord) := #[(some record88)]
noncomputable def chunk88 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records88.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.zero,.one] ++ suf))
theorem chunk88_ok : chunk88 = true := by decide +kernel
end CyclicTag.Found.Size5
