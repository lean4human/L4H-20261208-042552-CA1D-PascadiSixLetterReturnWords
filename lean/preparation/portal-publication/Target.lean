import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic

/-- The matrix lift of `T^x S`, where `T` is the upper unipotent translation. -/
def PascadiSix.step {c : ℕ} (x : ZMod c) : Matrix (Fin 2) (Fin 2) (ZMod c) :=
  !![x, -1; 1, 0]

/-- The positions in the ordered integer tuple are indexed from zero. -/
def PascadiSix.word {c : ℕ} (a₁ a₂ : ZMod c) (h : Fin 6 → ℤ) :
    Matrix (Fin 2) (Fin 2) (ZMod c) :=
  step (a₁ * (h 0 : ZMod c)) * step (a₂ * (h 1 : ZMod c)) *
    step (a₁ * (h 2 : ZMod c)) * step (a₂ * (h 3 : ZMod c)) *
    step (a₁ * (h 4 : ZMod c)) * step (a₂ * (h 5 : ZMod c))

/-- Identity in the quotient of `SL₂` by its full center. -/
def PascadiSix.isReturn {c : ℕ} (a₁ a₂ : ZMod c) (h : Fin 6 → ℤ) : Prop :=
  ∃ γ : ZMod c, γ ^ 2 = 1 ∧ word a₁ a₂ h = !![γ, 0; 0, γ]

/-- Count the signed integer tuples in the alternating closed box. -/
noncomputable def PascadiSix.returnCount {c : ℕ} (a₁ a₂ : ZMod c) (H₁ H₂ : ℝ) : ℕ := by
  classical
  let box := Fintype.piFinset fun i : Fin 6 =>
    let H := if i.val % 2 = 0 then H₁ else H₂
    Finset.Icc (-⌊H⌋) ⌊H⌋
  exact (box.filter (isReturn a₁ a₂)).card

/-- Pascadi, Conjecture 6.1 at `q = 6`, with a fixed upper width ratio `A`. -/
def wishpool_target_prop : Prop :=
  ∀ (A ε : ℝ), 1 ≤ A → 0 < ε →
    ∃ C : ℝ, 0 < C ∧
      ∀ (c : ℕ) (a₁ a₂ : ZMod c) (H₁ H₂ : ℝ),
        0 < c → IsUnit a₁ → IsUnit a₂ →
        1 ≤ H₁ → H₁ ≤ H₂ → H₂ ≤ A * (c : ℝ) →
        (PascadiSix.returnCount a₁ a₂ H₁ H₂ : ℝ) ≤
          C * (c : ℝ) ^ ε * (H₂ ^ 2 + (H₁ * H₂) ^ 3 / (c : ℝ) ^ 3)
