import Mathlib

open Finset Filter

def a394697Gap (a b : ℕ) : ℕ := (a - b) + (b - a)

def a394697TorusAdjacent (n : ℕ) (u v : ℕ × ℕ) : Prop :=
  u ≠ v ∧ min (a394697Gap u.1 v.1) (n - a394697Gap u.1 v.1) ≤ 1 ∧
    min (a394697Gap u.2 v.2) (n - a394697Gap u.2 v.2) ≤ 1

def a394697Board (n : ℕ) : Finset (ℕ × ℕ) := (range n) ×ˢ (range n)

noncomputable def a394697IndependentSets (b : Finset (ℕ × ℕ))
    (adj : (ℕ × ℕ) → (ℕ × ℕ) → Prop) : Finset (Finset (ℕ × ℕ)) := by
  classical
  exact b.powerset.filter fun s => ∀ u ∈ s, ∀ v ∈ s, ¬ adj u v

noncomputable def a394697Coefficient (n k : ℕ) : ℕ := by
  classical
  exact ((a394697IndependentSets (a394697Board n) (a394697TorusAdjacent n)).filter
    fun s => s.card = k).card

noncomputable def a394697Peak (n : ℕ) : ℕ :=
  (range (n ^ 2 + 1)).sup (a394697Coefficient n)

def a394697SquareTile (u : ℕ × ℕ) : Finset (ℕ × ℕ) :=
  ({u.1, u.1 + 1} : Finset ℕ) ×ˢ ({u.2, u.2 + 1} : Finset ℕ)

/-- The uncovered cells each receive their unique unit tile. -/
noncomputable def a394697TilingPlacements (m : ℕ) : Finset (Finset (ℕ × ℕ)) :=
  a394697IndependentSets (a394697Board (m - 1))
    (fun u v => u ≠ v ∧ ¬ Disjoint (a394697SquareTile u) (a394697SquareTile v))

noncomputable def a394697TilingCount (m : ℕ) : ℕ := (a394697TilingPlacements m).card

noncomputable def a394697RootGrowth (a : ℕ → ℕ) (n : ℕ) : ℝ :=
  (a n : ℝ) ^ ((n : ℝ) ^ 2)⁻¹

noncomputable def a394697TilingLimit : ℝ :=
  limUnder atTop (a394697RootGrowth a394697TilingCount)

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧
    ∀ n : ℕ, N ≤ n → |a394697RootGrowth a394697Peak n - a394697TilingLimit| < ε
