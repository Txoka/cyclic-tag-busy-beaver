import CyclicTag.Checker
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
def data0 : InvariantData := ⟨[[true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant0 : VerifiedInvariant := { toInvariantData := data0, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data1 : InvariantData := ⟨[[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant1 : VerifiedInvariant := { toInvariantData := data1, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data2 : InvariantData := ⟨[[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant2 : VerifiedInvariant := { toInvariantData := data2, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data3 : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant3 : VerifiedInvariant := { toInvariantData := data3, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data4 : InvariantData := ⟨[[false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant4 : VerifiedInvariant := { toInvariantData := data4, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data5 : InvariantData := ⟨[[false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant5 : VerifiedInvariant := { toInvariantData := data5, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data6 : InvariantData := ⟨[[false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant6 : VerifiedInvariant := { toInvariantData := data6, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data7 : InvariantData := ⟨[[true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant7 : VerifiedInvariant := { toInvariantData := data7, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data8 : InvariantData := ⟨[[true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant8 : VerifiedInvariant := { toInvariantData := data8, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data9 : InvariantData := ⟨[[true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant9 : VerifiedInvariant := { toInvariantData := data9, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data10 : InvariantData := ⟨[[true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant10 : VerifiedInvariant := { toInvariantData := data10, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data11 : InvariantData := ⟨[[true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant11 : VerifiedInvariant := { toInvariantData := data11, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data12 : InvariantData := ⟨[[false,true],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant12 : VerifiedInvariant := { toInvariantData := data12, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data13 : InvariantData := ⟨[[true,true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant13 : VerifiedInvariant := { toInvariantData := data13, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data14 : InvariantData := ⟨[[false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant14 : VerifiedInvariant := { toInvariantData := data14, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data15 : InvariantData := ⟨[[false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant15 : VerifiedInvariant := { toInvariantData := data15, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data16 : InvariantData := ⟨[[false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant16 : VerifiedInvariant := { toInvariantData := data16, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data17 : InvariantData := ⟨[[false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant17 : VerifiedInvariant := { toInvariantData := data17, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data18 : InvariantData := ⟨[[false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant18 : VerifiedInvariant := { toInvariantData := data18, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data19 : InvariantData := ⟨[[false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant19 : VerifiedInvariant := { toInvariantData := data19, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data20 : InvariantData := ⟨[[false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant20 : VerifiedInvariant := { toInvariantData := data20, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data21 : InvariantData := ⟨[[true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant21 : VerifiedInvariant := { toInvariantData := data21, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data22 : InvariantData := ⟨[[true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant22 : VerifiedInvariant := { toInvariantData := data22, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data23 : InvariantData := ⟨[[true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant23 : VerifiedInvariant := { toInvariantData := data23, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data24 : InvariantData := ⟨[[true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant24 : VerifiedInvariant := { toInvariantData := data24, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data25 : InvariantData := ⟨[[true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant25 : VerifiedInvariant := { toInvariantData := data25, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data26 : InvariantData := ⟨[[true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant26 : VerifiedInvariant := { toInvariantData := data26, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data27 : InvariantData := ⟨[[true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant27 : VerifiedInvariant := { toInvariantData := data27, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data28 : InvariantData := ⟨[[true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant28 : VerifiedInvariant := { toInvariantData := data28, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data29 : InvariantData := ⟨[[true],[false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant29 : VerifiedInvariant := { toInvariantData := data29, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data30 : InvariantData := ⟨[[true],[true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant30 : VerifiedInvariant := { toInvariantData := data30, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data31 : InvariantData := ⟨[[true],[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant31 : VerifiedInvariant := { toInvariantData := data31, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data32 : InvariantData := ⟨[[false,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant32 : VerifiedInvariant := { toInvariantData := data32, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data33 : InvariantData := ⟨[[true,false],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant33 : VerifiedInvariant := { toInvariantData := data33, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data34 : InvariantData := ⟨[[true,true],[false]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant34 : VerifiedInvariant := { toInvariantData := data34, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data35 : InvariantData := ⟨[[true,true],[true]],⟨#[(0,1),(1,1)],#[false,true],#[0,0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant35 : VerifiedInvariant := { toInvariantData := data35, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data36 : InvariantData := ⟨[[false,true,true],[]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant36 : VerifiedInvariant := { toInvariantData := data36, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data37 : InvariantData := ⟨[[true,true,false],[]],⟨#[(1,2),(0,0),(2,2)],#[false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨2,0,0,2⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,2,2⟩]⟩]⟩
def invariant37 : VerifiedInvariant := { toInvariantData := data37, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data38 : InvariantData := ⟨[[true,true,true],[]],⟨#[(2,3),(2,0),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,0,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,1,1,2⟩,⟨2,2,1,1⟩,⟨3,0,1,3⟩,⟨3,3,1,3⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩]⟩
def invariant38 : VerifiedInvariant := { toInvariantData := data38, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data39 : InvariantData := ⟨[[],[false,true]],⟨#[(1,1),(0,2),(3,3),(2,2)],#[false,false,true,false],#[0,1]⟩,#[⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨0,0,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,1⟩,⟨1,1,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,0,1,1⟩,⟨3,1,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant39 : VerifiedInvariant := { toInvariantData := data39, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data40 : InvariantData := ⟨[[],[true,true]],⟨#[(2,1),(2,3),(2,2),(2,3)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨2,1,1,2⟩,⟨2,2,1,1⟩,⟨2,3,1,2⟩]⟩,⟨#[⟨1,1,1,2⟩,⟨2,2,1,1⟩,⟨3,3,1,2⟩]⟩,⟨#[⟨2,0,1,2⟩,⟨2,2,1,1⟩,⟨2,1,1,3⟩,⟨2,3,1,3⟩]⟩,⟨#[⟨3,0,1,2⟩,⟨2,2,1,1⟩,⟨3,1,1,3⟩,⟨3,3,1,3⟩]⟩]⟩
def invariant40 : VerifiedInvariant := { toInvariantData := data40, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data41 : InvariantData := ⟨[[true,false],[]],⟨#[(1,2),(0,0),(3,3),(2,2)],#[false,false,false,true],#[0,1]⟩,#[⟨#[⟨1,1,1,1⟩,⟨0,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨2,1,1,1⟩,⟨3,0,0,2⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩,⟨#[⟨0,0,1,2⟩,⟨1,1,0,0⟩,⟨2,2,3,3⟩,⟨3,3,2,2⟩]⟩]⟩
def invariant41 : VerifiedInvariant := { toInvariantData := data41, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data42 : InvariantData := ⟨[[false,false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant42 : VerifiedInvariant := { toInvariantData := data42, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data43 : InvariantData := ⟨[[false,false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant43 : VerifiedInvariant := { toInvariantData := data43, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data44 : InvariantData := ⟨[[false,false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant44 : VerifiedInvariant := { toInvariantData := data44, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data45 : InvariantData := ⟨[[false,false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant45 : VerifiedInvariant := { toInvariantData := data45, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data46 : InvariantData := ⟨[[false,false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant46 : VerifiedInvariant := { toInvariantData := data46, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data47 : InvariantData := ⟨[[false,false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant47 : VerifiedInvariant := { toInvariantData := data47, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data48 : InvariantData := ⟨[[false,false,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant48 : VerifiedInvariant := { toInvariantData := data48, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data49 : InvariantData := ⟨[[false,true,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant49 : VerifiedInvariant := { toInvariantData := data49, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data50 : InvariantData := ⟨[[false,true,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant50 : VerifiedInvariant := { toInvariantData := data50, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data51 : InvariantData := ⟨[[false,true,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant51 : VerifiedInvariant := { toInvariantData := data51, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data52 : InvariantData := ⟨[[false,true,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant52 : VerifiedInvariant := { toInvariantData := data52, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data53 : InvariantData := ⟨[[false,true,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant53 : VerifiedInvariant := { toInvariantData := data53, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data54 : InvariantData := ⟨[[false,true,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant54 : VerifiedInvariant := { toInvariantData := data54, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data55 : InvariantData := ⟨[[false,true,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant55 : VerifiedInvariant := { toInvariantData := data55, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data56 : InvariantData := ⟨[[false,true,true,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant56 : VerifiedInvariant := { toInvariantData := data56, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data57 : InvariantData := ⟨[[true,false,false,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant57 : VerifiedInvariant := { toInvariantData := data57, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data58 : InvariantData := ⟨[[true,false,false,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant58 : VerifiedInvariant := { toInvariantData := data58, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data59 : InvariantData := ⟨[[true,false,false,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant59 : VerifiedInvariant := { toInvariantData := data59, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data60 : InvariantData := ⟨[[true,false,false,true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant60 : VerifiedInvariant := { toInvariantData := data60, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data61 : InvariantData := ⟨[[true,false,true,false,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant61 : VerifiedInvariant := { toInvariantData := data61, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data62 : InvariantData := ⟨[[true,false,true,false,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant62 : VerifiedInvariant := { toInvariantData := data62, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def data63 : InvariantData := ⟨[[true,false,true,true,false]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
def invariant63 : VerifiedInvariant := { toInvariantData := data63, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
def batch000 : Array VerifiedInvariant := #[invariant0,invariant1,invariant2,invariant3,invariant4,invariant5,invariant6,invariant7,invariant8,invariant9,invariant10,invariant11,invariant12,invariant13,invariant14,invariant15,invariant16,invariant17,invariant18,invariant19,invariant20,invariant21,invariant22,invariant23,invariant24,invariant25,invariant26,invariant27,invariant28,invariant29,invariant30,invariant31,invariant32,invariant33,invariant34,invariant35,invariant36,invariant37,invariant38,invariant39,invariant40,invariant41,invariant42,invariant43,invariant44,invariant45,invariant46,invariant47,invariant48,invariant49,invariant50,invariant51,invariant52,invariant53,invariant54,invariant55,invariant56,invariant57,invariant58,invariant59,invariant60,invariant61,invariant62,invariant63]
end CyclicTag.Generated
