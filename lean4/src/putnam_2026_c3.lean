import Mathlib

namespace Putnam2026C3

/-- Vertices of the side-`n` triangular grid, given in barycentric lattice coordinates
`(i, j, k) ∈ ℕ³` with `i + j + k = n` (the three sides correspond to `i = 0`, `j = 0`, `k = 0`). -/
def TriVertex (n : ℕ) : Type := {v : ℕ × ℕ × ℕ // v.1 + v.2.1 + v.2.2 = n}

/-- Two grid vertices are connected by an edge of the unit-triangle tiling iff one coordinate
increases by `1`, another decreases by `1`, and the third is unchanged; since the coordinates sum
to `n`, this is equivalent to their `ℓ¹` difference being `2`. -/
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
    -- A sequence of `⌈2n/3⌉ + 1` vertices forming a simple, monochromatic path along tiling edges
    ∃ (p : Fin (⌈(2 * (n : ℝ)) / 3⌉₊ + 1) → Putnam2026C3.TriVertex n),
      Function.Injective p ∧ -- never visits the same vertex twice
      (∀ i : Fin ⌈(2 * (n : ℝ)) / 3⌉₊, Putnam2026C3.triAdj (p i.castSucc) (p i.succ)) ∧ -- steps along edges
      (∃ c : Bool, ∀ i : Fin (⌈(2 * (n : ℝ)) / 3⌉₊ + 1), color (p i) = c) := by -- all same color
  sorry
