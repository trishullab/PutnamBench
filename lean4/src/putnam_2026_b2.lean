import Mathlib

abbrev putnam_2026_b2_solution : Set (ℕ × ℕ) := sorry
-- {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ (p.2 = 1 ∨ p.1 = p.2)}

/--
For positive integers $r$ and $s$, set $a_0 = b_0 = 0$ and let
$$a_n = r^2 a_{n-1} + 1 \qquad \text{and} \qquad b_n = r s b_{n-1} + 1$$
for positive integers $n$. For which pairs $(r,s)$ does there exist $n \geq 2$ such that $a_n$ is divisible by $b_n$?
-/
theorem putnam_2026_b2
    (r s : ℕ)
    (hr : 0 < r)
    (hs : 0 < s)
    (a b : ℕ → ℕ)
    (ha0 : a 0 = 0)
    (hb0 : b 0 = 0)
    (ha : ∀ n : ℕ, a (n + 1) = r ^ 2 * a n + 1)
    (hb : ∀ n : ℕ, b (n + 1) = r * s * b n + 1) :
    (∃ n ≥ 2, b n ∣ a n) ↔ (r, s) ∈ putnam_2026_b2_solution := by
  sorry
