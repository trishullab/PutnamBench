import Mathlib

open Set

abbrev putnam_2026_c1_solution : ℕ := sorry
-- 17751

/--
Find the number of ordered quintuples $(a, b, c, d, e)$ of (not necessarily distinct) integers in $\{-100, -99, \dots, 99, 100\}$ such that
$$(2!)^a (3!)^b (4!)^c (5!)^d (6!)^e = 1.$$
-/
theorem putnam_2026_c1 :
    {q : ℤ × ℤ × ℤ × ℤ × ℤ |
      let (a, b, c, d, e) := q
      a ∈ Icc (-100 : ℤ) 100 ∧ b ∈ Icc (-100 : ℤ) 100 ∧ c ∈ Icc (-100 : ℤ) 100 ∧
      d ∈ Icc (-100 : ℤ) 100 ∧ e ∈ Icc (-100 : ℤ) 100 ∧
      ((Nat.factorial 2 : ℚ) ^ a) * ((Nat.factorial 3 : ℚ) ^ b) *
      ((Nat.factorial 4 : ℚ) ^ c) * ((Nat.factorial 5 : ℚ) ^ d) *
      ((Nat.factorial 6 : ℚ) ^ e) = 1}.ncard = putnam_2026_c1_solution := by
  sorry
