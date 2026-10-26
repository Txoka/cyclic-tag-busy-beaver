import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data148 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant148 : VerifiedInvariant := { toInvariantData := data148, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case148 : Certificate := .direct invariant148 0
noncomputable def record148 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [true,true,true] 6 case148 (by decide +kernel)
noncomputable def records148 : Array (Option BoundRecord) := #[(some record148)]
noncomputable def chunk148 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records148.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.separator,.one] ++ suf))
theorem chunk148_ok : chunk148 = true := by decide +kernel
end CyclicTag.Found.Size5
