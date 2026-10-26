import CyclicTag.Registry
import CyclicTag.Generated.Certificates8
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
noncomputable def fixedChunk7_0 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.zero,.zero] ++ suf))
theorem fixedChunk7_0_ok : fixedChunk7_0 = true := by decide +kernel
noncomputable def fixedChunk7_1 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.zero,.zero] ++ suf))
theorem fixedChunk7_1_ok : fixedChunk7_1 = true := by decide +kernel
noncomputable def fixedChunk7_2 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.zero,.zero] ++ suf))
theorem fixedChunk7_2_ok : fixedChunk7_2 = true := by decide +kernel
noncomputable def fixedChunk7_3 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.one,.zero] ++ suf))
theorem fixedChunk7_3_ok : fixedChunk7_3 = true := by decide +kernel
noncomputable def fixedChunk7_4 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.one,.zero] ++ suf))
theorem fixedChunk7_4_ok : fixedChunk7_4 = true := by decide +kernel
noncomputable def fixedChunk7_5 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.one,.zero] ++ suf))
theorem fixedChunk7_5_ok : fixedChunk7_5 = true := by decide +kernel
noncomputable def fixedChunk7_6 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.separator,.zero] ++ suf))
theorem fixedChunk7_6_ok : fixedChunk7_6 = true := by decide +kernel
noncomputable def fixedChunk7_7 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.separator,.zero] ++ suf))
theorem fixedChunk7_7_ok : fixedChunk7_7 = true := by decide +kernel
noncomputable def fixedChunk7_8 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.separator,.zero] ++ suf))
theorem fixedChunk7_8_ok : fixedChunk7_8 = true := by decide +kernel
noncomputable def fixedChunk7_9 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.zero,.one] ++ suf))
theorem fixedChunk7_9_ok : fixedChunk7_9 = true := by decide +kernel
noncomputable def fixedChunk7_10 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.zero,.one] ++ suf))
theorem fixedChunk7_10_ok : fixedChunk7_10 = true := by decide +kernel
noncomputable def fixedChunk7_11 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.zero,.one] ++ suf))
theorem fixedChunk7_11_ok : fixedChunk7_11 = true := by decide +kernel
noncomputable def fixedChunk7_12 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.one,.one] ++ suf))
theorem fixedChunk7_12_ok : fixedChunk7_12 = true := by decide +kernel
noncomputable def fixedChunk7_13 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.one,.one] ++ suf))
theorem fixedChunk7_13_ok : fixedChunk7_13 = true := by decide +kernel
noncomputable def fixedChunk7_14 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.one,.one] ++ suf))
theorem fixedChunk7_14_ok : fixedChunk7_14 = true := by decide +kernel
noncomputable def fixedChunk7_15 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.separator,.one] ++ suf))
theorem fixedChunk7_15_ok : fixedChunk7_15 = true := by decide +kernel
noncomputable def fixedChunk7_16 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.separator,.one] ++ suf))
theorem fixedChunk7_16_ok : fixedChunk7_16 = true := by decide +kernel
noncomputable def fixedChunk7_17 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.separator,.one] ++ suf))
theorem fixedChunk7_17_ok : fixedChunk7_17 = true := by decide +kernel
noncomputable def fixedChunk7_18 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.zero,.separator] ++ suf))
theorem fixedChunk7_18_ok : fixedChunk7_18 = true := by decide +kernel
noncomputable def fixedChunk7_19 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.zero,.separator] ++ suf))
theorem fixedChunk7_19_ok : fixedChunk7_19 = true := by decide +kernel
noncomputable def fixedChunk7_20 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.zero,.separator] ++ suf))
theorem fixedChunk7_20_ok : fixedChunk7_20 = true := by decide +kernel
noncomputable def fixedChunk7_21 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.one,.separator] ++ suf))
theorem fixedChunk7_21_ok : fixedChunk7_21 = true := by decide +kernel
noncomputable def fixedChunk7_22 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.one,.separator] ++ suf))
theorem fixedChunk7_22_ok : fixedChunk7_22 = true := by decide +kernel
noncomputable def fixedChunk7_23 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.one,.separator] ++ suf))
theorem fixedChunk7_23_ok : fixedChunk7_23 = true := by decide +kernel
noncomputable def fixedChunk7_24 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.zero,.separator,.separator] ++ suf))
theorem fixedChunk7_24_ok : fixedChunk7_24 = true := by decide +kernel
noncomputable def fixedChunk7_25 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.one,.separator,.separator] ++ suf))
theorem fixedChunk7_25_ok : fixedChunk7_25 = true := by decide +kernel
noncomputable def fixedChunk7_26 : Bool := (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 ([.separator,.separator,.separator] ++ suf))
theorem fixedChunk7_26_ok : fixedChunk7_26 = true := by decide +kernel
theorem fixed_all_7 : checkAllFixedUsing registry pick8 13 7 = true := by
  have h : (codes 3).all (fun pre => (codes 4).all (fun suf => checkFixedCodeUsing registry pick8 13 (pre ++ suf))) = true := by
    change (fixedChunk7_0 && (fixedChunk7_1 && (fixedChunk7_2 && (fixedChunk7_3 && (fixedChunk7_4 && (fixedChunk7_5 && (fixedChunk7_6 && (fixedChunk7_7 && (fixedChunk7_8 && (fixedChunk7_9 && (fixedChunk7_10 && (fixedChunk7_11 && (fixedChunk7_12 && (fixedChunk7_13 && (fixedChunk7_14 && (fixedChunk7_15 && (fixedChunk7_16 && (fixedChunk7_17 && (fixedChunk7_18 && (fixedChunk7_19 && (fixedChunk7_20 && (fixedChunk7_21 && (fixedChunk7_22 && (fixedChunk7_23 && (fixedChunk7_24 && (fixedChunk7_25 && (fixedChunk7_26 && true))))))))))))))))))))))))))) = true
    simp only [fixedChunk7_0_ok, fixedChunk7_1_ok, fixedChunk7_2_ok, fixedChunk7_3_ok, fixedChunk7_4_ok, fixedChunk7_5_ok, fixedChunk7_6_ok, fixedChunk7_7_ok, fixedChunk7_8_ok, fixedChunk7_9_ok, fixedChunk7_10_ok, fixedChunk7_11_ok, fixedChunk7_12_ok, fixedChunk7_13_ok, fixedChunk7_14_ok, fixedChunk7_15_ok, fixedChunk7_16_ok, fixedChunk7_17_ok, fixedChunk7_18_ok, fixedChunk7_19_ok, fixedChunk7_20_ok, fixedChunk7_21_ok, fixedChunk7_22_ok, fixedChunk7_23_ok, fixedChunk7_24_ok, fixedChunk7_25_ok, fixedChunk7_26_ok, Bool.true_and]
  exact all_of_chunks (checkFixedCodeUsing registry pick8 13) 4 3 h
end CyclicTag.Generated
