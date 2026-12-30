import Mathlib

open Finset

noncomputable abbrev putnam_2026_d1_solution : ℝ := sorry
-- 1

/--
Squares $Q_1, Q_2, Q_3, \dots$ touch one another, the coordinate axes, and the hyperbola $xy=1$ in the manner shown. Let $s_i$ be the length of a side of $Q_i$. Show that the series
$$\sum_{i=1}^\infty s_i s_{i+1}^2$$
converges, and find its sum. [Figure not included. Each square $Q_i$ lies in the first quadrant with its bottom edge on the $x$-axis; $Q_1$ has its left edge on the $y$-axis, each $Q_{i+1}$ has its left edge flush against the right edge of $Q_i$, and the upper right vertex of each $Q_i$ lies on the hyperbola $xy=1$.]
-/
theorem putnam_2026_d1
    -- `s i` is the side length of square `Q_{i+1}` (0-indexed).
    -- Square `Q_{i+1}` sits on `[∑_{j < i} s j, ∑_{j ≤ i} s j] × [0, s i]`, so its upper-right
    -- vertex is `(∑ j ∈ range (i + 1), s j, s i)`. Requiring this vertex to lie on `xy = 1`
    -- (together with `s i > 0`) uniquely determines the entire sequence `s`.
    (s : ℕ → ℝ)
    (hs_pos : ∀ i : ℕ, 0 < s i)
    (hs_hyp : ∀ i : ℕ, (∑ j ∈ range (i + 1), s j) * s i = 1) :
    HasSum (fun i : ℕ => s i * (s (i + 1)) ^ 2) putnam_2026_d1_solution := by
  sorry
