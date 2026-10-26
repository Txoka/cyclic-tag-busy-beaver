import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data124 : InvariantData := ⟨[[true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant124 : VerifiedInvariant := { toInvariantData := data124, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case124 : Certificate := .direct invariant124 0
noncomputable def record124 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,true]] [true] 6 case124 (by decide +kernel)
noncomputable def records124 : Array (Option BoundRecord) := #[(some record124)]
noncomputable def chunk124 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records124.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.one,.one] ++ suf))
theorem chunk124_ok : chunk124 = true := by decide +kernel
end CyclicTag.Found.Size5
