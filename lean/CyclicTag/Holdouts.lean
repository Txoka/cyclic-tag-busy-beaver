import CyclicTag.Registry
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Holdouts
open Generated
/-- Public holdout 1011_1_, fixed-input size 8. -/
theorem holdout_01 : Nonhalting [[true,false,true,true],[true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant919.a invariant919.covers invariant919.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 01011__1, fixed-input size 9. -/
theorem holdout_02 : Nonhalting [[false,true,false,true,true],[],[true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2542.a invariant2542.covers invariant2542.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 010__011, fixed-input size 9. -/
theorem holdout_03 : Nonhalting [[false,true,false],[],[false,true,true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2333.a invariant2333.covers invariant2333.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 011__001, fixed-input size 9. -/
theorem holdout_04 : Nonhalting [[false,true,true],[],[false,false,true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2338.a invariant2338.covers invariant2338.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 011__010, fixed-input size 9. -/
theorem holdout_05 : Nonhalting [[false,true,true],[],[false,true,false]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2339.a invariant2339.covers invariant2339.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 01__1101, fixed-input size 9. -/
theorem holdout_06 : Nonhalting [[false,true],[],[true,true,false,true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2214.a invariant2214.covers invariant2214.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1001_11_, fixed-input size 9. -/
theorem holdout_07 : Nonhalting [[true,false,false,true],[true,true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2523.a invariant2523.covers invariant2523.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 100_101_, fixed-input size 9. -/
theorem holdout_08 : Nonhalting [[true,false,false],[true,false,true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2444.a invariant2444.covers invariant2444.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1011_0_1, fixed-input size 9. -/
theorem holdout_09 : Nonhalting [[true,false,true,true],[false],[true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2502.a invariant2502.covers invariant2502.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1011_10_, fixed-input size 9. -/
theorem holdout_10 : Nonhalting [[true,false,true,true],[true,false],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2526.a invariant2526.covers invariant2526.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1011_1_0, fixed-input size 9. -/
theorem holdout_11 : Nonhalting [[true,false,true,true],[true],[false]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2503.a invariant2503.covers invariant2503.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 101_001_, fixed-input size 9. -/
theorem holdout_12 : Nonhalting [[true,false,true],[false,false,true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2448.a invariant2448.covers invariant2448.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 101_100_, fixed-input size 9. -/
theorem holdout_13 : Nonhalting [[true,false,true],[true,false,false],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2451.a invariant2451.covers invariant2451.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 11001__1, fixed-input size 9. -/
theorem holdout_14 : Nonhalting [[true,true,false,false,true],[],[true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2553.a invariant2553.covers invariant2553.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 11011_1_, fixed-input size 9. -/
theorem holdout_15 : Nonhalting [[true,true,false,true,true],[true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2574.a invariant2574.covers invariant2574.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1101_01_, fixed-input size 9. -/
theorem holdout_16 : Nonhalting [[true,true,false,true],[false,true],[]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2529.a invariant2529.covers invariant2529.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 1101_0_1, fixed-input size 9. -/
theorem holdout_17 : Nonhalting [[true,true,false,true],[false],[true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2506.a invariant2506.covers invariant2506.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
/-- Public holdout 11__1001, fixed-input size 9. -/
theorem holdout_18 : Nonhalting [[true,true],[],[true,false,false,true]] (initial [true]) := by
  apply nonhalting_of_later _ _ 0
  exact machine_nonhalting _ invariant2221.a invariant2221.covers invariant2221.valid _
    (by decide +kernel) (by unfold StateAccept; decide +kernel)
end CyclicTag.Holdouts
