import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data103 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant103 : VerifiedInvariant := { toInvariantData := data103, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case103 : Certificate := .direct invariant103 0
noncomputable def record103 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true]] [true,true] 6 case103 (by decide +kernel)
noncomputable def records103 : Array (Option BoundRecord) := #[(some record103)]
noncomputable def chunk103 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records103.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.zero,.one] ++ suf))
theorem chunk103_ok : chunk103 = true := by decide +kernel
end CyclicTag.Found.Size5
