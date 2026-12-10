import Mathlib

/-- Count distinct proper powers by their degree and number of nonzero terms. -/
noncomputable def kageyA350532TrinomialCount (n k : ℕ) : ℕ :=
  Nat.card {p : Polynomial (ZMod 2) // p ≠ 0 ∧ p.natDegree = n ∧ p.support.card = k ∧
    ∃ f : Polynomial (ZMod 2), ∃ m : ℕ, 1 < m ∧ p = f ^ m}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → kageyA350532TrinomialCount (2 * n) 3 = (n ^ 2 - n) / 2
