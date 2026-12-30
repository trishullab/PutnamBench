import Mathlib

open Set

abbrev putnam_2026_a2_solution : ℕ := sorry
-- 2026

/--
Let $X$ denote the set of $11$-tuples $(x_1,x_2,\dots,x_{11})$ of nonzero real numbers satisfying the system of equations
$$\begin{aligned}
x_1 + x_2 + \cdots + x_{11} &= 0 \\
x_1 + 2x_2 + \cdots + 11x_{11} &= 0.
\end{aligned}$$
Determine the number of $11$-tuples of the form
$$\left( \frac{x_1}{|x_1|}, \frac{x_2}{|x_2|}, \dots, \frac{x_{11}}{|x_{11}|} \right)$$
as $(x_1, x_2, \dots, x_{11})$ ranges over $X$.
-/
theorem putnam_2026_a2
    (X : Set (Fin 11 → ℝ))
    (hX : X = {x : Fin 11 → ℝ |
      (∀ i : Fin 11, x i ≠ 0) ∧
      (∑ i : Fin 11, x i = 0) ∧
      (∑ i : Fin 11, ((i.val : ℝ) + 1) * x i = 0)}) :
    ((fun (x : Fin 11 → ℝ) (i : Fin 11) => x i / |x i|) '' X).ncard =
      putnam_2026_a2_solution := by
  sorry
