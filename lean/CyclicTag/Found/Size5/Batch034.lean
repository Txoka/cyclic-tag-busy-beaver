import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data34 : InvariantData := ⟨[[false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant34 : VerifiedInvariant := { toInvariantData := data34, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case34 : Certificate := .direct invariant34 0
noncomputable def record34 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,false]] [true] 6 case34 (by decide +kernel)
noncomputable def records34 : Array (Option BoundRecord) := #[(some record34)]
noncomputable def chunk34 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records34.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.one,.zero] ++ suf))
theorem chunk34_ok : chunk34 = true := by decide +kernel
end CyclicTag.Found.Size5
