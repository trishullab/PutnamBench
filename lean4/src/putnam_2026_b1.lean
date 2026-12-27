import Mathlib

open Finset

abbrev putnam_2026_b1_solution : Set ℕ := sorry
-- {n : ℕ | n % 4 = 2}

/--
Let $P_n$ be the probability that the number of heads obtained in $n$ flips of a fair coin is an integer multiple of $4$. Find all positive integers $n$ such that $P_n = 1/4$.
-/
theorem putnam_2026_b1
    (P : ℕ → ℝ)
    (hP : ∀ n : ℕ, P n =
      (#{ω : Fin n → Bool | 4 ∣ #{i : Fin n | ω i = true}} : ℝ) / (2 : ℝ) ^ n)
    (n : ℕ) :
    (0 < n ∧ P n = 1 / 4) ↔ n ∈ putnam_2026_b1_solution := by
  sorry
