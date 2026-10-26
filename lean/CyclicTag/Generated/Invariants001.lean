import CyclicTag.Checker
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
def data64 : InvariantData := ⟨[[true,false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant64 : VerifiedInvariant := { toInvariantData := data64, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data65 : InvariantData := ⟨[[true,true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant65 : VerifiedInvariant := { toInvariantData := data65, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data66 : InvariantData := ⟨[[true,true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant66 : VerifiedInvariant := { toInvariantData := data66, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data67 : InvariantData := ⟨[[true,true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant67 : VerifiedInvariant := { toInvariantData := data67, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data68 : InvariantData := ⟨[[true,true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant68 : VerifiedInvariant := { toInvariantData := data68, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data69 : InvariantData := ⟨[[true,true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant69 : VerifiedInvariant := { toInvariantData := data69, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data70 : InvariantData := ⟨[[true,true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant70 : VerifiedInvariant := { toInvariantData := data70, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data71 : InvariantData := ⟨[[true,true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant71 : VerifiedInvariant := { toInvariantData := data71, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data72 : InvariantData := ⟨[[true,true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant72 : VerifiedInvariant := { toInvariantData := data72, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data73 : InvariantData := ⟨[[true],[false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant73 : VerifiedInvariant := { toInvariantData := data73, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data74 : InvariantData := ⟨[[true],[false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant74 : VerifiedInvariant := { toInvariantData := data74, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data75 : InvariantData := ⟨[[true],[false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant75 : VerifiedInvariant := { toInvariantData := data75, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data76 : InvariantData := ⟨[[true],[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant76 : VerifiedInvariant := { toInvariantData := data76, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data77 : InvariantData := ⟨[[true],[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant77 : VerifiedInvariant := { toInvariantData := data77, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data78 : InvariantData := ⟨[[true],[true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant78 : VerifiedInvariant := { toInvariantData := data78, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data79 : InvariantData := ⟨[[true],[true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant79 : VerifiedInvariant := { toInvariantData := data79, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data80 : InvariantData := ⟨[[false,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant80 : VerifiedInvariant := { toInvariantData := data80, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data81 : InvariantData := ⟨[[false,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant81 : VerifiedInvariant := { toInvariantData := data81, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data82 : InvariantData := ⟨[[false,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant82 : VerifiedInvariant := { toInvariantData := data82, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data83 : InvariantData := ⟨[[false,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant83 : VerifiedInvariant := { toInvariantData := data83, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data84 : InvariantData := ⟨[[true,false],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant84 : VerifiedInvariant := { toInvariantData := data84, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data85 : InvariantData := ⟨[[true,false],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant85 : VerifiedInvariant := { toInvariantData := data85, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data86 : InvariantData := ⟨[[true,false],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant86 : VerifiedInvariant := { toInvariantData := data86, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data87 : InvariantData := ⟨[[true,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant87 : VerifiedInvariant := { toInvariantData := data87, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data88 : InvariantData := ⟨[[true,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant88 : VerifiedInvariant := { toInvariantData := data88, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data89 : InvariantData := ⟨[[true,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant89 : VerifiedInvariant := { toInvariantData := data89, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data90 : InvariantData := ⟨[[true,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant90 : VerifiedInvariant := { toInvariantData := data90, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data91 : InvariantData := ⟨[[false,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant91 : VerifiedInvariant := { toInvariantData := data91, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data92 : InvariantData := ⟨[[false,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant92 : VerifiedInvariant := { toInvariantData := data92, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data93 : InvariantData := ⟨[[false,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant93 : VerifiedInvariant := { toInvariantData := data93, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data94 : InvariantData := ⟨[[false,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant94 : VerifiedInvariant := { toInvariantData := data94, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data95 : InvariantData := ⟨[[true,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant95 : VerifiedInvariant := { toInvariantData := data95, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data96 : InvariantData := ⟨[[true,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant96 : VerifiedInvariant := { toInvariantData := data96, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data97 : InvariantData := ⟨[[true,true,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant97 : VerifiedInvariant := { toInvariantData := data97, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data98 : InvariantData := ⟨[[true,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant98 : VerifiedInvariant := { toInvariantData := data98, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data99 : InvariantData := ⟨[[true,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant99 : VerifiedInvariant := { toInvariantData := data99, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data100 : InvariantData := ⟨[[true,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant100 : VerifiedInvariant := { toInvariantData := data100, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data101 : InvariantData := ⟨[[false,false,false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant101 : VerifiedInvariant := { toInvariantData := data101, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data102 : InvariantData := ⟨[[false,false,true,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant102 : VerifiedInvariant := { toInvariantData := data102, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data103 : InvariantData := ⟨[[false,true,false,false],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant103 : VerifiedInvariant := { toInvariantData := data103, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data104 : InvariantData := ⟨[[false,true,false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant104 : VerifiedInvariant := { toInvariantData := data104, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data105 : InvariantData := ⟨[[false,true,true,false],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant105 : VerifiedInvariant := { toInvariantData := data105, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data106 : InvariantData := ⟨[[false,true,true,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant106 : VerifiedInvariant := { toInvariantData := data106, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data107 : InvariantData := ⟨[[true,false,false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant107 : VerifiedInvariant := { toInvariantData := data107, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data108 : InvariantData := ⟨[[true,false,true,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant108 : VerifiedInvariant := { toInvariantData := data108, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data109 : InvariantData := ⟨[[true,true,false,false],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant109 : VerifiedInvariant := { toInvariantData := data109, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data110 : InvariantData := ⟨[[true,true,false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant110 : VerifiedInvariant := { toInvariantData := data110, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data111 : InvariantData := ⟨[[true,true,true,false],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant111 : VerifiedInvariant := { toInvariantData := data111, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data112 : InvariantData := ⟨[[true,true,true,true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant112 : VerifiedInvariant := { toInvariantData := data112, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data113 : InvariantData := ⟨[[],[false,true,true]],⟨#[(1,1),(0,2),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,1⟩,⟨1,1,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,0,1,1⟩,⟨2,1,0,2⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant113 : VerifiedInvariant := { toInvariantData := data113, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data114 : InvariantData := ⟨[[],[true,true,false]],⟨#[(1,1),(0,2),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,1⟩,⟨1,1,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,0,1,1⟩,⟨2,1,0,2⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant114 : VerifiedInvariant := { toInvariantData := data114, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data115 : InvariantData := ⟨[[],[true,true,true]],⟨#[(2,1),(2,3),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,1,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,0,1,2⟩,⟨2,2,1,1⟩,⟨3,1,1,3⟩,⟨3,3,1,3⟩]⟩]⟩
def invariant115 : VerifiedInvariant := { toInvariantData := data115, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data116 : InvariantData := ⟨[[false],[true,true]],⟨#[(1,1),(0,2),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,1⟩,⟨1,1,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,0,1,1⟩,⟨2,1,0,2⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant116 : VerifiedInvariant := { toInvariantData := data116, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data117 : InvariantData := ⟨[[],[true,false]],⟨#[(1,1),(0,2),(3,3),(2,2)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,1⟩,⟨1,1,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,0,1,1⟩,⟨3,1,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant117 : VerifiedInvariant := { toInvariantData := data117, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data118 : InvariantData := ⟨[[true],[true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant118 : VerifiedInvariant := { toInvariantData := data118, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data119 : InvariantData := ⟨[[true],[true,true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,0,1]⟩,#[⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨3,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩,⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant119 : VerifiedInvariant := { toInvariantData := data119, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data120 : InvariantData := ⟨[[true,true],[],[true]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1,0]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨3,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant120 : VerifiedInvariant := { toInvariantData := data120, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data121 : InvariantData := ⟨[[true,true],[true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨0,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant121 : VerifiedInvariant := { toInvariantData := data121, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data122 : InvariantData := ⟨[[false,false,true],[],[]],⟨#[(1,3),(2,2),(0,0),(4,4),(5,5),(3,3)],#[false,false,false,true,false,false],#[0,1,2]⟩,#[⟨#[⟨1,1,1,1⟩,⟨2,2,2,2⟩,⟨0,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨3,1,1,1⟩,⟨4,2,2,2⟩,⟨5,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩]⟩
def invariant122 : VerifiedInvariant := { toInvariantData := data122, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data123 : InvariantData := ⟨[[false,true,true],[],[]],⟨#[(1,3),(2,2),(0,0),(4,4),(5,5),(3,3)],#[false,false,false,true,false,false],#[0,1,2]⟩,#[⟨#[⟨1,1,1,1⟩,⟨2,2,2,2⟩,⟨0,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨3,1,1,1⟩,⟨4,2,2,2⟩,⟨5,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩]⟩
def invariant123 : VerifiedInvariant := { toInvariantData := data123, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data124 : InvariantData := ⟨[[true,false,true],[],[]],⟨#[(1,3),(2,2),(0,0),(4,4),(5,5),(3,3)],#[false,false,false,true,false,false],#[0,1,2]⟩,#[⟨#[⟨1,1,1,1⟩,⟨2,2,2,2⟩,⟨0,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨3,1,1,1⟩,⟨4,2,2,2⟩,⟨5,0,0,3⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨2,2,1,1⟩,⟨0,0,2,3⟩,⟨1,1,0,0⟩,⟨3,3,4,4⟩,⟨4,4,5,5⟩,⟨5,5,3,3⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,3,3⟩,⟨3,3,4,4⟩,⟨2,2,0,0⟩,⟨4,4,5,5⟩,⟨5,5,2,2⟩]⟩]⟩
def invariant124 : VerifiedInvariant := { toInvariantData := data124, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data125 : InvariantData := ⟨[[true,true,true],[],[]],⟨#[(3,4),(3,2),(3,0),(3,3),(3,4)],#[false,false,false,false,true],#[0,1,2]⟩,#[⟨#[⟨3,1,1,2⟩,⟨3,3,1,1⟩,⟨3,2,1,3⟩,⟨3,0,1,4⟩,⟨3,4,1,4⟩]⟩,⟨#[⟨4,1,1,2⟩,⟨3,3,1,1⟩,⟨4,2,1,3⟩,⟨4,0,1,4⟩,⟨4,4,1,4⟩]⟩,⟨#[⟨3,2,1,2⟩,⟨3,3,1,1⟩,⟨3,0,1,3⟩,⟨3,4,1,3⟩]⟩,⟨#[⟨2,2,1,2⟩,⟨3,3,1,1⟩,⟨0,0,1,3⟩,⟨4,4,1,3⟩]⟩,⟨#[⟨3,0,1,2⟩,⟨3,3,1,1⟩,⟨3,4,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨3,3,1,1⟩,⟨4,4,1,2⟩]⟩]⟩
def invariant125 : VerifiedInvariant := { toInvariantData := data125, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data126 : InvariantData := ⟨[[false,false,false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant126 : VerifiedInvariant := { toInvariantData := data126, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data127 : InvariantData := ⟨[[false,false,false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant127 : VerifiedInvariant := { toInvariantData := data127, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def batch001 : Array VerifiedInvariant := #[invariant64,invariant65,invariant66,invariant67,invariant68,invariant69,invariant70,invariant71,invariant72,invariant73,invariant74,invariant75,invariant76,invariant77,invariant78,invariant79,invariant80,invariant81,invariant82,invariant83,invariant84,invariant85,invariant86,invariant87,invariant88,invariant89,invariant90,invariant91,invariant92,invariant93,invariant94,invariant95,invariant96,invariant97,invariant98,invariant99,invariant100,invariant101,invariant102,invariant103,invariant104,invariant105,invariant106,invariant107,invariant108,invariant109,invariant110,invariant111,invariant112,invariant113,invariant114,invariant115,invariant116,invariant117,invariant118,invariant119,invariant120,invariant121,invariant122,invariant123,invariant124,invariant125,invariant126,invariant127]
end CyclicTag.Generated
