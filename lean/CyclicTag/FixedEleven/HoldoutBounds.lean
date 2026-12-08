import CyclicTag.FixedEleven.HandAnalysis
import CyclicTag.FixedEleven.Replay.First
import CyclicTag.FixedEleven.Replay.Second

namespace CyclicTag.FixedEleven

/-- Neither fixed-input holdout can tie the known record if it eventually halts. -/
theorem holdout_cutoffs :
    (∀ n, HaltsAt HandAnalysis.first (initial [true]) n → 1921630 < n) ∧
    (∀ n, HaltsAt HandAnalysis.second (initial [true]) n → 2065120 < n) :=
  ⟨Replay.First.survives, Replay.Second.survives⟩

theorem holdout_lengths :
    (run HandAnalysis.first 1921630 (initial [true])).word.length = 477223 ∧
    (run HandAnalysis.second 2065120 (initial [true])).word.length = 519090 :=
  ⟨Replay.First.checkpoint_length, Replay.Second.checkpoint_length⟩

theorem witness_beaten {v n : Nat} (exact : ExactFixedValue 11 v)
    (halts : HaltsAt HandAnalysis.first (initial [true]) n ∨
             HaltsAt HandAnalysis.second (initial [true]) n) : 1859166 < v := by
  rcases halts with h | h
  · have := holdout_cutoffs.1 n h
    have := exact.1 HandAnalysis.first (by decide) (by decide) n h
    omega
  · have := holdout_cutoffs.2 n h
    have := exact.1 HandAnalysis.second (by decide) (by decide) n h
    omega

end CyclicTag.FixedEleven
