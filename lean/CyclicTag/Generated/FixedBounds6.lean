import CyclicTag.Registry
import CyclicTag.Generated.Certificates7
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
noncomputable def fixedChunk6_0 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.zero,.zero] ++ suf))
theorem fixedChunk6_0_ok : fixedChunk6_0 = true := by decide +kernel
noncomputable def fixedChunk6_1 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.zero,.zero] ++ suf))
theorem fixedChunk6_1_ok : fixedChunk6_1 = true := by decide +kernel
noncomputable def fixedChunk6_2 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.zero,.zero] ++ suf))
theorem fixedChunk6_2_ok : fixedChunk6_2 = true := by decide +kernel
noncomputable def fixedChunk6_3 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.one,.zero] ++ suf))
theorem fixedChunk6_3_ok : fixedChunk6_3 = true := by decide +kernel
noncomputable def fixedChunk6_4 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.one,.zero] ++ suf))
theorem fixedChunk6_4_ok : fixedChunk6_4 = true := by decide +kernel
noncomputable def fixedChunk6_5 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.one,.zero] ++ suf))
theorem fixedChunk6_5_ok : fixedChunk6_5 = true := by decide +kernel
noncomputable def fixedChunk6_6 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.separator,.zero] ++ suf))
theorem fixedChunk6_6_ok : fixedChunk6_6 = true := by decide +kernel
noncomputable def fixedChunk6_7 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.separator,.zero] ++ suf))
theorem fixedChunk6_7_ok : fixedChunk6_7 = true := by decide +kernel
noncomputable def fixedChunk6_8 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.separator,.zero] ++ suf))
theorem fixedChunk6_8_ok : fixedChunk6_8 = true := by decide +kernel
noncomputable def fixedChunk6_9 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.zero,.one] ++ suf))
theorem fixedChunk6_9_ok : fixedChunk6_9 = true := by decide +kernel
noncomputable def fixedChunk6_10 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.zero,.one] ++ suf))
theorem fixedChunk6_10_ok : fixedChunk6_10 = true := by decide +kernel
noncomputable def fixedChunk6_11 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.zero,.one] ++ suf))
theorem fixedChunk6_11_ok : fixedChunk6_11 = true := by decide +kernel
noncomputable def fixedChunk6_12 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.one,.one] ++ suf))
theorem fixedChunk6_12_ok : fixedChunk6_12 = true := by decide +kernel
noncomputable def fixedChunk6_13 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.one,.one] ++ suf))
theorem fixedChunk6_13_ok : fixedChunk6_13 = true := by decide +kernel
noncomputable def fixedChunk6_14 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.one,.one] ++ suf))
theorem fixedChunk6_14_ok : fixedChunk6_14 = true := by decide +kernel
noncomputable def fixedChunk6_15 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.separator,.one] ++ suf))
theorem fixedChunk6_15_ok : fixedChunk6_15 = true := by decide +kernel
noncomputable def fixedChunk6_16 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.separator,.one] ++ suf))
theorem fixedChunk6_16_ok : fixedChunk6_16 = true := by decide +kernel
noncomputable def fixedChunk6_17 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.separator,.one] ++ suf))
theorem fixedChunk6_17_ok : fixedChunk6_17 = true := by decide +kernel
noncomputable def fixedChunk6_18 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.zero,.separator] ++ suf))
theorem fixedChunk6_18_ok : fixedChunk6_18 = true := by decide +kernel
noncomputable def fixedChunk6_19 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.zero,.separator] ++ suf))
theorem fixedChunk6_19_ok : fixedChunk6_19 = true := by decide +kernel
noncomputable def fixedChunk6_20 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.zero,.separator] ++ suf))
theorem fixedChunk6_20_ok : fixedChunk6_20 = true := by decide +kernel
noncomputable def fixedChunk6_21 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.one,.separator] ++ suf))
theorem fixedChunk6_21_ok : fixedChunk6_21 = true := by decide +kernel
noncomputable def fixedChunk6_22 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.one,.separator] ++ suf))
theorem fixedChunk6_22_ok : fixedChunk6_22 = true := by decide +kernel
noncomputable def fixedChunk6_23 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.one,.separator] ++ suf))
theorem fixedChunk6_23_ok : fixedChunk6_23 = true := by decide +kernel
noncomputable def fixedChunk6_24 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.zero,.separator,.separator] ++ suf))
theorem fixedChunk6_24_ok : fixedChunk6_24 = true := by decide +kernel
noncomputable def fixedChunk6_25 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.one,.separator,.separator] ++ suf))
theorem fixedChunk6_25_ok : fixedChunk6_25 = true := by decide +kernel
noncomputable def fixedChunk6_26 : Bool := (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 ([.separator,.separator,.separator] ++ suf))
theorem fixedChunk6_26_ok : fixedChunk6_26 = true := by decide +kernel
theorem fixed_all_6 : checkAllFixedUsing registry pick7 8 6 = true := by
  have h : (codes 3).all (fun pre => (codes 3).all (fun suf => checkFixedCodeUsing registry pick7 8 (pre ++ suf))) = true := by
    change (fixedChunk6_0 && (fixedChunk6_1 && (fixedChunk6_2 && (fixedChunk6_3 && (fixedChunk6_4 && (fixedChunk6_5 && (fixedChunk6_6 && (fixedChunk6_7 && (fixedChunk6_8 && (fixedChunk6_9 && (fixedChunk6_10 && (fixedChunk6_11 && (fixedChunk6_12 && (fixedChunk6_13 && (fixedChunk6_14 && (fixedChunk6_15 && (fixedChunk6_16 && (fixedChunk6_17 && (fixedChunk6_18 && (fixedChunk6_19 && (fixedChunk6_20 && (fixedChunk6_21 && (fixedChunk6_22 && (fixedChunk6_23 && (fixedChunk6_24 && (fixedChunk6_25 && (fixedChunk6_26 && true))))))))))))))))))))))))))) = true
    simp only [fixedChunk6_0_ok, fixedChunk6_1_ok, fixedChunk6_2_ok, fixedChunk6_3_ok, fixedChunk6_4_ok, fixedChunk6_5_ok, fixedChunk6_6_ok, fixedChunk6_7_ok, fixedChunk6_8_ok, fixedChunk6_9_ok, fixedChunk6_10_ok, fixedChunk6_11_ok, fixedChunk6_12_ok, fixedChunk6_13_ok, fixedChunk6_14_ok, fixedChunk6_15_ok, fixedChunk6_16_ok, fixedChunk6_17_ok, fixedChunk6_18_ok, fixedChunk6_19_ok, fixedChunk6_20_ok, fixedChunk6_21_ok, fixedChunk6_22_ok, fixedChunk6_23_ok, fixedChunk6_24_ok, fixedChunk6_25_ok, fixedChunk6_26_ok, Bool.true_and]
  exact all_of_chunks (checkFixedCodeUsing registry pick7 8) 3 3 h
end CyclicTag.Generated
