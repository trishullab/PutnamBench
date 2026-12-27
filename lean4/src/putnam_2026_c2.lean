import Mathlib

open Real

/--
Given distinct positive real numbers $r_1, r_2, \dots, r_n$, prove that there exists a positive real number $x$ such that
$$\sin(e^{r_1 x}) < \sin(e^{r_2 x}) < \cdots < \sin(e^{r_n x}).$$
-/
theorem putnam_2026_c2
    (n : ℕ)
    (hn : 0 < n)
    (r : Fin n → ℝ)
    (hr_pos : ∀ i : Fin n, 0 < r i)
    (hr_inj : Function.Injective r) :
    ∃ x : ℝ, 0 < x ∧ StrictMono (fun i : Fin n => sin (exp (r i * x))) := by
  sorry
