import Mathlib

open Finset

/--
Let $n$ be a positive integer, and let $F$ be a family of $n$ distinct nonempty subsets of $\{1,2,\dots,n\}$ satisfying the following condition: Whenever $S$ and $T$ are distinct elements of $F$,
$$|S \cap T| \leq \frac{7}{9} \cdot \frac{|S| \cdot |T|}{n}.$$
Show that some set $S$ in $F$ has at most three elements.
-/
theorem putnam_2026_b3
    (n : ℕ)
    (hn : 0 < n)
    (F : Finset (Finset (Fin n)))
    (hF_card : F.card = n)
    (hF_nonempty : ∀ S ∈ F, S.Nonempty)
    (hF_inter : ∀ S ∈ F, ∀ T ∈ F, S ≠ T →
      ((S ∩ T).card : ℝ) ≤ (7 / 9 : ℝ) * ((S.card : ℝ) * (T.card : ℝ) / (n : ℝ))) :
    ∃ S ∈ F, S.card ≤ 3 := by
  sorry
