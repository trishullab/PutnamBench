import Mathlib

open Set Real MeasureTheory

/--
Let $f\colon [0, \infty) \to [0, \infty)$ be a continuous function. Suppose that
$$f(x) + f(y) + f(x+y) \leq 1$$
for all $x$ and $y$. Prove
$$\int_0^\infty f(x)e^{-x}\,dx \leq \frac{1}{3}.$$
-/
theorem putnam_2026_a3
    (f : ℝ → ℝ)
    (hf_cont : ContinuousOn f (Ici 0))
    (hf_nonneg : ∀ x ∈ Ici (0 : ℝ), 0 ≤ f x)
    (hf_ineq : ∀ x ∈ Ici (0 : ℝ), ∀ y ∈ Ici (0 : ℝ), f x + f y + f (x + y) ≤ 1) :
    ∫ x in Ici (0 : ℝ), f x * exp (-x) ≤ 1 / 3 := by
  sorry
