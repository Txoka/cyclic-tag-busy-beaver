import CyclicTag.SizeTwelve.Lower
import CyclicTag.SizeTwelve.Meetings
import CyclicTag.SizeTwelve.Repeating011
import CyclicTag.SizeTwelve.Repeating110

namespace CyclicTag.SizeTwelve

example : ∀ {v : Nat}, ExactFixedValue 12 v → 6328 ≤ v := fixed_lower_bound
example : ∀ {v : Nat}, ExactValue 12 v → 1859166 ≤ v := variable_lower_bound
example : ∃ p w, p ≠ [] ∧ size p w = 12 ∧ w.length = 2 ∧
    HaltsAt p (initial w) 1626864 := long_input_witness
example : Nonhalting [[false,true,true,false,true,true],[false],[]] (initial [true,false]) :=
  Repeating011.forever
example : Nonhalting [[true,true,false,true,true,false],[false],[]] (initial [true,true]) :=
  Repeating110.forever

#print axioms fixed_lower_bound
#print axioms variable_lower_bound
#print axioms long_input_witness
#print axioms Repeating011.forever
#print axioms Repeating110.forever
#print axioms inputs_101_111
#print axioms rotate_01101
#print axioms rotate_1101_input_10
#print axioms rotate_1101_input_11
end CyclicTag.SizeTwelve
