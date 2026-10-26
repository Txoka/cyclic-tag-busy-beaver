import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data145 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant145 : VerifiedInvariant := { toInvariantData := data145, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case145 : Certificate := .direct invariant145 0
noncomputable def record145 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [true,false,true] 6 case145 (by decide +kernel)
noncomputable def records145 : Array (Option BoundRecord) := #[(some record145)]
noncomputable def chunk145 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records145.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.separator,.one] ++ suf))
theorem chunk145_ok : chunk145 = true := by decide +kernel
end CyclicTag.Found.Size5
