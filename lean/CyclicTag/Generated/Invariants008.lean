import CyclicTag.Checker
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
def data512 : InvariantData := ⟨[[true],[true,true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant512 : VerifiedInvariant := { toInvariantData := data512, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data513 : InvariantData := ⟨[[true],[true,true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant513 : VerifiedInvariant := { toInvariantData := data513, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data514 : InvariantData := ⟨[[false,true],[false,false,false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant514 : VerifiedInvariant := { toInvariantData := data514, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data515 : InvariantData := ⟨[[false,true],[false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant515 : VerifiedInvariant := { toInvariantData := data515, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data516 : InvariantData := ⟨[[false,true],[false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant516 : VerifiedInvariant := { toInvariantData := data516, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data517 : InvariantData := ⟨[[false,true],[false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant517 : VerifiedInvariant := { toInvariantData := data517, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data518 : InvariantData := ⟨[[false,true],[false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant518 : VerifiedInvariant := { toInvariantData := data518, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data519 : InvariantData := ⟨[[false,true],[false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant519 : VerifiedInvariant := { toInvariantData := data519, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data520 : InvariantData := ⟨[[false,true],[false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant520 : VerifiedInvariant := { toInvariantData := data520, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data521 : InvariantData := ⟨[[false,true],[false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant521 : VerifiedInvariant := { toInvariantData := data521, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data522 : InvariantData := ⟨[[false,true],[true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant522 : VerifiedInvariant := { toInvariantData := data522, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data523 : InvariantData := ⟨[[false,true],[true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant523 : VerifiedInvariant := { toInvariantData := data523, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data524 : InvariantData := ⟨[[false,true],[true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant524 : VerifiedInvariant := { toInvariantData := data524, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data525 : InvariantData := ⟨[[false,true],[true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant525 : VerifiedInvariant := { toInvariantData := data525, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data526 : InvariantData := ⟨[[false,true],[true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant526 : VerifiedInvariant := { toInvariantData := data526, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data527 : InvariantData := ⟨[[false,true],[true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant527 : VerifiedInvariant := { toInvariantData := data527, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data528 : InvariantData := ⟨[[false,true],[true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant528 : VerifiedInvariant := { toInvariantData := data528, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data529 : InvariantData := ⟨[[false,true],[true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant529 : VerifiedInvariant := { toInvariantData := data529, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data530 : InvariantData := ⟨[[true,false],[false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant530 : VerifiedInvariant := { toInvariantData := data530, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data531 : InvariantData := ⟨[[true,false],[false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant531 : VerifiedInvariant := { toInvariantData := data531, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data532 : InvariantData := ⟨[[true,false],[false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant532 : VerifiedInvariant := { toInvariantData := data532, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data533 : InvariantData := ⟨[[true,false],[false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant533 : VerifiedInvariant := { toInvariantData := data533, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data534 : InvariantData := ⟨[[true,false],[false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant534 : VerifiedInvariant := { toInvariantData := data534, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data535 : InvariantData := ⟨[[true,false],[false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant535 : VerifiedInvariant := { toInvariantData := data535, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data536 : InvariantData := ⟨[[true,false],[false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant536 : VerifiedInvariant := { toInvariantData := data536, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data537 : InvariantData := ⟨[[true,false],[true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant537 : VerifiedInvariant := { toInvariantData := data537, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data538 : InvariantData := ⟨[[true,false],[true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant538 : VerifiedInvariant := { toInvariantData := data538, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data539 : InvariantData := ⟨[[true,false],[true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant539 : VerifiedInvariant := { toInvariantData := data539, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data540 : InvariantData := ⟨[[true,false],[true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant540 : VerifiedInvariant := { toInvariantData := data540, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data541 : InvariantData := ⟨[[true,false],[true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant541 : VerifiedInvariant := { toInvariantData := data541, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data542 : InvariantData := ⟨[[true,false],[true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant542 : VerifiedInvariant := { toInvariantData := data542, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data543 : InvariantData := ⟨[[true,false],[true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant543 : VerifiedInvariant := { toInvariantData := data543, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data544 : InvariantData := ⟨[[true,false],[true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant544 : VerifiedInvariant := { toInvariantData := data544, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data545 : InvariantData := ⟨[[true,true],[false,false,false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant545 : VerifiedInvariant := { toInvariantData := data545, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data546 : InvariantData := ⟨[[true,true],[false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant546 : VerifiedInvariant := { toInvariantData := data546, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data547 : InvariantData := ⟨[[true,true],[false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant547 : VerifiedInvariant := { toInvariantData := data547, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data548 : InvariantData := ⟨[[true,true],[false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant548 : VerifiedInvariant := { toInvariantData := data548, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data549 : InvariantData := ⟨[[true,true],[false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant549 : VerifiedInvariant := { toInvariantData := data549, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data550 : InvariantData := ⟨[[true,true],[false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant550 : VerifiedInvariant := { toInvariantData := data550, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data551 : InvariantData := ⟨[[true,true],[false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant551 : VerifiedInvariant := { toInvariantData := data551, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data552 : InvariantData := ⟨[[true,true],[false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant552 : VerifiedInvariant := { toInvariantData := data552, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data553 : InvariantData := ⟨[[true,true],[true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant553 : VerifiedInvariant := { toInvariantData := data553, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data554 : InvariantData := ⟨[[true,true],[true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant554 : VerifiedInvariant := { toInvariantData := data554, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data555 : InvariantData := ⟨[[true,true],[true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant555 : VerifiedInvariant := { toInvariantData := data555, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data556 : InvariantData := ⟨[[true,true],[true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant556 : VerifiedInvariant := { toInvariantData := data556, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data557 : InvariantData := ⟨[[true,true],[true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant557 : VerifiedInvariant := { toInvariantData := data557, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data558 : InvariantData := ⟨[[true,true],[true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant558 : VerifiedInvariant := { toInvariantData := data558, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data559 : InvariantData := ⟨[[true,true],[true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant559 : VerifiedInvariant := { toInvariantData := data559, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data560 : InvariantData := ⟨[[true,true],[true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant560 : VerifiedInvariant := { toInvariantData := data560, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data561 : InvariantData := ⟨[[false,false,true],[false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant561 : VerifiedInvariant := { toInvariantData := data561, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data562 : InvariantData := ⟨[[false,false,true],[false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant562 : VerifiedInvariant := { toInvariantData := data562, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data563 : InvariantData := ⟨[[false,false,true],[false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant563 : VerifiedInvariant := { toInvariantData := data563, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data564 : InvariantData := ⟨[[false,false,true],[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant564 : VerifiedInvariant := { toInvariantData := data564, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data565 : InvariantData := ⟨[[false,false,true],[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant565 : VerifiedInvariant := { toInvariantData := data565, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data566 : InvariantData := ⟨[[false,false,true],[true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant566 : VerifiedInvariant := { toInvariantData := data566, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data567 : InvariantData := ⟨[[false,false,true],[true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant567 : VerifiedInvariant := { toInvariantData := data567, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data568 : InvariantData := ⟨[[false,true,false],[false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant568 : VerifiedInvariant := { toInvariantData := data568, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data569 : InvariantData := ⟨[[false,true,false],[false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant569 : VerifiedInvariant := { toInvariantData := data569, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data570 : InvariantData := ⟨[[false,true,false],[false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant570 : VerifiedInvariant := { toInvariantData := data570, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data571 : InvariantData := ⟨[[false,true,false],[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant571 : VerifiedInvariant := { toInvariantData := data571, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data572 : InvariantData := ⟨[[false,true,false],[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant572 : VerifiedInvariant := { toInvariantData := data572, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data573 : InvariantData := ⟨[[false,true,false],[true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant573 : VerifiedInvariant := { toInvariantData := data573, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data574 : InvariantData := ⟨[[false,true,false],[true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant574 : VerifiedInvariant := { toInvariantData := data574, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data575 : InvariantData := ⟨[[false,true,true],[false,false,false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant575 : VerifiedInvariant := { toInvariantData := data575, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def batch008 : Array VerifiedInvariant := #[invariant512,invariant513,invariant514,invariant515,invariant516,invariant517,invariant518,invariant519,invariant520,invariant521,invariant522,invariant523,invariant524,invariant525,invariant526,invariant527,invariant528,invariant529,invariant530,invariant531,invariant532,invariant533,invariant534,invariant535,invariant536,invariant537,invariant538,invariant539,invariant540,invariant541,invariant542,invariant543,invariant544,invariant545,invariant546,invariant547,invariant548,invariant549,invariant550,invariant551,invariant552,invariant553,invariant554,invariant555,invariant556,invariant557,invariant558,invariant559,invariant560,invariant561,invariant562,invariant563,invariant564,invariant565,invariant566,invariant567,invariant568,invariant569,invariant570,invariant571,invariant572,invariant573,invariant574,invariant575]
end CyclicTag.Generated
