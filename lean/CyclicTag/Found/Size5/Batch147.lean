import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data147 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant147 : VerifiedInvariant := { toInvariantData := data147, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case147 : Certificate := .direct invariant147 0
noncomputable def record147 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [false,true,true] 6 case147 (by decide +kernel)
noncomputable def records147 : Array (Option BoundRecord) := #[(some record147)]
noncomputable def chunk147 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records147.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.separator,.one] ++ suf))
theorem chunk147_ok : chunk147 = true := by decide +kernel
end CyclicTag.Found.Size5
