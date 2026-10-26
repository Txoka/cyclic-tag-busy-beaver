import CyclicTag.Registry
import CyclicTag.Generated.Certificates8
import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Generated
noncomputable def variableChunk8_0 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.zero,.zero] ++ suf))
theorem variableChunk8_0_ok : variableChunk8_0 = true := by decide +kernel
noncomputable def variableChunk8_1 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.zero,.zero] ++ suf))
theorem variableChunk8_1_ok : variableChunk8_1 = true := by decide +kernel
noncomputable def variableChunk8_2 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.zero,.zero] ++ suf))
theorem variableChunk8_2_ok : variableChunk8_2 = true := by decide +kernel
noncomputable def variableChunk8_3 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.one,.zero] ++ suf))
theorem variableChunk8_3_ok : variableChunk8_3 = true := by decide +kernel
noncomputable def variableChunk8_4 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.one,.zero] ++ suf))
theorem variableChunk8_4_ok : variableChunk8_4 = true := by decide +kernel
noncomputable def variableChunk8_5 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.one,.zero] ++ suf))
theorem variableChunk8_5_ok : variableChunk8_5 = true := by decide +kernel
noncomputable def variableChunk8_6 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.separator,.zero] ++ suf))
theorem variableChunk8_6_ok : variableChunk8_6 = true := by decide +kernel
noncomputable def variableChunk8_7 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.separator,.zero] ++ suf))
theorem variableChunk8_7_ok : variableChunk8_7 = true := by decide +kernel
noncomputable def variableChunk8_8 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.separator,.zero] ++ suf))
theorem variableChunk8_8_ok : variableChunk8_8 = true := by decide +kernel
noncomputable def variableChunk8_9 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.zero,.one] ++ suf))
theorem variableChunk8_9_ok : variableChunk8_9 = true := by decide +kernel
noncomputable def variableChunk8_10 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.zero,.one] ++ suf))
theorem variableChunk8_10_ok : variableChunk8_10 = true := by decide +kernel
noncomputable def variableChunk8_11 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.zero,.one] ++ suf))
theorem variableChunk8_11_ok : variableChunk8_11 = true := by decide +kernel
noncomputable def variableChunk8_12 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.one,.one] ++ suf))
theorem variableChunk8_12_ok : variableChunk8_12 = true := by decide +kernel
noncomputable def variableChunk8_13 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.one,.one] ++ suf))
theorem variableChunk8_13_ok : variableChunk8_13 = true := by decide +kernel
noncomputable def variableChunk8_14 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.one,.one] ++ suf))
theorem variableChunk8_14_ok : variableChunk8_14 = true := by decide +kernel
noncomputable def variableChunk8_15 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.separator,.one] ++ suf))
theorem variableChunk8_15_ok : variableChunk8_15 = true := by decide +kernel
noncomputable def variableChunk8_16 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.separator,.one] ++ suf))
theorem variableChunk8_16_ok : variableChunk8_16 = true := by decide +kernel
noncomputable def variableChunk8_17 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.separator,.one] ++ suf))
theorem variableChunk8_17_ok : variableChunk8_17 = true := by decide +kernel
noncomputable def variableChunk8_18 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.zero,.separator] ++ suf))
theorem variableChunk8_18_ok : variableChunk8_18 = true := by decide +kernel
noncomputable def variableChunk8_19 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.zero,.separator] ++ suf))
theorem variableChunk8_19_ok : variableChunk8_19 = true := by decide +kernel
noncomputable def variableChunk8_20 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.zero,.separator] ++ suf))
theorem variableChunk8_20_ok : variableChunk8_20 = true := by decide +kernel
noncomputable def variableChunk8_21 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.one,.separator] ++ suf))
theorem variableChunk8_21_ok : variableChunk8_21 = true := by decide +kernel
noncomputable def variableChunk8_22 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.one,.separator] ++ suf))
theorem variableChunk8_22_ok : variableChunk8_22 = true := by decide +kernel
noncomputable def variableChunk8_23 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.one,.separator] ++ suf))
theorem variableChunk8_23_ok : variableChunk8_23 = true := by decide +kernel
noncomputable def variableChunk8_24 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.zero,.separator,.separator] ++ suf))
theorem variableChunk8_24_ok : variableChunk8_24 = true := by decide +kernel
noncomputable def variableChunk8_25 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.one,.separator,.separator] ++ suf))
theorem variableChunk8_25_ok : variableChunk8_25 = true := by decide +kernel
noncomputable def variableChunk8_26 : Bool := (codes 5).all (fun suf => checkCodeUsing registry pick8 16 ([.separator,.separator,.separator] ++ suf))
theorem variableChunk8_26_ok : variableChunk8_26 = true := by decide +kernel
theorem variable_all_8 : checkAllUsing registry pick8 16 8 = true := by
  have h : (codes 3).all (fun pre => (codes 5).all (fun suf => checkCodeUsing registry pick8 16 (pre ++ suf))) = true := by
    change (variableChunk8_0 && (variableChunk8_1 && (variableChunk8_2 && (variableChunk8_3 && (variableChunk8_4 && (variableChunk8_5 && (variableChunk8_6 && (variableChunk8_7 && (variableChunk8_8 && (variableChunk8_9 && (variableChunk8_10 && (variableChunk8_11 && (variableChunk8_12 && (variableChunk8_13 && (variableChunk8_14 && (variableChunk8_15 && (variableChunk8_16 && (variableChunk8_17 && (variableChunk8_18 && (variableChunk8_19 && (variableChunk8_20 && (variableChunk8_21 && (variableChunk8_22 && (variableChunk8_23 && (variableChunk8_24 && (variableChunk8_25 && (variableChunk8_26 && true))))))))))))))))))))))))))) = true
    simp only [variableChunk8_0_ok, variableChunk8_1_ok, variableChunk8_2_ok, variableChunk8_3_ok, variableChunk8_4_ok, variableChunk8_5_ok, variableChunk8_6_ok, variableChunk8_7_ok, variableChunk8_8_ok, variableChunk8_9_ok, variableChunk8_10_ok, variableChunk8_11_ok, variableChunk8_12_ok, variableChunk8_13_ok, variableChunk8_14_ok, variableChunk8_15_ok, variableChunk8_16_ok, variableChunk8_17_ok, variableChunk8_18_ok, variableChunk8_19_ok, variableChunk8_20_ok, variableChunk8_21_ok, variableChunk8_22_ok, variableChunk8_23_ok, variableChunk8_24_ok, variableChunk8_25_ok, variableChunk8_26_ok, Bool.true_and]
  exact all_of_chunks (checkCodeUsing registry pick8 16) 5 3 h
end CyclicTag.Generated
