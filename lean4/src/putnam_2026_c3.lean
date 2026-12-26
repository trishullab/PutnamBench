import Mathlib

namespace Putnam2026C3

def TriVertex (n : ℕ) : Type := {v : ℕ × ℕ × ℕ // v.1 + v.2.1 + v.2.2 = n}

def triAdj {n : ℕ} (u v : TriVertex n) : Prop :=
  |(u.1.1 : ℤ) - (v.1.1 : ℤ)| + |(u.1.2.1 : ℤ) - (v.1.2.1 : ℤ)| +
    |(u.1.2.2 : ℤ) - (v.1.2.2 : ℤ)| = 2

end Putnam2026C3

/--
An equilateral triangle of side length $n$ is tiled with $n^2$ congruent equilateral triangles, and each vertex of the tiling is colored either black or white. Show that there must be a path connecting $\lceil 2n/3\rceil + 1$ vertices all of the same color, walking along the edges of the tiling and never visiting the same vertex twice. (As usual, $\lceil t \rceil$ denotes the least integer greater than or equal to $t$.)
-/
theorem putnam_2026_c3
    (n : ℕ)
    (hn : 0 < n)
    (color : Putnam2026C3.TriVertex n → Bool) :
    ∃ (p : Fin (⌈(2 * (n : ℝ)) / 3⌉₊ + 1) → Putnam2026C3.TriVertex n),
      Function.Injective p ∧
      (∀ i : Fin ⌈(2 * (n : ℝ)) / 3⌉₊, Putnam2026C3.triAdj (p i.castSucc) (p i.succ)) ∧
      (∃ c : Bool, ∀ i : Fin (⌈(2 * (n : ℝ)) / 3⌉₊ + 1), color (p i) = c) := by
  sorry
