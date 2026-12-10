import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.RingTheory.PowerSeries.Basic

/-- Perfect matchings of the ordered set of 2n vertices. -/
abbrev BSSP1.Matching (n : ℕ) : Type :=
  { σ : Fin (2 * n) → Fin (2 * n) // ∀ v, σ (σ v) = v ∧ σ v ≠ v }

noncomputable instance BSSP1.matchingFintype (n : ℕ) : Fintype (BSSP1.Matching n) :=
  Fintype.ofFinite _

/-- The three left endpoints precede all three right endpoints, whose order reverses the labels. -/
def BSSP1.Occurs {n : ℕ} (m : BSSP1.Matching n) (p : Fin 3 → Fin 3) : Prop :=
  ∃ l : Fin 3 → Fin (2 * n), StrictMono l ∧ (∀ i, l 2 < m.1 (l i)) ∧
    ∀ i j, m.1 (l i) < m.1 (l j) ↔ p j < p i

/-- The zero-based labels for the patterns 123, 132 and 213. -/
def BSSP1.patterns : Set (Fin 3 → Fin 3) := {![0, 1, 2], ![0, 2, 1], ![1, 0, 2]}

def BSSP1.Avoids {n : ℕ} (m : BSSP1.Matching n) : Prop :=
  ∀ p ∈ BSSP1.patterns, ¬ BSSP1.Occurs m p

open Classical in
noncomputable def BSSP1.count (n : ℕ) : ℕ :=
  (Finset.univ.filter fun m : BSSP1.Matching n => BSSP1.Avoids m).card

noncomputable def BSSP1.countSeries : PowerSeries ℤ :=
  PowerSeries.mk fun n => (BSSP1.count n : ℤ)

noncomputable def BSSP1.catalanFibSeries : PowerSeries ℤ :=
  PowerSeries.mk fun k => ((catalan k * Nat.fib (k + 3) : ℕ) : ℤ)

/-- The formal generating function identity for the P1 clause of Question 1. -/
def wishpool_target_prop : Prop :=
  (1 - PowerSeries.X - PowerSeries.X * BSSP1.catalanFibSeries) * BSSP1.countSeries =
    1 - PowerSeries.X * BSSP1.catalanFibSeries
