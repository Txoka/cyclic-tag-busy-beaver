import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def data151 : InvariantData := ⟨[[true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant151 : VerifiedInvariant := { toInvariantData := data151, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
noncomputable def case151 : Certificate := .direct invariant151 0
noncomputable def record151 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[true]] [true] 6 case151 (by decide +kernel)
noncomputable def records151 : Array (Option BoundRecord) := #[(some record151)]
noncomputable def chunk151 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records151.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.separator,.one] ++ suf))
theorem chunk151_ok : chunk151 = true := by decide +kernel
end CyclicTag.Found.Size5
