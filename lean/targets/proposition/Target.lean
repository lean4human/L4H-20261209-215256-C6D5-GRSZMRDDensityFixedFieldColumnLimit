import Mathlib

open Filter
open scoped BigOperators Topology

/-- The Gaussian binomial coefficient as a real-valued finite product. -/
noncomputable def GRSZMRD.gaussian (q a b : ℕ) : ℝ :=
  ∏ h ∈ Finset.range b,
    ((q : ℝ) ^ a - (q : ℝ) ^ h) / ((q : ℝ) ^ b - (q : ℝ) ^ h)

/-- The Euler product at the reciprocal of the field size. -/
noncomputable def GRSZMRD.eulerProduct (q : ℕ) : ℝ :=
  ∏' j : ℕ, (1 - (q : ℝ)⁻¹ ^ (j + 1))

def GRSZMRD.minDistanceAtLeast (K : Type*) [Field K] [Fintype K]
    (n m d : ℕ) (C : Submodule K (Matrix (Fin n) (Fin m) K)) : Prop :=
  ∀ M : Matrix (Fin n) (Fin m) K, M ∈ C → M ≠ 0 → Matrix.rank M ≥ d

noncomputable def GRSZMRD.goodCodes (K : Type*) [Field K] [Fintype K]
    (n m k d : ℕ) : Type _ :=
  {C : Submodule K (Matrix (Fin n) (Fin m) K) //
    Module.finrank K C = k ∧ GRSZMRD.minDistanceAtLeast K n m d C}

noncomputable def GRSZMRD.allCodes (K : Type*) [Field K] [Fintype K]
    (n m k : ℕ) : Type _ :=
  {C : Submodule K (Matrix (Fin n) (Fin m) K) // Module.finrank K C = k}

/-- The fraction of k-dimensional codes with minimum rank distance at least d. -/
noncomputable def GRSZMRD.density (K : Type*) [Field K] [Fintype K]
    (n m k d : ℕ) : ℝ :=
  (Nat.card (GRSZMRD.goodCodes K n m k d) : ℝ) /
    (Nat.card (GRSZMRD.allCodes K n m k) : ℝ)

def GRSZMRD.mrdDimension (n m d : ℕ) : ℕ :=
  m * (n - d + 1)

/-- Problem A, with a fixed finite field and fixed row count and distance. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type*) [Field K] [Fintype K] (n d : ℕ),
    2 ≤ n → 2 ≤ d → d ≤ n →
      Tendsto
        (fun m : ℕ => GRSZMRD.density K n m (GRSZMRD.mrdDimension n m d) d)
        atTop
        (𝓝 (GRSZMRD.eulerProduct (Fintype.card K) ^
          GRSZMRD.gaussian (Fintype.card K) n (d - 1)))
