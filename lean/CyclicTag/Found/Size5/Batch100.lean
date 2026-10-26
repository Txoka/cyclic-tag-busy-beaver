import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data100 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant100 : VerifiedInvariant := { toInvariantData := data100, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case100 : Certificate := .direct invariant100 0
noncomputable def record100 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true]] [true,false] 6 case100 (by decide +kernel)
noncomputable def records100 : Array (Option BoundRecord) := #[(some record100)]
noncomputable def chunk100 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records100.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.zero,.one] ++ suf))
theorem chunk100_ok : chunk100 = true := by decide +kernel
end CyclicTag.Found.Size5
