import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data144 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant144 : VerifiedInvariant := { toInvariantData := data144, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case144 : Certificate := .direct invariant144 0
noncomputable def record144 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [false,false,true] 6 case144 (by decide +kernel)
noncomputable def records144 : Array (Option BoundRecord) := #[(some record144)]
noncomputable def chunk144 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records144.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.separator,.one] ++ suf))
theorem chunk144_ok : chunk144 = true := by decide +kernel
end CyclicTag.Found.Size5
