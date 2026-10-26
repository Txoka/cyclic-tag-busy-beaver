import CyclicTag.Registry
import CyclicTag.Generated.Certificates9
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
noncomputable def fixedChunk8_0 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.zero,.zero] ++ suf))
theorem fixedChunk8_0_ok : fixedChunk8_0 = true := by decide +kernel
noncomputable def fixedChunk8_1 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.zero,.zero] ++ suf))
theorem fixedChunk8_1_ok : fixedChunk8_1 = true := by decide +kernel
noncomputable def fixedChunk8_2 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.zero,.zero] ++ suf))
theorem fixedChunk8_2_ok : fixedChunk8_2 = true := by decide +kernel
noncomputable def fixedChunk8_3 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.one,.zero] ++ suf))
theorem fixedChunk8_3_ok : fixedChunk8_3 = true := by decide +kernel
noncomputable def fixedChunk8_4 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.one,.zero] ++ suf))
theorem fixedChunk8_4_ok : fixedChunk8_4 = true := by decide +kernel
noncomputable def fixedChunk8_5 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.one,.zero] ++ suf))
theorem fixedChunk8_5_ok : fixedChunk8_5 = true := by decide +kernel
noncomputable def fixedChunk8_6 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.separator,.zero] ++ suf))
theorem fixedChunk8_6_ok : fixedChunk8_6 = true := by decide +kernel
noncomputable def fixedChunk8_7 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.separator,.zero] ++ suf))
theorem fixedChunk8_7_ok : fixedChunk8_7 = true := by decide +kernel
noncomputable def fixedChunk8_8 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.separator,.zero] ++ suf))
theorem fixedChunk8_8_ok : fixedChunk8_8 = true := by decide +kernel
noncomputable def fixedChunk8_9 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.zero,.one] ++ suf))
theorem fixedChunk8_9_ok : fixedChunk8_9 = true := by decide +kernel
noncomputable def fixedChunk8_10 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.zero,.one] ++ suf))
theorem fixedChunk8_10_ok : fixedChunk8_10 = true := by decide +kernel
noncomputable def fixedChunk8_11 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.zero,.one] ++ suf))
theorem fixedChunk8_11_ok : fixedChunk8_11 = true := by decide +kernel
noncomputable def fixedChunk8_12 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.one,.one] ++ suf))
theorem fixedChunk8_12_ok : fixedChunk8_12 = true := by decide +kernel
noncomputable def fixedChunk8_13 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.one,.one] ++ suf))
theorem fixedChunk8_13_ok : fixedChunk8_13 = true := by decide +kernel
noncomputable def fixedChunk8_14 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.one,.one] ++ suf))
theorem fixedChunk8_14_ok : fixedChunk8_14 = true := by decide +kernel
noncomputable def fixedChunk8_15 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.separator,.one] ++ suf))
theorem fixedChunk8_15_ok : fixedChunk8_15 = true := by decide +kernel
noncomputable def fixedChunk8_16 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.separator,.one] ++ suf))
theorem fixedChunk8_16_ok : fixedChunk8_16 = true := by decide +kernel
noncomputable def fixedChunk8_17 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.separator,.one] ++ suf))
theorem fixedChunk8_17_ok : fixedChunk8_17 = true := by decide +kernel
noncomputable def fixedChunk8_18 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.zero,.separator] ++ suf))
theorem fixedChunk8_18_ok : fixedChunk8_18 = true := by decide +kernel
noncomputable def fixedChunk8_19 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.zero,.separator] ++ suf))
theorem fixedChunk8_19_ok : fixedChunk8_19 = true := by decide +kernel
noncomputable def fixedChunk8_20 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.zero,.separator] ++ suf))
theorem fixedChunk8_20_ok : fixedChunk8_20 = true := by decide +kernel
noncomputable def fixedChunk8_21 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.one,.separator] ++ suf))
theorem fixedChunk8_21_ok : fixedChunk8_21 = true := by decide +kernel
noncomputable def fixedChunk8_22 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.one,.separator] ++ suf))
theorem fixedChunk8_22_ok : fixedChunk8_22 = true := by decide +kernel
noncomputable def fixedChunk8_23 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.one,.separator] ++ suf))
theorem fixedChunk8_23_ok : fixedChunk8_23 = true := by decide +kernel
noncomputable def fixedChunk8_24 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.zero,.separator,.separator] ++ suf))
theorem fixedChunk8_24_ok : fixedChunk8_24 = true := by decide +kernel
noncomputable def fixedChunk8_25 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.one,.separator,.separator] ++ suf))
theorem fixedChunk8_25_ok : fixedChunk8_25 = true := by decide +kernel
noncomputable def fixedChunk8_26 : Bool := (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 ([.separator,.separator,.separator] ++ suf))
theorem fixedChunk8_26_ok : fixedChunk8_26 = true := by decide +kernel
theorem fixed_all_8 : checkAllFixedUsing registry pick9 28 8 = true := by
  have h : (codes 3).all (fun pre => (codes 5).all (fun suf => checkFixedCodeUsing registry pick9 28 (pre ++ suf))) = true := by
    change (fixedChunk8_0 && (fixedChunk8_1 && (fixedChunk8_2 && (fixedChunk8_3 && (fixedChunk8_4 && (fixedChunk8_5 && (fixedChunk8_6 && (fixedChunk8_7 && (fixedChunk8_8 && (fixedChunk8_9 && (fixedChunk8_10 && (fixedChunk8_11 && (fixedChunk8_12 && (fixedChunk8_13 && (fixedChunk8_14 && (fixedChunk8_15 && (fixedChunk8_16 && (fixedChunk8_17 && (fixedChunk8_18 && (fixedChunk8_19 && (fixedChunk8_20 && (fixedChunk8_21 && (fixedChunk8_22 && (fixedChunk8_23 && (fixedChunk8_24 && (fixedChunk8_25 && (fixedChunk8_26 && true))))))))))))))))))))))))))) = true
    simp only [fixedChunk8_0_ok, fixedChunk8_1_ok, fixedChunk8_2_ok, fixedChunk8_3_ok, fixedChunk8_4_ok, fixedChunk8_5_ok, fixedChunk8_6_ok, fixedChunk8_7_ok, fixedChunk8_8_ok, fixedChunk8_9_ok, fixedChunk8_10_ok, fixedChunk8_11_ok, fixedChunk8_12_ok, fixedChunk8_13_ok, fixedChunk8_14_ok, fixedChunk8_15_ok, fixedChunk8_16_ok, fixedChunk8_17_ok, fixedChunk8_18_ok, fixedChunk8_19_ok, fixedChunk8_20_ok, fixedChunk8_21_ok, fixedChunk8_22_ok, fixedChunk8_23_ok, fixedChunk8_24_ok, fixedChunk8_25_ok, fixedChunk8_26_ok, Bool.true_and]
  exact all_of_chunks (checkFixedCodeUsing registry pick9 28) 5 3 h
end CyclicTag.Generated
