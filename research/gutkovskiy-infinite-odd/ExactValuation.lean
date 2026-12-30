import Mathlib

namespace Gutkovskiy

/-- A fixed residue modulo the next prime power fixes exact divisibility. -/
theorem exact_power_of_modEq {p e x y : ℕ}
    (hxy : x ≡ y [MOD p ^ (e + 1)])
    (hx : p ^ e ∣ x) (hxnext : ¬ p ^ (e + 1) ∣ x) :
    p ^ e ∣ y ∧ ¬ p ^ (e + 1) ∣ y := by
  have hlower : x ≡ y [MOD p ^ e] :=
    hxy.of_dvd (pow_dvd_pow p (Nat.le_succ e))
  constructor
  · exact Nat.dvd_of_mod_eq_zero ((Nat.mod_eq_zero_of_dvd hx).symm ▸ hlower.symm)
  · intro hy
    exact hxnext (Nat.dvd_of_mod_eq_zero ((Nat.mod_eq_zero_of_dvd hy) ▸ hxy))

/-- An integer with a fixed positive exact valuation stops being a prime
power once it exceeds that prime power. -/
theorem not_prime_pow_of_exact_dvd {p e x : ℕ} (hp : p.Prime) (he : 0 < e)
    (hd : p ^ e ∣ x) (hnd : ¬ p ^ (e + 1) ∣ x) (hlt : p ^ e < x) :
    ¬ IsPrimePow x := by
  intro hw
  rw [isPrimePow_nat_iff] at hw
  obtain ⟨q,k,hq,hk,hx⟩ := hw
  have hpx : p ∣ x := (dvd_pow_self p he.ne').trans hd
  have hpq : p ∣ q := hp.dvd_of_dvd_pow (hx ▸ hpx)
  have heq := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
  subst q
  have hek : e < k := (pow_lt_pow_iff_right₀ (by exact hp.one_lt)).mp (hx ▸ hlt)
  exact hnd (hx.symm ▸ pow_dvd_pow p hek)

/-- Every arithmetic progression in the exponent that preserves the
modular residue of 2^k preserves non-prime-power status above the bound. -/
theorem not_prime_pow_of_modEq_exact {p e x y : ℕ} (hp : p.Prime) (he : 0 < e)
    (hxy : x ≡ y [MOD p ^ (e + 1)])
    (hd : p ^ e ∣ x) (hnd : ¬ p ^ (e + 1) ∣ x) (hy : p ^ e < y) :
    ¬ IsPrimePow y := by
  obtain ⟨h₁,h₂⟩ := exact_power_of_modEq hxy hd hnd
  exact not_prime_pow_of_exact_dvd hp he h₁ h₂ hy

#print axioms exact_power_of_modEq
#print axioms not_prime_pow_of_modEq_exact

end Gutkovskiy
