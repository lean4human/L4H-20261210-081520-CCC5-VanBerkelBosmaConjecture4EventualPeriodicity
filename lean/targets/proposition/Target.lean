import Mathlib

private def greedyThreeSumfreeForbidden (s : List Nat) (n : Nat) : Bool :=
  s.any fun x => s.any fun y => s.any fun z => decide (x < y ∧ y < z ∧ x + y + z = n)

private theorem greedyThreeSumfreeForbidden_iff (s : List Nat) (n : Nat) :
    greedyThreeSumfreeForbidden s n = true ↔
      ∃ x ∈ s, ∃ y ∈ s, ∃ z ∈ s, x < y ∧ y < z ∧ x + y + z = n := by
  simp [greedyThreeSumfreeForbidden, List.any_eq_true]

private theorem greedyThreeSumfreeNextExists (s : List Nat) :
    ∃ n, s.headD 0 < n ∧ greedyThreeSumfreeForbidden s n = false := by
  refine ⟨3 * s.sum + s.headD 0 + 1, by omega, ?_⟩
  rw [Bool.eq_false_iff]
  intro h
  obtain ⟨x, hx, y, hy, z, hz, _, _, hsum⟩ := (greedyThreeSumfreeForbidden_iff s _).mp h
  have hxBound := List.le_sum_of_mem hx
  have hyBound := List.le_sum_of_mem hy
  have hzBound := List.le_sum_of_mem hz
  omega

-- Prefixes are stored with the largest entry first.
private def greedyThreeSumfreePrefix (d : Nat) : Nat → List Nat :=
  Nat.rec [(d - 1) + d, d - 1, 1]
    (fun _ s => Nat.find (greedyThreeSumfreeNextExists s) :: s)

private def greedyThreeSumfreeMember (d n : Nat) : Prop :=
  ∃ k, n ∈ greedyThreeSumfreePrefix d k

def wishpool_target_prop : Prop :=
  ∀ d : Nat, 3 ≤ d →
    ∃ q : Nat, 0 < q ∧ ∃ N : Nat, ∀ n : Nat, N ≤ n →
      (greedyThreeSumfreeMember d (n + q) ↔ greedyThreeSumfreeMember d n)
