import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a b : ℤ, 0 < a → Nat.gcd a.natAbs (2 * b).natAbs = 1 →
    let f (n : ℕ) : ℤ := a * (n : ℤ) + b
    ∃ K : ℕ, ∀ k > K, ∃ partner : ℕ → ℕ, ∀ i < 2 * k,
      partner i < 2 * k ∧
      partner (partner i) = i ∧
      partner i ≠ i ∧
      Nat.Prime ((f (i + 1) + f (partner i + 1)).toNat)
