import Mathlib

open Finset

namespace Putnam2026D3

def Arrow (n : ℕ) : Type := {p : Fin n × Fin n // p.2 < p.1}

instance (n : ℕ) : Fintype (Arrow n) :=
  inferInstanceAs (Fintype {p : Fin n × Fin n // p.2 < p.1})

instance (n : ℕ) : DecidableEq (Arrow n) :=
  inferInstanceAs (DecidableEq {p : Fin n × Fin n // p.2 < p.1})

noncomputable def boardProb (n : ℕ) (G : Arrow n → Bool) : ℝ :=
  ∏ e : Arrow n, if G e then (1 : ℝ) / (n : ℝ) else 1 - (1 : ℝ) / (n : ℝ)

inductive FirstPlayerWins {n : ℕ} (G : Arrow n → Bool) : Fin n → Prop where
  | win (i j : Fin n) (h : j < i) :
      G ⟨(i, j), h⟩ = true →
      (∀ k : Fin n, ∀ h' : k < j, G ⟨(j, k), h'⟩ = true → FirstPlayerWins G k) →
      FirstPlayerWins G i

end Putnam2026D3

open scoped Classical

/--
Let $n \geq 2$ be a fixed integer. A game board with $n$ spaces, labeled $1,2,\dots,n$, is constructed by randomly drawing arrows as follows: For each pair of spaces $i$ and $j$ with $i>j$, independently with probability $1/n$, an arrow is drawn from $i$ to $j$. No other arrows are drawn.

The game is then played between two players as follows: A token starts on space $n$, and the players alternate moves. A legal move in the game is to move the token from space $i$ to space $j$ when there is an arrow from $i$ to $j$. A player with no legal move loses.

Prove that the probability of generating a game board for which the first player has a winning strategy is at most $1/2$.
-/
theorem putnam_2026_d3
    (n : ℕ)
    (hn : 2 ≤ n) :
    (∑ G : Putnam2026D3.Arrow n → Bool,
      if Putnam2026D3.FirstPlayerWins G ⟨n - 1, by omega⟩ then
        Putnam2026D3.boardProb n G
      else 0) ≤ 1 / 2 := by
  sorry
