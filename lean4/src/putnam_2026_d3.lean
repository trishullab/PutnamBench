import Mathlib

open Finset

namespace Putnam2026D3

/-- Potential directed arrows `i → j` with `i > j` on the `n`-space board `Fin n`
(where `0, 1, ..., n - 1` correspond to spaces `1, 2, ..., n`). -/
def Arrow (n : ℕ) : Type := {p : Fin n × Fin n // p.2 < p.1}

instance (n : ℕ) : Fintype (Arrow n) :=
  inferInstanceAs (Fintype {p : Fin n × Fin n // p.2 < p.1})

instance (n : ℕ) : DecidableEq (Arrow n) :=
  inferInstanceAs (DecidableEq {p : Fin n × Fin n // p.2 < p.1})

/-- Probability of generating a specific board `G : Arrow n → Bool`, where each arrow `i → j`
(`i > j`) is included independently with probability `1 / n`. -/
noncomputable def boardProb (n : ℕ) (G : Arrow n → Bool) : ℝ :=
  ∏ e : Arrow n, if G e then 1 / (n : ℝ) else 1 - 1 / (n : ℝ)

mutual
  /-- The player to move from space `i` loses if every legal move `i → j` gives the next player
  a winning strategy from `j` (in particular, if there is no legal move from `i`, this holds
  vacuously, so a player with no legal move loses). -/
  inductive FirstPlayerLoses {n : ℕ} (G : Arrow n → Bool) : Fin n → Prop where
    | intro (i : Fin n) :
        (∀ (j : Fin n) (h : j < i), G ⟨(i, j), h⟩ = true → FirstPlayerWins G j) →
        FirstPlayerLoses G i

  /-- The player to move from space `i` has a winning strategy if there is a legal move `i → j`
  after which the next player loses. -/
  inductive FirstPlayerWins {n : ℕ} (G : Arrow n → Bool) : Fin n → Prop where
    | intro (i j : Fin n) (h : j < i) :
        G ⟨(i, j), h⟩ = true →
        FirstPlayerLoses G j →
        FirstPlayerWins G i
end

end Putnam2026D3

open Putnam2026D3
open scoped Classical

/--
Let $n \geq 2$ be a fixed integer. A game board with $n$ spaces, labeled $1,2,\dots,n$, is constructed by randomly drawing arrows as follows: For each pair of spaces $i$ and $j$ with $i>j$, independently with probability $1/n$, an arrow is drawn from $i$ to $j$. No other arrows are drawn.

The game is then played between two players as follows: A token starts on space $n$, and the players alternate moves. A legal move in the game is to move the token from space $i$ to space $j$ when there is an arrow from $i$ to $j$. A player with no legal move loses.

Prove that the probability of generating a game board for which the first player has a winning strategy is at most $1/2$.
-/
theorem putnam_2026_d3
    (n : ℕ)
    (hn : 2 ≤ n) :
    -- Sum of `boardProb n G` over all boards where the first player wins starting at space `n` (`n - 1` in `Fin n`)
    (∑ G : Arrow n → Bool,
      if FirstPlayerWins G ⟨n - 1, by omega⟩ then boardProb n G else 0) ≤ 1 / 2 := by
  sorry
