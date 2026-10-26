import CyclicTag.Found.Size3.Batch000
import CyclicTag.Found.Size3.Batch001
import CyclicTag.Found.Size3.Batch002
import CyclicTag.Found.Size3.Batch003
import CyclicTag.Found.Size3.Batch004
import CyclicTag.Found.Size3.Batch005
import CyclicTag.Found.Size3.Batch006
import CyclicTag.Found.Size3.Batch007
import CyclicTag.Found.Size3.Batch008
import CyclicTag.Found.Size3.Batch009
import CyclicTag.Found.Size3.Batch010
import CyclicTag.Found.Size3.Batch011
import CyclicTag.Found.Size3.Batch012
import CyclicTag.Found.Size3.Batch013
import CyclicTag.Found.Size3.Batch014
import CyclicTag.Found.Size3.Batch015
import CyclicTag.Found.Size3.Batch016
import CyclicTag.Found.Size3.Batch017
import CyclicTag.Found.Size3.Batch018
import CyclicTag.Found.Size3.Batch019
import CyclicTag.Found.Size3.Batch020
import CyclicTag.Found.Size3.Batch021
import CyclicTag.Found.Size3.Batch022
import CyclicTag.Found.Size3.Batch023
import CyclicTag.Found.Size3.Batch024
import CyclicTag.Found.Size3.Batch025
import CyclicTag.Found.Size3.Batch026
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def pick : List Symbol → Option BoundRecord
  | .zero :: .zero :: .zero :: s => records0.getD (rank s) none
  | .one :: .zero :: .zero :: s => records1.getD (rank s) none
  | .separator :: .zero :: .zero :: s => records2.getD (rank s) none
  | .zero :: .one :: .zero :: s => records3.getD (rank s) none
  | .one :: .one :: .zero :: s => records4.getD (rank s) none
  | .separator :: .one :: .zero :: s => records5.getD (rank s) none
  | .zero :: .separator :: .zero :: s => records6.getD (rank s) none
  | .one :: .separator :: .zero :: s => records7.getD (rank s) none
  | .separator :: .separator :: .zero :: s => records8.getD (rank s) none
  | .zero :: .zero :: .one :: s => records9.getD (rank s) none
  | .one :: .zero :: .one :: s => records10.getD (rank s) none
  | .separator :: .zero :: .one :: s => records11.getD (rank s) none
  | .zero :: .one :: .one :: s => records12.getD (rank s) none
  | .one :: .one :: .one :: s => records13.getD (rank s) none
  | .separator :: .one :: .one :: s => records14.getD (rank s) none
  | .zero :: .separator :: .one :: s => records15.getD (rank s) none
  | .one :: .separator :: .one :: s => records16.getD (rank s) none
  | .separator :: .separator :: .one :: s => records17.getD (rank s) none
  | .zero :: .zero :: .separator :: s => records18.getD (rank s) none
  | .one :: .zero :: .separator :: s => records19.getD (rank s) none
  | .separator :: .zero :: .separator :: s => records20.getD (rank s) none
  | .zero :: .one :: .separator :: s => records21.getD (rank s) none
  | .one :: .one :: .separator :: s => records22.getD (rank s) none
  | .separator :: .one :: .separator :: s => records23.getD (rank s) none
  | .zero :: .separator :: .separator :: s => records24.getD (rank s) none
  | .one :: .separator :: .separator :: s => records25.getD (rank s) none
  | .separator :: .separator :: .separator :: s => records26.getD (rank s) none
  | _ => none
theorem all_checked : checkAllRecords pick 2 3 = true := by
  have h : (codes 3).all (fun pre => (codes 0).all (fun suf => checkRecordCode pick 2 (pre++suf))) = true := by
    change (chunk0 && (chunk1 && (chunk2 && (chunk3 && (chunk4 && (chunk5 && (chunk6 && (chunk7 && (chunk8 && (chunk9 && (chunk10 && (chunk11 && (chunk12 && (chunk13 && (chunk14 && (chunk15 && (chunk16 && (chunk17 && (chunk18 && (chunk19 && (chunk20 && (chunk21 && (chunk22 && (chunk23 && (chunk24 && (chunk25 && (chunk26 && true))))))))))))))))))))))))))) = true
    simp only [chunk0_ok, chunk1_ok, chunk2_ok, chunk3_ok, chunk4_ok, chunk5_ok, chunk6_ok, chunk7_ok, chunk8_ok, chunk9_ok, chunk10_ok, chunk11_ok, chunk12_ok, chunk13_ok, chunk14_ok, chunk15_ok, chunk16_ok, chunk17_ok, chunk18_ok, chunk19_ok, chunk20_ok, chunk21_ok, chunk22_ok, chunk23_ok, chunk24_ok, chunk25_ok, chunk26_ok, Bool.true_and]
  exact all_of_chunks (checkRecordCode pick 2) 0 3 h
theorem exact_value : ExactValue 3 2 :=
  ⟨checkAllRecords_sound pick 2 3 all_checked, CyclicTag.Found.Size3.Long7.prog, CyclicTag.Found.Size3.Long7.inputWord,
    by decide, by decide, CyclicTag.Found.Size3.Long7.halts⟩
#print axioms exact_value
end CyclicTag.Found.Size3
