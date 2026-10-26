import CyclicTag.Checker
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
def data640 : InvariantData := ⟨[[true,false,false,false],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant640 : VerifiedInvariant := { toInvariantData := data640, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data641 : InvariantData := ⟨[[true,false,false,false],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant641 : VerifiedInvariant := { toInvariantData := data641, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data642 : InvariantData := ⟨[[true,false,false,false],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant642 : VerifiedInvariant := { toInvariantData := data642, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data643 : InvariantData := ⟨[[true,false,false,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant643 : VerifiedInvariant := { toInvariantData := data643, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data644 : InvariantData := ⟨[[true,false,false,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant644 : VerifiedInvariant := { toInvariantData := data644, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data645 : InvariantData := ⟨[[true,false,false,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant645 : VerifiedInvariant := { toInvariantData := data645, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data646 : InvariantData := ⟨[[true,false,false,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant646 : VerifiedInvariant := { toInvariantData := data646, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data647 : InvariantData := ⟨[[true,false,true,false],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant647 : VerifiedInvariant := { toInvariantData := data647, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data648 : InvariantData := ⟨[[true,false,true,false],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant648 : VerifiedInvariant := { toInvariantData := data648, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data649 : InvariantData := ⟨[[true,false,true,false],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant649 : VerifiedInvariant := { toInvariantData := data649, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data650 : InvariantData := ⟨[[true,false,true,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant650 : VerifiedInvariant := { toInvariantData := data650, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data651 : InvariantData := ⟨[[true,false,true,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant651 : VerifiedInvariant := { toInvariantData := data651, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data652 : InvariantData := ⟨[[true,false,true,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant652 : VerifiedInvariant := { toInvariantData := data652, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data653 : InvariantData := ⟨[[true,false,true,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant653 : VerifiedInvariant := { toInvariantData := data653, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data654 : InvariantData := ⟨[[true,true,false,false],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant654 : VerifiedInvariant := { toInvariantData := data654, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data655 : InvariantData := ⟨[[true,true,false,false],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant655 : VerifiedInvariant := { toInvariantData := data655, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data656 : InvariantData := ⟨[[true,true,false,false],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant656 : VerifiedInvariant := { toInvariantData := data656, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data657 : InvariantData := ⟨[[true,true,false,false],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant657 : VerifiedInvariant := { toInvariantData := data657, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data658 : InvariantData := ⟨[[true,true,false,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant658 : VerifiedInvariant := { toInvariantData := data658, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data659 : InvariantData := ⟨[[true,true,false,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant659 : VerifiedInvariant := { toInvariantData := data659, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data660 : InvariantData := ⟨[[true,true,false,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant660 : VerifiedInvariant := { toInvariantData := data660, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data661 : InvariantData := ⟨[[true,true,false,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant661 : VerifiedInvariant := { toInvariantData := data661, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data662 : InvariantData := ⟨[[true,true,true,false],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant662 : VerifiedInvariant := { toInvariantData := data662, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data663 : InvariantData := ⟨[[true,true,true,false],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant663 : VerifiedInvariant := { toInvariantData := data663, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data664 : InvariantData := ⟨[[true,true,true,false],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant664 : VerifiedInvariant := { toInvariantData := data664, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data665 : InvariantData := ⟨[[true,true,true,false],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant665 : VerifiedInvariant := { toInvariantData := data665, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data666 : InvariantData := ⟨[[true,true,true,true],[false,false]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant666 : VerifiedInvariant := { toInvariantData := data666, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data667 : InvariantData := ⟨[[true,true,true,true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant667 : VerifiedInvariant := { toInvariantData := data667, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data668 : InvariantData := ⟨[[true,true,true,true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant668 : VerifiedInvariant := { toInvariantData := data668, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data669 : InvariantData := ⟨[[true,true,true,true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant669 : VerifiedInvariant := { toInvariantData := data669, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data670 : InvariantData := ⟨[[false,false,false,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant670 : VerifiedInvariant := { toInvariantData := data670, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data671 : InvariantData := ⟨[[false,false,false,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant671 : VerifiedInvariant := { toInvariantData := data671, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data672 : InvariantData := ⟨[[false,false,false,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant672 : VerifiedInvariant := { toInvariantData := data672, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data673 : InvariantData := ⟨[[false,false,false,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant673 : VerifiedInvariant := { toInvariantData := data673, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data674 : InvariantData := ⟨[[false,false,true,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant674 : VerifiedInvariant := { toInvariantData := data674, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data675 : InvariantData := ⟨[[false,false,true,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant675 : VerifiedInvariant := { toInvariantData := data675, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data676 : InvariantData := ⟨[[false,false,true,true,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant676 : VerifiedInvariant := { toInvariantData := data676, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data677 : InvariantData := ⟨[[false,false,true,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant677 : VerifiedInvariant := { toInvariantData := data677, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data678 : InvariantData := ⟨[[false,false,true,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant678 : VerifiedInvariant := { toInvariantData := data678, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data679 : InvariantData := ⟨[[false,false,true,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant679 : VerifiedInvariant := { toInvariantData := data679, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data680 : InvariantData := ⟨[[false,true,false,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant680 : VerifiedInvariant := { toInvariantData := data680, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data681 : InvariantData := ⟨[[false,true,false,false,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant681 : VerifiedInvariant := { toInvariantData := data681, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data682 : InvariantData := ⟨[[false,true,false,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant682 : VerifiedInvariant := { toInvariantData := data682, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data683 : InvariantData := ⟨[[false,true,false,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant683 : VerifiedInvariant := { toInvariantData := data683, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data684 : InvariantData := ⟨[[false,true,false,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant684 : VerifiedInvariant := { toInvariantData := data684, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data685 : InvariantData := ⟨[[false,true,false,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant685 : VerifiedInvariant := { toInvariantData := data685, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data686 : InvariantData := ⟨[[false,true,true,false,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant686 : VerifiedInvariant := { toInvariantData := data686, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data687 : InvariantData := ⟨[[false,true,true,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant687 : VerifiedInvariant := { toInvariantData := data687, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data688 : InvariantData := ⟨[[false,true,true,false,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant688 : VerifiedInvariant := { toInvariantData := data688, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data689 : InvariantData := ⟨[[false,true,true,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant689 : VerifiedInvariant := { toInvariantData := data689, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data690 : InvariantData := ⟨[[false,true,true,true,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant690 : VerifiedInvariant := { toInvariantData := data690, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data691 : InvariantData := ⟨[[false,true,true,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant691 : VerifiedInvariant := { toInvariantData := data691, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data692 : InvariantData := ⟨[[false,true,true,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant692 : VerifiedInvariant := { toInvariantData := data692, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data693 : InvariantData := ⟨[[false,true,true,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant693 : VerifiedInvariant := { toInvariantData := data693, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data694 : InvariantData := ⟨[[true,false,false,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant694 : VerifiedInvariant := { toInvariantData := data694, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data695 : InvariantData := ⟨[[true,false,false,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant695 : VerifiedInvariant := { toInvariantData := data695, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data696 : InvariantData := ⟨[[true,false,false,true,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant696 : VerifiedInvariant := { toInvariantData := data696, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data697 : InvariantData := ⟨[[true,false,false,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant697 : VerifiedInvariant := { toInvariantData := data697, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data698 : InvariantData := ⟨[[true,false,false,true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant698 : VerifiedInvariant := { toInvariantData := data698, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data699 : InvariantData := ⟨[[true,false,false,true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant699 : VerifiedInvariant := { toInvariantData := data699, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data700 : InvariantData := ⟨[[true,false,true,false,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant700 : VerifiedInvariant := { toInvariantData := data700, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data701 : InvariantData := ⟨[[true,false,true,false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant701 : VerifiedInvariant := { toInvariantData := data701, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data702 : InvariantData := ⟨[[true,false,true,true,false],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant702 : VerifiedInvariant := { toInvariantData := data702, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data703 : InvariantData := ⟨[[true,false,true,true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant703 : VerifiedInvariant := { toInvariantData := data703, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def batch010 : Array VerifiedInvariant := #[invariant640,invariant641,invariant642,invariant643,invariant644,invariant645,invariant646,invariant647,invariant648,invariant649,invariant650,invariant651,invariant652,invariant653,invariant654,invariant655,invariant656,invariant657,invariant658,invariant659,invariant660,invariant661,invariant662,invariant663,invariant664,invariant665,invariant666,invariant667,invariant668,invariant669,invariant670,invariant671,invariant672,invariant673,invariant674,invariant675,invariant676,invariant677,invariant678,invariant679,invariant680,invariant681,invariant682,invariant683,invariant684,invariant685,invariant686,invariant687,invariant688,invariant689,invariant690,invariant691,invariant692,invariant693,invariant694,invariant695,invariant696,invariant697,invariant698,invariant699,invariant700,invariant701,invariant702,invariant703]
end CyclicTag.Generated
