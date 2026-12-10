import Mathlib

open PowerSeries
open scoped PowerSeries.WithPiTopology

/-- The literal bilateral equation, with convergence coefficient by coefficient. -/
def HannaA361552.IsGeneratingSeries (A : (PowerSeries ℤ)ˣ) : Prop :=
  HasSum
    (fun k : ℤ => X ^ pentagonal (-k) *
      ((↑(A ^ (3 * k)) : PowerSeries ℤ) -
        (↑(A ^ (-(3 * k + 1))) : PowerSeries ℤ)))
    (2 * X : PowerSeries ℤ)

/-- The uniquely defined series has the conjectured parity in every positive degree. -/
def wishpool_target_prop : Prop :=
  ∃ A : (PowerSeries ℤ)ˣ,
    HannaA361552.IsGeneratingSeries A ∧
    constantCoeff (A : PowerSeries ℤ) = 1 ∧
    (∀ B : (PowerSeries ℤ)ˣ, HannaA361552.IsGeneratingSeries B → B = A) ∧
    ∀ n : ℤ, 1 ≤ n →
      2 ∣ coeff n.toNat (A : PowerSeries ℤ) ∧
      (coeff n.toNat (A : PowerSeries ℤ) / 2) % 2 =
        (Fintype.card (Nat.Partition (n - 1).toNat) : ℤ) % 2
