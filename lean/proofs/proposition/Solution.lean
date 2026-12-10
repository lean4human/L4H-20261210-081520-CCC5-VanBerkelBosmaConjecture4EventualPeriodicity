-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification

open D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification (classification)
open D5.S1.Words.Sumfree.GreedyThreeSumfreeGeneralFamily (S PeriodFrom)

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd
  change ∃ q : Nat, 0 < q ∧ ∃ N : Nat, PeriodFrom (S 1 (d - 1) d) q N
  rcases (classification d hd).2 with ⟨_, _, hm, _, _, _, _, hshift, _⟩
  exact ⟨_, hm, (hshift _ hm).2 (dvd_refl _)⟩
